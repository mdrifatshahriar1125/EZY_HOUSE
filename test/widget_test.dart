import 'package:flutter_test/flutter_test.dart';
import 'package:ezy_house/app.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const EzyHouseApp());
    expect(find.text('EZYHOUSE'), findsOneWidget);
  });
}
