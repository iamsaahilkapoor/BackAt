import 'dart:async';
import 'dart:convert';
import 'dart:io' show Platform;

import 'dart:ui' show Color;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../models/service_account.dart';

class NotificationActionEvent {
  const NotificationActionEvent({
    required this.serviceId,
    required this.actionId,
    this.serviceUrl = '',
  });

  final String serviceId;
  final String actionId; // 'open', 'copy_prompt', 'open_service', 'snooze_5', 'dismiss'
  final String serviceUrl;
}

class NotificationPermissionStatus {
  const NotificationPermissionStatus({
    required this.notificationsGranted,
    required this.exactAlarmsGranted,
  });

  final bool notificationsGranted;
  final bool exactAlarmsGranted;
}

class NotificationService {
  NotificationService();

  static const String actionCopyPrompt = 'copy_prompt';
  static const String actionOpenService = 'open_service';
  static const String actionSnooze5 = 'snooze_5';
  static const String actionDismiss = 'dismiss';

  static const String _androidChannelId = 'backat_resets';
  static const String _androidChannelName = 'Usage Limit Resets';
  static const String _androidChannelDesc =
      'Exact notifications when an AI service usage limit replenishes.';

  static const String _darwinCategoryId = 'backat_reset_category';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  final StreamController<NotificationActionEvent> _actionController =
      StreamController<NotificationActionEvent>.broadcast();

  Stream<NotificationActionEvent> get actions => _actionController.stream;

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;

    tz_data.initializeTimeZones();
    try {
      final localTzName = await FlutterTimezone.getLocalTimezone()
          .timeout(const Duration(seconds: 3));
      tz.setLocalLocation(tz.getLocation(localTzName));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
    }

    const androidSettings = AndroidInitializationSettings('ic_notification');

    final darwinCategories = [
      DarwinNotificationCategory(
        _darwinCategoryId,
        actions: [
          DarwinNotificationAction.plain(
            actionCopyPrompt,
            'Copy prompt',
            options: {DarwinNotificationActionOption.foreground},
          ),
          DarwinNotificationAction.plain(
            actionOpenService,
            'Open service',
            options: {DarwinNotificationActionOption.foreground},
          ),
          DarwinNotificationAction.plain(
            actionSnooze5,
            'Snooze 5 min',
          ),
        ],
      ),
    ];

