import 'package:flutter_test/flutter_test.dart';

// Import sesuai nama package di pubspec.yaml
import 'package:myshop_project/main.dart';

void main() {
  testWidgets('Smoke test MyShopMiniApp loads', (WidgetTester tester) async {
    // Build app dan trigger frame
    await tester.pumpWidget(const MyShopMiniApp());

    // Cek ada teks 'MyShop Mini' di AppBar
    expect(find.text('MyShop Mini'), findsOneWidget);

    // Cek kategori muncul
    expect(find.text('Makanan'), findsOneWidget);
    expect(find.text('Minuman'), findsOneWidget);
    expect(find.text('Elektronik'), findsOneWidget);
  });
}
