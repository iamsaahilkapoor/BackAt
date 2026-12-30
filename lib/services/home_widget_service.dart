import 'dart:convert';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';

import '../models/cooldown_session.dart';
import '../models/service_account.dart';
import '../widgets/countdown_text.dart';

class HomeWidgetService {
  const HomeWidgetService._();

  static const String androidWidgetName = 'BackAtWidgetProvider';
  static String? _lastSignature;

  static bool get isSupported => !kIsWeb && Platform.isAndroid;

  static Future<void> syncNextCooldown({
    required List<ServiceAccount> services,
    required List<CooldownSession> activeSessions,
    required DateTime nowUtc,
  }) async {
    if (!isSupported) return;

    final activeByService = {
      for (final s in activeSessions) s.serviceAccountId: s,
    };

    // Sort: soonest cooling down first, then queued prompt, then available
    final ordered = [...services]..sort((a, b) {
        final sa = activeByService[a.id];
        final sb = activeByService[b.id];
        final aCooling = sa != null && !sa.isExpiredAt(nowUtc);
        final bCooling = sb != null && !sb.isExpiredAt(nowUtc);
        if (aCooling && bCooling) {
          return sa.confirmedResetAtUtc.compareTo(sb.confirmedResetAtUtc);
        }
        if (aCooling != bCooling) return aCooling ? -1 : 1;
        final aQueued = a.queuedPrompt.trim().isNotEmpty;
        final bQueued = b.queuedPrompt.trim().isNotEmpty;
        if (aQueued != bQueued) return aQueued ? -1 : 1;
        return a.sortOrder.compareTo(b.sortOrder);
      });

    final payloadList = ordered.map((svc) {
      final sess = activeByService[svc.id];
      final isCooling = sess != null && !sess.isExpiredAt(nowUtc);
      final hasPrompt = svc.queuedPrompt.trim().isNotEmpty;
      final label = isCooling
          ? 'Back at ${CountdownText.formatResetTimeLocal(sess.confirmedResetAtUtc)}'
          : hasPrompt
              ? 'Prompt queued'
              : 'Available · ${svc.windowType.shortLabel}';
      return {
        'id': svc.id,
        'name': svc.displayTitle,
        'resetLabel': label,
        'resetEpochMs': isCooling ? sess.confirmedResetAtUtc.millisecondsSinceEpoch : 0,
        'exhaustedEpochMs': isCooling ? sess.exhaustedAtUtc.millisecondsSinceEpoch : 0,
        'isCooling': isCooling,
        'hasPrompt': hasPrompt,
        'colorHex': svc.colorHex,
      };
    }).toList();

    final encoded = jsonEncode(payloadList);
    if (encoded == _lastSignature) return;
    _lastSignature = encoded;

    try {
      await HomeWidget.saveWidgetData<String>('services_json', encoded);
      await HomeWidget.updateWidget(androidName: androidWidgetName);
    } catch (_) {
      // Best-effort widget update
    }
  }
}
