import 'package:flutter/material.dart';
import 'package:my_test/Bai1_API/my_product.dart';
import 'package:my_test/Bai2_API/my_login_logout.dart';
import 'package:my_test/Bai3_API/product_list_screen.dart';
import 'package:my_test/bmi_screen.dart';
import 'package:my_test/change_color_app.dart';
import 'package:my_test/count_down_screen.dart';
import 'package:my_test/count_number.dart';
import 'package:my_test/myclassroom.dart';
import 'package:my_test/myplace.dart';
import 'package:my_test/saved_places_screen.dart';


class WidgetDrawer extends StatelessWidget {
  const WidgetDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Danh sách bài tập"),
        centerTitle: true,
      ),
      body: Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 24),
      child: Center(
        child: Column(
          children: [
            SizedBox(
              height:400,
              child:Image.asset("assets/images/beach.png"),
            )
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
                      return BmiScreen();
                    },));
                  }, child: Text("Bài 3: App bmi")),
                  SizedBox(height:20,),
                  // bài 4
                  ElevatedButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return SavedPlacesScreen() ;
                    },));
                  }, child: Text("Bài 4: Du lịch")),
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
                      return CountNumberScreen();
                    },));
                  }, child: Text("Bài 6: ứng dụng đếm số")),
                  SizedBox(height: 20,),
                  ElevatedButton(onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) {
                      return CountDownScreen();
                    },));
                  }, child: Text("Bài 7: bộ đếm thời gian")),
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