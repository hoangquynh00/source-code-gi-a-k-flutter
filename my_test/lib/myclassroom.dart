import 'dart:math';
import 'package:flutter/material.dart';

class MyClassroom extends StatelessWidget {
  const MyClassroom({super.key});

  static final _random = Random();

  static const _colors = [
    Colors.blue,
    Colors.indigo,
    Colors.teal,
    Colors.green,
    Colors.deepPurple,
    Colors.cyan,
    Colors.blueGrey,
  ];

  Color _randomColor() {
    return _colors[_random.nextInt(_colors.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: myBody()),
    );
  }

  Widget myBody() {
    return ListView(
      padding: const EdgeInsets.only(top: 10),
      children: List.generate(
        100,
        (index) => itemClassroom(
          tenMonHoc: "Lập trình Flutter",
          giaoVien: "Giáo viên: Nguyễn Dũng",
          soHocVien: "${30 + index % 10} học viên",
        ),
      ),
    );
  }

  Widget itemClassroom({
    required String tenMonHoc,
    required String giaoVien,
    required String soHocVien,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(12),
      height: 100,
      decoration: BoxDecoration(
        color: _randomColor(),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          leftChild(tenMonHoc, giaoVien, soHocVien),
          Positioned(
            top: 0,
            right: 0,
            child: IconButton(
              icon: const Icon(Icons.more_horiz, color: Colors.white),
              onPressed: () {
                print("Tùy chọn khác");
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget leftChild(
    String tenMonHoc,
    String giaoVien,
    String soHocVien,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tenMonHoc,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              giaoVien,
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
        Text(
          soHocVien,
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }
}
