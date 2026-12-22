class Visit {
  final String id, shopName, outcome, note, visitDate, syncStatus, createdAt, updatedAt;
  final int retryCount;
  final String? lastSyncAttempt, syncedAt, lastError;
  const Visit({required this.id, required this.shopName, required this.outcome, required this.note, required this.visitDate, required this.syncStatus, required this.createdAt, required this.updatedAt, this.retryCount = 0, this.lastSyncAttempt, this.syncedAt, this.lastError});
  factory Visit.fromMap(Map<String, Object?> m) => Visit(id:m['id'] as String, shopName:m['shop_name'] as String, outcome:m['outcome'] as String, note:(m['note'] as String?) ?? '', visitDate:m['visit_date'] as String, syncStatus:m['sync_status'] as String, createdAt:m['created_at'] as String, updatedAt:m['updated_at'] as String, retryCount:(m['retry_count'] as int?) ?? 0, lastSyncAttempt:m['last_sync_attempt'] as String?, syncedAt:m['synced_at'] as String?, lastError:m['last_error'] as String?);
  Map<String,Object?> toMap()=>{'id':id,'shop_name':shopName,'outcome':outcome,'note':note,'visit_date':visitDate,'sync_status':syncStatus,'retry_count':retryCount,'last_sync_attempt':lastSyncAttempt,'created_at':createdAt,'updated_at':updatedAt,'synced_at':syncedAt,'last_error':lastError};
}
