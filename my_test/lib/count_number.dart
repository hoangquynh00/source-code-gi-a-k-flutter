import 'package:flutter/material.dart';

class CountNumberScreen extends StatefulWidget {
  const CountNumberScreen({super.key});

  @override
  State<CountNumberScreen> createState() => _CountNumberScreenState();
}

class _CountNumberScreenState extends State<CountNumberScreen> {
  int _number = 0;

  Color get numberColor {
    if (_number > 0) return Colors.green;
    return Colors.red; // 0 và số âm đều màu đỏ
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4FA),
      appBar: AppBar(
        title: const Text("Ứng dụng đếm số"),
        centerTitle: true,
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Giá trị hiện tại:",
              style: TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 18),
            Text(
              "$_number",
              style: TextStyle(
                fontSize: 90,
                fontWeight: FontWeight.bold,
                color: numberColor,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => _number--),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.black,
                    shape: const StadiumBorder(),
                  ),
                  child: const Text("Giảm"),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () => setState(() => _number = 0),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.black,
                    shape: const StadiumBorder(),
                  ),
                  child: const Text("Đặt lại"),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () => setState(() => _number++),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.black,
                    shape: const StadiumBorder(),
                  ),
                  child: const Text("Tăng"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
