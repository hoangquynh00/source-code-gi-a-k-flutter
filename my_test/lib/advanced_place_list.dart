import 'package:flutter/material.dart';

class AdvancedPlaceList extends StatelessWidget {
  const AdvancedPlaceList({super.key});

  static const List<Map<String, dynamic>> places = [
    {
      "name": "An Nam House",
      "address": "Huế",
      "price": "\$30 / night",
      "rating": 4.8,
      "image": "assets/images/anh1.jpg",
    },
    {
      "name": "Tea Factory Villa",
      "address": "Đà Lạt",
      "price": "\$45 / night",
      "rating": 4.6,
      "image": "assets/images/anh2.jpg",
    },
    {
      "name": "Sunset Hotel",
      "address": "Đà Nẵng",
      "price": "\$40 / night",
      "rating": 4.7,
      "image": "assets/images/anh3.jpg",
    },
    {
      "name": "City Apartment",
      "address": "Hà Nội",
      "price": "\$35 / night",
      "rating": 4.5,
      "image": "assets/images/anh4.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Danh sách địa điểm nâng cao"),
      ),
      body: ListView.builder(
        itemCount: places.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: Row(
              children: [
                Image.asset(
                  places[index]["image"],
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          places[index]["name"],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(places[index]["address"]),
                        const SizedBox(height: 4),
                        Text(
                          places[index]["price"],
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.orange,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(places[index]["rating"].toString()),
                          ],
                        ),
                      ],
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
