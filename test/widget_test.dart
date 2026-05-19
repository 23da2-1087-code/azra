import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Fashion Store app loads the splash screen', (tester) async {
    await tester.pumpWidget(const FashionStoreApp());

    expect(find.text('Fashion Store'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
  });
}
