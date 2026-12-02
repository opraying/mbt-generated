// Generated layer environments by scripts/gen-agent.mjs for Agent. Do not edit.

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `Store`, `SubagentReservations`, `ThreadHistory`.
#warnings("-struct_never_constructed")
pub struct InMemoryProvided {
  store : @Effect.Provided[Store]
  subagent_reservations : @Effect.Provided[SubagentReservations]
  thread_history : @Effect.Provided[ThreadHistory]
}

///|
pub impl HasStore for InMemoryProvided with fn store_cap(self) {
  self.store
}

///|
pub impl HasSubagentReservations for InMemoryProvided with fn subagent_reservations_cap(
  self,
) {
  self.subagent_reservations
}

///|
pub impl HasThreadHistory for InMemoryProvided with fn thread_history_cap(self) {
  self.thread_history
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `MemoryReader`, `MemoryWriter`, `SqlMemoryBatchWriter`.
#warnings("-struct_never_constructed")
pub struct SqlMemoryStoreProvided {
  memory_reader : @Effect.Provided[MemoryReader]
  memory_writer : @Effect.Provided[MemoryWriter]
  sql_memory_batch_writer : @Effect.Provided[SqlMemoryBatchWriter]
}

///|
pub impl HasMemoryReader for SqlMemoryStoreProvided with fn memory_reader_cap(
  self,
) {
  self.memory_reader
}

///|
pub impl HasMemoryWriter for SqlMemoryStoreProvided with fn memory_writer_cap(
  self,
) {
  self.memory_writer
}

///|
pub impl HasSqlMemoryBatchWriter for SqlMemoryStoreProvided with fn sql_memory_batch_writer_cap(
  self,
) {
  self.sql_memory_batch_writer
}

///|
/// Services provided together by one upstream layer.
///
/// - **Extension**: Generated phantom environment for `Store`, `ThreadHistory`.
#warnings("-struct_never_constructed")
pub struct ThreadHistoryProvided {
  store : @Effect.Provided[Store]
  thread_history : @Effect.Provided[ThreadHistory]
}

///|
pub impl HasStore for ThreadHistoryProvided with fn store_cap(self) {
  self.store
}

///|
pub impl HasThreadHistory for ThreadHistoryProvided with fn thread_history_cap(
  self,
) {
  self.thread_history
}
