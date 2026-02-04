import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:metafit_app/main.dart'; // Corrected import path

void main() {
  testWidgets('App launches and displays Dashboard', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MetaFitApp()); // Corrected: Use MetaFitApp

    expect(find.text('MetaFit Dashboard'), findsOneWidget);
    expect(find.text('Log Weight'), findsOneWidget);
    expect(find.byIcon(Icons.monitor_weight), findsOneWidget);
  });
}
