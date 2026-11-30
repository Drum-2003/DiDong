import 'package:flutter_test/flutter_test.dart';
import 'package:shop_easy/main.dart';

void main() {
  testWidgets('ShopEasy app launches and displays login screen smoke test',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('SHOP EASY'), findsOneWidget);
    expect(find.text('Đăng nhập'), findsWidgets);
  });
}
