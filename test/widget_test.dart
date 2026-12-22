import 'package:flutter_test/flutter_test.dart';
import 'package:offline_store_visit/main.dart';

void main() {
  test('visit retains all persistence and retry fields', () {
    final now = DateTime.now().toUtc().toIso8601String();
    final v = Visit(id: 'id-1', shopName: 'Corner Shop', outcome: 'Successful', note: 'Follow up', visitDate: now, syncStatus: 'pending', createdAt: now, updatedAt: now, retryCount: 2, lastError: 'offline');
    final restored = Visit.fromMap(v.toMap());
    expect(restored.id, 'id-1');
    expect(restored.retryCount, 2);
    expect(restored.lastError, 'offline');
    expect(restored.syncStatus, 'pending');
  });
}
