import 'package:flutter_test/flutter_test.dart';

import 'package:suitmedia_test/app/app.dart';

void main() {
  testWidgets('renders the first screen form', (WidgetTester tester) async {
    await tester.pumpWidget(const SuitmediaApp());

    expect(find.text('CHECK'), findsOneWidget);
    expect(find.text('NEXT'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Palindrome'), findsOneWidget);
  });
}
