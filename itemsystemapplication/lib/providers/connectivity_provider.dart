import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart'; // FIX: Added import
import '../services/connectivity_service.dart';

class ConnectivityProvider with ChangeNotifier {
  bool _isConnected = true;
  bool _isChecking = false;
  String _connectionType = 'Unknown';

  bool get isConnected => _isConnected;
  bool get isChecking => _isChecking;
  String get connectionType => _connectionType;

  final ConnectivityService _connectivityService = ConnectivityService();

  ConnectivityProvider() {
    _init();
  }

  void _init() async {
    await checkConnection();
    
    // FIX: Listen for List<ConnectivityResult>
    _connectivityService.connectivityStream.listen((List<ConnectivityResult> results) async {
      await _updateConnectionStatus(results);
    });
  }

  Future<void> checkConnection() async {
    _isChecking = true;
    notifyListeners();
    
    final result = await _connectivityService.getConnectivityStatus();
    await _updateConnectionStatus(result);
    
    _isChecking = false;
    notifyListeners();
  }

  // FIX: Accept List<ConnectivityResult>
  Future<void> _updateConnectionStatus(List<ConnectivityResult> results) async {
    if (results.contains(ConnectivityResult.none) || results.isEmpty) {
      _connectionType = 'None';
      _isConnected = false;
      notifyListeners();
      return;
    }

    // Determine primary connection type
    if (results.contains(ConnectivityResult.wifi)) {
      _connectionType = 'WiFi';
    } else if (results.contains(ConnectivityResult.mobile)) {
      _connectionType = 'Mobile';
    } else if (results.contains(ConnectivityResult.ethernet)) {
      _connectionType = 'Ethernet';
    } else if (results.contains(ConnectivityResult.vpn)) {
      _connectionType = 'VPN';
    } else {
      _connectionType = 'Other';
    }
    
    final hasInternet = await _connectivityService.hasInternetAccess();
    _isConnected = hasInternet;
    
    notifyListeners();
  }

  Future<bool> testConnection() async {
    return await _connectivityService.isConnected();
  }
}