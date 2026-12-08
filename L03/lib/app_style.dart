// ============================================================
// L03 · app_style.dart — สี ตัวอักษร และปุ่ม ที่ใช้ในหน้า Login
// ============================================================
// ไฟล์นี้ให้มาแล้ว ไม่ต้องแก้ · เรียกใช้ เช่น  Text('MeetRoom', style: AppText.title)
// สัปดาห์หน้าจะย้ายค่าพวกนี้ไปไว้ใน Theme
import 'package:material_ui/material_ui.dart';

class AppColors {
  static const primary = Color(0xFF1C7293); // สีหลัก (โลโก้ ปุ่ม ลิงก์)
  static const navy = Color(0xFF21295C); // สีหัวข้อ
  static const muted = Color(0xFF8A94A6); // สีข้อความรอง
  static const border = Color(0xFFC9D3E6); // สีเส้นขอบช่องกรอก
}

class AppText {
  static const logo = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  static const title = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.navy,
  );
  static const subtitle = TextStyle(fontSize: 14, color: AppColors.muted);
  static const label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.bold,
    color: AppColors.navy,
  );
  static const hint = TextStyle(fontSize: 15, color: AppColors.muted);
  static const link = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );
  static const small = TextStyle(fontSize: 13, color: AppColors.muted);
}

class AppButtons {
  // ปุ่มทึบ: พื้นสีหลัก ตัวอักษรขาว สูง 52 เต็มความกว้าง มุมโค้ง 10
  static final primary = ElevatedButton.styleFrom(
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    minimumSize: const Size.fromHeight(52),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  );

  // ปุ่มเส้นขอบ: ขอบสีหลัก สูง 52 เต็มความกว้าง มุมโค้ง 10
  static final outline = OutlinedButton.styleFrom(
    foregroundColor: AppColors.primary,
    minimumSize: const Size.fromHeight(52),
    side: const BorderSide(color: AppColors.primary, width: 1.5),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  );
}
