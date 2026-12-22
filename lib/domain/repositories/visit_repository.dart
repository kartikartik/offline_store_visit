import '../entities/visit.dart';
abstract interface class VisitRepository {
  Future<List<Visit>> getTodayVisits();
  Future<void> addVisit(String shopName, String outcome, String note);
  Future<void> syncPending({bool force = false});
}
