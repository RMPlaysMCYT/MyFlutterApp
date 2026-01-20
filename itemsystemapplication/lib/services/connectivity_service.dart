import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

class ConnectivityService {
  static final ConnectivityService _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;
  
  final Connectivity _connectivity = Connectivity();
  // Fixed: Ensure correct instantiation. If this fails, make sure the package is in pubspec.yaml
  final InternetConnectionChecker _connectionChecker = InternetConnectionChecker.createInstance();
  
  ConnectivityService._internal();
  
  // Fixed: Return List<ConnectivityResult> for newer connectivity_plus versions
  Stream<List<ConnectivityResult>> get connectivityStream {
    return _connectivity.onConnectivityChanged;
  }
  
  Future<bool> isConnected() async {
    final result = await _connectivity.checkConnectivity();
    
    // In newer connectivity_plus, result is a List
    if (result.contains(ConnectivityResult.none)) {
      return false;
    }
    
    // Check if we actually have internet access
    return await _connectionChecker.hasConnection;
  }
  
  // Fixed: Return List
  Future<List<ConnectivityResult>> getConnectivityStatus() async {
    return await _connectivity.checkConnectivity();
  }
  
  Future<bool> hasInternetAccess() async {
    return await _connectionChecker.hasConnection;
  }
}