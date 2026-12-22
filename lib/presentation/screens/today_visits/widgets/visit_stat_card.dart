import 'package:flutter/material.dart';
class VisitStatCard extends StatelessWidget {
  final String title; final int count; final IconData icon;
  const VisitStatCard({super.key, required this.title, required this.count, required this.icon});
  @override Widget build(BuildContext context) => Expanded(child: Card(child: Padding(padding: const EdgeInsets.all(12), child: Column(children: [Icon(icon, color: Theme.of(context).colorScheme.primary), Text('$count', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)), Text(title)]))));
}
