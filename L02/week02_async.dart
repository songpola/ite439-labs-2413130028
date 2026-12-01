// ============================================================
// L02 · Lab ส่วนที่ 2 — Future และ async / await (L02/week02_async.dart)
// ชื่อ-สกุล: นายทรงพล อนันต์เนติกุล  รหัสนักศึกษา: 2413130028
// ============================================================
//
// รันใน terminal ของ VS Code (โฟลเดอร์นอกสุดของ repo):
//   PS C:\src\projects\ite439-labs-<รหัส>> dart run L02\week02_async.dart
// เครื่องรันไม่ได้: ทำบน https://dartpad.dev แล้วคัดลอกโค้ดทั้งไฟล์กลับมาวางที่นี่ก่อน commit
// ผ่านแต่ละข้อ commit ทันที เช่น  git commit -m "L02: ทำข้อ 4 เสร็จ"
// ส่วนนี้มี 2 ข้อ ทุกคนต้องทำ
//
// ห้ามแก้ main() · สังเกตลำดับบรรทัดที่ print ออกมาให้ดี — ข้อสอบปลายภาคจะถามเรื่องนี้

void main() async {
  print('--- ข้อ 4 ---');
  print('เริ่มโหลด...');
  final data = await fetchProductNames();
  print(data); // [เมาส์ไร้สาย, แล็ปท็อป, คีย์บอร์ด]  (ขึ้นหลังรอ 2 วินาที)
  print('โหลดเสร็จ');

  print('--- ข้อ 5 ---');
  print(await safeFetch(shouldFail: false)); // โหลดสำเร็จ: 3 รายการ
  print(
    await safeFetch(shouldFail: true),
  ); // โหลดไม่สำเร็จ: Exception: เครือข่ายขัดข้อง
}

// ------------------------------------------------------------
// ข้อ 4 — ฟังก์ชันจำลองการโหลดข้อมูล  (เหมือน fetchNames() ใน practice/02_future.dart)
//
// รอ 2 วินาที แล้วคืนรายชื่อสินค้า 3 ตัว: เมาส์ไร้สาย, แล็ปท็อป, คีย์บอร์ด
//
// ใบ้: บรรทัดรอ 2 วินาทีเขียนว่า  await Future.delayed(const Duration(seconds: 2));
//      หัวฟังก์ชันพิมพ์ไว้ให้แล้ว: คืน Future<List<String>> และมี async
//      ลบบรรทัด return []; ทิ้ง แล้ว return List ของสินค้า 3 ตัวแทน
//
// ติดเกิน 5 นาที: เปิด L02/README.md หัวข้อ 6 ใช้ prompt ข้อ 4 ถาม AI ให้อธิบาย (ห้ามขอโค้ดทั้งข้อ)
// ------------------------------------------------------------
Future<List<String>> fetchProductNames() async {
  await Future.delayed(const Duration(seconds: 2));
  return ['เมาส์ไร้สาย', 'แล็ปท็อป', 'คีย์บอร์ด'];
}

// ------------------------------------------------------------
// ข้อ 5 — จัดการกรณีโหลดไม่สำเร็จด้วย try / catch  (เหมือน safeFetch() ในสไลด์)
//
// ใน try:
//   - ถ้า shouldFail เป็น true ให้ throw Exception('เครือข่ายขัดข้อง')
//   - ถ้าไม่ใช่ ให้เรียก fetchProductNames() จากข้อ 4 (อย่าลืม await)
//     แล้วคืน 'โหลดสำเร็จ: 3 รายการ'  (3 มาจากจำนวนสินค้าที่ได้ ใช้ .length)
// ใน catch (e):
//   - คืน 'โหลดไม่สำเร็จ: $e'
//
// ผลที่ควรได้
//   โหลดสำเร็จ: 3 รายการ
//   โหลดไม่สำเร็จ: Exception: เครือข่ายขัดข้อง
//
// ติดเกิน 5 นาที: เปิด L02/README.md หัวข้อ 6 ใช้ prompt ข้อ 5 ถาม AI ให้อธิบาย (ห้ามขอโค้ดทั้งข้อ)
// ------------------------------------------------------------
Future<String> safeFetch({required bool shouldFail}) async {
  try {
    if (shouldFail) throw Exception('เครือข่ายขัดข้อง');
    final result = await fetchProductNames();
    return 'โหลดสำเร็จ: ${result.length} รายการ';
  } on Exception catch (e) {
    return 'โหลดไม่สำเร็จ: $e';
  }
}
