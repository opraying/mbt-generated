// Generated layer environments by scripts/gen-agent.mjs for AgentStorageCloudflare. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.MemoryReader`, `@Agent.MemoryWriter`, `@Agent.SqlMemoryBatchWriter`.
#warnings("-struct_never_constructed")
pub struct DoMemoryStoreProvided {
  memory_reader : @Effect.Provided[@Agent.MemoryReader]
  memory_writer : @Effect.Provided[@Agent.MemoryWriter]
  sql_memory_batch_writer : @Effect.Provided[@Agent.SqlMemoryBatchWriter]
}

///|
pub impl @Agent.HasMemoryReader for DoMemoryStoreProvided with fn memory_reader_cap(
  self,
) {
  self.memory_reader
}

///|
pub impl @Agent.HasMemoryWriter for DoMemoryStoreProvided with fn memory_writer_cap(
  self,
) {
  self.memory_writer
}

///|
pub impl @Agent.HasSqlMemoryBatchWriter for DoMemoryStoreProvided with fn sql_memory_batch_writer_cap(
  self,
) {
  self.sql_memory_batch_writer
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `DoScheduleAlarmControl`, `@Agent.ScheduleStore`.
#warnings("-struct_never_constructed")
pub struct DoScheduleStoreProvided {
  do_schedule_alarm_control : @Effect.Provided[DoScheduleAlarmControl]
  schedule_store : @Effect.Provided[@Agent.ScheduleStore]
}

///|
pub impl HasDoScheduleAlarmControl for DoScheduleStoreProvided with fn do_schedule_alarm_control_cap(
  self,
) {
  self.do_schedule_alarm_control
}

///|
pub impl @Agent.HasScheduleStore for DoScheduleStoreProvided with fn schedule_store_cap(
  self,
) {
  self.schedule_store
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.SettlementPublisher`, `@Agent.StorageOwner`, `@Agent.SubmissionLedger`.
#warnings("-struct_never_constructed")
pub struct DoSubmissionLedgerProvided {
  settlement_publisher : @Effect.Provided[@Agent.SettlementPublisher]
  storage_owner : @Effect.Provided[@Agent.StorageOwner]
  submission_ledger : @Effect.Provided[@Agent.SubmissionLedger]
}

///|
pub impl @Agent.HasSettlementPublisher for DoSubmissionLedgerProvided with fn settlement_publisher_cap(
  self,
) {
  self.settlement_publisher
}

///|
pub impl @Agent.HasStorageOwner for DoSubmissionLedgerProvided with fn storage_owner_cap(
  self,
) {
  self.storage_owner
}

///|
pub impl @Agent.HasSubmissionLedger for DoSubmissionLedgerProvided with fn submission_ledger_cap(
  self,
) {
  self.submission_ledger
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `DoSubscriptionAlarmControl`, `@Agent.SubscriptionStore`.
#warnings("-struct_never_constructed")
pub struct DoSubscriptionStoreProvided {
  do_subscription_alarm_control : @Effect.Provided[DoSubscriptionAlarmControl]
  subscription_store : @Effect.Provided[@Agent.SubscriptionStore]
}

///|
pub impl HasDoSubscriptionAlarmControl for DoSubscriptionStoreProvided with fn do_subscription_alarm_control_cap(
  self,
) {
  self.do_subscription_alarm_control
}

///|
pub impl @Agent.HasSubscriptionStore for DoSubscriptionStoreProvided with fn subscription_store_cap(
  self,
) {
  self.subscription_store
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.StorageOwner`, `@Agent.ThreadImport`, `@Agent.ThreadReader`, `@Agent.ThreadStore`.
#warnings("-struct_never_constructed")
pub struct DoThreadStoreProvided {
  storage_owner : @Effect.Provided[@Agent.StorageOwner]
  thread_import : @Effect.Provided[@Agent.ThreadImport]
  thread_reader : @Effect.Provided[@Agent.ThreadReader]
  thread_store : @Effect.Provided[@Agent.ThreadStore]
}

///|
pub impl @Agent.HasStorageOwner for DoThreadStoreProvided with fn storage_owner_cap(
  self,
) {
  self.storage_owner
}

///|
pub impl @Agent.HasThreadImport for DoThreadStoreProvided with fn thread_import_cap(
  self,
) {
  self.thread_import
}

///|
pub impl @Agent.HasThreadReader for DoThreadStoreProvided with fn thread_reader_cap(
  self,
) {
  self.thread_reader
}

///|
pub impl @Agent.HasThreadStore for DoThreadStoreProvided with fn thread_store_cap(
  self,
) {
  self.thread_store
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `@Agent.ThreadReader`, `@Agent.ThreadStore`.
#warnings("-struct_never_constructed")
pub struct PortRoutingProvided {
  thread_reader : @Effect.Provided[@Agent.ThreadReader]
  thread_store : @Effect.Provided[@Agent.ThreadStore]
}

///|
pub impl @Agent.HasThreadReader for PortRoutingProvided with fn thread_reader_cap(
  self,
) {
  self.thread_reader
}

///|
pub impl @Agent.HasThreadStore for PortRoutingProvided with fn thread_store_cap(
  self,
) {
  self.thread_store
}
