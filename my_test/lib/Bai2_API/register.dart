import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final userCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final pass2Ctrl = TextEditingController();

  String error = '';
  bool loading = false;

  bool _isEmail(String s) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(s.trim());
  }

  void _register() async {
    final name = nameCtrl.text.trim();
    final email = emailCtrl.text.trim();
    final username = userCtrl.text.trim();
    final pass = passCtrl.text;
    final pass2 = pass2Ctrl.text;

    setState(() => error = '');

    if (name.isEmpty || email.isEmpty || username.isEmpty || pass.isEmpty || pass2.isEmpty) {
      setState(() => error = 'Vui lòng nhập đầy đủ thông tin.');
      return;
    }
    if (!_isEmail(email)) {
      setState(() => error = 'Email không hợp lệ.');
      return;
    }
    if (pass.length < 6) {
      setState(() => error = 'Mật khẩu tối thiểu 6 ký tự.');
      return;
    }
    if (pass != pass2) {
      setState(() => error = 'Xác nhận mật khẩu không khớp.');
      return;
    }

    setState(() => loading = true);

    // DummyJSON không có register thật → giả lập thành công
    await Future.delayed(const Duration(milliseconds: 800));

    if (!mounted) return;

    setState(() => loading = false);

    // Trả dữ liệu về màn hình login để auto điền
    Navigator.pop(context, {
      'username': username,
      'password': pass,
    });
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    userCtrl.dispose();
    passCtrl.dispose();
    pass2Ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đăng ký')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Họ tên'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: userCtrl,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passCtrl,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: pass2Ctrl,
              decoration: const InputDecoration(labelText: 'Nhập lại Password'),
              obscureText: true,
            ),
            const SizedBox(height: 14),
            if (error.isNotEmpty)
              Text(error, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: loading ? null : _register,
                child: loading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('TẠO TÀI KHOẢN'),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Ghi chú: DummyJSON không có API đăng ký thật.\nMàn hình này mô phỏng đăng ký để demo.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
