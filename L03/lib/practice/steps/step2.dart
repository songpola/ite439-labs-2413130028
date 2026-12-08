// ============================================================
// L03 · โค้ดตอนจบ "ขั้นฝึก 2/6" — ครอบ Center › Column › กล่องสี + SizedBox (สไลด์หน้า 16–17)
// ============================================================
// ไฟล์นี้เป็นตัวอย่างไว้เทียบ/ก๊อป — แอปไม่ได้เรียกใช้ไฟล์นี้ (ไม่ต้อง import)
// ตามไม่ทัน: Ctrl + A › Ctrl + C ในไฟล์นี้ › เปิด lib/practice/first_page.dart
//           › Ctrl + A › Ctrl + V › Ctrl + S › พิมพ์ r ใน terminal ที่รันแอป
// ต่อไป: ขั้นฝึก 3 (หน้า 20) ใส่ child: Text('MR') แล้วลอง padding / margin
import 'package:material_ui/material_ui.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 80, height: 80, color: Colors.teal),
            const SizedBox(height: 16),
            const Text('ชื่อเล่นของคุณ'),
            const Text('ITE-439'),
          ],
        ),
      ),
    );
  }
}
