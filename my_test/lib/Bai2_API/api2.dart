import 'package:dio/dio.dart';
import 'model/login_logout.dart';

class AuthAPI {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Future<LoginResponse> login({
    required String username,
    required String password,
    int expiresInMins = 30,
  }) async {
    final res = await dio.post(
      '/auth/login',
      data: {
        'username': username,
        'password': password,
        'expiresInMins': expiresInMins,
      },
    );

    return LoginResponse.fromJson(res.data as Map<String, dynamic>);
  }

  Future<UserProfile> me({required String accessToken}) async {
    final res = await dio.get(
      '/auth/me',
      options: Options(
        headers: {'Authorization': 'Bearer $accessToken'},
      ),
    );

    return UserProfile.fromJson(res.data as Map<String, dynamic>);
  }

  Future<LoginResponse> refresh({
    required String refreshToken,
    int expiresInMins = 30,
  }) async {
    final res = await dio.post(
      '/auth/refresh',
      data: {
        'refreshToken': refreshToken,
        'expiresInMins': expiresInMins,
      },
    );

    return LoginResponse.fromJson(res.data as Map<String, dynamic>);
  }
}

final authApi = AuthAPI();
