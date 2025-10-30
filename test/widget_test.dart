import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pilas_app/main.dart';

void main() {
  testWidgets('PilasApp renders MenuScreen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(PilasApp());

    // Verify that MenuScreen is displayed.
    expect(find.text('Menú de Ejercicios con Pilas'), findsOneWidget);
  });
}