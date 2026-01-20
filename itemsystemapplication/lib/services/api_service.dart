// import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/api_response.dart';
import '../models/item.dart';

class ApiService {
  static const baseUrl = 'http://172.22.64.1:8000/api';
  final Dio _dio = Dio();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  ApiService() {
    _dio.options.baseUrl = baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);
    _dio.options.headers['Accept'] = 'application/json';

    // Add interceptors
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _secureStorage.read(key: 'api_token');
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          await _secureStorage.deleteAll();
        }
        return handler.next(error);
      },
    ));
  }

  // ============ AUTH METHODS ============
  Future<ApiResponse<Map<String, dynamic>>> login(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post('/login', data: data);
      return ApiResponse.success(response.data);
    } on DioException catch (e) {
      return ApiResponse.error(e.response?.data['message'] ?? 'Login failed: ${e.message}');
    } catch (e) {
      return ApiResponse.error('Login failed: ${e.toString()}');
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> register(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post('/register', data: data);
      return ApiResponse.success(response.data);
    } on DioException catch (e) {
      return ApiResponse.error(e.response?.data['message'] ?? 'Registration failed: ${e.message}');
    } catch (e) {
      return ApiResponse.error('Registration failed: ${e.toString()}');
    }
  }

  Future<ApiResponse<Map<String, dynamic>>> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await _dio.put('/profile', data: data);
      return ApiResponse.success(response.data);
    } on DioException catch (e) {
      return ApiResponse.error(e.response?.data['message'] ?? 'Update failed: ${e.message}');
    } catch (e) {
      return ApiResponse.error('Update failed: ${e.toString()}');
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post('/logout');
    } finally {
      await _secureStorage.deleteAll();
    }
  }

  // ============ CRUD METHODS ============
  Future<ApiResponse<List<Item>>> getItems() async {
    try {
      final response = await _dio.get('/items');
      final List<dynamic> list = response.data; // Dio already parses JSON
      final items = list.map((e) => Item.fromJson(e)).toList();
      return ApiResponse.success(items);
    } on DioException catch (e) {
      return ApiResponse.error(e.response?.data['message'] ?? 'Failed to fetch items');
    } catch (e) {
      return ApiResponse.error('Error: $e');
    }
  }

  Future<ApiResponse<Item>> createItem(Item item) async {
    try {
      final response = await _dio.post('/items', data: item.toJson());
      return ApiResponse.success(Item.fromJson(response.data));
    } on DioException catch (e) {
      return ApiResponse.error(e.response?.data['message'] ?? 'Failed to create item');
    } catch (e) {
      return ApiResponse.error('Error: $e');
    }
  }

  Future<ApiResponse<Item>> updateItem(int id, Item item) async {
    try {
      final response = await _dio.put('/items/$id', data: item.toJson());
      return ApiResponse.success(Item.fromJson(response.data));
    } on DioException catch (e) {
      return ApiResponse.error(e.response?.data['message'] ?? 'Failed to update item');
    } catch (e) {
      return ApiResponse.error('Error: $e');
    }
  }

  Future<ApiResponse<bool>> deleteItem(int id) async {
    try {
      await _dio.delete('/items/$id');
      return ApiResponse.success(true);
    } on DioException catch (e) {
      return ApiResponse.error(e.response?.data['message'] ?? 'Failed to delete item');
    } catch (e) {
      return ApiResponse.error('Error: $e');
    }
  }
}