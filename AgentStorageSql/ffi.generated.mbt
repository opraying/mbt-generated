// Generated FFI declarations by scripts/gen-agent.mjs for AgentStorageSql. Do not edit.

///|
#module("@yielded/agent-storage-sql/sql-activity-store")
extern "js" fn ffi_sql_activity_store_make_sql_activity_store(
  transact : SqlActivityStoreTransact,
  initialize_namespace : @ffi.Js,
  namespace_ : @ffi.Js,
) -> @ffi.Js = "makeSqlActivityStore"

///|
fn _gen_try_decode_union_8d6855b2(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ActivityMutationFailure" => {
      let _e : Error = @Agent.ActivityMutationFailure::from_raw(_raw)
      Some(_e)
    }
    "ActivityStoreError" => {
      let _e : Error = @Agent.ActivityStoreError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent-storage-sql/sql-admission-facts")
extern "js" fn ffi_sql_admission_facts_decode_admission_fact(
  row : SqlAdmissionFactsRow,
) -> @ffi.Js = "decodeAdmissionFact"

///|
extern "js" fn ffi_opts_sql_admission_facts_row(
  submission_id : @ffi.Js,
  author : @ffi.Js,
  reason : @ffi.Js,
  requested_at : @ffi.Js,
) -> @ffi.Js =
  #| (submission_id, author, reason, requested_at) => {
  #|   const _o = {};
  #|   if (submission_id !== undefined) _o["submission_id"] = submission_id;
  #|   if (author !== undefined) _o["author"] = author;
  #|   if (reason !== undefined) _o["reason"] = reason;
  #|   if (requested_at !== undefined) _o["requested_at"] = requested_at;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-storage-sql/sql-admission-facts")
extern "js" fn ffi_sql_admission_facts_decode_abort_fact(
  row : @ffi.Js,
) -> @ffi.Js = "decodeAbortFact"

///|
extern "js" fn ffi_opts_sql_admission_facts_row_2(
  submission_id : @ffi.Js,
  tool_call_id : @ffi.Js,
  decision : @ffi.Js,
  resolver : @ffi.Js,
  reason : @ffi.Js,
  decided_at : @ffi.Js,
) -> @ffi.Js =
  #| (submission_id, tool_call_id, decision, resolver, reason, decided_at) => {
  #|   const _o = {};
  #|   if (submission_id !== undefined) _o["submission_id"] = submission_id;
  #|   if (tool_call_id !== undefined) _o["tool_call_id"] = tool_call_id;
  #|   if (decision !== undefined) _o["decision"] = decision;
  #|   if (resolver !== undefined) _o["resolver"] = resolver;
  #|   if (reason !== undefined) _o["reason"] = reason;
  #|   if (decided_at !== undefined) _o["decided_at"] = decided_at;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-storage-sql/sql-admission-facts")
extern "js" fn ffi_sql_admission_facts_decode_approval_fact(
  row : @ffi.Js,
) -> @ffi.Js = "decodeApprovalFact"

///|
extern "js" fn ffi_opts_sql_admission_facts_row_3(
  submission_id : @ffi.Js,
  tool_call_id : @ffi.Js,
  resolution_kind : @ffi.Js,
  author : @ffi.Js,
  reason : @ffi.Js,
  resolution_json : @ffi.Js,
  resolved_at : @ffi.Js,
) -> @ffi.Js =
  #| (submission_id, tool_call_id, resolution_kind, author, reason, resolution_json, resolved_at) => {
  #|   const _o = {};
  #|   if (submission_id !== undefined) _o["submission_id"] = submission_id;
  #|   if (tool_call_id !== undefined) _o["tool_call_id"] = tool_call_id;
  #|   if (resolution_kind !== undefined) _o["resolution_kind"] = resolution_kind;
  #|   if (author !== undefined) _o["author"] = author;
  #|   if (reason !== undefined) _o["reason"] = reason;
  #|   if (resolution_json !== undefined) _o["resolution_json"] = resolution_json;
  #|   if (resolved_at !== undefined) _o["resolved_at"] = resolved_at;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-storage-sql/sql-admission-facts")
extern "js" fn ffi_sql_admission_facts_decode_resolution_fact(
  row : @ffi.Js,
) -> @ffi.Js = "decodeResolutionFact"

///|
#module("@yielded/agent-storage-sql/sql-canonical-storage")
extern "js" fn ffi_sql_canonical_storage_capture_prepared_record_storage(
  input : AppendRequest,
) -> @ffi.Js = "capturePreparedRecordStorage"

///|
#module("@yielded/agent-storage-sql/sql-canonical-storage")
extern "js" fn ffi_sql_canonical_storage_capture_record_storage(
  wire : @ffi.Js,
  json : String,
) -> @ffi.Js = "captureRecordStorage"

///|
#module("@yielded/agent-storage-sql/sql-canonical-storage")
extern "js" fn ffi_sql_canonical_storage_definition_json(
  sql : @ffi.Js,
  namespace_ : @ffi.Js,
  alias_ : @ffi.Js,
) -> @ffi.Js = "definitionJson"

///|
#module("@yielded/agent-storage-sql/sql-canonical-storage")
extern "js" fn ffi_sql_canonical_storage_hot_record_json(
  sql : @ffi.Js,
  namespace_ : @ffi.Js,
  alias_ : @ffi.Js,
) -> @ffi.Js = "hotRecordJson"

///|
#module("@yielded/agent-storage-sql/sql-canonical-storage")
extern "js" fn ffi_sql_canonical_storage_make_canonical_storage(
  namespace_ : @ffi.Js,
) -> @ffi.Js = "makeCanonicalStorage"

///|
#module("@yielded/agent-storage-sql/sql-canonical-storage")
extern "js" fn ffi_sql_canonical_storage_record_batch_id(
  sql : @ffi.Js,
  namespace_ : @ffi.Js,
  alias_ : @ffi.Js,
) -> @ffi.Js = "recordBatchId"

///|
#module("@yielded/agent-storage-sql/sql-canonical-storage")
extern "js" fn ffi_sql_canonical_storage_run_identity(
  sql : @ffi.Js,
  key : @ffi.Js,
  namespace_ : @ffi.Js,
) -> @ffi.Js = "runIdentity"

///|
#module("@yielded/agent-storage-sql/sql-canonical-storage")
extern "js" fn ffi_sql_canonical_storage_run_key(
  sql : @ffi.Js,
  thread : @ffi.Js,
  run : @ffi.Js,
  namespace_ : @ffi.Js,
) -> @ffi.Js = "runKey"

///|
#module("@yielded/agent-storage-sql/sql-canonical-storage")
extern "js" fn ffi_sql_canonical_storage_stored_batch_header(
  sql : @ffi.Js,
  alias_ : @ffi.Js,
) -> @ffi.Js = "storedBatchHeader"

///|
#module("@yielded/agent-storage-sql/sql-journal")
extern "js" fn ffi_sql_journal_make_sql_executions(
  namespace_ : @ffi.Js,
) -> @ffi.Js = "makeSqlExecutions"

///|
#module("@yielded/agent-storage-sql/sql-journal")
extern "js" fn ffi_sql_journal_make_sql_journal(
  options : SqlJournalOptions,
) -> @ffi.Js = "makeSqlJournal"

///|
#module("@yielded/agent-storage-sql/sql-journal")
extern "js" fn ffi_sql_journal_make_sql_journal_kernel(
  options : SqlJournalOptions,
) -> @ffi.Js = "makeSqlJournalKernel"

///|
#module("@yielded/agent-storage-sql/sql-journal")
extern "js" fn ffi_sql_journal_sql_storage_owner(
  sql : @ffi.Js,
  namespace_ : @ffi.Js,
) -> @ffi.Js = "sqlStorageOwner"

///|
extern "js" fn ffi_svc_sql_lifecycle_retainer_retain_many(
  self_ : SqlLifecycleRetainer,
  publications : @ffi.Js,
) -> @ffi.Js =
  #| (self_, publications) => self_.retainMany(publications)

///|
#module("@yielded/agent-storage-sql/sql-lifecycle-publication")
extern "js" fn ffi_sql_lifecycle_publication_make_sql_lifecycle_publication(
  namespace_ : @ffi.Js,
  max_stored_value_bytes : @ffi.Js,
) -> @ffi.Js = "makeSqlLifecyclePublication"

///|
#module("@yielded/agent-storage-sql/sql-message-delivery-store")
extern "js" fn ffi_sql_message_delivery_store_message_delivery_metadata(
  record : SqlMessageDeliveryStoreRecord,
) -> String = "messageDeliveryMetadata"

///|
#module("@yielded/agent-storage-sql/sql-message-delivery-store")
extern "js" fn ffi_sql_message_delivery_store_register_canonical_message_writer(
  owner : StorageOwnerService,
  store : SqlMessageDeliveryStoreStore,
) -> @ffi.Js = "registerCanonicalMessageWriter"

///|
#module("@yielded/agent-storage-sql/sql-message-delivery-store")
extern "js" fn ffi_sql_message_delivery_store_publish_canonical_deliveries(
  records : @ffi.Js,
) -> @ffi.Js = "publishCanonicalDeliveries"

///|
#module("@yielded/agent-storage-sql/sql-message-delivery-store")
extern "js" fn ffi_sql_message_delivery_store_assert_legacy_message_publication_drained(
  namespace_ : @ffi.Js,
) -> @ffi.Js = "assertLegacyMessagePublicationDrained"

///|
#module("@yielded/agent-storage-sql/sql-message-delivery-store")
extern "js" fn ffi_sql_message_delivery_store_backfill_peer_message_retention(
  namespace_ : @ffi.Js,
) -> @ffi.Js = "backfillPeerMessageRetention"

///|
fn _gen_try_decode_union_19f34332(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "MessageDeliveryError" => {
      let _e : Error = @Agent.MessageDeliveryError::from_raw(_raw)
      Some(_e)
    }
    "SqlError" => {
      let _e : Error = @Sql.SqlError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_sql_message_delivery_store_options(
  namespace_ : @ffi.Js,
  max_stored_value_bytes : @ffi.Js,
) -> @ffi.Js =
  #| (opt_namespace, maxStoredValueBytes) => {
  #|   const _o = {};
  #|   if (opt_namespace !== undefined) _o["namespace"] = opt_namespace;
  #|   if (maxStoredValueBytes !== undefined) _o["maxStoredValueBytes"] = maxStoredValueBytes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent-storage-sql/sql-message-delivery-store")
extern "js" fn ffi_sql_message_delivery_store_make_sql_message_delivery_store(
  retained_owner : StorageOwnerService,
  limits : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeSqlMessageDeliveryStore"

///|
#module("@yielded/agent-storage-sql/sql-observation-offset")
extern "js" fn ffi_sql_observation_offset_format_observation_offset(
  offset_prefix : String,
  thread_id : String,
  sequence : Double,
) -> String = "formatObservationOffset"

///|
#module("@yielded/agent-storage-sql/sql-observation-offset")
extern "js" fn ffi_sql_observation_offset_make_observation_offset_parser(
  offset_prefix : String,
  schema_store_error : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> SqlObservationOffsetMakeObservationOffsetParserOut = "makeObservationOffsetParser"

///|
#module("@yielded/agent-storage-sql/sql-run-storage")
extern "js" fn ffi_sql_run_storage_make_sql_run_storage(
  journal_kernel : SqlRunStorageJournalKernel,
  store_options : SqlThreadStoreOptions,
  ledger_options : SqlSubmissionLedgerOptions,
) -> @ffi.Js = "makeSqlRunStorage"

///|
extern "js" fn ffi_svc_sql_schedule_write_transaction_run(
  self_ : SqlScheduleWriteTransaction,
  body : @ffi.Js,
  operation : String,
) -> @ffi.Js =
  #| (self_, body, operation) => self_.run(body, operation)

///|
fn _gen_try_decode_union_1e509b3c(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SqlError" => {
      let _e : Error = @Sql.SqlError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleStorageError" => {
      let _e : Error = @Agent.ScheduleStorageError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleConflict" => {
      let _e : Error = @Agent.ScheduleConflict::from_raw(_raw)
      Some(_e)
    }
    "ScheduleNotFound" => {
      let _e : Error = @Agent.ScheduleNotFound::from_raw(_raw)
      Some(_e)
    }
    "ScheduleCapacityError" => {
      let _e : Error = @Agent.ScheduleCapacityError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleFailpointError" => {
      let _e : Error = @Agent.ScheduleFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent-storage-sql/sql-schedule-store")
extern "js" fn ffi_sql_schedule_store_make_sql_schedule_store(
  namespace_ : @ffi.Js,
  max_stored_json_length : @ffi.Js,
) -> @ffi.Js = "makeSqlScheduleStore"

///|
#module("@yielded/agent-storage-sql/sql-storage")
extern "js" fn ffi_sql_storage_make_row_decoder(
  corruption : (@ffi.Js) -> @ffi.Js,
) -> SqlStorageMakeRowDecoderOut = "makeRowDecoder"

///|
#module("@yielded/agent-storage-sql/sql-storage")
extern "js" fn ffi_sql_storage_make_sql_query(namespace_ : @ffi.Js) -> @ffi.Js = "makeSqlQuery"

///|
extern "js" fn ffi_opts_sql_storage_options(
  begin : @ffi.Js,
  prelude : @ffi.Js,
) -> @ffi.Js =
  #| (begin, prelude) => {
  #|   const _o = {};
  #|   if (begin !== undefined) _o["begin"] = begin;
  #|   if (prelude !== undefined) _o["prelude"] = prelude;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-storage-sql/sql-storage")
extern "js" fn ffi_sql_storage_make_sql_transaction(
  sql : @ffi.Js,
  options : @ffi.Js,
) -> SqlStorageMakeSqlTransactionOut = "makeSqlTransaction"

///|
#module("@yielded/agent-storage-sql/sql-submission-ledger")
extern "js" fn ffi_sql_submission_ledger_make_sql_submission_ledger_kernel(
  journal : SqlJournal,
  options : SqlSubmissionLedgerOptions,
) -> @ffi.Js = "makeSqlSubmissionLedgerKernel"

///|
#module("@yielded/agent-storage-sql/sql-submission-ledger")
extern "js" fn ffi_sql_submission_ledger_make_sql_submission_ledger(
  journal : SqlJournal,
  options : SqlSubmissionLedgerOptions,
) -> @ffi.Js = "makeSqlSubmissionLedger"

///|
#module("@yielded/agent-storage-sql/sql-submission-rows")
extern "js" fn ffi_sql_submission_rows_make_submission_row_fields(
  p_0 : SqlSubmissionRowsT0,
) -> SqlSubmissionRowsMakeSubmissionRowFieldsOut = "makeSubmissionRowFields"

///|
#module("@yielded/agent-storage-sql/sql-subscription-store")
extern "js" fn ffi_sql_subscription_store_backfill_subscription_settlement_observation() -> @ffi.Js = "backfillSubscriptionSettlementObservation"

///|
fn _gen_try_decode_union_c6ce8368(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SqlError" => {
      let _e : Error = @Sql.SqlError::from_raw(_raw)
      Some(_e)
    }
    "SubscriptionError" => {
      let _e : Error = @Agent.SubscriptionError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_sql_subscription_store_partition(
  tenant_id : @ffi.Js,
  address : @ffi.Js,
) -> @ffi.Js =
  #| (tenantId, address) => {
  #|   const _o = {};
  #|   if (tenantId !== undefined) _o["tenantId"] = tenantId;
  #|   if (address !== undefined) _o["address"] = address;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_opts_sql_subscription_store_options(
  namespace_ : @ffi.Js,
  max_stored_json_length : @ffi.Js,
) -> @ffi.Js =
  #| (opt_namespace, maxStoredJsonLength) => {
  #|   const _o = {};
  #|   if (opt_namespace !== undefined) _o["namespace"] = opt_namespace;
  #|   if (maxStoredJsonLength !== undefined) _o["maxStoredJsonLength"] = maxStoredJsonLength;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-storage-sql/sql-subscription-store")
extern "js" fn ffi_sql_subscription_store_make_sql_subscription_store(
  partition : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeSqlSubscriptionStore"

///|
#module("@yielded/agent-storage-sql/sql-thread-archive-range")
extern "js" fn ffi_sql_thread_archive_range_canonical_record_json(
  sql : @ffi.Js,
  namespace_ : @ffi.Js,
  alias_ : @ffi.Js,
) -> @ffi.Js = "canonicalRecordJson"

///|
extern "js" fn ffi_opts_sql_thread_archive_range_batch(
  batch_id : @ffi.Js,
  producer_id : @ffi.Js,
) -> @ffi.Js =
  #| (batchId, producerId) => {
  #|   const _o = {};
  #|   if (batchId !== undefined) _o["batchId"] = batchId;
  #|   if (producerId !== undefined) _o["producerId"] = producerId;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-storage-sql/sql-thread-archive-range")
extern "js" fn ffi_sql_thread_archive_range_canonical_batch_header_json(
  batch : @ffi.Js,
) -> String = "canonicalBatchHeaderJson"

///|
#module("@yielded/agent-storage-sql/sql-thread-archive-range")
extern "js" fn ffi_sql_thread_archive_range_canonical_batch_json(
  sql : @ffi.Js,
  namespace_ : @ffi.Js,
  alias_ : @ffi.Js,
) -> @ffi.Js = "canonicalBatchJson"

///|
#module("@yielded/agent-storage-sql/sql-thread-archive-range")
extern "js" fn ffi_sql_thread_archive_range_canonical_batch_bytes(
  sql : @ffi.Js,
  namespace_ : @ffi.Js,
  alias_ : @ffi.Js,
) -> @ffi.Js = "canonicalBatchBytes"

///|
#module("@yielded/agent-storage-sql/sql-thread-archive-range")
extern "js" fn ffi_sql_thread_archive_range_make_sql_thread_archive_range(
  transactions : SqlArchiveTransactions,
  namespace_ : @ffi.Js,
) -> @ffi.Js = "makeSqlThreadArchiveRange"

///|
#module("@yielded/agent-storage-sql/sql-thread-import")
extern "js" fn ffi_sql_thread_import_make_sql_thread_import(
  options : SqlThreadImportOptions,
) -> @ffi.Js = "makeSqlThreadImport"

///|
#module("@yielded/agent-storage-sql/sql-thread-native-reads")
extern "js" fn ffi_sql_thread_native_reads_canonical_record_metadata(
  record : SqlThreadNativeReadsRecord,
) -> SqlThreadNativeReadsCanonicalRecordMetadataOut = "canonicalRecordMetadata"

///|
#module("@yielded/agent-storage-sql/sql-thread-native-reads")
extern "js" fn ffi_sql_thread_native_reads_canonical_record_pointers(
  record : RecordEnvelope,
) -> SqlThreadNativeReadsCanonicalRecordPointersOut = "canonicalRecordPointers"

///|
extern "js" fn ffi_opts_sql_thread_native_reads_row(
  thread_id : @ffi.Js,
  run_id : @ffi.Js,
  input_sequence : @ffi.Js,
  revision : @ffi.Js,
  checkpoint_json : @ffi.Js,
  last_commit_id : @ffi.Js,
  last_commit_digest : @ffi.Js,
) -> @ffi.Js =
  #| (thread_id, run_id, input_sequence, revision, checkpoint_json, last_commit_id, last_commit_digest) => {
  #|   const _o = {};
  #|   if (thread_id !== undefined) _o["thread_id"] = thread_id;
  #|   if (run_id !== undefined) _o["run_id"] = run_id;
  #|   if (input_sequence !== undefined) _o["input_sequence"] = input_sequence;
  #|   if (revision !== undefined) _o["revision"] = revision;
  #|   if (checkpoint_json !== undefined) _o["checkpoint_json"] = checkpoint_json;
  #|   if (last_commit_id !== undefined) _o["last_commit_id"] = last_commit_id;
  #|   if (last_commit_digest !== undefined) _o["last_commit_digest"] = last_commit_digest;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-storage-sql/sql-thread-native-reads")
extern "js" fn ffi_sql_thread_native_reads_decode_stored_execution(
  row : @ffi.Js,
) -> @ffi.Js = "decodeStoredExecution"

///|
#module("@yielded/agent-storage-sql/sql-thread-native-reads")
extern "js" fn ffi_sql_thread_native_reads_make_execution_read(
  namespace_ : @ffi.Js,
) -> @ffi.Js = "makeExecutionRead"

///|
#module("@yielded/agent-storage-sql/sql-thread-native-reads")
extern "js" fn ffi_sql_thread_native_reads_make_initial_progress_read(
  namespace_ : @ffi.Js,
) -> @ffi.Js = "makeInitialProgressRead"

///|
#module("@yielded/agent-storage-sql/sql-thread-native-reads")
extern "js" fn ffi_sql_thread_native_reads_make_selected_reads(
  envelope : SqlThreadNativeReadsEnvelope,
  namespace_ : @ffi.Js,
) -> @ffi.Js = "makeSelectedReads"

///|
#module("@yielded/agent-storage-sql/sql-thread-native-reads")
extern "js" fn ffi_sql_thread_native_reads_upgrade_execution_checkpoints(
  namespace_ : @ffi.Js,
) -> @ffi.Js = "upgradeExecutionCheckpoints"

///|
#module("@yielded/agent-storage-sql/sql-thread-store")
extern "js" fn ffi_sql_thread_store_sql_commit_intent_digest(
  batch_json : String,
  facts : @ffi.Js,
) -> @ffi.Js = "sqlCommitIntentDigest"

///|
#module("@yielded/agent-storage-sql/sql-thread-store")
extern "js" fn ffi_sql_thread_store_prepare_sql_append(
  request : AppendRequest,
  offset_prefix : String,
) -> @ffi.Js = "prepareSqlAppend"

///|
#module("@yielded/agent-storage-sql/sql-thread-store")
extern "js" fn ffi_sql_thread_store_make_sql_thread_store_kernel(
  journal : SqlJournal,
  options : SqlThreadStoreOptions,
) -> @ffi.Js = "makeSqlThreadStoreKernel"

///|
#module("@yielded/agent-storage-sql/sql-thread-store")
extern "js" fn ffi_sql_thread_store_make_sql_thread_store(
  journal : SqlJournal,
  options : SqlThreadStoreOptions,
) -> @ffi.Js = "makeSqlThreadStore"

///|
#module("@yielded/agent-storage-sql/sql-thread-work")
extern "js" fn ffi_sql_thread_work_create_sql_thread_work_tables(
  namespace_ : @ffi.Js,
) -> @ffi.Js = "createSqlThreadWorkTables"

///|
#module("@yielded/agent-storage-sql/sql-thread-work")
extern "js" fn ffi_sql_thread_work_upgrade_sql_thread_work_index(
  namespace_ : @ffi.Js,
) -> @ffi.Js = "upgradeSqlThreadWorkIndex"

///|
extern "js" fn ffi_opts_sql_thread_work_options(
  namespace_ : @ffi.Js,
) -> @ffi.Js =
  #| (opt_namespace) => {
  #|   const _o = {};
  #|   if (opt_namespace !== undefined) _o["namespace"] = opt_namespace;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent-storage-sql/sql-thread-work")
extern "js" fn ffi_sql_thread_work_make_sql_thread_work(
  options : @ffi.Js,
) -> @ffi.Js = "makeSqlThreadWork"

///|
#module("@yielded/agent-storage-sql/sqlite-layout-inspection")
extern "js" fn ffi_sqlite_layout_inspection_same_sqlite_layout_statement(
  left : String,
  right : String,
) -> Bool = "sameSqliteLayoutStatement"

///|
#module("@yielded/agent-storage-sql/sqlite-layout-inspection")
extern "js" fn ffi_sqlite_layout_inspection_make_sqlite_layout_inspection(
  options : SqliteLayoutInspectionOptions,
) -> SqliteLayoutInspectionMakeSqliteLayoutInspectionOut = "makeSqliteLayoutInspection"

///|
extern "js" fn ffi_make_sql_admission_facts_row(
  submission_id : @ffi.Js,
  thread_id : @ffi.Js,
  receipt_id : @ffi.Js,
  queue_sequence : @ffi.Js,
  principal : @ffi.Js,
  idempotency_key : @ffi.Js,
  agent_id : @ffi.Js,
  agent_digests_json : @ffi.Js,
  deployment_id : @ffi.Js,
  input_json : @ffi.Js,
  input_digest : @ffi.Js,
  created_at : @ffi.Js,
  parent_submission_id : @ffi.Js,
  parent_tool_call_id : @ffi.Js,
  worker_admission_json : @ffi.Js,
  message_admission_json : @ffi.Js,
  admission_group : @ffi.Js,
  admission_fence_json : @ffi.Js,
) -> @ffi.Js =
  #| (submission_id, thread_id, receipt_id, queue_sequence, principal, idempotency_key, agent_id, agent_digests_json, deployment_id, input_json, input_digest, created_at, parent_submission_id, parent_tool_call_id, worker_admission_json, message_admission_json, admission_group, admission_fence_json) => {
  #|   const _o = {};
  #|   if (submission_id !== undefined) _o["submission_id"] = submission_id;
  #|   if (thread_id !== undefined) _o["thread_id"] = thread_id;
  #|   if (receipt_id !== undefined) _o["receipt_id"] = receipt_id;
  #|   if (queue_sequence !== undefined) _o["queue_sequence"] = queue_sequence;
  #|   if (principal !== undefined) _o["principal"] = principal;
  #|   if (idempotency_key !== undefined) _o["idempotency_key"] = idempotency_key;
  #|   if (agent_id !== undefined) _o["agent_id"] = agent_id;
  #|   if (agent_digests_json !== undefined) _o["agent_digests_json"] = agent_digests_json;
  #|   if (deployment_id !== undefined) _o["deployment_id"] = deployment_id;
  #|   if (input_json !== undefined) _o["input_json"] = input_json;
  #|   if (input_digest !== undefined) _o["input_digest"] = input_digest;
  #|   if (created_at !== undefined) _o["created_at"] = created_at;
  #|   if (parent_submission_id !== undefined) _o["parent_submission_id"] = parent_submission_id;
  #|   if (parent_tool_call_id !== undefined) _o["parent_tool_call_id"] = parent_tool_call_id;
  #|   if (worker_admission_json !== undefined) _o["worker_admission_json"] = worker_admission_json;
  #|   if (message_admission_json !== undefined) _o["message_admission_json"] = message_admission_json;
  #|   if (admission_group !== undefined) _o["admission_group"] = admission_group;
  #|   if (admission_fence_json !== undefined) _o["admission_fence_json"] = admission_fence_json;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_sql_message_delivery_store_limits(
  max_pending_per_owner : @ffi.Js,
  max_envelope_bytes : @ffi.Js,
  max_pending_updates_per_owner : @ffi.Js,
) -> @ffi.Js =
  #| (maxPendingPerOwner, maxEnvelopeBytes, maxPendingUpdatesPerOwner) => {
  #|   const _o = {};
  #|   if (maxPendingPerOwner !== undefined) _o["maxPendingPerOwner"] = maxPendingPerOwner;
  #|   if (maxEnvelopeBytes !== undefined) _o["maxEnvelopeBytes"] = maxEnvelopeBytes;
  #|   if (maxPendingUpdatesPerOwner !== undefined) _o["maxPendingUpdatesPerOwner"] = maxPendingUpdatesPerOwner;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_sql_thread_native_reads_record(
  wire : @ffi.Js,
  canonical : @ffi.Js,
) -> @ffi.Js =
  #| (wire, canonical) => {
  #|   const _o = {};
  #|   if (wire !== undefined) _o["wire"] = wire;
  #|   if (canonical !== undefined) _o["canonical"] = canonical;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_get_abort_intent_submission_id(
  self_ : AbortIntent,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_abort_intent_author(self_ : AbortIntent) -> String =
  #| (self_) => self_.author

///|
extern "js" fn ffi_get_abort_intent_reason(self_ : AbortIntent) -> String =
  #| (self_) => self_.reason

///|
extern "js" fn ffi_get_abort_intent_requested_at(
  self_ : AbortIntent,
) -> @ffi.Js =
  #| (self_) => self_.requestedAt

///|
extern "js" fn ffi_get_abort_intent_canonical_record_id(
  self_ : AbortIntent,
) -> @ffi.Js =
  #| (self_) => self_.canonicalRecordId

///|
extern "js" fn ffi_get_approval_decision_intent_submission_id(
  self_ : ApprovalDecisionIntent,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_approval_decision_intent_tool_call_id(
  self_ : ApprovalDecisionIntent,
) -> String =
  #| (self_) => self_.toolCallId

///|
extern "js" fn ffi_get_approval_decision_intent_decision(
  self_ : ApprovalDecisionIntent,
) -> String =
  #| (self_) => self_.decision

///|
extern "js" fn ffi_get_approval_decision_intent_resolver(
  self_ : ApprovalDecisionIntent,
) -> String =
  #| (self_) => self_.resolver

///|
extern "js" fn ffi_get_approval_decision_intent_reason(
  self_ : ApprovalDecisionIntent,
) -> String =
  #| (self_) => self_.reason

///|
extern "js" fn ffi_get_approval_decision_intent_decided_at(
  self_ : ApprovalDecisionIntent,
) -> @ffi.Js =
  #| (self_) => self_.decidedAt

///|
extern "js" fn ffi_get_approval_decision_intent_canonical_record_id(
  self_ : ApprovalDecisionIntent,
) -> @ffi.Js =
  #| (self_) => self_.canonicalRecordId

///|
extern "js" fn ffi_get_execution_checkpoint_operational(
  self_ : ExecutionCheckpoint,
) -> @ffi.Js =
  #| (self_) => self_.operational

///|
extern "js" fn ffi_get_execution_checkpoint_canonical_records(
  self_ : ExecutionCheckpoint,
) -> Double =
  #| (self_) => self_.canonicalRecords

///|
extern "js" fn ffi_get_execution_checkpoint_original_sequence(
  self_ : ExecutionCheckpoint,
) -> Double =
  #| (self_) => self_.originalSequence

///|
extern "js" fn ffi_get_execution_checkpoint_through_sequence(
  self_ : ExecutionCheckpoint,
) -> Double =
  #| (self_) => self_.throughSequence

///|
extern "js" fn ffi_get_execution_checkpoint_batch_id(
  self_ : ExecutionCheckpoint,
) -> String =
  #| (self_) => self_.batchId

///|
extern "js" fn ffi_get_sql_canonical_storage_capture_prepared_record_storage_result_item_record_id(
  self_ : SqlCanonicalStorageCapturePreparedRecordStorageResultItem,
) -> String =
  #| (self_) => self_.recordId

///|
extern "js" fn ffi_get_sql_canonical_storage_capture_prepared_record_storage_result_item_record_json(
  self_ : SqlCanonicalStorageCapturePreparedRecordStorageResultItem,
) -> String =
  #| (self_) => self_.recordJson

///|
extern "js" fn ffi_get_sql_canonical_storage_capture_prepared_record_storage_result_item_record_bytes(
  self_ : SqlCanonicalStorageCapturePreparedRecordStorageResultItem,
) -> Double =
  #| (self_) => self_.recordBytes

///|
extern "js" fn ffi_get_sql_canonical_storage_capture_prepared_record_storage_result_item_canonical(
  self_ : SqlCanonicalStorageCapturePreparedRecordStorageResultItem,
) -> RecordEnvelope =
  #| (self_) => self_.canonical

///|
extern "js" fn ffi_get_sql_canonical_storage_capture_record_storage_result_created_at_json(
  self_ : SqlCanonicalStorageCaptureRecordStorageResult,
) -> String =
  #| (self_) => self_.created_at_json

///|
extern "js" fn ffi_get_sql_canonical_storage_capture_record_storage_result_record_id_json(
  self_ : SqlCanonicalStorageCaptureRecordStorageResult,
) -> String =
  #| (self_) => self_.record_id_json

///|
extern "js" fn ffi_get_sql_canonical_storage_capture_record_storage_result_payload_json(
  self_ : SqlCanonicalStorageCaptureRecordStorageResult,
) -> String =
  #| (self_) => self_.payload_json

///|
extern "js" fn ffi_get_sql_canonical_storage_capture_record_storage_result_envelope_digest(
  self_ : SqlCanonicalStorageCaptureRecordStorageResult,
) -> String =
  #| (self_) => self_.envelope_digest

///|
extern "js" fn ffi_get_sql_run_storage_make_sql_run_storage_result_owner(
  self_ : SqlRunStorageMakeSqlRunStorageResult,
) -> StorageOwnerService =
  #| (self_) => self_.owner

///|
extern "js" fn ffi_get_sql_thread_native_reads_canonical_record_metadata_out_run_ids(
  self_ : SqlThreadNativeReadsCanonicalRecordMetadataOut,
) -> @ffi.Js =
  #| (self_) => self_.runIds

///|
extern "js" fn ffi_get_sql_thread_native_reads_canonical_record_pointers_out_tool_settlements(
  self_ : SqlThreadNativeReadsCanonicalRecordPointersOut,
) -> @ffi.Js =
  #| (self_) => self_.toolSettlements

///|
extern "js" fn ffi_get_sql_thread_native_reads_canonical_record_pointers_out_refusal_reservation(
  self_ : SqlThreadNativeReadsCanonicalRecordPointersOut,
) -> @ffi.Js =
  #| (self_) => self_.refusalReservation

///|
extern "js" fn ffi_get_sql_thread_store_prepare_sql_append_result_thread_id(
  self_ : SqlThreadStorePrepareSqlAppendResult,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_sql_thread_store_prepare_sql_append_result_batch_id(
  self_ : SqlThreadStorePrepareSqlAppendResult,
) -> String =
  #| (self_) => self_.batchId

///|
extern "js" fn ffi_get_sql_thread_store_prepare_sql_append_result_batch_json(
  self_ : SqlThreadStorePrepareSqlAppendResult,
) -> String =
  #| (self_) => self_.batchJson

///|
extern "js" fn ffi_get_sql_thread_store_prepare_sql_append_result_batch_header_json(
  self_ : SqlThreadStorePrepareSqlAppendResult,
) -> String =
  #| (self_) => self_.batchHeaderJson

///|
extern "js" fn ffi_get_sql_thread_store_prepare_sql_append_result_producer_id_json(
  self_ : SqlThreadStorePrepareSqlAppendResult,
) -> String =
  #| (self_) => self_.producerIdJson

///|
extern "js" fn ffi_get_sql_thread_store_prepare_sql_append_result_batch_bytes(
  self_ : SqlThreadStorePrepareSqlAppendResult,
) -> Double =
  #| (self_) => self_.batchBytes

///|
extern "js" fn ffi_get_sql_thread_store_prepare_sql_append_result_expected_tail_sequence(
  self_ : SqlThreadStorePrepareSqlAppendResult,
) -> Double =
  #| (self_) => self_.expectedTailSequence

///|
extern "js" fn ffi_get_sql_thread_store_prepare_sql_append_result_commit_digest(
  self_ : SqlThreadStorePrepareSqlAppendResult,
) -> String =
  #| (self_) => self_.commitDigest

///|
extern "js" fn ffi_get_thread_admission_submission_id(
  self_ : ThreadAdmission,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_thread_admission_receipt_id(
  self_ : ThreadAdmission,
) -> String =
  #| (self_) => self_.receiptId

///|
extern "js" fn ffi_get_thread_admission_queue_sequence(
  self_ : ThreadAdmission,
) -> Double =
  #| (self_) => self_.queueSequence

///|
extern "js" fn ffi_get_thread_admission_created_at(
  self_ : ThreadAdmission,
) -> @ffi.Js =
  #| (self_) => self_.createdAt

///|
extern "js" fn ffi_get_thread_admission_settled_at(
  self_ : ThreadAdmission,
) -> @ffi.Js =
  #| (self_) => self_.settledAt

///|
extern "js" fn ffi_get_thread_admission_thread_id(
  self_ : ThreadAdmission,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_thread_admission_principal(
  self_ : ThreadAdmission,
) -> String =
  #| (self_) => self_.principal

///|
extern "js" fn ffi_get_thread_admission_idempotency_key(
  self_ : ThreadAdmission,
) -> String =
  #| (self_) => self_.idempotencyKey

///|
extern "js" fn ffi_get_thread_admission_agent_id(
  self_ : ThreadAdmission,
) -> String =
  #| (self_) => self_.agentId

///|
extern "js" fn ffi_get_thread_admission_deployment_id(
  self_ : ThreadAdmission,
) -> String =
  #| (self_) => self_.deploymentId

///|
extern "js" fn ffi_get_thread_admission_input_payload(
  self_ : ThreadAdmission,
) -> @ffi.Js =
  #| (self_) => self_.inputPayload

///|
extern "js" fn ffi_get_thread_admission_input_digest(
  self_ : ThreadAdmission,
) -> String =
  #| (self_) => self_.inputDigest

///|
extern "js" fn ffi_get_thread_admission_admission_group(
  self_ : ThreadAdmission,
) -> @ffi.Js =
  #| (self_) => self_.admissionGroup

///|
extern "js" fn ffi_get_unknown_resolution_intent_submission_id(
  self_ : UnknownResolutionIntent,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_unknown_resolution_intent_tool_call_id(
  self_ : UnknownResolutionIntent,
) -> String =
  #| (self_) => self_.toolCallId

///|
extern "js" fn ffi_get_unknown_resolution_intent_author(
  self_ : UnknownResolutionIntent,
) -> String =
  #| (self_) => self_.author

///|
extern "js" fn ffi_get_unknown_resolution_intent_reason(
  self_ : UnknownResolutionIntent,
) -> String =
  #| (self_) => self_.reason

///|
extern "js" fn ffi_get_unknown_resolution_intent_resolved_at(
  self_ : UnknownResolutionIntent,
) -> @ffi.Js =
  #| (self_) => self_.resolvedAt

///|
extern "js" fn ffi_get_unknown_resolution_intent_canonical_record_id(
  self_ : UnknownResolutionIntent,
) -> @ffi.Js =
  #| (self_) => self_.canonicalRecordId
