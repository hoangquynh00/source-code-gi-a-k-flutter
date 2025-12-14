import 'package:flutter/material.dart';
import 'api2.dart';
import 'model/login_logout.dart';
import 'register.dart';

class MyLoginLogout extends StatefulWidget {
  const MyLoginLogout({super.key});

  @override
  State<MyLoginLogout> createState() => _MyLoginLogoutState();
}

class _MyLoginLogoutState extends State<MyLoginLogout> {
  final userCtrl = TextEditingController(text: 'emilys');
  final passCtrl = TextEditingController(text: 'emilyspass');

  bool loading = false;
  String error = '';

  LoginResponse? loginRes;
  UserProfile? profile;

  Future<void> doLogin() async {
    setState(() {
      loading = true;
      error = '';
      profile = null;
    });

    try {
      final res = await authApi.login(
        username: userCtrl.text.trim(),
        password: passCtrl.text,
        expiresInMins: 30,
      );

      final me = await authApi.me(accessToken: res.accessToken);

      setState(() {
        loginRes = res;
        profile = me;
      });
    } catch (e) {
      setState(() {
        error = 'Đăng nhập thất bại: $e';
        loginRes = null;
        profile = null;
      });
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  Future<void> doRefresh() async {
    if (loginRes == null) return;

    setState(() {
      loading = true;
      error = '';
    });

    try {
      final res = await authApi.refresh(
        refreshToken: loginRes!.refreshToken,
        expiresInMins: 30,
      );

      final me = await authApi.me(accessToken: res.accessToken);

      setState(() {
        loginRes = res;
        profile = me;
      });
    } catch (e) {
      setState(() {
        error = 'Refresh thất bại: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  void doLogout() {
    setState(() {
      loginRes = null;
      profile = null;
      error = '';
      // optional: clear password when logout
      // passCtrl.clear();
    });
  }

  Future<void> goRegister() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RegisterScreen()),
    );

    if (!mounted) return;

    if (result is Map) {
      final u = (result['username'] ?? '').toString();
      final p = (result['password'] ?? '').toString();

      if (u.isNotEmpty) userCtrl.text = u;
      if (p.isNotEmpty) passCtrl.text = p;

      setState(() {
        error = 'Đã tạo tài khoản (mô phỏng). Hãy bấm LOGIN để đăng nhập.';
      });
    }
  }

  @override
  void dispose() {
    userCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loggedIn = loginRes != null;

    return Scaffold(
      appBar: AppBar(title: const Text('Bài 2 - Login/Logout (DummyJSON)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: loggedIn ? buildProfile() : buildLogin(),
      ),
    );
  }

  Widget buildLogin() {
    return SingleChildScrollView(
      child: Column(
        children: [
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
          const SizedBox(height: 16),
          if (error.isNotEmpty)
            Text(error, style: const TextStyle(color: Colors.red)),
          const SizedBox(height: 8),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: loading ? null : doLogin,
              child: loading
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('LOGIN'),
            ),
          ),

          const SizedBox(height: 8),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: loading ? null : goRegister,
              child: const Text('ĐĂNG KÝ'),
            ),
          ),

          const SizedBox(height: 12),
          const Text(
            'Tài khoản mẫu:\nusername: emilys\npassword: emilyspass',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget buildProfile() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (profile != null) ...[
          Row(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(profile!.image),
                radius: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  '${profile!.firstName} ${profile!.lastName} (@${profile!.username})',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text('Email: ${profile!.email}'),
        ],
        const SizedBox(height: 16),
        const Text('Access token (rút gọn):'),
        Text(
          (loginRes!.accessToken.isEmpty)
              ? '(trống)'
              : '${loginRes!.accessToken.substring(0, loginRes!.accessToken.length > 30 ? 30 : loginRes!.accessToken.length)}...',
        ),
        const SizedBox(height: 16),
        if (error.isNotEmpty)
          Text(error, style: const TextStyle(color: Colors.red)),

        const Spacer(),

        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: loading ? null : doRefresh,
                child: const Text('REFRESH'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: loading ? null : doLogout,
                child: const Text('LOGOUT'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
