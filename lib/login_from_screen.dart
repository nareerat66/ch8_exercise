import 'package:flutter/material.dart';

class LoginFormScreen extends StatefulWidget {
  const LoginFormScreen({super.key});

  @override
  State<LoginFormScreen> createState() => _LoginFormScreenState();
}

class _LoginFormScreenState extends State<LoginFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  String _savedEmail = '';
  String _savedPassword = '';

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ฟอร์มล็อกอิน')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          // เพิ่มวิดเจ็ต Form
          key: _formKey, // กำหนด key
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch, // ยืดปุ่มทีหลัง
            children: <Widget>[
              const Text('กรุณาป้อนข้อมูลเข้าสู่ระบบ'),
              const SizedBox(height: 20),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'อีเมล',
                  hintText: 'you@example.com',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(), // เพิ่มเส้นขอบ
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาป้อนอีเมลของคุณ';
                  }
                  if (!value.contains('@') || !value.contains('.')) { // เพิ่มการตรวจสอบ . ด้วย
                    return 'กรุณาป้อนที่อยู่อีเมลที่ถูกต้อง';
                  }
                  return null; // คืนค่า null หากถูกต้อง
                },
                onSaved: (value) {
                  if (value != null) {
                   _savedEmail = value;
                  }
                },
              ),

              const SizedBox(height: 15), // ตัวเว้นวรรค
              // ฟิลด์ Password
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'รหัสผ่าน',
                  hintText: 'ป้อนรหัสผ่านของคุณ',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(), // เพิ่มเส้นขอบ
                ),
                onSaved: (value) {
                  if (value != null) {
                   _savedPassword = value;
                  }
                },

                validator: (value) {
                  if (value == null || value.isEmpty) {
                  return 'กรุณาป้อนรหัสผ่านของคุณ';
                }
                  if (value.length < 6) {
                  return 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
                }
                  return null; // คืนค่า null หากถูกต้อง
                },
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState != null && _formKey.currentState!.validate()) {
                    _formKey.currentState!.save(); // บันทึกข้อมูลในฟอร์ม
                    // หากฟอร์มถูกต้อง
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('ข้อมูลถูกต้อง กำลังประมวลผลข้อมูล...')),
                    );
                    print('_savedEmail: $_savedEmail, _savedPassword: $_savedPassword');
                  }else {
                    print('ข้อมูลไม่ถูกต้อง');
                  }
                },
                child: const Text('เข้าสู่ระบบ'),
              ) // ตัวเว้นวรรคก่อนปุ่ม
            ],
          ),
        ),
      ),
    );
  }
}
