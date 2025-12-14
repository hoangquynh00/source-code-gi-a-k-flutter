import 'dart:async';
import 'package:flutter/material.dart';

class CountDownTimerPage extends StatefulWidget {
  const CountDownTimerPage({super.key});

  @override
  State<CountDownTimerPage> createState() => _CountDownTimerPageState();
}

class _CountDownTimerPageState extends State<CountDownTimerPage> {
  TextEditingController _controller = TextEditingController();
  Timer? _timer;
  int _time = 0;

  void startTimer() {
    if (_controller.text.isEmpty) return;

    setState(() {
      _time = int.parse(_controller.text);
    });

    _timer?.cancel(); // hủy timer cũ nếu có

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_time > 0) {
          _time--;
        } else {
          timer.cancel();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("⏰ Hết thời gian!")),
          );
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Hủy timer tránh leak
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Countdown Timer")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Nhập số giây",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: startTimer,
              child: const Text("Bắt đầu"),
            ),
            const SizedBox(height: 30),
            Text(
              _time.toString(),
              style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
