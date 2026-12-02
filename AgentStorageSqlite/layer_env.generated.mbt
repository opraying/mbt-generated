// Generated layer environments by scripts/gen-agent.mjs for AgentStorageSqlite. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.SettlementPublisher`, `@Agent.StorageOwner`, `@Agent.SubmissionLedger`.
#warnings("-struct_never_constructed")
pub struct SqliteSubmissionLedgerProvided {
  settlement_publisher : @Effect.Provided[@Agent.SettlementPublisher]
  storage_owner : @Effect.Provided[@Agent.StorageOwner]
  submission_ledger : @Effect.Provided[@Agent.SubmissionLedger]
}

///|
pub impl @Agent.HasSettlementPublisher for SqliteSubmissionLedgerProvided with fn settlement_publisher_cap(
  self,
) {
  self.settlement_publisher
}

///|
pub impl @Agent.HasStorageOwner for SqliteSubmissionLedgerProvided with fn storage_owner_cap(
  self,
) {
  self.storage_owner
}

///|
pub impl @Agent.HasSubmissionLedger for SqliteSubmissionLedgerProvided with fn submission_ledger_cap(
  self,
) {
  self.submission_ledger
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.StorageOwner`, `@Agent.ThreadImport`, `@Agent.ThreadReader`, `@Agent.ThreadStore`.
#warnings("-struct_never_constructed")
pub struct SqliteThreadStoreProvided {
  storage_owner : @Effect.Provided[@Agent.StorageOwner]
  thread_import : @Effect.Provided[@Agent.ThreadImport]
  thread_reader : @Effect.Provided[@Agent.ThreadReader]
  thread_store : @Effect.Provided[@Agent.ThreadStore]
}

///|
pub impl @Agent.HasStorageOwner for SqliteThreadStoreProvided with fn storage_owner_cap(
  self,
) {
  self.storage_owner
}

///|
pub impl @Agent.HasThreadImport for SqliteThreadStoreProvided with fn thread_import_cap(
  self,
) {
  self.thread_import
}

///|
pub impl @Agent.HasThreadReader for SqliteThreadStoreProvided with fn thread_reader_cap(
  self,
) {
  self.thread_reader
}

///|
pub impl @Agent.HasThreadStore for SqliteThreadStoreProvided with fn thread_store_cap(
  self,
) {
  self.thread_store
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.RunStorage`, `@Agent.SettlementPublisher`, `@Agent.StorageOwner`, `@Agent.SubmissionLedger`, `@Agent.ThreadImport`, `@Agent.ThreadReader`, `@Agent.ThreadStore`.
#warnings("-struct_never_constructed")
pub struct SqliteThreadStoreProvided2 {
  run_storage : @Effect.Provided[@Agent.RunStorage]
  settlement_publisher : @Effect.Provided[@Agent.SettlementPublisher]
  storage_owner : @Effect.Provided[@Agent.StorageOwner]
  submission_ledger : @Effect.Provided[@Agent.SubmissionLedger]
  thread_import : @Effect.Provided[@Agent.ThreadImport]
  thread_reader : @Effect.Provided[@Agent.ThreadReader]
  thread_store : @Effect.Provided[@Agent.ThreadStore]
}

///|
pub impl @Agent.HasRunStorage for SqliteThreadStoreProvided2 with fn run_storage_cap(
  self,
) {
  self.run_storage
}

///|
pub impl @Agent.HasSettlementPublisher for SqliteThreadStoreProvided2 with fn settlement_publisher_cap(
  self,
) {
  self.settlement_publisher
}

///|
pub impl @Agent.HasStorageOwner for SqliteThreadStoreProvided2 with fn storage_owner_cap(
  self,
) {
  self.storage_owner
}

///|
pub impl @Agent.HasSubmissionLedger for SqliteThreadStoreProvided2 with fn submission_ledger_cap(
  self,
) {
  self.submission_ledger
}

///|
pub impl @Agent.HasThreadImport for SqliteThreadStoreProvided2 with fn thread_import_cap(
  self,
) {
  self.thread_import
}

///|
pub impl @Agent.HasThreadReader for SqliteThreadStoreProvided2 with fn thread_reader_cap(
  self,
) {
  self.thread_reader
}

///|
pub impl @Agent.HasThreadStore for SqliteThreadStoreProvided2 with fn thread_store_cap(
  self,
) {
  self.thread_store
}
