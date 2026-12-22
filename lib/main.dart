import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workmanager/workmanager.dart';
import 'core/database/app_database.dart';
import 'core/network/network_info.dart';
import 'data/repositories/visit_repository_impl.dart';
import 'domain/repositories/visit_repository.dart';
import 'presentation/controllers/visit_cubit.dart';
import 'presentation/screens/today_visits/today_visits_screen.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, input) async {
    WidgetsFlutterBinding.ensureInitialized();
    final network = NetworkInfo();
    final repo = VisitRepositoryImpl(AppDatabase(), network, Dio());
    await repo.syncPending();
    return true;
  });
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final network = NetworkInfo();
  final repository = VisitRepositoryImpl(AppDatabase(), network, Dio());
  try {
    await Workmanager().initialize(callbackDispatcher);
    await Workmanager().registerPeriodicTask('field-visit-sync', 'syncVisits', frequency: const Duration(minutes: 15), existingWorkPolicy: ExistingPeriodicWorkPolicy.keep, constraints: Constraints(networkType: NetworkType.connected));
  } catch (_) {}
  runApp(RepositoryProvider<VisitRepository>.value(value: repository, child: BlocProvider(create: (_) => VisitCubit(repository)..refresh(), child: const FieldVisitApp())));
}

class FieldVisitApp extends StatelessWidget {
  const FieldVisitApp({super.key});
  @override Widget build(BuildContext context) => MaterialApp(title: 'Field Visit Tracker', debugShowCheckedModeBanner: false, theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff176b57))), home: const TodayVisitsScreen());
}
