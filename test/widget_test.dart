import 'package:flutter_test/flutter_test.dart';

import 'package:space_app/main.dart';

void main() {
  testWidgets('screen zero shows the page title and the explore button',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SpaceApp());
    await tester.pump();

    expect(find.text('Explore The Universe'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
  });
}
