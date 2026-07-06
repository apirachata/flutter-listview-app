import 'package:flutter/material.dart';
import '../models/register_data.dart';

// หน้าปลายทาง — รับข้อมูล List<RegisterData> แล้วแสดงผลเป็น ListView
class ResultScreen extends StatefulWidget {
  // 1. สร้างช่องรับชนิด List<RegisterData>
  final List<RegisterData> dataList;

  // 2. มัดรวมเข้า Constructor
  const ResultScreen({super.key, required this.dataList});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // 3. ดึงข้อมูลใน Class ออกมาใช้งานด้วยคำสั่ง widget.dataList...
        title: Text('Registered List (${widget.dataList.length})'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: widget.dataList.isEmpty
          ? const Center(
              child: Text(
                'No data available',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: widget.dataList.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                // ดึง Object ออกมาจาก List ทีละตัว
                final RegisterData data = widget.dataList[index];

                // จัดรูปแบบวันเกิด
                String birthdayText = data.birthday != null
                    ? '${data.birthday!.day}/${data.birthday!.month}/${data.birthday!.year}'
                    : 'N/A';

                return Card(
                  elevation: 1,
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    // รูปโปรไฟล์ — ใส่ไฟล์รูปที่ assets/images/item_profile.png
                    leading: CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.blue,
                      backgroundImage: const AssetImage('assets/images/item_profile.png'),
                      onBackgroundImageError: (e, s) {},
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    // ชื่อ (ตัวหนา)
                    title: Text(
                      data.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // Department + Birthday
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          'Department: ${data.department}',
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          'Birthday: $birthdayText',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                    // ไอคอนเครื่องหมายถูกสีเขียว
                    trailing: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 28,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
