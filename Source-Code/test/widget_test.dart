import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('FireWise welcome screen renders', (tester) async {
    await tester.pumpWidget(const FireWiseApp());
    expect(find.text('FireWise'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
