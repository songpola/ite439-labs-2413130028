// ============================================================
// L03 · main.dart — จุดเริ่มของแอป
// ============================================================
// ไฟล์นี้แก้แค่บรรทัด kScreen บรรทัดเดียว ส่วนอื่นให้มาแล้ว ไม่ต้องแก้
import 'package:material_ui/material_ui.dart';

import 'broken/overflow_demo.dart';
import 'practice/first_page.dart';
import 'screens/login_screen.dart';

// เลือกหน้าที่จะแสดง — เปลี่ยนเลข › Ctrl + S › กด R (ตัวใหญ่) ใน terminal ที่รันแอปอยู่ (hot restart)
//   1 = หน้าฝึก พิมพ์ตามในคาบ (practice/first_page.dart)
//   2 = Lab ข้อ 1–3 หน้า Login (screens/login_screen.dart)
//   3 = Lab ข้อ 4–5 แก้จอล้น (broken/overflow_demo.dart)
const int kScreen = 2;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // ให้หน้าจอกว้างไม่เกินมือถือ แม้เปิดใน Chrome จอใหญ่ (ไม่ต้องแก้)
      builder: (context, child) => ColoredBox(
        color: const Color(0xFFE9EDF3),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: child,
          ),
        ),
      ),
      home: switch (kScreen) {
        2 => const LoginScreen(),
        3 => const OverflowDemo(),
        _ => const FirstPage(),
      },
    );
  }
}
