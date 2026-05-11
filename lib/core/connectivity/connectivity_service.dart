import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  static final ConnectivityService _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;
  ConnectivityService._internal();

  StreamSubscription<ConnectivityResult>? _connectivityStream;
  bool _isOnline = true;

  bool get isOnline => _isOnline;

  void startMonitoring(Function(bool) onConnectivityChanged) {
    _connectivityStream = Connectivity().onConnectivityChanged.listen(
      (ConnectivityResult result) {
        final wasOffline = !_isOnline;
        _isOnline = result != ConnectivityResult.none;

        if (wasOffline && _isOnline) {
          onConnectivityChanged(true);
        } else if (!wasOffline && !_isOnline) {
          onConnectivityChanged(false);
        }
      },
    );
  }

  void stopMonitoring() {
    _connectivityStream?.cancel();
  }

  Future<bool> checkConnectivity() async {
    final result = await Connectivity().checkConnectivity();
    _isOnline = result != ConnectivityResult.none;
    return _isOnline;
  }
}
