import 'package:flutter/material.dart';
import 'package:my_test/data/Notifiers_data.dart';
import 'package:my_test/widget_drawer.dart';

void main() {
  runApp(const MyTest());
}

class MyTest extends StatelessWidget {
  const MyTest({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(valueListenable: isDarkModeNotifier, builder: (context, isDarkMode, child) {
      return MaterialApp(
      theme: ThemeData(brightness: isDarkMode?Brightness.dark:Brightness.light),
      debugShowCheckedModeBanner: false,
      home: WidgetDrawer(),
    );
    },);
  }
}