import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:untitled/main.dart';

void main() {
  testWidgets('Settings UI test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Cấu hình game đố vui'), findsOneWidget);
    expect(find.text('Âm thanh'), findsOneWidget);
    expect(find.text('Tự động lưu game'), findsOneWidget);
    expect(find.text('Volume'), findsOneWidget);
  });
}
