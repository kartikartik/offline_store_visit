import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../domain/entities/visit.dart';
import '../../../widgets/sync_status_badge.dart';
class VisitCard extends StatelessWidget {
  final Visit visit;
  const VisitCard({super.key, required this.visit});
  @override Widget build(BuildContext context) => Card(child: ListTile(leading: const CircleAvatar(child: Icon(Icons.storefront)), title: Text(visit.shopName, style: const TextStyle(fontWeight: FontWeight.w600)), subtitle: Text('${visit.outcome} · ${DateFormat('jm').format(DateTime.parse(visit.visitDate).toLocal())}\n${visit.note.isEmpty ? 'No note' : visit.note}'), isThreeLine: true, trailing: SyncStatusBadge(status: visit.syncStatus)));
}
