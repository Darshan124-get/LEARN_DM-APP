import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  static final ConnectivityService _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;
  ConnectivityService._internal();

  final Connectivity _connectivity = Connectivity();
  final StreamController<bool> _controller = StreamController<bool>.broadcast();

  Stream<bool> get connectivityStream => _controller.stream;

  Future<void> init() async {
    // Initial check
    final result = await _connectivity.checkConnectivity();
    _updateStatus(result);

    // Subscribe to changes
    _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) {
      // In connectivity_plus 6.0+, it returns a list. For now we just care if any are active.
      _updateStatus(results);
    });
  }

  void _updateStatus(List<ConnectivityResult> results) {
    // We consider connected if we have wifi, mobile, ethernet, or vpn.
    // results is a List<ConnectivityResult>
    bool isConnected = results.isNotEmpty && !results.contains(ConnectivityResult.none);
    _controller.add(isConnected);
  }

  Future<bool> hasInternet() async {
    final result = await _connectivity.checkConnectivity();
    return result.isNotEmpty && !result.contains(ConnectivityResult.none);
  }

  void dispose() {
    _controller.close();
  }
}
