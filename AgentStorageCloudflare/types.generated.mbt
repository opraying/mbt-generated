// Generated auxiliary types and named string-union enums by scripts/gen-agent.mjs for AgentStorageCloudflare. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type DoMemoryStorageLimits

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type DoMessageDeliveryStoreLimits

///|
/// Construct a `DoMessageDeliveryStoreLimits` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `DoMessageDeliveryStoreLimits`.
pub fn DoMessageDeliveryStoreLimits::make(
  max_pending_per_owner~ : Double,
  max_envelope_bytes~ : Double,
  max_pending_updates_per_owner? : Double,
) -> DoMessageDeliveryStoreLimits {
  ffi_make_do_message_delivery_store_limits(
    @ffi.js(max_pending_per_owner),
    @ffi.js(max_envelope_bytes),
    match max_pending_updates_per_owner {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `DoMessageDeliveryStoreLimits` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn DoMessageDeliveryStoreLimits::from_json(
  json : Json,
) -> DoMessageDeliveryStoreLimits {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type DoScheduleReplaceAlarm

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type DoStorageFailpointHandler

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type DoStorageOptions

///|
/// Construct a `DoStorageOptions` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `DoStorageOptions`.
pub fn DoStorageOptions::make(
  storage~ : DurableObjectStorage,
  observation_poll_interval? : Double,
  max_stored_value_bytes? : Double,
  verify_on_open? : Bool,
  failpoint? : (String) -> @Effect.Effect[
    Unit,
    DoStorageFailpointError,
    @Effect.NoEnv,
  ],
) -> DoStorageOptions {
  ffi_make_do_storage_options(
    @ffi.js(storage),
    match observation_poll_interval {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match max_stored_value_bytes {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match verify_on_open {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match failpoint {
      Some(_cb) =>
        @ffi.js(fn(_fx : @ffi.Js) -> @ffi.Js { @ffi.js(_cb(_fx.cast())) })
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type DoSubscriptionReplaceAlarm

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type DoThreadStoreOptionsHandle

///|
/// Construct a `DoThreadStoreOptionsHandle` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `DoThreadStoreOptionsHandle`.
pub fn DoThreadStoreOptionsHandle::make(
  storage~ : DurableObjectStorage,
) -> DoThreadStoreOptionsHandle {
  ffi_make_do_thread_store_options_handle(@ffi.js(storage)).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type DurableObjectStorage

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type MemoryOwnerAuthorizerRequest

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type MemoryRpcLimits

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type PortProtocolDecodePortRequestResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type PortProtocolDecodePortResponseResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type PortProtocolEncodePortRequestResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type PortProtocolEncodePortResponseResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type PortProtocolInput

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type PortRoutingExecutePortRequestResult

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type PortRoutingMakeLocalSubmissionLookupOut

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type PortRoutingRequest

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type ThreadExport

///|
/// Read the `transferFormat` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-cloudflare/do-thread-store.exportThread` (`transferFormat: "effect-agent/thread-transfer@4"`).
pub fn ThreadExport::transfer_format(self : ThreadExport) -> String {
  ffi_get_thread_export_transfer_format(self)
}

///|
/// Read the `format` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-cloudflare/do-thread-store.exportThread` (`format: string`).
pub fn ThreadExport::format(self : ThreadExport) -> String {
  ffi_get_thread_export_format(self)
}

///|
/// Read the `threadId` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-cloudflare/do-thread-store.exportThread` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn ThreadExport::thread_id(self : ThreadExport) -> String {
  ffi_get_thread_export_thread_id(self)
}

///|
/// Read the `tailSequence` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-cloudflare/do-thread-store.exportThread` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadExport::tail_sequence(self : ThreadExport) -> Double {
  ffi_get_thread_export_tail_sequence(self)
}

///|
/// Read the `fromSequence` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-cloudflare/do-thread-store.exportThread` (`fromSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadExport::from_sequence(self : ThreadExport) -> Double {
  ffi_get_thread_export_from_sequence(self)
}

///|
/// Read the `cursor` field of `ThreadExport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-cloudflare/do-thread-store.exportThread` (`cursor?: string | undefined`).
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
/// - **Extension**: Generated data-record field getter for `@yielded/agent-storage-cloudflare/do-thread-store.exportThread` (`dependencies: readonly (string & Brand<"@effect-agent/thread/RecordId">)[]`).
pub fn ThreadExport::dependencies(self : ThreadExport) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_thread_export_dependencies(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type ThreadExportRequest

///|
/// - **Extension**: Generated opaque handle for `AgentStorageCloudflare`.
#external
pub type ThreadPortTransportRequest

///|
/// Construct a `ThreadPortTransportRequest` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ThreadPortTransportRequest::from_json(
  json : Json,
) -> ThreadPortTransportRequest {
  @ffi.ffi_json_to_js(json).cast()
}
