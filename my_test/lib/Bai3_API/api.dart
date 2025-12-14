import 'package:dio/dio.dart';
import 'model/product.dart';

class TestApi {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://fakestoreapi.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  // Hàm cũ: lấy 1 sản phẩm
  Future<Product> getProductById(int id) async {
    final Response response = await _dio.get('/products/$id');
    return Product.fromJson(response.data);
  }

  // 🌟 Hàm mới: lấy danh sách sản phẩm
  Future<List<Product>> getAllProducts() async {
    try {
      final Response response = await _dio.get('/products');

      // response.data là List<dynamic>
      List data = response.data;

      // Chuyển từng JSON -> Product
      return data.map((item) {
        return Product.fromJson(item);
      }).toList();
    } catch (e) {
      print('Lỗi: $e');
      rethrow;
    }
  }
}

final TestApi testapi = TestApi();
