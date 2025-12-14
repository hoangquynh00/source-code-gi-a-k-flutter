import 'package:flutter/material.dart';

class SimplePlaceList extends StatelessWidget {
  const SimplePlaceList({super.key});

  static const List<Map<String, String>> places = [
    {
      "name": "Hà Nội",
      "image": "assets/images/anh1.jpg",
    },
    {
      "name": "Hồ Chí Minh",
      "image": "assets/images/anh2.jpg",
    },
    {
      "name": "Đà Nẵng",
      "image": "assets/images/anh3.jpg",
    },
    {
      "name": "Đà Lạt",
      "image": "assets/images/anh4.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Danh sách địa điểm"),
      ),
      body: ListView.builder(
        itemCount: places.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  places[index]["image"]!,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    places[index]["name"]!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
