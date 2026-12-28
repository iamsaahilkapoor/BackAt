import 'package:backat/data/database.dart';
import 'package:backat/data/repositories/cooldown_repository.dart';
import 'package:backat/data/repositories/service_repository.dart';
import 'package:backat/models/cooldown_session.dart';
import 'package:backat/models/service_account.dart';
import 'package:backat/models/window_type.dart';
import 'package:backat/providers/app_providers.dart';
import 'package:backat/ui/screens/home_screen.dart';
import 'package:backat/ui/theme/app_theme.dart';
import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Widget buildTestApp() {
    return ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        nowUtcProvider.overrideWith(
          (ref) => Stream.value(DateTime.utc(2026, 5, 10, 12, 0)),
        ),
      ],
      child: MaterialApp(
        theme: AppTheme.light(),
        home: const HomeScreen(),
      ),
    );
  }

  testWidgets('HomeScreen shows empty state when no services exist',
      (tester) async {
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    expect(find.text('Know the exact minute your AI resets'), findsOneWidget);
    expect(find.text('Add your first service'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  });

  testWidgets('HomeScreen renders service cards, countdown, and search filter',
      (tester) async {
    final svcRepo = ServiceRepository(db);
    final cdRepo = CooldownRepository(db);
    final nowUtc = DateTime.utc(2026, 5, 10, 12, 0);

    await svcRepo.upsert(
      ServiceAccount(
        id: 'svc-1',
        serviceName: 'Claude',
        planName: 'Pro',
        accountLabel: 'Work',
        windowType: WindowType.fromFirstMessage,
        windowDurationMinutes: 300,
        resetNotes: '',
        serviceUrl: 'https://claude.ai',
        colorHex: '#D97757',
        iconKey: 'sparkles',
        preNotify5Min: true,
        queuedPrompt: 'Continue refactoring the parser',
        sortOrder: 0,
        createdAtUtc: nowUtc,
      ),
    );

    await svcRepo.upsert(
      ServiceAccount(
        id: 'svc-2',
        serviceName: 'ChatGPT',
        planName: 'Plus',
        accountLabel: '',
        windowType: WindowType.fromFirstMessage,
        windowDurationMinutes: 180,
        resetNotes: '',
        serviceUrl: 'https://chatgpt.com',
        colorHex: '#10A37F',
        iconKey: 'message_square',
        preNotify5Min: true,
        queuedPrompt: '',
        sortOrder: 1,
        createdAtUtc: nowUtc,
      ),
    );

    await cdRepo.upsert(
      CooldownSession(
        id: 'cd-1',
        serviceAccountId: 'svc-1',
        exhaustedAtUtc: nowUtc,
        predictedResetAtUtc: nowUtc.add(const Duration(hours: 2)),
        confirmedResetAtUtc: nowUtc.add(const Duration(hours: 2)),
        status: CooldownStatus.active,
      ),
    );

    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    expect(find.text('Claude Pro · Work'), findsOneWidget);
    expect(find.text('ChatGPT Plus'), findsOneWidget);
    expect(find.text('02:00:00'), findsOneWidget);
    expect(find.text('Continue refactoring the parser'), findsOneWidget);

    // Filter via search box
    await tester.enterText(find.byType(TextField).first, 'ChatGPT');
    await tester.pumpAndSettle();

    expect(find.text('ChatGPT Plus'), findsOneWidget);
    expect(find.text('Claude Pro · Work'), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  });
}
