// ============================================================
// L02 · Lab ส่วนที่ 1 — OOP ใน Dart (L02/week02_oop.dart)
// ชื่อ-สกุล: นายทรงพล อนันต์เนติกุล  รหัสนักศึกษา: 2413130028
// ============================================================
//
// รันใน terminal ของ VS Code (โฟลเดอร์นอกสุดของ repo):
//   PS C:\src\projects\ite439-labs-<รหัส>> dart run L02\week02_oop.dart
// เครื่องรันไม่ได้: ทำบน https://dartpad.dev แล้วคัดลอกโค้ดทั้งไฟล์กลับมาวางที่นี่ก่อน commit
// ผ่านแต่ละข้อ commit ทันที เช่น  git commit -m "L02: ทำข้อ 1 เสร็จ"
// ส่วนนี้มี 3 ข้อ ทุกคนต้องทำ · ทำตามลำดับ ข้อ 1 → 2 → 3
//
// ห้ามแก้โค้ดใน main() — อาจารย์ใช้ผลลัพธ์จากตรงนี้ตรวจ
// ทำทีละข้อแล้วรันได้ทุกข้อ: บรรทัดทดสอบของข้อ 2 และข้อ 3 ปิดไว้ด้วย //
//   ทำข้อนั้นเสร็จแล้ว ลากเลือกเฉพาะบรรทัดโค้ดใต้หัว ===== ของข้อนั้น (เริ่มที่ print('--- ข้อ ...') › กด Ctrl + /
//   เครื่องหมาย // หน้าบรรทัดจะหายไป แล้วรัน · เลือกผิดจนขึ้นเส้นแดง กด Ctrl + Z ย้อนกลับ

void main() {
  // ===== ข้อ 1 =====
  print('--- ข้อ 1 ---');
  final mouse = Product(id: 'p1', name: 'เมาส์ไร้สาย', price: 590);
  print(mouse);
  // ควรได้: Product(p1) เมาส์ไร้สาย 590.00 บาท

  // ===== ข้อ 2 — ทำข้อ 2 เสร็จแล้ว เลือก 6 บรรทัดข้างล่าง (print('--- ข้อ 2 ---') ถึง ส่งฟรี) › Ctrl + / =====
  print('--- ข้อ 2 ---');
  final laptop = Product(id: 'p2', name: 'แล็ปท็อป', price: 32900, stock: 3);
  print(laptop.isInStock); // true
  print(mouse.isInStock); // false  (stock ไม่ได้ใส่ ค่าเริ่มต้นคือ 0)
  print(mouse.shippingLabel()); // ค่าส่ง 50 บาท
  print(laptop.shippingLabel()); // ส่งฟรี

  // ===== ข้อ 3 — ทำข้อ 3 เสร็จแล้ว เลือกตั้งแต่ print('--- ข้อ 3 ---') ถึง } (13 บรรทัด) › Ctrl + / =====
  //   ควรได้: true / เมาส์ไร้สาย → ค่าส่ง 50 บาท / แล็ปท็อป → ส่งฟรี /
  //           เรียน Flutter ใน 14 สัปดาห์ → ส่งฟรีทุกกรณี (หนังสือ)
  print('--- ข้อ 3 ---');
  final book = Book(
    id: 'b1',
    name: 'เรียน Flutter ใน 14 สัปดาห์',
    price: 450,
    stock: 10,
    author: 'สมชาย',
  );
  print(book.isInStock); // true  (สืบทอดมาจาก Product)
  final cart = <Product>[mouse, laptop, book];
  for (final item in cart) {
    print('${item.name} → ${item.shippingLabel()}');
  }
}

// ------------------------------------------------------------
// ข้อ 1 — สร้าง class Product  (เหมือนที่พิมพ์ตามใน practice/01_product.dart)
//
// ต้องมี field: id (String), name (String), price (double), stock (int)
// constructor ใช้ named parameter ทั้งหมด
//   - id, name, price เป็น required
//   - stock ไม่ required ค่าเริ่มต้นเป็น 0
// override toString() ให้คืนข้อความรูปแบบนี้
//   Product(p1) เมาส์ไร้สาย 590.00 บาท
//
// ใบ้: ราคาทศนิยม 2 ตำแหน่งใช้ price.toStringAsFixed(2)
//      ใส่ค่าตัวแปรในข้อความด้วย $ แบบที่เรียนไปสัปดาห์ที่แล้ว
//
// ติดเกิน 5 นาที: เปิด L02/README.md หัวข้อ 6 ใช้ prompt ข้อ 1 ถาม AI ให้อธิบาย (ห้ามขอโค้ดทั้งข้อ)
// ------------------------------------------------------------
class Product {
  final String id;
  final String name;
  final double price;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  });

  // ------------------------------------------------------------
  // ข้อ 2 — getter 1 ตัว + method 1 ตัว
  //
  // getter isInStock       คืน true เมื่อ stock มากกว่า 0
  // method shippingLabel() คืนข้อความตามราคา
  //   ราคาตั้งแต่ 1000 ขึ้นไป  → 'ส่งฟรี'
  //   ราคาต่ำกว่า 1000         → 'ค่าส่ง 50 บาท'
  //
  // ใบ้: getter เขียนว่า  bool get isInStock => ...;   (ไม่มีวงเล็บ เรียกใช้ไม่ต้องใส่ ())
  //      method เขียนว่า  String shippingLabel() => ...;   (มีวงเล็บ เรียกใช้ต้องใส่ ())
  //      เงื่อนไขสั้นๆ ใช้  เงื่อนไข ? ค่าถ้าจริง : ค่าถ้าไม่จริง
  //
  // ติดเกิน 5 นาที: เปิด L02/README.md หัวข้อ 6 ใช้ prompt ข้อ 2 ถาม AI ให้อธิบาย (ห้ามขอโค้ดทั้งข้อ)
  // ------------------------------------------------------------
  bool get isInStock => stock > 0;

  String shippingLabel() => price >= 1000 ? 'ส่งฟรี' : 'ค่าส่ง 50 บาท';

  @override
  String toString() {
    return 'Product($id) $name ${price.toStringAsFixed(2)} บาท';
  }
}

// ------------------------------------------------------------
// ข้อ 3 — สืบทอด: class Book extends Product
//
// เพิ่ม field: author (String)
// constructor ต้องส่งค่า id, name, price, stock ต่อให้ Product ด้วย super
// override shippingLabel() ให้คืน 'ส่งฟรีทุกกรณี (หนังสือ)' เสมอ
//
// ใบ้: constructor เขียนแบบนี้
//        Book({required super.id, required super.name, required super.price,
//              super.stock, required this.author});
//      ดูตัวอย่างในสไลด์ "การสืบทอด (extends)" และ practice/01_product.dart
//
// ติดเกิน 5 นาที: เปิด L02/README.md หัวข้อ 6 ใช้ prompt ข้อ 3 ถาม AI ให้อธิบาย (ห้ามขอโค้ดทั้งข้อ)
// ------------------------------------------------------------
class Book extends Product {
  final String author;

  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author,
  });

  @override
  String shippingLabel() {
    return 'ส่งฟรีทุกกรณี (หนังสือ)';
  }
}
