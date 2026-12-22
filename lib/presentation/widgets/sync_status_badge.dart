import 'package:flutter/material.dart';
class SyncStatusBadge extends StatelessWidget {
  final String status;
  const SyncStatusBadge({super.key, required this.status});
  @override Widget build(BuildContext context) {
    final (icon, color, label) = switch (status) {
      'synced' => (Icons.cloud_done, Colors.green, 'Synced'),
      'syncing' => (Icons.sync, Colors.blue, 'Syncing'),
      _ => (Icons.schedule, Colors.orange, 'Pending'),
    };
    return Chip(avatar: Icon(icon, color: color, size: 17), label: Text(label));
  }
}
