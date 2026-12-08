// ทดสอบว่าแอปเปิดได้ (ไม่ต้องแก้ไฟล์นี้)
import 'package:flutter_test/flutter_test.dart';
import 'package:week03_layout/main.dart';

void main() {
  testWidgets('แอปเปิดได้', (tester) async {
    await tester.pumpWidget(const MyApp());
  });
}
