import 'dart:async';
import 'package:flutter/material.dart';

class CountDownScreen extends StatefulWidget {
  const CountDownScreen({super.key});

  @override
  State<CountDownScreen> createState() => _CountDownScreenState();
}

class _CountDownScreenState extends State<CountDownScreen> {
  final TextEditingController _secCtrl = TextEditingController();

  Timer? _timer;
  int _remain = 0;
  bool _running = false;

  String get mmss {
    final m = (_remain ~/ 60).toString().padLeft(2, '0');
    final s = (_remain % 60).toString().padLeft(2, '0');
    return "$m:$s";
  }

  void start() {
    final input = int.tryParse(_secCtrl.text.trim()) ?? 0;
    if (input <= 0) return;

    _timer?.cancel();
    setState(() {
      _remain = input;
      _running = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_remain <= 1) {
        t.cancel();
        setState(() {
          _remain = 0;
          _running = false;
        });
        return;
      }
      setState(() => _remain--);
    });
  }

  void stop() {
    _timer?.cancel();
    setState(() => _running = false);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _secCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bộ đếm thời gian"),
        centerTitle: true,
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Nhập số giây cần đếm:",
              style: TextStyle(fontSize: 20, color: Colors.black),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: 190,
              child: TextField(
                controller: _secCtrl,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: "Số giây",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.black),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.black),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.black, width: 1.5),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            const SizedBox(height: 34),
            Text(
              mmss,
              style: const TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _running ? null : start,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade300,
                    foregroundColor: Colors.black,
                    disabledBackgroundColor: Colors.grey.shade300,
                    disabledForegroundColor: Colors.black54,
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                    elevation: 0,
                  ),
                  child: const Text("Bắt đầu"),
                ),
                const SizedBox(width: 18),
                ElevatedButton(
                  onPressed: _running ? stop : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade300,
                    foregroundColor: Colors.black,
                    disabledBackgroundColor: Colors.grey.shade300,
                    disabledForegroundColor: Colors.black54,
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                    elevation: 0,
                  ),
                  child: const Text("Dừng"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
