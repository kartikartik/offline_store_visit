import 'package:flutter/material.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
class NetworkStatusBadge extends StatelessWidget {
  const NetworkStatusBadge({super.key});
  @override Widget build(BuildContext context) => StreamBuilder<InternetStatus>(stream: InternetConnection().onStatusChange, builder: (context, snapshot) {
    final online = snapshot.data == InternetStatus.connected;
    return Chip(avatar: Icon(online ? Icons.wifi : Icons.wifi_off, color: online ? Colors.green : Colors.red, size: 17), label: Text(online ? 'Online' : 'Offline'));
  });
}
