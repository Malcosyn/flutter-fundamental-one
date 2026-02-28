import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:resto_app/widget/Loading.dart';

void main() {
  testWidgets('Loading widget menampilkan CircularProgressIndicator', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: Loading()));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
