// Generated layer environments by scripts/gen-agent.mjs for AgentStorageMemory. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.SettlementPublisher`, `@Agent.SubmissionLedger`.
#warnings("-struct_never_constructed")
pub struct MemorySubmissionLedgerProvided {
  settlement_publisher : @Effect.Provided[@Agent.SettlementPublisher]
  submission_ledger : @Effect.Provided[@Agent.SubmissionLedger]
}

///|
pub impl @Agent.HasSettlementPublisher for MemorySubmissionLedgerProvided with fn settlement_publisher_cap(
  self,
) {
  self.settlement_publisher
}

///|
pub impl @Agent.HasSubmissionLedger for MemorySubmissionLedgerProvided with fn submission_ledger_cap(
  self,
) {
  self.submission_ledger
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.StorageOwner`, `@Agent.ThreadImport`, `@Agent.ThreadReader`, `@Agent.ThreadStore`.
#warnings("-struct_never_constructed")
pub struct MemoryThreadStoreProvided {
  storage_owner : @Effect.Provided[@Agent.StorageOwner]
  thread_import : @Effect.Provided[@Agent.ThreadImport]
  thread_reader : @Effect.Provided[@Agent.ThreadReader]
  thread_store : @Effect.Provided[@Agent.ThreadStore]
}

///|
pub impl @Agent.HasStorageOwner for MemoryThreadStoreProvided with fn storage_owner_cap(
  self,
) {
  self.storage_owner
}

///|
pub impl @Agent.HasThreadImport for MemoryThreadStoreProvided with fn thread_import_cap(
  self,
) {
  self.thread_import
}

///|
pub impl @Agent.HasThreadReader for MemoryThreadStoreProvided with fn thread_reader_cap(
  self,
) {
  self.thread_reader
}

///|
pub impl @Agent.HasThreadStore for MemoryThreadStoreProvided with fn thread_store_cap(
  self,
) {
  self.thread_store
}
