// ============================================================
// L03 · โค้ดตอนจบ "ขั้นฝึก 6/6" — stretch + Center (สไลด์หน้า 30–31) = ท่าเดียวกับ Lab ข้อ 1.3 และ 2.3
// ============================================================
// ไฟล์นี้เป็นตัวอย่างไว้เทียบ/ก๊อป — แอปไม่ได้เรียกใช้ไฟล์นี้ (ไม่ต้อง import)
// ตามไม่ทัน: Ctrl + A › Ctrl + C ในไฟล์นี้ › เปิด lib/practice/first_page.dart
//           › Ctrl + A › Ctrl + V › Ctrl + S › พิมพ์ r ใน terminal ที่รันแอป
// จบหน้าฝึก — ไปทำ Lab: kScreen = 2 › lib/screens/login_screen.dart
import 'package:material_ui/material_ui.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // ลองลบบรรทัดล่างนี้ออก (หรือลบ Center ที่ครอบกล่องสี) ให้เห็นว่ากล่องกว้างเต็มจอ
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ครอบ Center → กล่องสีเลือกขนาด 80 × 80 เองได้ (ไม่ถูก stretch ยืด)
            Center(
              child: Container(
                width: 80,
                height: 80,
                color: Colors.teal,
                padding: const EdgeInsets.all(16),
                child: const Text('MR'),
              ),
            ),
            const SizedBox(height: 16),
            const Text('ชื่อเล่นของคุณ', textAlign: TextAlign.center),
            const Text('ITE-439', textAlign: TextAlign.center),
            const SizedBox(height: 16),
            // แถบเทานี้ถูก stretch ยืดเต็มจอด้วย (ครอบ Center ก็กลับเป็น 300 ได้เหมือนกัน)
            Container(
              width: 300,
              color: Colors.black12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(width: 60, height: 60, color: Colors.teal),
                  Container(width: 60, height: 60, color: Colors.orange),
                  Container(width: 60, height: 60, color: Colors.green),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // ชื่อห้องยาว ๆ — ลองลบ Expanded ออกให้เห็นแถบเหลือง-ดำ แล้วใส่กลับ
            Row(
              children: [
                const Icon(Icons.meeting_room, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'ชื่อห้องที่ยาวมากๆ ' * 4, // * 4 = ซ้ำ 4 รอบ ให้ยาวจนล้น
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Text('ว่าง'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
