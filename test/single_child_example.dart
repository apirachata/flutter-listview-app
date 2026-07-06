import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyLayoutPage(),
    );
  }
}

class MyLayoutPage extends StatelessWidget {
  const MyLayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FF), // สีพื้นหลังอมชมพูอ่อนๆ ตามรูป
      appBar: AppBar(
        title: const Text(
          '3. Row Layout (After: ใช้ Scr...',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        backgroundColor: const Color(0xFF4CAF50), // แถบสีเขียวด้านบน
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20), // เว้นระยะห่างด้านบนเล็กน้อย

          buildColorBox('ก่อน A', const Color.fromARGB(255, 179, 77, 10)),

          buildColorBox('ก่อน B', const Color.fromARGB(255, 253, 253, 253)),

          buildColorBox('ก่อน C', const Color.fromARGB(255, 5, 170, 68)),

          buildColorBox('ก่อน D', const Color.fromARGB(255, 37, 2, 104)),

          buildColorBox('ก่อน E', const Color.fromARGB(255, 241, 4, 83)),
        ],
      ),
    );
  }

  // ฟังก์ชันช่วยสร้างกล่องสี (จะได้ไม่ต้องเขียนซ้ำซ้อน 5 รอบ)
  Widget buildColorBox(String text, Color backgroundColor) {
    return Container(
      width: double.infinity, // ขยายความกว้างให้เต็มหน้าจอซ้าย-ขวา
      height: 65, // ความสูงของแต่ละกล่อง
      color: backgroundColor, // สีพื้นหลังของกล่อง
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black87, // สีข้อความด้านใน
          ),
        ),
      ),
    );
  }
}
