import 'package:flutter_test/flutter_test.dart';
import 'package:gold_stream/main.dart';

void main() {
  testWidgets('shows GOLD STREAM access screen', (tester) async {
    await tester.pumpWidget(const GoldStreamApp());

    expect(find.text('GOLD STREAM'), findsOneWidget);
    expect(find.text('أدخل رمز الدخول للمتابعة'), findsOneWidget);
    expect(find.text('واجهة تجريبية — سيتم تفعيل التحقق الآمن عند ربط الخادم'),
        findsOneWidget);
  });
}
