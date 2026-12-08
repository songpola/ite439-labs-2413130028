// ============================================================
// L03 · Lab ส่วนที่ 2 — แก้หน้าจอที่ล้น (ข้อ 4–5)
// ชื่อ-สกุล: นายทรงพล อนันต์เนติกุล  รหัสนักศึกษา: 2413130028
// ============================================================
//
// ก่อนเริ่ม: เปิด lib/main.dart แก้เป็น  const int kScreen = 3;  › Ctrl + S › กด R ใน terminal
// หน้านี้มีบั๊กหน้าจอล้น 2 จุด รันแล้วจะเห็นแถบลายเหลือง-ดำ และ error ใน Debug Console
//
// กติกา: แก้ที่โครง layout เท่านั้น
//   ห้ามลบข้อความให้สั้นลง · ห้ามลดขนาดตัวอักษร · ห้ามใส่ width ตายตัวให้พอดีจอตัวเอง
// ผ่านแต่ละข้อ commit ทันที เช่น  git commit -m "L03: ทำข้อ 4 เสร็จ"
// ข้อ 4 ใช้ท่าเดียวกับขั้นฝึก 5 (สไลด์หน้า 29): Expanded + maxLines + ellipsis
// ติดเกิน 5 นาที: เปิด L03/README.md หัวข้อ 6 ใช้ prompt ของข้อนั้นถาม AI ให้อธิบาย (ห้ามขอโค้ดทั้งข้อ)

import 'package:material_ui/material_ui.dart';

import '../app_style.dart';

// ข้อมูลห้อง 1 ห้อง (ให้มาแล้ว ไม่ต้องแก้)
class RoomInfo {
  const RoomInfo(this.name, this.detail, this.isFree);
  final String name;
  final String detail;
  final bool isFree;
}

const rooms = [
  RoomInfo(
    'ห้องประชุมใหญ่ชั้น 3 อาคารเรียนรวม ฝั่งทิศตะวันออก',
    'ชั้น 3 · 30 ที่นั่ง',
    true,
  ),
  RoomInfo('ห้อง B404', 'ชั้น 4 · 40 ที่นั่ง', false),
  RoomInfo('ห้องประชุมเล็ก', 'ชั้น 2 · 8 ที่นั่ง', true),
  RoomInfo(
    'ห้องสัมมนาคณะเทคโนโลยีสารสนเทศ (ห้องใหม่)',
    'ชั้น 5 · 60 ที่นั่ง',
    true,
  ),
  RoomInfo('ห้อง Co-working', 'ชั้น 1 · 20 ที่นั่ง', false),
  RoomInfo('ห้องประชุม A', 'ชั้น 6 · 12 ที่นั่ง', true),
  RoomInfo('ห้องประชุม B', 'ชั้น 6 · 12 ที่นั่ง', false),
  RoomInfo('ห้องประชุม C', 'ชั้น 6 · 10 ที่นั่ง', true),
  RoomInfo('ห้องประชุม D', 'ชั้น 7 · 10 ที่นั่ง', false),
  RoomInfo('ห้องประชุม E', 'ชั้น 7 · 16 ที่นั่ง', true),
  RoomInfo('ห้องอบรมคอมพิวเตอร์', 'ชั้น 4 · 45 ที่นั่ง', true),
  RoomInfo('ห้องประชุมผู้บริหาร', 'ชั้น 8 · 14 ที่นั่ง', false),
];

class OverflowDemo extends StatelessWidget {
  const OverflowDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          // ข้อ 5 — บั๊กอยู่ตรงนี้: ห้องมี 12 ห้อง สูงรวมเกินความสูงจอ
          //         ผลที่ต้องได้: เลื่อนขึ้น-ลงดูได้ครบทุกห้อง ไม่มีแถบเหลือง-ดำด้านล่าง
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('ห้องประชุมวันนี้', style: AppText.title),
              const SizedBox(height: 16),
              for (final room in rooms) RoomCard(room: room),
            ],
          ),
        ),
      ),
    );
  }
}

class RoomCard extends StatelessWidget {
  const RoomCard({super.key, required this.room});
  final RoomInfo room;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      // ข้อ 4 — บั๊กอยู่ใน Row นี้: ชื่อห้องที่ยาวดันจนล้นทางขวา
      //         ผลที่ต้องได้: ชื่อยาวถูกตัดท้ายด้วย ... อยู่ในบรรทัดเดียว และคำว่า ว่าง / เต็ม ยังอยู่ชิดขวา
      child: Row(
        children: [
          const Icon(
            Icons.meeting_room_outlined,
            size: 32,
            color: AppColors.primary,
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(room.name, style: AppText.label),
              const SizedBox(height: 4),
              Text(room.detail, style: AppText.small),
            ],
          ),
          const SizedBox(width: 12),
          Text(
            room.isFree ? 'ว่าง' : 'เต็ม',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: room.isFree ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
