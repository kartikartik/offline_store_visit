import 'dart:async';
import 'package:dio/dio.dart';
import '../core/database/app_database.dart';
import '../core/network/network_info.dart';

class SyncService {
  final AppDatabase database;
  final Dio dio;
  final NetworkInfo network;
  bool _syncing = false;
  SyncService(this.database, this.dio, this.network);
  Future<void> sync({bool force = false}) async {
    if (_syncing || !await network.hasInternet) return;
    _syncing = true;
    try {
      for (final visit in await database.pendingVisits()) {
        const delays = [5, 15, 30, 60, 300];
        final delay = delays[visit.retryCount.clamp(0, delays.length - 1)];
        if (!force && visit.lastSyncAttempt != null && DateTime.now().toUtc().difference(DateTime.parse(visit.lastSyncAttempt!)).inSeconds < delay) continue;
        await database.updateSync(visit.id, status:'syncing', retries:visit.retryCount);
        try {
          final response = await dio.post('https://jsonplaceholder.typicode.com/posts', data:{'id':visit.id,'shop_name':visit.shopName,'outcome':visit.outcome,'note':visit.note,'visit_date':visit.visitDate}, options:Options(sendTimeout:const Duration(seconds:10), receiveTimeout:const Duration(seconds:10)));
          if (response.statusCode == null || response.statusCode! < 200 || response.statusCode! >= 300) throw StateError('Invalid server acknowledgement');
          await database.updateSync(visit.id, status:'synced', retries:visit.retryCount, syncedAt:DateTime.now().toUtc().toIso8601String());
        } catch (error) {
          await database.updateSync(visit.id, status:'pending', retries:visit.retryCount + 1, error:error.toString());
        }
      }
    } finally { _syncing = false; }
  }
}
