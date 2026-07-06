import 'package:flutter/material.dart';
import '../models/register_data.dart';
import 'result_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Controller สำหรับรับค่าชื่อจาก TextField
  final TextEditingController _nameController = TextEditingController();

  // ตัวแปรเก็บสถานะของฟอร์ม
  String _result = '';
  String _selectedDepartment = 'IT'; // ค่า default dropdown
  String _gender = 'Male';
  bool _acceptTerm = false;
  DateTime? _selectedDate;

  // รายการตัวเลือก Department
  final List<String> _departments = ['IT', 'Digital', 'Network'];

  // List สำหรับเก็บข้อมูลที่ลงทะเบียนแล้ว (เก็บเป็น List of RegisterData)
  static final List<RegisterData> _dataList = [];

  // ฟังก์ชันเลือกวันเกิด
  void _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // ปุ่ม Cancel: clear ค่าข้อมูลทั้งหมด
  void _cancel() {
    setState(() {
      _nameController.clear();
      _selectedDepartment = _departments[0];
      _gender = 'Male';
      _acceptTerm = false;
      _selectedDate = null;
      _result = '';
    });
  }

  // ปุ่ม Add: เพิ่มข้อมูลลงใน List of RegisterData
  void _addData() {
    // ตรวจสอบว่ากรอกชื่อหรือยัง
    if (_nameController.text.isEmpty) {
      setState(() {
        _result = 'Please enter your name';
      });
      return;
    }
    // ตรวจสอบว่ายอมรับเงื่อนไขหรือยัง
    if (!_acceptTerm) {
      setState(() {
        _result = 'Please accept the terms and conditions';
      });
      return;
    }

    // 1. สร้างก้อนข้อมูล (Object) จาก Class RegisterData
    final RegisterData userData = RegisterData(
      name: _nameController.text,
      department: _selectedDepartment,
      gender: _gender,
      birthday: _selectedDate,
      acceptTerm: _acceptTerm,
    );

    // เพิ่มลงใน List
    setState(() {
      _dataList.add(userData);
      _result =
          'Added: ${userData.name} to temporary list (Total: ${_dataList.length} items)';
    });
  }

  // ปุ่ม View All: ส่งข้อมูล List ทั้งหมดไปแสดงผลหน้า ResultScreen
  void _viewAll() {
    if (_dataList.isEmpty) {
      setState(() {
        _result = 'No data available. Please add data first.';
      });
      return;
    }

    // 2. ส่งออกเดินทาง — ใช้ Navigator.push + MaterialPageRoute
    //    โยน List<RegisterData> ไปทั้งก้อน ผ่าน Parameter
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(dataList: _dataList),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      // ============ Drawer เมนูนำทาง ============
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // ส่วนหัวของ Drawer
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 35, color: Colors.blue),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Flutter Lab App',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Navigation Menu',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            // เมนู: หน้าลงทะเบียน
            ListTile(
              leading: const Icon(Icons.app_registration, color: Colors.blue),
              title: const Text('Register'),
              onTap: () {
                Navigator.pop(context); // ปิด Drawer
              },
            ),
            // เมนู: ดูข้อมูลทั้งหมด
            ListTile(
              leading: const Icon(Icons.list_alt, color: Colors.blue),
              title: const Text('View All Data'),
              onTap: () {
                Navigator.pop(context); // ปิด Drawer
                _viewAll();
              },
            ),
            const Divider(),
            // เมนู: เกี่ยวกับ
            ListTile(
              leading: const Icon(Icons.info_outline, color: Colors.grey),
              title: const Text('About'),
              onTap: () {
                Navigator.pop(context);
                showAboutDialog(
                  context: context,
                  applicationName: 'Flutter Lab App',
                  applicationVersion: '1.0.0',
                  children: [
                    const Text('Lab: Register Form with Class/Object'),
                  ],
                );
              },
            ),
          ],
        ),
      ),
      // ============ Body ฟอร์มลงทะเบียน (มีรูปพื้นหลัง) ============
      body: Stack(
        children: [
          // รูปพื้นหลัง — ใส่ไฟล์รูปที่ assets/images/bg_register.png
          Positioned.fill(
            child: Opacity(
              opacity: 0.15, // ปรับความจางของรูปพื้นหลัง (0.0 - 1.0)
              child: Image.asset(
                'assets/images/bg_register.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  // ถ้ายังไม่มีไฟล์รูป จะแสดงพื้นหลังเปล่า
                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
          // ฟอร์มลงทะเบียน
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            // ---- Name ----
            const Text("Name:", style: TextStyle(fontSize: 16)),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(hintText: 'Enter your name'),
            ),
            const SizedBox(height: 16),

            // ---- Department (Dropdown) ----
            const Text("Department:", style: TextStyle(fontSize: 16)),
            DropdownButton<String>(
              value: _selectedDepartment,
              isExpanded: true,
              items: _departments.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedDepartment = newValue!;
                });
              },
            ),
            const SizedBox(height: 16),

            // ---- Gender (Radio) ----
            const Text("Gender:", style: TextStyle(fontSize: 16)),
            RadioGroup<String>(
              groupValue: _gender,
              onChanged: (String? value) {
                setState(() {
                  _gender = value ?? _gender;
                });
              },
              child: Row(
                children: [
                  Radio<String>(value: 'Male'),
                  const Text('Male'),
                  const SizedBox(width: 16),
                  Radio<String>(value: 'Female'),
                  const Text('Female'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ---- Birthday (DatePicker) ----
            const Text("Birthday:", style: TextStyle(fontSize: 16)),
            Row(
              children: [
                Text(
                  _selectedDate == null
                      ? 'No date selected'
                      : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(width: 16),
                TextButton(
                  onPressed: _pickDate,
                  child: const Text(
                    'Select Date',
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ---- Checkbox ยอมรับเงื่อนไข ----
            CheckboxListTile(
              title: const Text("I accept the terms and conditions"),
              value: _acceptTerm,
              onChanged: (value) {
                setState(() {
                  _acceptTerm = value!;
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 16),

            // ---- ปุ่ม Cancel / Add / View All ----
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ปุ่ม Cancel
                ElevatedButton(
                  onPressed: _cancel,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 12),
                // ปุ่ม Add
                ElevatedButton.icon(
                  onPressed: _addData,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                // ปุ่ม View All
                ElevatedButton.icon(
                  onPressed: _viewAll,
                  icon: const Icon(Icons.play_arrow, size: 18),
                  label: const Text('View All'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // ---- แสดงผลลัพธ์ (สถานะ) ----
            Text(
              _result,
              style: TextStyle(
                color: _result.contains('Please') || _result.contains('No data')
                    ? Colors.red
                    : Colors.green,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
        ],  // ปิด Stack children
      ),  // ปิด Stack
    );
  }
}
