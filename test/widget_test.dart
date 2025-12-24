import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab10/main.dart';

void main() {
  testWidgets('App builds successfully', (WidgetTester tester) async {
    // Build the app WITHOUT const (fixes red line issue)
    await tester.pumpWidget(MyApp());

    // Basic sanity check: app loads
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
