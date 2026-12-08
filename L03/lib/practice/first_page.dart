// ============================================================
// L03 · รอบที่ 1 — หน้าฝึก พิมพ์ตามอาจารย์ (ไม่คิดคะแนน)
// ============================================================
// ไฟล์เดียวตลอดหน้าฝึก: ทำตามสไลด์ทีละขั้น (ขั้น 1–6 หน้า 11–30) โค้ดจะโตขึ้นเรื่อยๆ ในไฟล์นี้
// ทุกครั้งที่แก้: Ctrl + S แล้วพิมพ์ r ใน terminal ที่รันแอป (hot reload)
// ตามไม่ทัน: ก๊อปโค้ดจาก lib/practice/steps/step1.dart … step6.dart มาวางทับไฟล์นี้
import 'package:material_ui/material_ui.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text('2413130028 นายทรงพล อนันต์เนติกุล'),
    );
  }
}
