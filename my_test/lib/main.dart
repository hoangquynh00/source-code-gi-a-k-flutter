import 'package:flutter/material.dart';
import 'package:my_test/widget_drawer.dart';

void main() {
  runApp(const MyTest());
}

class MyTest extends StatelessWidget {
  const MyTest({super.key});

  @override
  Widget build(BuildContext context) {
    
      return MaterialApp(
      theme: ThemeData(brightness: Brightness.light),
      debugShowCheckedModeBanner: false,
      home: WidgetDrawer(),
    );
    }
  }
