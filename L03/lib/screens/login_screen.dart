// ============================================================
// L03 · Lab ส่วนที่ 1 — ประกอบหน้า Login (ข้อ 1–3)
// ชื่อ-สกุล: นายทรงพล อนันต์เนติกุล  รหัสนักศึกษา: 2413130028
// ============================================================
//
// ก่อนเริ่ม: เปิด lib/main.dart แก้เป็น  const int kScreen = 2;  › Ctrl + S › กด R ใน terminal
// ดูแบบที่ต้องทำตาม: เปิดไฟล์ design/login_design.png ค้างไว้คู่กับ VS Code
//
// วิธีทำ: เขียนแทนบรรทัด // TODO ทีละข้อ ตามลำดับ 1 → 2 → 3
//         ทุกครั้งที่แก้ › Ctrl + S › พิมพ์ r ใน terminal ที่รันแอป (hot reload) ดูผลทีละนิดได้เลย
//         ผ่านแต่ละข้อ commit ทันที เช่น  git commit -m "L03: ทำข้อ 1 เสร็จ"
// สี ตัวอักษร และหน้าตาปุ่ม มีให้แล้วใน lib/app_style.dart (AppColors · AppText · AppButtons)
// ห้ามใช้ Positioned หรือ SizedBox ค่าใหญ่ๆ ดันของให้เข้าที่
// คำว่า const ไม่ใส่ก็ได้ · ถ้าใส่แล้วขึ้นเส้นแดง Invalid constant value ให้ลบ const ตัวนั้นออก
// ติดเกิน 5 นาที: เปิด L03/README.md หัวข้อ 6 ใช้ prompt ของข้อนั้นถาม AI ให้อธิบาย (ห้ามขอโค้ดทั้งข้อ)

import 'package:material_ui/material_ui.dart';

