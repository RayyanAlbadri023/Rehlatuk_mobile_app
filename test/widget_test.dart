import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gradpp/main.dart';

void main() {
  testWidgets('HomePage has Create Trip Plan button', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // تحقق أن زر "Create Trip Plan" موجود
    expect(find.text('Create Trip Plan'), findsOneWidget);

    // اضغط على الزر
    await tester.tap(find.text('Create Trip Plan'));
    await tester.pumpAndSettle();

    // يمكن التحقق من الانتقال إلى الصفحة التالية
    expect(find.text('Your Selected Places'), findsOneWidget); // إذا انتقلت مباشرة لـ DatePage
  });
}
