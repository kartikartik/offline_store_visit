import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
class NetworkInfo {
  final connectivity = Connectivity();
  final internet = InternetConnection();
  Future<bool> get hasInternet async => internet.hasInternetAccess;
}
