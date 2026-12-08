// ============================================================
// L03 · โค้ดตอนจบ "ขั้นฝึก 1/6" — แก้ข้อความใน Text( ) เป็นชื่อเรา (สไลด์หน้า 11)
// ============================================================
// ไฟล์นี้เป็นตัวอย่างไว้เทียบ/ก๊อป — แอปไม่ได้เรียกใช้ไฟล์นี้ (ไม่ต้อง import)
// ตามไม่ทัน: Ctrl + A › Ctrl + C ในไฟล์นี้ › เปิด lib/practice/first_page.dart
//           › Ctrl + A › Ctrl + V › Ctrl + S › พิมพ์ r ใน terminal ที่รันแอป
// ต่อไป: ขั้นฝึก 2 (หน้า 16) ครอบ Center › Column
import 'package:material_ui/material_ui.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text('ชื่อเล่นของคุณ'),
    );
  }
}
