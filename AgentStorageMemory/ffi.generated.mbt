// Generated FFI declarations by scripts/gen-agent.mjs for AgentStorageMemory. Do not edit.

///|
extern "js" fn ffi_opts_memory_message_delivery_store_options(
  max_stored_value_bytes : @ffi.Js,
) -> @ffi.Js =
  #| (maxStoredValueBytes) => {
  #|   const _o = {};
  #|   if (maxStoredValueBytes !== undefined) _o["maxStoredValueBytes"] = maxStoredValueBytes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent-storage-memory/memory-message-delivery-store")
extern "js" fn ffi_memory_message_delivery_store_layer(
  limits : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "memoryMessageDeliveryStoreLayer"

///|
extern "js" fn ffi_memory_message_delivery_store_live() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-memory/memory-message-delivery-store").then((m) => m.MemoryMessageDeliveryStoreLive)

///|
extern "js" fn ffi_memory_schedule_store_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-memory/memory-schedule-store").then((m) => m.memoryScheduleStoreLayer)

///|
extern "js" fn ffi_memory_schedule_store_live() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-memory/memory-schedule-store").then((m) => m.MemoryScheduleStoreLive)

///|
#module("@yielded/agent-storage-memory/memory-semantic-index")
extern "js" fn ffi_memory_semantic_index_in_memory_semantic_index_layer(
  profile : SemanticMemoryProfile,
  capacity : InMemorySemanticIndexCapacity,
) -> @ffi.Js = "inMemorySemanticIndexLayer"

///|
extern "js" fn ffi_opts_memory_submission_ledger_options(
  resolve_admission_fault : @ffi.Js,
) -> @ffi.Js =
  #| (resolveAdmissionFault) => {
  #|   const _o = {};
  #|   if (resolveAdmissionFault !== undefined) _o["resolveAdmissionFault"] = resolveAdmissionFault;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent-storage-memory/memory-submission-ledger")
extern "js" fn ffi_memory_submission_ledger_layer(options : @ffi.Js) -> @ffi.Js = "memorySubmissionLedgerLayer"

///|
extern "js" fn ffi_memory_submission_ledger_live() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-memory/memory-submission-ledger").then((m) => m.MemorySubmissionLedgerLive)

///|
extern "js" fn ffi_opts_memory_subscription_store_partition(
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
#module("@yielded/agent-storage-memory/memory-subscription-store")
extern "js" fn ffi_memory_subscription_store_layer(
  partition : @ffi.Js,
) -> @ffi.Js = "memorySubscriptionStoreLayer"

///|
extern "js" fn ffi_memory_thread_store_live() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-memory/memory-thread-store").then((m) => m.MemoryThreadStoreLive)

///|
extern "js" fn ffi_opts_memory_thread_store_options(
  max_threads : @ffi.Js,
) -> @ffi.Js =
  #| (maxThreads) => {
  #|   const _o = {};
  #|   if (maxThreads !== undefined) _o["maxThreads"] = maxThreads;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent-storage-memory/memory-thread-store")
extern "js" fn ffi_memory_thread_store_layer(options : @ffi.Js) -> @ffi.Js = "memoryThreadStoreLayer"

///|
extern "js" fn ffi_make_memory_message_delivery_store_limits(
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