    final darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      notificationCategories: darwinCategories,
    );

    const linuxSettings = LinuxInitializationSettings(
      defaultActionName: 'Open BackAt.',
    );

    const windowsSettings = WindowsInitializationSettings(
      appName: 'BackAt.',
      appUserModelId: 'com.backat.app',
      guid: 'a8e7c6d5-4b3a-4c2d-9e1f-0a1b2c3d4e5f',
      groupName: 'BackAtResets',
    );

    final initSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
      macOS: darwinSettings,
      linux: linuxSettings,
      windows: windowsSettings,
    );

    await _plugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: _handleResponse,
    );

    // Check if app was launched from a notification tap
    final launchDetails = await _plugin.getNotificationAppLaunchDetails();
    if (launchDetails != null &&
        launchDetails.didNotificationLaunchApp &&
        launchDetails.notificationResponse != null) {
      _handleResponse(launchDetails.notificationResponse!);
    }

    _initialized = true;
  }

  void _handleResponse(NotificationResponse response) {
    final payloadStr = response.payload;
    if (payloadStr == null || payloadStr.isEmpty) return;

    try {
      final map = jsonDecode(payloadStr) as Map<String, dynamic>;
      final serviceId = map['serviceId'] as String? ?? '';
      final serviceUrl = map['serviceUrl'] as String? ?? '';
      if (serviceId.isEmpty) return;

      final actionId = (response.actionId != null && response.actionId!.isNotEmpty)
          ? response.actionId!
          : 'open';

      _actionController.add(
        NotificationActionEvent(
          serviceId: serviceId,
          actionId: actionId,
          serviceUrl: serviceUrl,
        ),
      );
    } catch (_) {
      // Ignore malformed payloads
    }
  }

  Future<NotificationPermissionStatus> checkPermissions() async {
    if (kIsWeb) {
      return const NotificationPermissionStatus(
        notificationsGranted: true,
        exactAlarmsGranted: true,
      );
    }

    if (Platform.isAndroid) {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      final notifGranted = await android?.areNotificationsEnabled() ?? true;
      final exactGranted =
          await android?.canScheduleExactNotifications() ?? true;
      return NotificationPermissionStatus(
        notificationsGranted: notifGranted,
        exactAlarmsGranted: exactGranted,
      );
    }

    return const NotificationPermissionStatus(
      notificationsGranted: true,
      exactAlarmsGranted: true,
    );
  }

  Future<NotificationPermissionStatus> requestPermissions() async {
    if (kIsWeb) {
      return const NotificationPermissionStatus(
        notificationsGranted: true,
        exactAlarmsGranted: true,
      );
    }

    if (Platform.isAndroid) {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await android?.requestNotificationsPermission();
      await android?.requestExactAlarmsPermission();
      return checkPermissions();
    }

    if (Platform.isMacOS) {
      final macos = _plugin.resolvePlatformSpecificImplementation<
          MacOSFlutterLocalNotificationsPlugin>();
      final granted = await macos?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          ) ??
          true;
      return NotificationPermissionStatus(
        notificationsGranted: granted,
        exactAlarmsGranted: true,
      );
    }

    if (Platform.isIOS) {
      final ios = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      final granted = await ios?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          ) ??
          true;
      return NotificationPermissionStatus(
        notificationsGranted: granted,
        exactAlarmsGranted: true,
      );
    }

    return const NotificationPermissionStatus(
      notificationsGranted: true,
      exactAlarmsGranted: true,
    );
  }

  int _resetNotificationId(String serviceId) =>
      (serviceId.hashCode & 0x3FFFFFFE);

  int _preNotificationId(String serviceId) =>
      (serviceId.hashCode & 0x3FFFFFFE) + 1;

  Future<void> scheduleResetNotifications({
    required ServiceAccount service,
    required DateTime resetAtUtc,
    required bool globalEnabled,
  }) async {
    await cancelForService(service.id);
    if (!globalEnabled) return;
    if (!_initialized) await initialize();

    final nowUtc = DateTime.now().toUtc();
    if (!resetAtUtc.isAfter(nowUtc)) return;

    final payload = jsonEncode({
      'serviceId': service.id,
      'serviceUrl': service.serviceUrl,
    });

    final hasPrompt = service.queuedPrompt.trim().isNotEmpty;
    final bodyText = hasPrompt
        ? 'Your queued prompt is ready to copy.'
        : 'Usage limit has replenished. Ready to resume.';

    final scheduledReset = tz.TZDateTime.from(resetAtUtc.toUtc(), tz.local);

    await _plugin.zonedSchedule(
      id: _resetNotificationId(service.id),
      title: '${service.displayTitle} is back',
      body: bodyText,
      scheduledDate: scheduledReset,
      notificationDetails: _buildDetails(
        includeActions: true,
        hasPrompt: hasPrompt,
        hasUrl: service.serviceUrl.trim().isNotEmpty,
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: payload,
    );

    if (service.preNotify5Min) {
      final preTimeUtc = resetAtUtc.subtract(const Duration(minutes: 5));
      if (preTimeUtc.isAfter(nowUtc.add(const Duration(seconds: 15)))) {
        final scheduledPre = tz.TZDateTime.from(preTimeUtc.toUtc(), tz.local);
        await _plugin.zonedSchedule(
          id: _preNotificationId(service.id),
          title: '${service.displayTitle} back in 5 minutes',
          body: hasPrompt
              ? 'Your next prompt is queued and ready.'
              : 'Prepare your next prompt.',
          scheduledDate: scheduledPre,
          notificationDetails: _buildDetails(
            includeActions: false,
            hasPrompt: false,
            hasUrl: false,
          ),
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          payload: payload,
        );
      }
    }
  }

  Future<void> cancelForService(String serviceId) async {
    if (!_initialized) return;
    await _plugin.cancel(id: _resetNotificationId(serviceId));
    await _plugin.cancel(id: _preNotificationId(serviceId));
  }

  Future<void> showTestNotification() async {
    if (!_initialized) await initialize();
    await _plugin.show(
      id: 999999,
      title: 'BackAt. notifications active',
      body: 'You will be notified at the exact minute your AI service resets.',
      notificationDetails: _buildDetails(
        includeActions: false,
        hasPrompt: false,
        hasUrl: false,
      ),
    );
  }

  NotificationDetails _buildDetails({
    required bool includeActions,
    required bool hasPrompt,
    required bool hasUrl,
  }) {
    final androidActions = <AndroidNotificationAction>[
      if (includeActions && hasPrompt)
        const AndroidNotificationAction(
          actionCopyPrompt,
          'Copy prompt',
          showsUserInterface: true,
        ),
      if (includeActions && hasUrl)
        const AndroidNotificationAction(
          actionOpenService,
          'Open service',
          showsUserInterface: true,
        ),
      if (includeActions) ...[
        const AndroidNotificationAction(
          actionSnooze5,
          'Snooze 5 min',
          showsUserInterface: false,
        ),
        const AndroidNotificationAction(
          actionDismiss,
          'Dismiss',
          cancelNotification: true,
        ),
      ],
    ];

    final androidDetails = AndroidNotificationDetails(
      _androidChannelId,
      _androidChannelName,
      channelDescription: _androidChannelDesc,
      icon: 'ic_notification',
      largeIcon: const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
      color: const Color(0xFF0087A8),
      importance: Importance.max,
      priority: Priority.high,
      actions: androidActions.isEmpty ? null : androidActions,
    );

    const darwinDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      categoryIdentifier: _darwinCategoryId,
    );

    const linuxDetails = LinuxNotificationDetails();

    final windowsDetails = WindowsNotificationDetails(
      actions: includeActions
          ? [
              if (hasPrompt)
                const WindowsAction(
                  content: 'Copy prompt',
                  arguments: actionCopyPrompt,
                ),
              if (hasUrl)
                const WindowsAction(
                  content: 'Open service',
                  arguments: actionOpenService,
                ),
              const WindowsAction(
                content: 'Snooze 5 min',
                arguments: actionSnooze5,
              ),
            ]
          : const [],
    );

    return NotificationDetails(
      android: androidDetails,
      iOS: darwinDetails,
      macOS: darwinDetails,
      linux: linuxDetails,
      windows: windowsDetails,
    );
  }

  void dispose() {
    _actionController.close();
  }
}
