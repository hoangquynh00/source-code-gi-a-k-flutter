import 'dart:math';
import 'package:flutter/material.dart';

class ChangeColorApp extends StatefulWidget {
  const ChangeColorApp({super.key});

  @override
  State<ChangeColorApp> createState() => _ChangeColorAppState();
}

class _ChangeColorAppState extends State<ChangeColorApp> {
  // màu nền hiện tại
  Color bgColor = Colors.purple;

  // bảng màu và tên màu tương ứng (cùng thứ tự)
  final List<Color> listColor = <Color>[
    Colors.red,
    Colors.yellow,
    Colors.green,
    Colors.blue,
    Colors.purple,
    Colors.orange,
  ];

  final List<String> listColorString = <String>[
    "Đỏ",
    "Vàng",
    "Xanh lá",
    "Xanh dương",
    "Tím",
    "Cam",
  ];

  final _rnd = Random();

  // trả về tên màu theo Color hiện tại
  String get _currentName {
    final idx = listColor.indexOf(bgColor);
    if (idx == -1) return "Không xác định";
    return listColorString[idx];
  }

  void _changeColor() {
    // chọn ngẫu nhiên một index trong phạm vi listColor.length
    final i = _rnd.nextInt(listColor.length);
    setState(() {
      bgColor = listColor[i];
    });
  }

  Color get _onBg =>
      bgColor.computeLuminance() > 0.5 ? Colors.black : Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ứng dụng Đổi màu nền"),
        backgroundColor: bgColor,
        foregroundColor: _onBg,
        elevation: 0,
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: double.infinity,
      height: double.infinity,
      color: bgColor,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Màu hiện tại",
              style: TextStyle(fontSize: 18, color: _onBg),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: _onBg.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _currentName,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: _onBg,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _changeColor,
              icon: const Icon(Icons.color_lens),
              label: const Text("Đổi màu"),
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
