// Generated auxiliary types and named string-union enums by scripts/gen-agent.mjs for AgentStorageMemory. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AgentStorageMemory`.
#external
pub type InMemorySemanticIndexCapacity

///|
/// - **Extension**: Generated opaque handle for `AgentStorageMemory`.
#external
pub type MemoryMessageDeliveryStoreLimits

///|
/// Construct a `MemoryMessageDeliveryStoreLimits` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `MemoryMessageDeliveryStoreLimits`.
pub fn MemoryMessageDeliveryStoreLimits::make(
  max_pending_per_owner~ : Double,
  max_envelope_bytes~ : Double,
  max_pending_updates_per_owner? : Double,
) -> MemoryMessageDeliveryStoreLimits {
  ffi_make_memory_message_delivery_store_limits(
    @ffi.js(max_pending_per_owner),
    @ffi.js(max_envelope_bytes),
    match max_pending_updates_per_owner {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `MemoryMessageDeliveryStoreLimits` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn MemoryMessageDeliveryStoreLimits::from_json(
  json : Json,
) -> MemoryMessageDeliveryStoreLimits {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AgentStorageMemory`.
#external
pub type SemanticMemoryProfile
