import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../domain/entities/visit.dart';
import '../../controllers/visit_cubit.dart';
import '../../widgets/network_status_badge.dart';
import '../add_visit/add_visit_screen.dart';
import 'widgets/visit_card.dart';
import 'widgets/visit_stat_card.dart';
class TodayVisitsScreen extends StatelessWidget {
  const TodayVisitsScreen({super.key});
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Field Visit Tracker', style: TextStyle(fontWeight: FontWeight.bold)), actions: [const NetworkStatusBadge(), IconButton(tooltip: 'Retry sync', onPressed: () => context.read<VisitCubit>().retry(), icon: const Icon(Icons.sync))]),
    floatingActionButton: FloatingActionButton.extended(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddVisitScreen())).then((_) => context.read<VisitCubit>().refresh()), icon: const Icon(Icons.add), label: const Text('Add Visit')),
    body: BlocBuilder<VisitCubit, List<Visit>>(builder: (context, visits) {
      final synced = visits.where((v) => v.syncStatus == 'synced').length;
      return RefreshIndicator(onRefresh: () => context.read<VisitCubit>().retry(), child: ListView(padding: const EdgeInsets.all(18), children: [
        Text(DateFormat('EEEE, d MMMM yyyy').format(DateTime.now()), style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8), Text("Today's Visits", style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 14), Row(children: [VisitStatCard(title: 'Total', count: visits.length, icon: Icons.storefront), VisitStatCard(title: 'Synced', count: synced, icon: Icons.cloud_done), VisitStatCard(title: 'Pending', count: visits.length - synced, icon: Icons.cloud_upload)]),
        const SizedBox(height: 10),
        if (visits.isEmpty) const Padding(padding: EdgeInsets.only(top: 70), child: Column(children: [Icon(Icons.store_mall_directory_outlined, size: 48), SizedBox(height: 12), Text('No visits recorded today. Add your first shop visit.')])) else ...visits.map((v) => VisitCard(visit: v)),
      ]));
    }),
  );
}
