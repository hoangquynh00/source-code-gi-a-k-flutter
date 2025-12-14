import 'package:flutter/material.dart';
import 'package:my_test/Bai1_API/my_product.dart';
import 'package:my_test/Bai2_API/my_login_logout.dart';
import 'package:my_test/Bai3_API/product_list_screen.dart';
import 'package:my_test/advanced_place_list.dart';
import 'package:my_test/change_color_app.dart';
import 'package:my_test/count_down.dart';
import 'package:my_test/count_number.dart';
import 'package:my_test/data/Notifiers_data.dart';
import 'package:my_test/myclassroom.dart';
import 'package:my_test/myplace.dart';
import 'package:my_test/simple_place_list.dart';

class WidgetDrawer extends StatelessWidget {
  const WidgetDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Danh sách bài tập"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {
            isDarkModeNotifier.value = !isDarkModeNotifier.value;
          }, icon: ValueListenableBuilder(valueListenable: isDarkModeNotifier, builder: (context, isDarkMode, child) {
              return isDarkMode? Icon(Icons.dark_mode):Icon(Icons.light_mode); 
          },))
        ],
      ),
      body:Padding(padding: EdgeInsets.symmetric(horizontal: 45),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(         
              height: 300,
              child:Image.asset("assets/images/hihi.png"),
            ),
            Text("Chào mừng bạn đến khám phá bài tập 💕"),
          ],
        ),
      ),
       ),
      drawer: 
          SafeArea(
            child: Drawer(
              child: Column(
                children: [
                  // bai1
                  ElevatedButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return MyPlace();
                    },));
                  }, child: Text("Bài 1: bài dạy trên lớp")),
                  // bai2
                  SizedBox(height: 20,),
                  ElevatedButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return MyClassroom();
                    },));
                  }, child: Text("Bài 2: Bài làm giao diện classroom")),
                  // bai3
                  SizedBox(height: 20,),
                  ElevatedButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return SimplePlaceList();
                    },));
                  }, child: Text("Bài 3: Địa điểm đơn giản")),
                  SizedBox(height:20,),
                  // bài 4
                  ElevatedButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return AdvancedPlaceList();
                    },));
                  }, child: Text("Bài 4:Địa điểm phức tạp")),
                  // bai 5
                  SizedBox(height: 20,),
                  ElevatedButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return ChangeColorApp();
                    },));
                  }, child: Text("Bài 5: Bài đổi màu sắc")),
                  SizedBox(height: 20,),
                  ElevatedButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return CountNumberApp();
                    },));
                  }, child: Text("Bài 6: Bộ đếm số")),
                  SizedBox(height: 20,),
                  ElevatedButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return CountDownTimerPage();
                    },));
                  }, child: Text("Bài 7: Đếm ngược thời gian")),
                  SizedBox(height: 20,),
                  ElevatedButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return MyProduct();
                    },));
                  }, child: Text("Bài 8: Api bán hàng (thay cho bài báo) ")),
                  SizedBox(height: 20,),
                  ElevatedButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return ProductListScreen();
                    },));
                  }, child: Text("Bài 9: Api bán hàng ")),
                  SizedBox(height: 20,),
                  ElevatedButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return MyLoginLogout();
                    },));
                  }, child: Text("Bài 10: Api login_logout_register ")),
                ],
              )
                  ),
          ),
    );
  }
}