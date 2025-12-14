import 'package:flutter/material.dart';

class CountNumberApp extends StatefulWidget {
  const CountNumberApp({super.key});

  @override
  State<CountNumberApp> createState() => _CountNumberAppState();
}

class _CountNumberAppState extends State<CountNumberApp> {
  int _number = 0;

  Color get _textColor {
    if (_number > 0) return Colors.green;
    if (_number < 0) return Colors.red;
    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return 
       Scaffold(
        appBar: AppBar(
          title: const Text("Ứng dụng đếm số"),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "$_number",
                style: TextStyle(
                  fontSize: 60,
                  color: _textColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _number--;
                      });
                    },
                    child: const Text("- Giảm"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _number = 0;
                      });
                    },
                    child: const Text("Reset"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _number++;
                      });
                    },
                    child: const Text("+ Tăng"),
                  ),
                ],
              )
            ],
          ),
        ),
      );
    
  }

}