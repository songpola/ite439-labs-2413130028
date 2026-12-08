// ============================================================
// L03 · โค้ดตอนจบ "ขั้นฝึก 5/6" — Row ชื่อห้องยาว + Expanded + ellipsis (สไลด์หน้า 29) = ท่าเดียวกับ Lab ข้อ 4
// ============================================================
// ไฟล์นี้เป็นตัวอย่างไว้เทียบ/ก๊อป — แอปไม่ได้เรียกใช้ไฟล์นี้ (ไม่ต้อง import)
// ตามไม่ทัน: Ctrl + A › Ctrl + C ในไฟล์นี้ › เปิด lib/practice/first_page.dart
//           › Ctrl + A › Ctrl + V › Ctrl + S › พิมพ์ r ใน terminal ที่รันแอป
// ต่อไป: ขั้นฝึก 6 (หน้า 30) ใส่ stretch แล้วครอบ Center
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
            const SizedBox(height: 16),
            // แถบเทากว้าง 300 ไว้ดูขอบเขตของ Row · ลองสลับ start / center / spaceAround / spaceEvenly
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
