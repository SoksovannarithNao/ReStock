// To parse this JSON data, do
//
//     final syncOp = syncOpFromJson(jsonString);

import 'dart:convert';

SyncOp syncOpFromJson(String str) => SyncOp.fromJson(json.decode(str));

String syncOpToJson(SyncOp data) => json.encode(data.toJson());

class SyncOp {
    final int? baseVersion;
    final String businessId;
    final String deviceId;
    final String editedAt;
    final String opId;
    final OpType opType;
    final dynamic payload;
    final String recordId;
    final RecordType recordType;

    SyncOp({
        required this.baseVersion,
        required this.businessId,
        required this.deviceId,
        required this.editedAt,
        required this.opId,
        required this.opType,
        required this.payload,
        required this.recordId,
        required this.recordType,
    });

    factory SyncOp.fromJson(Map<String, dynamic> json) => SyncOp(
        baseVersion: json["base_version"],
        businessId: json["business_id"],
        deviceId: json["device_id"],
        editedAt: json["edited_at"],
        opId: json["op_id"],
        opType: opTypeValues.map[json["op_type"]]!,
        payload: json["payload"],
        recordId: json["record_id"],
        recordType: recordTypeValues.map[json["record_type"]]!,
    );

    Map<String, dynamic> toJson() => {
        "base_version": baseVersion,
        "business_id": businessId,
        "device_id": deviceId,
        "edited_at": editedAt,
        "op_id": opId,
        "op_type": opTypeValues.reverse[opType],
        "payload": payload,
        "record_id": recordId,
        "record_type": recordTypeValues.reverse[recordType],
    };
}

enum OpType {
    CREATE,
    DELETE,
    UNDELETE,
    UPDATE
}

final opTypeValues = EnumValues({
    "create": OpType.CREATE,
    "delete": OpType.DELETE,
    "undelete": OpType.UNDELETE,
    "update": OpType.UPDATE
});

enum RecordType {
    CATEGORY,
    CONFLICT_LOG,
    PRODUCT,
    STOCK_MOVEMENT
}

final recordTypeValues = EnumValues({
    "category": RecordType.CATEGORY,
    "conflict_log": RecordType.CONFLICT_LOG,
    "product": RecordType.PRODUCT,
    "stock_movement": RecordType.STOCK_MOVEMENT
});

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
            reverseMap = map.map((k, v) => MapEntry(v, k));
            return reverseMap;
    }
}
