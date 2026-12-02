// Generated auxiliary types and named string-union enums by scripts/gen-agent.mjs for AgentStorageSql. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type AbortIntent

///|
/// Read the `submissionId` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAbortFact` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn AbortIntent::submission_id(self : AbortIntent) -> String {
  ffi_get_abort_intent_submission_id(self)
}

///|
/// Read the `author` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAbortFact` (`author: string`).
pub fn AbortIntent::author(self : AbortIntent) -> String {
  ffi_get_abort_intent_author(self)
}

///|
/// Read the `reason` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAbortFact` (`reason: string`).
pub fn AbortIntent::reason(self : AbortIntent) -> String {
  ffi_get_abort_intent_reason(self)
}

///|
/// Read the `requestedAt` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAbortFact` (`requestedAt: Utc`).
pub fn AbortIntent::requested_at(self : AbortIntent) -> @Data.Utc {
  ffi_get_abort_intent_requested_at(self).cast()
}

///|
/// Read the `canonicalRecordId` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAbortFact` (`canonicalRecordId?: (string & Brand<"@effect-agent/thread/RecordId">) | undefined`).
pub fn AbortIntent::canonical_record_id(self : AbortIntent) -> String? {
  let _jo0 = ffi_get_abort_intent_canonical_record_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type AgentStorageSqlJson

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type AppendRequest

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type ApprovalDecisionIntent

///|
/// Read the `submissionId` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeApprovalFact` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn ApprovalDecisionIntent::submission_id(
  self : ApprovalDecisionIntent,
) -> String {
  ffi_get_approval_decision_intent_submission_id(self)
}

///|
/// Read the `toolCallId` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeApprovalFact` (`toolCallId: string & Brand<"@effect-agent/core/ToolCallId">`).
pub fn ApprovalDecisionIntent::tool_call_id(
  self : ApprovalDecisionIntent,
) -> String {
  ffi_get_approval_decision_intent_tool_call_id(self)
}

///|
/// Read the `decision` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeApprovalFact` (`decision: "approved" | "denied"`).
pub fn ApprovalDecisionIntent::decision(
  self : ApprovalDecisionIntent,
) -> String {
  ffi_get_approval_decision_intent_decision(self)
}

///|
/// Read the `resolver` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeApprovalFact` (`resolver: string`).
pub fn ApprovalDecisionIntent::resolver(
  self : ApprovalDecisionIntent,
) -> String {
  ffi_get_approval_decision_intent_resolver(self)
}

///|
/// Read the `reason` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeApprovalFact` (`reason: string`).
pub fn ApprovalDecisionIntent::reason(self : ApprovalDecisionIntent) -> String {
  ffi_get_approval_decision_intent_reason(self)
}

///|
/// Read the `decidedAt` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeApprovalFact` (`decidedAt: Utc`).
pub fn ApprovalDecisionIntent::decided_at(
  self : ApprovalDecisionIntent,
) -> @Data.Utc {
  ffi_get_approval_decision_intent_decided_at(self).cast()
}

