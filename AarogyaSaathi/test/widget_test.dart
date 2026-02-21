import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:aarogya_saathi/main.dart';
import 'package:aarogya_saathi/core/providers/health_provider.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => HealthProvider()),
        ],
        child: const AarogyaSaathiApp(),
      ),
    );

    // Verify that the splash/home screen loads and shows the core action.
    expect(find.text('Talk to Doctor Saathi'), findsOneWidget);
    expect(find.byIcon(Icons.mic), findsOneWidget);

    // Verify side features exist.
    expect(find.text('Quick Actions'), findsOneWidget);
  });
}
