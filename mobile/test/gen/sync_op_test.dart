import 'package:flutter_test/flutter_test.dart';
import 'package:restock/gen/sync_op.dart';

void main() {
  test('a delete op with a null payload round-trips', () {
    final json = {
      'op_id': '0193f3a0-0000-7000-8000-000000000001',
      'business_id': '0193f3a0-0000-7000-8000-000000000002',
      'record_type': 'product',
      'record_id': '0193f3a0-0000-7000-8000-000000000003',
      'op_type': 'delete',
      'base_version': 4,
      'edited_at': '2026-12-17T04:00:00.000Z',
      'device_id': '0193f3a0-0000-7000-8000-000000000004',
      'payload': null,
    };
    final op = SyncOp.fromJson(json);
    expect(op.opType, OpType.DELETE);
    expect(op.payload, isNull);
    expect(op.toJson(), json);
  });
}
