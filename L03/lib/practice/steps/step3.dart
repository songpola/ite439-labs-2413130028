// ============================================================
// L03 · โค้ดตอนจบ "ขั้นฝึก 3/6" — padding / margin ของกล่องสี (สไลด์หน้า 20)
// ============================================================
// ไฟล์นี้เป็นตัวอย่างไว้เทียบ/ก๊อป — แอปไม่ได้เรียกใช้ไฟล์นี้ (ไม่ต้อง import)
// ตามไม่ทัน: Ctrl + A › Ctrl + C ในไฟล์นี้ › เปิด lib/practice/first_page.dart
//           › Ctrl + A › Ctrl + V › Ctrl + S › พิมพ์ r ใน terminal ที่รันแอป
// ต่อไป: ขั้นฝึก 4 (หน้า 25) เพิ่ม Row 3 กล่อง แล้วเปลี่ยน mainAxisAlignment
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
            Container(
              width: 80,
              height: 80,
              color: Colors.teal,
              // ลองสลับ: ลบ padding แล้วใช้ margin: const EdgeInsets.all(24), แทน
              padding: const EdgeInsets.all(16),
              child: const Text('MR'),
            ),
            const SizedBox(height: 16),
            const Text('ชื่อเล่นของคุณ'),
            const Text('ITE-439'),
          ],
        ),
      ),
    );
  }
}
