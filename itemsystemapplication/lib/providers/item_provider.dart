import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/item.dart';
import '../models/api_response.dart';

class ItemProvider with ChangeNotifier {
  List<Item> _items = [];
  List<Item> _filteredItems = [];
  bool _isLoading = false;
  String _error = '';
  String _searchQuery = '';
  int _currentPage = 1;
  bool _hasMore = true;

  List<Item> get items => _filteredItems;
  bool get isLoading => _isLoading;
  String get error => _error;
  bool get hasMore => _hasMore;

  final ApiService _apiService = ApiService();

  Future<void> loadItems({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _hasMore = true;
      _items.clear();
      _filteredItems.clear();
    }

    if (!_hasMore && !refresh) return;

    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await _apiService.getItems();
      
      if (response.success) { // Changed .successful to .success
        // Removed .json() call, data is already typed
        final List<Item> newItems = response.data ?? []; 
        
        if (refresh) {
          _items = newItems;
        } else {
          _items.addAll(newItems);
        }
        
        _hasMore = newItems.isNotEmpty;
        _currentPage++;
        
        _applyFilter();
      } else {
        _error = response.message ?? 'Failed to load items';
      }
    } catch (e) {
      _error = 'Error loading items: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<ApiResponse<Item>> createItem(Item item) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await _apiService.createItem(item);
      
      if (response.success) {
        final newItem = response.data!;
        _items.insert(0, newItem);
        _applyFilter();
        notifyListeners();
        return response;
      } else {
        _error = response.message ?? 'Failed to create item';
        notifyListeners();
        return response;
      }
    } catch (e) {
      _error = 'Error creating item: ${e.toString()}';
      notifyListeners();
      return ApiResponse.error(_error);
    } finally {
      _isLoading = false;
    }
  }

  Future<ApiResponse<Item>> updateItem(Item item) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await _apiService.updateItem(item.id, item);
      
      if (response.success) {
        final updatedItem = response.data!;
        final index = _items.indexWhere((i) => i.id == item.id);
        if (index != -1) {
          _items[index] = updatedItem;
        }
        _applyFilter();
        notifyListeners();
        return response;
      } else {
        _error = response.message ?? 'Failed to update item';
        notifyListeners();
        return response;
      }
    } catch (e) {
      _error = 'Error updating item: ${e.toString()}';
      notifyListeners();
      return ApiResponse.error(_error);
    } finally {
      _isLoading = false;
    }
  }

  Future<ApiResponse<bool>> deleteItem(int id) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await _apiService.deleteItem(id);
      
      if (response.success) {
        _items.removeWhere((item) => item.id == id);
        _applyFilter();
        notifyListeners();
        return response;
      } else {
        _error = response.message ?? 'Failed to delete item';
        notifyListeners();
        return response;
      }
    } catch (e) {
      _error = 'Error deleting item: ${e.toString()}';
      notifyListeners();
      return ApiResponse.error(_error);
    } finally {
      _isLoading = false;
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilter();
  }

  void _applyFilter() {
    if (_searchQuery.isEmpty) {
      _filteredItems = List.from(_items);
    } else {
      _filteredItems = _items.where((item) {
        return item.name.toLowerCase().contains(_searchQuery) ||
               (item.description?.toLowerCase().contains(_searchQuery) ?? false);
      }).toList();
    }
    notifyListeners();
  }

  List<Item> getUserItems(int userId) {
    return _items.where((item) => item.userId == userId).toList();
  }

  void clearError() {
    _error = '';
    notifyListeners();
  }

  void clearItems() {
    _items.clear();
    _filteredItems.clear();
    _currentPage = 1;
    _hasMore = true;
    notifyListeners();
  }
}