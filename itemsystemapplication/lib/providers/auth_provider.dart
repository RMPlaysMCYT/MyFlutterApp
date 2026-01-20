import 'dart:convert';
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/auth_service.dart';
import '../models/user.dart';
import '../models/api_response.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String _error = '';
  bool _isAuthenticated = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String get error => _error;
  bool get isAuthenticated => _isAuthenticated;

  final ApiService _apiService = ApiService();
  final AuthService _authService = AuthService();

  AuthProvider() {
    _loadUser();
  }

  Future<void> _loadUser() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final token = await _authService.getToken();
      _isAuthenticated = token != null && token.isNotEmpty;
      
      if (_isAuthenticated) {
        _user = await _authService.getUser();
      }
    } catch (e) {
      _error = 'Failed to load user: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<ApiResponse<User>> login(String username, String password) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await _apiService.login({
        'username': username,
        'password': password,
      });

      if (response.success) { // Fixed: successful -> success
        final responseData = response.data!;
        
        if (responseData['token'] != null) {
          await _authService.saveToken(responseData['token'].toString());
        }
        
        if (responseData['user'] != null) {
          final userMap = responseData['user'] as Map<String, dynamic>;
          final user = User.fromJson(userMap);
          await _authService.saveUser(user);
          _user = user;
          _isAuthenticated = true;
        }
        
        notifyListeners();
        return ApiResponse.success(_user!, message: response.message);
      } else {
        _error = response.message ?? 'Login failed';
        notifyListeners();
        return ApiResponse.error(_error);
      }
    } catch (e) {
      _error = 'Login failed: ${e.toString()}';
      notifyListeners();
      return ApiResponse.error(_error);
    } finally {
      _isLoading = false;
    }
  }

  Future<ApiResponse<User>> register(Map<String, dynamic> data) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await _apiService.register(data);

      if (response.success) { // Fixed: successful -> success
        final responseData = response.data!;
        
        if (responseData['token'] != null) {
          await _authService.saveToken(responseData['token'].toString());
        }
        
        if (responseData['user'] != null) {
          final userMap = responseData['user'] as Map<String, dynamic>;
          final user = User.fromJson(userMap);
          await _authService.saveUser(user);
          _user = user;
          _isAuthenticated = true;
        }
        
        notifyListeners();
        return ApiResponse.success(_user!, message: response.message);
      } else {
        _error = response.message ?? 'Registration failed';
        notifyListeners();
        return ApiResponse.error(_error);
      }
    } catch (e) {
      _error = 'Registration failed: ${e.toString()}';
      notifyListeners();
      return ApiResponse.error(_error);
    } finally {
      _isLoading = false;
    }
  }

  Future<ApiResponse<bool>> logout() async {
    try {
      await _apiService.logout();
      await _authService.clearAuth();
      
      _user = null;
      _isAuthenticated = false;
      notifyListeners();
      
      return ApiResponse.success(true, message: 'Logged out successfully');
    } catch (e) {
      await _authService.clearAuth();
      _user = null;
      _isAuthenticated = false;
      notifyListeners();
      return ApiResponse.error('Logout failed: ${e.toString()}');
    }
  }

  Future<ApiResponse<User>> updateProfile(Map<String, dynamic> data) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await _apiService.updateProfile(data);

      if (response.success) { // Fixed: successful -> success
        final responseData = response.data!;
        
        if (responseData['user'] != null) {
          final userMap = responseData['user'] as Map<String, dynamic>;
          final updatedUser = User.fromJson(userMap);
          await _authService.saveUser(updatedUser);
          _user = updatedUser;
        }
        
        if (responseData['token'] != null) {
          await _authService.saveToken(responseData['token'].toString());
        }
        
        notifyListeners();
        return ApiResponse.success(_user!, message: response.message);
      } else {
        _error = response.message ?? 'Update failed';
        notifyListeners();
        return ApiResponse.error(_error);
      }
    } catch (e) {
      _error = 'Update failed: ${e.toString()}';
      notifyListeners();
      return ApiResponse.error(_error);
    } finally {
      _isLoading = false;
    }
  }

  void clearError() {
    _error = '';
    notifyListeners();
  }

  Future<void> checkAuth() async {
    final token = await _authService.getToken();
    _isAuthenticated = token != null && token.isNotEmpty;
    notifyListeners();
  }
}