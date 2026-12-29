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

    final cooling = activeSessions
        .where((s) => !s.isExpiredAt(nowUtc))
        .toList()
      ..sort((a, b) => a.confirmedResetAtUtc.compareTo(b.confirmedResetAtUtc));

    final signature = cooling.isEmpty
        ? 'empty'
        : '${cooling.first.serviceAccountId}:${cooling.first.confirmedResetAtUtc.millisecondsSinceEpoch}:${services.where((s) => s.id == cooling.first.serviceAccountId).firstOrNull?.displayTitle ?? ''}';
    if (signature == _lastSignature) return;
    _lastSignature = signature;

    try {
      if (cooling.isEmpty) {
        await HomeWidget.saveWidgetData<String>(
            'service_name', 'All services ready');
        await HomeWidget.saveWidgetData<String>(
            'reset_label', 'Tap to open BackAt.');
        await HomeWidget.saveWidgetData<int>('reset_epoch_ms', 0);
        await HomeWidget.saveWidgetData<bool>('is_cooling', false);
        await HomeWidget.saveWidgetData<String>('service_id', '');
      } else {
        final next = cooling.first;
        final svc = services
            .where((s) => s.id == next.serviceAccountId)
            .firstOrNull;
        await HomeWidget.saveWidgetData<String>(
          'service_name',
          svc?.displayTitle ?? 'Next AI reset',
        );
        await HomeWidget.saveWidgetData<String>(
          'reset_label',
          'Back at ${CountdownText.formatResetTimeLocal(next.confirmedResetAtUtc)}',
        );
        await HomeWidget.saveWidgetData<int>(
          'reset_epoch_ms',
          next.confirmedResetAtUtc.millisecondsSinceEpoch,
        );
        await HomeWidget.saveWidgetData<bool>('is_cooling', true);
        await HomeWidget.saveWidgetData<String>(
          'service_id',
          svc?.id ?? '',
        );
      }

      await HomeWidget.updateWidget(androidName: androidWidgetName);
    } catch (_) {
      // Best-effort widget update
    }
  }
}
