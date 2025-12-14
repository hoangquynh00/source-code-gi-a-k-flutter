import 'package:flutter/material.dart';

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myBody(),
    );
  }

  Widget myBody() {
    return Column(
      children: [
        block1(),
        block2(),
        block3(),
        block4(),
      ],
    );
  }

  Widget block3() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly, // giãn đều 3 nút
        children: [
          buildButton(Icons.call, "CALL"),
          buildButton(Icons.near_me, "ROUTE"),
          buildButton(Icons.share, "SHARE"),
        ],
      ),
    );
  }

  Widget buildButton(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.blue,
          ),
        )
      ],
    );
  }

      Widget block2() {
      return Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            // Cụm chữ chiếm phần còn lại và canh giữa
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: const [
                  Text(
                    "Sahara là vùng đất châu Phi",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Châu Phi",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            // Sao + số nằm sát phải
            Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.star, color: Colors.red),
                SizedBox(width: 4),
                Text("41"),
              ],
            ),
          ],
        ),
      );
    }

  Widget block4() {
    var content = "sahara có loài người buồn cười, họ thường cười đùa với nhau";
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Text(content),
    );
  }

  Widget block1() {
    return Padding(padding: EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        height:200,
        child: Image.asset("assets/images/anh1.jpg"),
      ),
    );
  }
  }
  