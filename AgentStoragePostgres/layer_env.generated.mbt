// Generated layer environments by scripts/gen-agent.mjs for AgentStoragePostgres. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.SettlementPublisher`, `@Agent.StorageOwner`, `@Agent.SubmissionLedger`, `@Agent.ThreadImport`, `@Agent.ThreadReader`, `@Agent.ThreadStore`.
#warnings("-struct_never_constructed")
pub struct PostgresStorageProvided {
  settlement_publisher : @Effect.Provided[@Agent.SettlementPublisher]
  storage_owner : @Effect.Provided[@Agent.StorageOwner]
  submission_ledger : @Effect.Provided[@Agent.SubmissionLedger]
  thread_import : @Effect.Provided[@Agent.ThreadImport]
  thread_reader : @Effect.Provided[@Agent.ThreadReader]
  thread_store : @Effect.Provided[@Agent.ThreadStore]
}

///|
pub impl @Agent.HasSettlementPublisher for PostgresStorageProvided with fn settlement_publisher_cap(
  self,
) {
  self.settlement_publisher
}

///|
pub impl @Agent.HasStorageOwner for PostgresStorageProvided with fn storage_owner_cap(
  self,
) {
  self.storage_owner
}

///|
pub impl @Agent.HasSubmissionLedger for PostgresStorageProvided with fn submission_ledger_cap(
  self,
) {
  self.submission_ledger
}

///|
pub impl @Agent.HasThreadImport for PostgresStorageProvided with fn thread_import_cap(
  self,
) {
  self.thread_import
}

///|
pub impl @Agent.HasThreadReader for PostgresStorageProvided with fn thread_reader_cap(
  self,
) {
  self.thread_reader
}

///|
pub impl @Agent.HasThreadStore for PostgresStorageProvided with fn thread_store_cap(
  self,
) {
  self.thread_store
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.SettlementPublisher`, `@Agent.StorageOwner`, `@Agent.SubmissionLedger`.
#warnings("-struct_never_constructed")
pub struct PostgresStorageProvided2 {
  settlement_publisher : @Effect.Provided[@Agent.SettlementPublisher]
  storage_owner : @Effect.Provided[@Agent.StorageOwner]
  submission_ledger : @Effect.Provided[@Agent.SubmissionLedger]
}

///|
pub impl @Agent.HasSettlementPublisher for PostgresStorageProvided2 with fn settlement_publisher_cap(
  self,
) {
  self.settlement_publisher
}

///|
pub impl @Agent.HasStorageOwner for PostgresStorageProvided2 with fn storage_owner_cap(
  self,
) {
  self.storage_owner
}

///|
pub impl @Agent.HasSubmissionLedger for PostgresStorageProvided2 with fn submission_ledger_cap(
  self,
) {
  self.submission_ledger
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.StorageOwner`, `@Agent.ThreadImport`, `@Agent.ThreadReader`, `@Agent.ThreadStore`.
#warnings("-struct_never_constructed")
pub struct PostgresStorageProvided3 {
  storage_owner : @Effect.Provided[@Agent.StorageOwner]
  thread_import : @Effect.Provided[@Agent.ThreadImport]
  thread_reader : @Effect.Provided[@Agent.ThreadReader]
  thread_store : @Effect.Provided[@Agent.ThreadStore]
}

///|
pub impl @Agent.HasStorageOwner for PostgresStorageProvided3 with fn storage_owner_cap(
  self,
) {
  self.storage_owner
}

///|
pub impl @Agent.HasThreadImport for PostgresStorageProvided3 with fn thread_import_cap(
  self,
) {
  self.thread_import
}

///|
pub impl @Agent.HasThreadReader for PostgresStorageProvided3 with fn thread_reader_cap(
  self,
) {
  self.thread_reader
}

///|
pub impl @Agent.HasThreadStore for PostgresStorageProvided3 with fn thread_store_cap(
  self,
) {
  self.thread_store
}
