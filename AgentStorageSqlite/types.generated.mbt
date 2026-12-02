// Generated auxiliary types and named string-union enums by scripts/gen-agent.mjs for AgentStorageSqlite. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSqlite`.
#external
pub type SqliteMessageDeliveryStoreLimits

///|
/// Construct a `SqliteMessageDeliveryStoreLimits` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `SqliteMessageDeliveryStoreLimits`.
pub fn SqliteMessageDeliveryStoreLimits::make(
  max_pending_per_owner~ : Double,
  max_envelope_bytes~ : Double,
  max_pending_updates_per_owner? : Double,
) -> SqliteMessageDeliveryStoreLimits {
  ffi_make_sqlite_message_delivery_store_limits(
    @ffi.js(max_pending_per_owner),
    @ffi.js(max_envelope_bytes),
    match max_pending_updates_per_owner {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `SqliteMessageDeliveryStoreLimits` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SqliteMessageDeliveryStoreLimits::from_json(
  json : Json,
) -> SqliteMessageDeliveryStoreLimits {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSqlite`.
#external
pub type ThreadExport

///|
/// Read the `transferFormat` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sqlite/sqlite-thread-store.exportThread` (`transferFormat: "effect-agent/thread-transfer@4"`).
pub fn ThreadExport::transfer_format(self : ThreadExport) -> String {
  ffi_get_thread_export_transfer_format(self)
}

///|
/// Read the `format` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sqlite/sqlite-thread-store.exportThread` (`format: string`).
pub fn ThreadExport::format(self : ThreadExport) -> String {
  ffi_get_thread_export_format(self)
}

///|
/// Read the `threadId` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sqlite/sqlite-thread-store.exportThread` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn ThreadExport::thread_id(self : ThreadExport) -> String {
  ffi_get_thread_export_thread_id(self)
}

///|
/// Read the `tailSequence` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sqlite/sqlite-thread-store.exportThread` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadExport::tail_sequence(self : ThreadExport) -> Double {
  ffi_get_thread_export_tail_sequence(self)
}

///|
/// Read the `fromSequence` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sqlite/sqlite-thread-store.exportThread` (`fromSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadExport::from_sequence(self : ThreadExport) -> Double {
  ffi_get_thread_export_from_sequence(self)
}

///|
/// Read the `cursor` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sqlite/sqlite-thread-store.exportThread` (`cursor?: string | undefined`).
pub fn ThreadExport::cursor(self : ThreadExport) -> String? {
  let _jo0 = ffi_get_thread_export_cursor(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `dependencies` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-sqlite/sqlite-thread-store.exportThread` (`dependencies: readonly (string & Brand<"@effect-agent/thread/RecordId">)[]`).
pub fn ThreadExport::dependencies(self : ThreadExport) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_thread_export_dependencies(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageSqlite`.
#external
pub type ThreadExportRequest
