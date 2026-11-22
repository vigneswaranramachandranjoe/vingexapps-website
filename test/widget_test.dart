import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vignexappsite/app/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Set desktop window size
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;

    // Build our app and trigger a frame.
    await tester.pumpWidget(const VingnxApp());

    // Verify that the app brand is present (header brand).
    expect(find.text('VingnxApps'), findsAtLeastNWidgets(1));

    // Reset view size
    addTearDown(tester.view.resetPhysicalSize);
  });
}
