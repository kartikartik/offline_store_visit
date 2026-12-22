import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../core/database/app_database.dart';
import '../../core/network/network_info.dart';
import '../../domain/entities/visit.dart';
import '../../domain/repositories/visit_repository.dart';
import '../../services/sync_service.dart';
class VisitRepositoryImpl implements VisitRepository {
  final AppDatabase database;
  final SyncService syncService;
  VisitRepositoryImpl(this.database, NetworkInfo network, Dio dio) : syncService = SyncService(database, dio, network);
  @override Future<List<Visit>> getTodayVisits() async { final now=DateTime.now(); return (await database.allVisits()).where((v)=>DateUtils.isSameDay(DateTime.parse(v.visitDate).toLocal(),now)).toList(); }
  @override Future<void> addVisit(String shopName,String outcome,String note) async { final now=DateTime.now().toUtc().toIso8601String(); await database.save(Visit(id:const Uuid().v4(),shopName:shopName,outcome:outcome,note:note,visitDate:now,syncStatus:'pending',createdAt:now,updatedAt:now)); unawaited(syncService.sync()); }
  @override Future<void> syncPending({bool force=false})=>syncService.sync(force:force);
}