///|
/// Read the `canonicalRecordId` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeApprovalFact` (`canonicalRecordId?: (string & Brand<"@effect-agent/thread/RecordId">) | undefined`).
pub fn ApprovalDecisionIntent::canonical_record_id(
  self : ApprovalDecisionIntent,
) -> String? {
  let _jo0 = ffi_get_approval_decision_intent_canonical_record_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type CorruptionErrorFields

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type ExecutionCheckpoint

///|
/// Read the `operational` field of `ExecutionCheckpoint`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-native-reads.decodeStoredExecution` (`operational: readonly RecordEnvelope[]`).
pub fn ExecutionCheckpoint::operational(
  self : ExecutionCheckpoint,
) -> Array[RecordEnvelope] {
  let _ja0 : FixedArray[RecordEnvelope] = ffi_get_execution_checkpoint_operational(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `canonicalRecords` field of `ExecutionCheckpoint`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-native-reads.decodeStoredExecution` (`canonicalRecords: number`).
pub fn ExecutionCheckpoint::canonical_records(
  self : ExecutionCheckpoint,
) -> Double {
  ffi_get_execution_checkpoint_canonical_records(self)
}

///|
/// Read the `originalSequence` field of `ExecutionCheckpoint`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-native-reads.decodeStoredExecution` (`originalSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ExecutionCheckpoint::original_sequence(
  self : ExecutionCheckpoint,
) -> Double {
  ffi_get_execution_checkpoint_original_sequence(self)
}

///|
/// Read the `throughSequence` field of `ExecutionCheckpoint`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-native-reads.decodeStoredExecution` (`throughSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ExecutionCheckpoint::through_sequence(
  self : ExecutionCheckpoint,
) -> Double {
  ffi_get_execution_checkpoint_through_sequence(self)
}

///|
/// Read the `batchId` field of `ExecutionCheckpoint`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-native-reads.decodeStoredExecution` (`batchId: string & Brand<"@effect-agent/thread/BatchId">`).
pub fn ExecutionCheckpoint::batch_id(self : ExecutionCheckpoint) -> String {
  ffi_get_execution_checkpoint_batch_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type RecordEnvelope

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type ScheduleStoreFailure

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlActivityStoreMakeSqlActivityStoreResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlActivityStoreTransact

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlAdmissionFactsRow

///|
/// Construct a `SqlAdmissionFactsRow` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `SqlAdmissionFactsRow`.
pub fn SqlAdmissionFactsRow::make(
  submission_id~ : String,
  thread_id~ : String,
  receipt_id~ : String,
  queue_sequence~ : Double,
  principal~ : String,
  idempotency_key~ : String,
  agent_id~ : String,
  agent_digests_json~ : String,
  deployment_id~ : String,
  input_json~ : String,
  input_digest~ : String,
  created_at~ : String,
  parent_submission_id~ : String,
  parent_tool_call_id~ : String,
  worker_admission_json~ : String,
  message_admission_json~ : String,
  admission_group~ : String,
  admission_fence_json~ : String,
) -> SqlAdmissionFactsRow {
  ffi_make_sql_admission_facts_row(
    @ffi.js(submission_id),
    @ffi.js(thread_id),
    @ffi.js(receipt_id),
    @ffi.js(queue_sequence),
    @ffi.js(principal),
    @ffi.js(idempotency_key),
    @ffi.js(agent_id),
    @ffi.js(agent_digests_json),
    @ffi.js(deployment_id),
    @ffi.js(input_json),
    @ffi.js(input_digest),
    @ffi.js(created_at),
    @ffi.js(parent_submission_id),
    @ffi.js(parent_tool_call_id),
    @ffi.js(worker_admission_json),
    @ffi.js(message_admission_json),
    @ffi.js(admission_group),
    @ffi.js(admission_fence_json),
  ).cast()
}

///|
/// Construct a `SqlAdmissionFactsRow` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SqlAdmissionFactsRow::from_json(json : Json) -> SqlAdmissionFactsRow {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlArchiveTransactions

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlCanonicalStorageCapturePreparedRecordStorageResultItem

///|
/// Read the `recordId` field of `SqlCanonicalStorageCapturePreparedRecordStorageResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-canonical-storage.capturePreparedRecordStorage` (`recordId: string & Brand<"@effect-agent/thread/RecordId">`).
pub fn SqlCanonicalStorageCapturePreparedRecordStorageResultItem::record_id(
  self : SqlCanonicalStorageCapturePreparedRecordStorageResultItem,
) -> String {
  ffi_get_sql_canonical_storage_capture_prepared_record_storage_result_item_record_id(
    self,
  )
}

///|
/// Read the `recordJson` field of `SqlCanonicalStorageCapturePreparedRecordStorageResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-canonical-storage.capturePreparedRecordStorage` (`recordJson: string`).
pub fn SqlCanonicalStorageCapturePreparedRecordStorageResultItem::record_json(
  self : SqlCanonicalStorageCapturePreparedRecordStorageResultItem,
) -> String {
  ffi_get_sql_canonical_storage_capture_prepared_record_storage_result_item_record_json(
    self,
  )
}

///|
/// Read the `recordBytes` field of `SqlCanonicalStorageCapturePreparedRecordStorageResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-canonical-storage.capturePreparedRecordStorage` (`recordBytes: number`).
pub fn SqlCanonicalStorageCapturePreparedRecordStorageResultItem::record_bytes(
  self : SqlCanonicalStorageCapturePreparedRecordStorageResultItem,
) -> Double {
  ffi_get_sql_canonical_storage_capture_prepared_record_storage_result_item_record_bytes(
    self,
  )
}

///|
/// Read the `canonical` field of `SqlCanonicalStorageCapturePreparedRecordStorageResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-canonical-storage.capturePreparedRecordStorage` (`canonical: RecordEnvelope`).
pub fn SqlCanonicalStorageCapturePreparedRecordStorageResultItem::canonical(
  self : SqlCanonicalStorageCapturePreparedRecordStorageResultItem,
) -> RecordEnvelope {
  ffi_get_sql_canonical_storage_capture_prepared_record_storage_result_item_canonical(
    self,
  )
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlCanonicalStorageCaptureRecordStorageResult

///|
/// Read the `created_at_json` field of `SqlCanonicalStorageCaptureRecordStorageResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-canonical-storage.captureRecordStorage` (`created_at_json: string`).
pub fn SqlCanonicalStorageCaptureRecordStorageResult::created_at_json(
  self : SqlCanonicalStorageCaptureRecordStorageResult,
) -> String {
  ffi_get_sql_canonical_storage_capture_record_storage_result_created_at_json(
    self,
  )
}

///|
/// Read the `record_id_json` field of `SqlCanonicalStorageCaptureRecordStorageResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-canonical-storage.captureRecordStorage` (`record_id_json: string`).
pub fn SqlCanonicalStorageCaptureRecordStorageResult::record_id_json(
  self : SqlCanonicalStorageCaptureRecordStorageResult,
) -> String {
  ffi_get_sql_canonical_storage_capture_record_storage_result_record_id_json(
    self,
  )
}

///|
/// Read the `payload_json` field of `SqlCanonicalStorageCaptureRecordStorageResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-canonical-storage.captureRecordStorage` (`payload_json: string`).
pub fn SqlCanonicalStorageCaptureRecordStorageResult::payload_json(
  self : SqlCanonicalStorageCaptureRecordStorageResult,
) -> String {
  ffi_get_sql_canonical_storage_capture_record_storage_result_payload_json(self)
}

///|
/// Read the `envelope_digest` field of `SqlCanonicalStorageCaptureRecordStorageResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-canonical-storage.captureRecordStorage` (`envelope_digest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SqlCanonicalStorageCaptureRecordStorageResult::envelope_digest(
  self : SqlCanonicalStorageCaptureRecordStorageResult,
) -> String {
  ffi_get_sql_canonical_storage_capture_record_storage_result_envelope_digest(
    self,
  )
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlCanonicalStorageMakeCanonicalStorageResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqliteLayoutInspectionMakeSqliteLayoutInspectionOut

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqliteLayoutInspectionOptions

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlJournal

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlJournalMakeSqlExecutionsResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlJournalMakeSqlJournalKernelResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlJournalMakeSqlJournalResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlJournalOptions

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlLifecyclePublicationInput

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlLifecyclePublicationMakeSqlLifecyclePublicationResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlMessageDeliveryStoreLimits

///|
/// Construct a `SqlMessageDeliveryStoreLimits` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `SqlMessageDeliveryStoreLimits`.
pub fn SqlMessageDeliveryStoreLimits::make(
  max_pending_per_owner~ : Double,
  max_envelope_bytes~ : Double,
  max_pending_updates_per_owner? : Double,
) -> SqlMessageDeliveryStoreLimits {
  ffi_make_sql_message_delivery_store_limits(
    @ffi.js(max_pending_per_owner),
    @ffi.js(max_envelope_bytes),
    match max_pending_updates_per_owner {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `SqlMessageDeliveryStoreLimits` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SqlMessageDeliveryStoreLimits::from_json(
  json : Json,
) -> SqlMessageDeliveryStoreLimits {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlMessageDeliveryStoreMakeSqlMessageDeliveryStoreResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlMessageDeliveryStoreRecord

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlMessageDeliveryStoreRecordsItem

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlMessageDeliveryStoreStore

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlObservationOffsetMakeObservationOffsetParserOut

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlRunStorageJournalKernel

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlRunStorageMakeSqlRunStorageResult

///|
/// Read the `owner` field of `SqlRunStorageMakeSqlRunStorageResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-run-storage.makeSqlRunStorage` (`owner: StorageOwnerService`).
pub fn SqlRunStorageMakeSqlRunStorageResult::owner(
  self : SqlRunStorageMakeSqlRunStorageResult,
) -> StorageOwnerService {
  ffi_get_sql_run_storage_make_sql_run_storage_result_owner(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlScheduleStoreMakeSqlScheduleStoreResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlStorageMakeRowDecoderOut

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlStorageMakeSqlQueryResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlStorageMakeSqlTransactionOut

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlSubmissionLedgerMakeSqlSubmissionLedgerKernelResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlSubmissionLedgerMakeSqlSubmissionLedgerResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlSubmissionLedgerOptions

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlSubmissionRowsMakeSubmissionRowFieldsOut

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlSubmissionRowsT0

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlSubscriptionStoreMakeSqlSubscriptionStoreResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadArchiveRangeMakeSqlThreadArchiveRangeResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadImportMakeSqlThreadImportResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadImportOptions

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadNativeReadsCanonicalRecordMetadataOut

///|
/// Read the `runIds` field of `SqlThreadNativeReadsCanonicalRecordMetadataOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-native-reads.canonicalRecordMetadata` (`runIds: readonly string[]`).
pub fn SqlThreadNativeReadsCanonicalRecordMetadataOut::run_ids(
  self : SqlThreadNativeReadsCanonicalRecordMetadataOut,
) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_sql_thread_native_reads_canonical_record_metadata_out_run_ids(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadNativeReadsCanonicalRecordPointersOut

///|
/// Read the `toolSettlements` field of `SqlThreadNativeReadsCanonicalRecordPointersOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-native-reads.canonicalRecordPointers` (`toolSettlements: string[]`).
pub fn SqlThreadNativeReadsCanonicalRecordPointersOut::tool_settlements(
  self : SqlThreadNativeReadsCanonicalRecordPointersOut,
) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_sql_thread_native_reads_canonical_record_pointers_out_tool_settlements(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `refusalReservation` field of `SqlThreadNativeReadsCanonicalRecordPointersOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-native-reads.canonicalRecordPointers` (`refusalReservation?: string | undefined`).
pub fn SqlThreadNativeReadsCanonicalRecordPointersOut::refusal_reservation(
  self : SqlThreadNativeReadsCanonicalRecordPointersOut,
) -> String? {
  let _jo0 = ffi_get_sql_thread_native_reads_canonical_record_pointers_out_refusal_reservation(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadNativeReadsEnvelope

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadNativeReadsMakeExecutionReadResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadNativeReadsMakeInitialProgressReadResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadNativeReadsMakeSelectedReadsResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadNativeReadsRecord

///|
/// Construct a `SqlThreadNativeReadsRecord` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `SqlThreadNativeReadsRecord`.
pub fn SqlThreadNativeReadsRecord::make(
  wire~ : AgentStorageSqlJson,
  canonical~ : RecordEnvelope,
) -> SqlThreadNativeReadsRecord {
  ffi_make_sql_thread_native_reads_record(@ffi.js(wire), @ffi.js(canonical)).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadStoreMakeSqlThreadStoreKernelResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadStoreMakeSqlThreadStoreResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadStoreOptions

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadStorePrepareSqlAppendResult

///|
/// Read the `threadId` field of `SqlThreadStorePrepareSqlAppendResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-store.prepareSqlAppend` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn SqlThreadStorePrepareSqlAppendResult::thread_id(
  self : SqlThreadStorePrepareSqlAppendResult,
) -> String {
  ffi_get_sql_thread_store_prepare_sql_append_result_thread_id(self)
}

///|
/// Read the `batchId` field of `SqlThreadStorePrepareSqlAppendResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-store.prepareSqlAppend` (`batchId: string & Brand<"@effect-agent/thread/BatchId">`).
pub fn SqlThreadStorePrepareSqlAppendResult::batch_id(
  self : SqlThreadStorePrepareSqlAppendResult,
) -> String {
  ffi_get_sql_thread_store_prepare_sql_append_result_batch_id(self)
}

///|
/// Read the `batchJson` field of `SqlThreadStorePrepareSqlAppendResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-store.prepareSqlAppend` (`batchJson: string`).
pub fn SqlThreadStorePrepareSqlAppendResult::batch_json(
  self : SqlThreadStorePrepareSqlAppendResult,
) -> String {
  ffi_get_sql_thread_store_prepare_sql_append_result_batch_json(self)
}

///|
/// Read the `batchHeaderJson` field of `SqlThreadStorePrepareSqlAppendResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-store.prepareSqlAppend` (`batchHeaderJson: string`).
pub fn SqlThreadStorePrepareSqlAppendResult::batch_header_json(
  self : SqlThreadStorePrepareSqlAppendResult,
) -> String {
  ffi_get_sql_thread_store_prepare_sql_append_result_batch_header_json(self)
}

///|
/// Read the `producerIdJson` field of `SqlThreadStorePrepareSqlAppendResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-store.prepareSqlAppend` (`producerIdJson: string`).
pub fn SqlThreadStorePrepareSqlAppendResult::producer_id_json(
  self : SqlThreadStorePrepareSqlAppendResult,
) -> String {
  ffi_get_sql_thread_store_prepare_sql_append_result_producer_id_json(self)
}

///|
/// Read the `batchBytes` field of `SqlThreadStorePrepareSqlAppendResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-store.prepareSqlAppend` (`batchBytes: number`).
pub fn SqlThreadStorePrepareSqlAppendResult::batch_bytes(
  self : SqlThreadStorePrepareSqlAppendResult,
) -> Double {
  ffi_get_sql_thread_store_prepare_sql_append_result_batch_bytes(self)
}

///|
/// Read the `expectedTailSequence` field of `SqlThreadStorePrepareSqlAppendResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-store.prepareSqlAppend` (`expectedTailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn SqlThreadStorePrepareSqlAppendResult::expected_tail_sequence(
  self : SqlThreadStorePrepareSqlAppendResult,
) -> Double {
  ffi_get_sql_thread_store_prepare_sql_append_result_expected_tail_sequence(
    self,
  )
}

///|
/// Read the `commitDigest` field of `SqlThreadStorePrepareSqlAppendResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-thread-store.prepareSqlAppend` (`commitDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SqlThreadStorePrepareSqlAppendResult::commit_digest(
  self : SqlThreadStorePrepareSqlAppendResult,
) -> String {
  ffi_get_sql_thread_store_prepare_sql_append_result_commit_digest(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type SqlThreadWorkMakeSqlThreadWorkResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type StorageOwnerService

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type ThreadAdmission

///|
/// Read the `submissionId` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn ThreadAdmission::submission_id(self : ThreadAdmission) -> String {
  ffi_get_thread_admission_submission_id(self)
}

///|
/// Read the `receiptId` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`receiptId: string & Brand<"@effect-agent/core/ReceiptId">`).
pub fn ThreadAdmission::receipt_id(self : ThreadAdmission) -> String {
  ffi_get_thread_admission_receipt_id(self)
}

///|
/// Read the `queueSequence` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`queueSequence: number & Brand<"@effect-agent/thread/QueueSequence">`).
pub fn ThreadAdmission::queue_sequence(self : ThreadAdmission) -> Double {
  ffi_get_thread_admission_queue_sequence(self)
}

///|
/// Read the `createdAt` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`createdAt: Utc`).
pub fn ThreadAdmission::created_at(self : ThreadAdmission) -> @Data.Utc {
  ffi_get_thread_admission_created_at(self).cast()
}

///|
/// Read the `settledAt` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`settledAt?: Utc | undefined`).
pub fn ThreadAdmission::settled_at(self : ThreadAdmission) -> @Data.Utc? {
  let _jo0 = ffi_get_thread_admission_settled_at(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `threadId` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn ThreadAdmission::thread_id(self : ThreadAdmission) -> String {
  ffi_get_thread_admission_thread_id(self)
}

///|
/// Read the `principal` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`principal: string & Brand<"@effect-agent/thread/Principal">`).
pub fn ThreadAdmission::principal(self : ThreadAdmission) -> String {
  ffi_get_thread_admission_principal(self)
}

///|
/// Read the `idempotencyKey` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`idempotencyKey: string & Brand<"@effect-agent/thread/IdempotencyKey">`).
pub fn ThreadAdmission::idempotency_key(self : ThreadAdmission) -> String {
  ffi_get_thread_admission_idempotency_key(self)
}

///|
/// Read the `agentId` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`agentId: string & Brand<"@effect-agent/core/AgentId">`).
pub fn ThreadAdmission::agent_id(self : ThreadAdmission) -> String {
  ffi_get_thread_admission_agent_id(self)
}

///|
/// Read the `deploymentId` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`deploymentId: string & Brand<"@effect-agent/thread/DeploymentId">`).
pub fn ThreadAdmission::deployment_id(self : ThreadAdmission) -> String {
  ffi_get_thread_admission_deployment_id(self)
}

///|
/// Read the `inputPayload` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`inputPayload: Json`).
pub fn ThreadAdmission::input_payload(
  self : ThreadAdmission,
) -> AgentStorageSqlJson? {
  let _jo0 = ffi_get_thread_admission_input_payload(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `inputDigest` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`inputDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn ThreadAdmission::input_digest(self : ThreadAdmission) -> String {
  ffi_get_thread_admission_input_digest(self)
}

///|
/// Read the `admissionGroup` field of `ThreadAdmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeAdmissionFact` (`admissionGroup?: string | undefined`).
pub fn ThreadAdmission::admission_group(self : ThreadAdmission) -> String? {
  let _jo0 = ffi_get_thread_admission_admission_group(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSql`.
#external
pub type UnknownResolutionIntent

///|
/// Read the `submissionId` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeResolutionFact` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn UnknownResolutionIntent::submission_id(
  self : UnknownResolutionIntent,
) -> String {
  ffi_get_unknown_resolution_intent_submission_id(self)
}

///|
/// Read the `toolCallId` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeResolutionFact` (`toolCallId: string & Brand<"@effect-agent/core/ToolCallId">`).
pub fn UnknownResolutionIntent::tool_call_id(
  self : UnknownResolutionIntent,
) -> String {
  ffi_get_unknown_resolution_intent_tool_call_id(self)
}

///|
/// Read the `author` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeResolutionFact` (`author: string`).
pub fn UnknownResolutionIntent::author(
  self : UnknownResolutionIntent,
) -> String {
  ffi_get_unknown_resolution_intent_author(self)
}

///|
/// Read the `reason` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeResolutionFact` (`reason: string`).
pub fn UnknownResolutionIntent::reason(
  self : UnknownResolutionIntent,
) -> String {
  ffi_get_unknown_resolution_intent_reason(self)
}

///|
/// Read the `resolvedAt` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeResolutionFact` (`resolvedAt: Utc`).
pub fn UnknownResolutionIntent::resolved_at(
  self : UnknownResolutionIntent,
) -> @Data.Utc {
  ffi_get_unknown_resolution_intent_resolved_at(self).cast()
}

///|
/// Read the `canonicalRecordId` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sql/sql-admission-facts.decodeResolutionFact` (`canonicalRecordId?: (string & Brand<"@effect-agent/thread/RecordId">) | undefined`).
pub fn UnknownResolutionIntent::canonical_record_id(
  self : UnknownResolutionIntent,
) -> String? {
  let _jo0 = ffi_get_unknown_resolution_intent_canonical_record_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}
