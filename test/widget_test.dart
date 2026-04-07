import 'package:flutter_test/flutter_test.dart';

import 'package:postory_flutter/src/postory_app.dart';

void main() {
  testWidgets('renders Postory splash content', (WidgetTester tester) async {
    await tester.pumpWidget(const PostoryApp());
    await tester.pumpAndSettle();

    expect(find.text('Postory'), findsWidgets);
    expect(find.text('Bắt đầu hành trình ✨'), findsOneWidget);
  });
}
