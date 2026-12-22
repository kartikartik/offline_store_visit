import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/visit.dart';
import '../../domain/repositories/visit_repository.dart';
class VisitCubit extends Cubit<List<Visit>> {
  final VisitRepository repository;
  VisitCubit(this.repository):super(const []);
  Future<void> refresh() async { emit(await repository.getTodayVisits()); }
  Future<void> add(String shop,String outcome,String note) async {
    // Once addVisit completes, SQLite has committed the row. A later refresh
    // error must not tell the form that the saved visit was lost.
    await repository.addVisit(shop,outcome,note);
    try { await refresh(); } catch (_) { /* dashboard can refresh on return */ }
  }
  Future<void> retry() async { await repository.syncPending(force:true); await refresh(); }
}
