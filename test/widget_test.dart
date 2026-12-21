import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice/app.dart';

void main() {
  testWidgets('SmartPark application launches', (tester) async {
    await tester.pumpWidget(const SmartParkApp());
    await tester.pump(const Duration(seconds: 3));

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
