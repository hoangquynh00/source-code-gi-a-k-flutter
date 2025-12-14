import 'package:dio/dio.dart';
import 'model/product.dart';

class API {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://dummyjson.com",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<List<Product>> getAllProduct() async {
    final res = await dio.get("/products");
    if (res.statusCode != 200) {
      throw Exception("Status code: ${res.statusCode}");
    }

    final welcome = Welcome.fromJson(res.data as Map<String, dynamic>);
    return welcome.products;
  }
}

final testapi = API();
