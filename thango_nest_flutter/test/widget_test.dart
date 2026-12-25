import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:thango_nest/app.dart';
import 'package:thango_nest/core/constants/app_constants.dart';
import 'package:thango_nest/providers/core_providers.dart';

class _FakeConnectionStatusNotifier extends ConnectionStatusNotifier {
  @override
  ConnectionStateInfo build() => const ConnectionStateInfo(
    phase: ConnectionPhase.connected,
    message: 'Connected to Serverpod',
    serverUrl: 'http://localhost:8080/',
    serverReply: 'Hello thango nest',
    latencyMs: 12,
  );

  @override
  Future<void> checkConnection({String probeName = 'thango nest'}) async {}
}

void main() {
  testWidgets('renders thango nest home shell and navigates tabs', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          connectionStatusProvider.overrideWith(
            _FakeConnectionStatusNotifier.new,
          ),
        ],
        child: const ThangoNestApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text(AppConstants.appName), findsWidgets);
    expect(find.text('Create a Room'), findsOneWidget);
    expect(find.text('Join with Code / QR'), findsOneWidget);
    expect(find.text('Connected to Serverpod'), findsOneWidget);

    await tester.tap(find.text('Activities'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Experiences'), findsOneWidget);
    expect(find.text('Pass-the-Spark'), findsOneWidget);
    expect(find.text('CrowdQuest'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Profile & Settings'), findsOneWidget);
  });
}