// เส้นเหลืองใต้บรรทัดนี้ (Unused import) หายเองเมื่อเริ่มใช้ AppColors / AppText ในข้อ 1
import '../app_style.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          // TODO 1.1  เว้นขอบซ้าย-ขวาทั้งหน้า 24
          //   เปลี่ยน EdgeInsets.zero เป็น  const EdgeInsets.symmetric(horizontal: 24)
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            // ลูกทุกตัวใน Column นี้จะกว้างเต็มความกว้าง (stretch)
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ===== ข้อ 1 — ส่วนหัว ==================================
              // ท่าที่ใช้ซ้ำจากหน้าฝึก: SizedBox (ขั้น 2) · padding (ขั้น 3) · Center ครอบกล่องใน Column ที่ stretch (ขั้น 6)

              // TODO 1.2  เว้นจากขอบบนลงมา 72  →  const SizedBox(height: 72),
              const SizedBox(height: 72),

              // TODO 1.3  โลโก้สี่เหลี่ยม 72 × 72 มุมโค้ง 20 พื้นสี AppColors.primary
              //   ข้างในเป็นตัวอักษร 'MR' (style: AppText.logo) อยู่กลางกล่อง
              //   ระวัง: Column นี้ stretch อยู่ ถ้าใส่ Container เฉยๆ จะกว้างเต็มจอ
              //          ต้องครอบด้วย Center( child: Container(...) ) ก่อน
              //   ใบ้: Container( width: ..., height: ..., alignment: Alignment.center,
              //          decoration: BoxDecoration( color: ..., borderRadius: BorderRadius.circular(20) ),
              //          child: ... )
              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('MR', style: AppText.logo),
                ),
              ),

              // TODO 1.4  ชื่อแอปและข้อความใต้ชื่อ (subtitle) อยู่กึ่งกลาง
              //   เว้น 20 → 'MeetRoom' (style: AppText.title)
              //   เว้น 8  → 'จองห้องประชุมของคณะ' (style: AppText.subtitle)
              //   ใบ้: ข้อความกึ่งกลางใช้  textAlign: TextAlign.center
              const SizedBox(height: 20),
              const Text(
                'MeetRoom',
                style: AppText.title,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'จองห้องประชุมของคณะ',
                style: AppText.subtitle,
                textAlign: TextAlign.center,
              ),

              // ===== ข้อ 2 — ช่องกรอก 2 ช่อง ==========================
              // ท่าที่ใช้ซ้ำจากหน้าฝึก: Container + padding (ขั้น 3) · Row (ขั้น 4) · Align แก้ปัญหา stretch (ขั้น 6)

              // TODO 2.1  ช่องอีเมล (วันนี้ยังพิมพ์ไม่ได้ แค่ประกอบหน้าตา)
              //   เว้น 40 → ป้าย 'อีเมล' (style: AppText.label) → เว้น 8
              //   → กล่องสูง 52 เว้นขอบใน ซ้าย-ขวา 14
              //     เส้นขอบ AppColors.border หนา 1.5 มุมโค้ง 10
              //     ข้างในเป็น Row: ไอคอน Icons.mail_outline ขนาด 18 สี AppColors.muted
              //                     → เว้น 10 → 'you@tni.ac.th' (style: AppText.hint)
              //   ใบ้: เส้นขอบเขียนว่า  border: Border.all(color: AppColors.border, width: 1.5)
              const SizedBox(height: 40),
              const Text('อีเมล', style: AppText.label),
              const SizedBox(height: 8),
              Container(
                height: 52,
                padding: EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border, width: 1.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.mail_outline,
                      size: 18,
                      color: AppColors.muted,
                    ),
                    const SizedBox(width: 10),
                    const Text('you@tni.ac.th', style: AppText.hint),
                  ],
                ),
              ),

              // TODO 2.2  ช่องรหัสผ่าน หน้าตาเหมือนช่องอีเมล (ก๊อปจาก 2.1 มาแก้ได้)
              //   เว้น 16 → ป้าย 'รหัสผ่าน' → ไอคอน Icons.lock_outline → ข้อความ '••••••••'
              const SizedBox(height: 16),
              const Text('รหัสผ่าน', style: AppText.label),
              const SizedBox(height: 8),
              Container(
                height: 52,
                padding: EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border, width: 1.5),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      size: 18,
                      color: AppColors.muted,
                    ),
                    const SizedBox(width: 10),
                    const Text('••••••••', style: AppText.hint),
                  ],
                ),
              ),

              // TODO 2.3  'ลืมรหัสผ่าน?' ชิดขวา (style: AppText.link) เว้นจากช่องบน 12
              //   ระวัง: Column stretch อยู่ จัดชิดขวาต้องครอบ  Align(alignment: Alignment.centerRight, child: ...)
              const SizedBox(height: 12),
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'ลืมรหัสผ่าน?',
                  style: AppText.link,
                  textAlign: TextAlign.right,
                ),
              ),

              // ===== ข้อ 3 — ปุ่มและบรรทัดล่างสุด ======================
              // ท่าที่ใช้ซ้ำจากหน้าฝึก: Expanded (ขั้น 5) · Row จัดกลาง (ขั้น 4) · Spacer (สไลด์หน้า 27)

              // TODO 3.1  เว้น 24 → ปุ่ม 'เข้าสู่ระบบ'
              //   ElevatedButton( style: AppButtons.primary, onPressed: () {}, child: const Text('เข้าสู่ระบบ') )
              const SizedBox(height: 24),
              ElevatedButton(
                style: AppButtons.primary,
                onPressed: () {},
                child: const Text('เข้าสู่ระบบ'),
              ),

              // TODO 3.2  เว้น 16 → แถบ  ——— หรือ ———
              //   Row ที่มี 3 ลูก:  Expanded(child: Divider())
              //                    → Padding เว้นซ้าย-ขวา 12 ครอบ Text('หรือ', style: AppText.small)
              //                    → Expanded(child: Divider())
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
                    child: Text('หรือ', style: AppText.small),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              // TODO 3.3  เว้น 16 → ปุ่ม 'เข้าสู่ระบบด้วยบัญชีคณะ'
              //   OutlinedButton( style: AppButtons.outline, onPressed: () {}, child: ... )
              const SizedBox(height: 16),
              OutlinedButton(
                style: AppButtons.outline,
                onPressed: () {},
                child: const Text('เข้าสู่ระบบด้วยบัญชีคณะ'),
              ),

              // TODO 3.4  บรรทัดล่างสุดติดขอบล่าง เว้นจากขอบล่าง 28
              //   const Spacer()  ดันของข้างล่างลงไปติดขอบล่าง
              //   → Row จัดกึ่งกลาง (mainAxisAlignment: MainAxisAlignment.center) มี 2 ข้อความ:
              //       'ยังไม่มีบัญชี? ' (style: AppText.subtitle)  และ  'สมัครสมาชิก' (style: AppText.link)
              //   → const SizedBox(height: 28)
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('ยังไม่มีบัญชี? ', style: AppText.subtitle),
                  Text('สมัครสมาชิก', style: AppText.link),
                ],
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}
