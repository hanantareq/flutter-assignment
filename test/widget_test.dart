import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:three_pages_app/main.dart';

Future<void> tapButton(WidgetTester tester, String label) async {
  await tester.ensureVisible(find.text(label));
  await tester.pumpAndSettle();
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Home page shows its name, an image and an icon', (tester) async {
    await tester.pumpWidget(const ThreePagesApp());

    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.byType(AppBar), findsOneWidget);
    expect(find.text('Home Page'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.byIcon(Icons.home_rounded), findsOneWidget);
  });

  testWidgets('navigates Home, About, Contact and back to Home', (
    tester,
  ) async {
    await tester.pumpWidget(const ThreePagesApp());

    await tapButton(tester, 'Go to About');
    expect(find.text('About Page'), findsOneWidget);

    await tapButton(tester, 'Go to Contact');
    expect(find.text('Contact Page'), findsOneWidget);

    await tapButton(tester, 'Back to Home');
    expect(find.text('Home Page'), findsOneWidget);
    expect(find.text('Contact Page'), findsNothing);
  });

  testWidgets('AppBar back button returns to the previous page', (tester) async {
    await tester.pumpWidget(const ThreePagesApp());

    await tapButton(tester, 'Go to About');
    await tapButton(tester, 'Go to Contact');

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('About Page'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Home Page'), findsOneWidget);
  });

  const phoneSizes = {
    'portrait': Size(360, 640),
    'landscape': Size(640, 360),
  };

  for (final entry in phoneSizes.entries) {
    testWidgets('all pages fit a small phone in ${entry.key}', (tester) async {
      tester.view.physicalSize = entry.value;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const ThreePagesApp());
      expect(tester.takeException(), isNull);

      await tapButton(tester, 'Go to About');
      expect(tester.takeException(), isNull);

      await tapButton(tester, 'Go to Contact');
      expect(tester.takeException(), isNull);
    });
  }
}
