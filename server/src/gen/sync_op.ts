export interface SyncOp {
    base_version: number | null;
    business_id:  string;
    device_id:    string;
    edited_at:    string;
    op_id:        string;
    op_type:      OpType;
    payload:      unknown;
    record_id:    string;
    record_type:  RecordType;
}

export type OpType = "create" | "update" | "delete" | "undelete";

export type RecordType = "category" | "product" | "stock_movement" | "conflict_log";
