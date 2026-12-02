// Generated FFI declarations by scripts/gen-agent.mjs for AgentStorageCloudflare. Do not edit.

///|
#module("@yielded/agent-storage-cloudflare/do-memory-store")
extern "js" fn ffi_do_memory_store_layer_with_failpoints(
  storage : DurableObjectStorage,
  limits : @ffi.Js,
) -> @ffi.Js = "doMemoryStoreLayerWithFailpoints"

///|
fn _gen_try_decode_union_a99349d2(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "MemoryStorageError" => {
      let _e : Error = @Agent.MemoryStorageError::from_raw(_raw)
      Some(_e)
    }
    "MemoryMutationFailure" => {
      let _e : Error = @Agent.MemoryMutationFailure::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent-storage-cloudflare/do-memory-store")
extern "js" fn ffi_do_memory_store_layer(
  storage : DurableObjectStorage,
  limits : @ffi.Js,
) -> @ffi.Js = "doMemoryStoreLayer"

///|
#module("@yielded/agent-storage-cloudflare/do-message-delivery-store")
extern "js" fn ffi_do_message_delivery_store_layer(limits : @ffi.Js) -> @ffi.Js = "doMessageDeliveryStoreLayer"

///|
fn _gen_try_decode_union_2eb2ee26(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "DoStorageCompatibilityError" => {
      let _e : Error = DoStorageCompatibilityError::from_raw(_raw)
      Some(_e)
    }
    "DoStorageCorruptionError" => {
      let _e : Error = DoStorageCorruptionError::from_raw(_raw)
      Some(_e)
    }
    "DoStorageError" => {
      let _e : Error = DoStorageError::from_raw(_raw)
      Some(_e)
    }
    "MessageDeliveryError" => {
      let _e : Error = @Agent.MessageDeliveryError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_do_schedule_transaction_run(
  self_ : DoScheduleTransaction,
  body : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, body) => self_.run(body)

///|
fn _gen_try_decode_union_d549455a(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ScheduleStorageError" => {
      let _e : Error = @Agent.ScheduleStorageError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_do_schedule_alarm_control_prearm(
  self_ : DoScheduleAlarmControl,
  deadline_at_millis : Double,
) -> @ffi.Js =
  #| (self_, deadlineAtMillis) => self_.prearm(deadlineAtMillis)

///|
fn _gen_try_decode_union_ab098159(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ScheduleFailpointError" => {
      let _e : Error = @Agent.ScheduleFailpointError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleStorageError" => {
      let _e : Error = @Agent.ScheduleStorageError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_do_schedule_store_schedule_store_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-cloudflare/do-schedule-store").then((m) => m.scheduleStoreLayer)

///|
#module("@yielded/agent-storage-cloudflare/do-storage-failpoint")
extern "js" fn ffi_do_storage_failpoint_is_default_do_storage_failpoint(
  handler : DoStorageFailpointHandler,
) -> Bool = "isDefaultDoStorageFailpoint"

///|
extern "js" fn ffi_svc_do_storage_failpoint_hit(
  self_ : DoStorageFailpoint,
  location : String,
) -> @ffi.Js =
  #| (self_, location) => self_.hit(location)

///|
extern "js" fn ffi_do_submission_ledger_submission_ledger_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-cloudflare/do-submission-ledger").then((m) => m.submissionLedgerLayer)

///|
fn _gen_try_decode_union_c02841fd(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "DoStorageCompatibilityError" => {
      let _e : Error = DoStorageCompatibilityError::from_raw(_raw)
      Some(_e)
    }
    "DoStorageCorruptionError" => {
      let _e : Error = DoStorageCorruptionError::from_raw(_raw)
      Some(_e)
    }
    "DoStorageError" => {
      let _e : Error = DoStorageError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent-storage-cloudflare/do-submission-ledger")
extern "js" fn ffi_do_submission_ledger_ledger_layer(
  options : DoStorageOptions,
) -> @ffi.Js = "ledgerLayer"

///|
extern "js" fn ffi_svc_do_subscription_transaction_run(
  self_ : DoSubscriptionTransaction,
  body : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, body) => self_.run(body)

///|
fn _gen_try_decode_union_b3fb7ab4(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SubscriptionError" => {
      let _e : Error = @Agent.SubscriptionError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_do_subscription_alarm_control_prearm(
  self_ : DoSubscriptionAlarmControl,
  deadline_at_millis : Double,
) -> @ffi.Js =
  #| (self_, deadlineAtMillis) => self_.prearm(deadlineAtMillis)

///|
fn _gen_try_decode_union_13a2fe88(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SubscriptionError" => {
      let _e : Error = @Agent.SubscriptionError::from_raw(_raw)
      Some(_e)
    }
    "SubscriptionFailpointError" => {
      let _e : Error = @Agent.SubscriptionFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_do_subscription_store_partition(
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
#module("@yielded/agent-storage-cloudflare/do-subscription-store")
extern "js" fn ffi_do_subscription_store_layer(partition : @ffi.Js) -> @ffi.Js = "doSubscriptionStoreLayer"

///|
#module("@yielded/agent-storage-cloudflare/do-thread-store")
extern "js" fn ffi_do_thread_store_export_thread(
  options : DoThreadStoreOptionsHandle,
  request : ThreadExportRequest,
) -> @ffi.Js = "exportThread"

///|
fn _gen_try_decode_union_b1ea91b2(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "DoStorageCompatibilityError" => {
      let _e : Error = DoStorageCompatibilityError::from_raw(_raw)
      Some(_e)
    }
    "DoStorageCorruptionError" => {
      let _e : Error = DoStorageCorruptionError::from_raw(_raw)
      Some(_e)
    }
    "DoStorageError" => {
      let _e : Error = DoStorageError::from_raw(_raw)
      Some(_e)
    }
    "ThreadExportRejected" => {
      let _e : Error = @Agent.ThreadExportRejected::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = @Agent.ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = @Agent.ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent-storage-cloudflare/do-thread-store")
extern "js" fn ffi_do_thread_store_invalidate(
  storage : DurableObjectStorage,
) -> @ffi.Js = "invalidate"

///|
extern "js" fn ffi_do_thread_store_journal_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-cloudflare/do-thread-store").then((m) => m.journalLayer)

///|
#module("@yielded/agent-storage-cloudflare/do-thread-store")
extern "js" fn ffi_do_thread_store_layer(options : DoStorageOptions) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_do_thread_store_sql_owner_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-cloudflare/do-thread-store").then((m) => m.sqlOwnerLayer)

///|
#module("@yielded/agent-storage-cloudflare/do-thread-store")
extern "js" fn ffi_do_thread_store_storage_config_layer(
  options : DoStorageOptions,
) -> @ffi.Js = "storageConfigLayer"

///|
#module("@yielded/agent-storage-cloudflare/do-thread-store")
extern "js" fn ffi_do_thread_store_storage_failpoint_layer(
  options : DoStorageOptions,
) -> @ffi.Js = "storageFailpointLayer"

///|
extern "js" fn ffi_do_thread_store_thread_store_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-cloudflare/do-thread-store").then((m) => m.threadStoreLayer)

///|
extern "js" fn ffi_svc_memory_owner_authorizer_authorize(
  self_ : MemoryOwnerAuthorizer,
  request : MemoryOwnerAuthorizerRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.authorize(request)

///|
#module("@yielded/agent-storage-cloudflare/memory-protocol")
extern "js" fn ffi_memory_protocol_memory_wire_bytes(text : String) -> Double = "memoryWireBytes"

///|
#module("@yielded/agent-storage-cloudflare/memory-protocol")
extern "js" fn ffi_memory_protocol_decode_memory_wire(
  schema : @ffi.Js,
  raw : @ffi.Js,
  max_bytes : Double,
) -> @ffi.Js = "decodeMemoryWire"

///|
#module("@yielded/agent-storage-cloudflare/memory-protocol")
extern "js" fn ffi_memory_protocol_encode_memory_wire(
  schema : @ffi.Js,
  value : @ffi.Js,
  max_bytes : Double,
) -> @ffi.Js = "encodeMemoryWire"

///|
#module("@yielded/agent-storage-cloudflare/memory-protocol")
extern "js" fn ffi_memory_protocol_handle_memory_owner_request(
  raw : @ffi.Js,
  limits : @ffi.Js,
) -> @ffi.Js = "handleMemoryOwnerRequest"

///|
#module("@yielded/agent-storage-cloudflare/port-protocol")
extern "js" fn ffi_port_protocol_bound_port_diagnostic(
  value : String,
) -> String = "boundPortDiagnostic"

///|
extern "js" fn ffi_opts_port_protocol_options(
  errors : @ffi.Js,
  on_excess_property : @ffi.Js,
  disable_checks : @ffi.Js,
  concurrency : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (errors, onExcessProperty, disableChecks, concurrency, reportInput) => {
  #|   const _o = {};
  #|   if (errors !== undefined) _o["errors"] = errors;
  #|   if (onExcessProperty !== undefined) _o["onExcessProperty"] = onExcessProperty;
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent-storage-cloudflare/port-protocol")
extern "js" fn ffi_port_protocol_encode_port_request(
  input : PortProtocolInput,
  options : @ffi.Js,
) -> @ffi.Js = "encodePortRequest"

///|
#module("@yielded/agent-storage-cloudflare/port-protocol")
extern "js" fn ffi_port_protocol_decode_port_request(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodePortRequest"

///|
#module("@yielded/agent-storage-cloudflare/port-protocol")
extern "js" fn ffi_port_protocol_encode_port_response(
  input : PortProtocolInput,
  options : @ffi.Js,
) -> @ffi.Js = "encodePortResponse"

///|
#module("@yielded/agent-storage-cloudflare/port-protocol")
extern "js" fn ffi_port_protocol_decode_port_response(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodePortResponse"

///|
#module("@yielded/agent-storage-cloudflare/port-routing")
extern "js" fn ffi_port_routing_port_transport_failure(
  target : String,
  cause : @ffi.Js,
) -> @ffi.Js = "portTransportFailure"

///|
extern "js" fn ffi_svc_thread_port_transport_call(
  self_ : ThreadPortTransport,
  thread_id : String,
  request : ThreadPortTransportRequest,
) -> @ffi.Js =
  #| (self_, threadId, request) => self_.call(threadId, request)

///|
extern "js" fn ffi_opts_port_routing_options(
  owns_thread : (@ffi.Js) -> Bool,
) -> @ffi.Js =
  #| (ownsThread) => {
  #|   const _o = {};
  #|   if (ownsThread !== undefined) _o["ownsThread"] = ownsThread;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-storage-cloudflare/port-routing")
extern "js" fn ffi_port_routing_make_local_submission_lookup(
  options : @ffi.Js,
) -> PortRoutingMakeLocalSubmissionLookupOut = "makeLocalSubmissionLookup"

///|
#module("@yielded/agent-storage-cloudflare/port-routing")
extern "js" fn ffi_port_routing_routed_settlement_publisher_layer(
  options : @ffi.Js,
) -> @ffi.Js = "routedSettlementPublisherLayer"

///|
#module("@yielded/agent-storage-cloudflare/port-routing")
extern "js" fn ffi_port_routing_routed_submission_ledger_layer(
  options : @ffi.Js,
) -> @ffi.Js = "routedSubmissionLedgerLayer"

///|
#module("@yielded/agent-storage-cloudflare/port-routing")
extern "js" fn ffi_port_routing_routed_thread_store_layer(
  options : @ffi.Js,
) -> @ffi.Js = "routedThreadStoreLayer"

///|
#module("@yielded/agent-storage-cloudflare/port-routing")
extern "js" fn ffi_port_routing_routed_worker_admission_layer(
  options : @ffi.Js,
) -> @ffi.Js = "routedWorkerAdmissionLayer"

///|
#module("@yielded/agent-storage-cloudflare/port-routing")
extern "js" fn ffi_port_routing_routed_message_delivery_store_layer(
  options : @ffi.Js,
) -> @ffi.Js = "routedMessageDeliveryStoreLayer"

///|
#module("@yielded/agent-storage-cloudflare/port-routing")
extern "js" fn ffi_port_routing_execute_port_request(
  request : PortRoutingRequest,
) -> @ffi.Js = "executePortRequest"

///|
#module("@yielded/agent-storage-cloudflare/port-routing")
extern "js" fn ffi_port_routing_handle_encoded_port_request(
  encoded : @ffi.Js,
) -> @ffi.Js = "handleEncodedPortRequest"

///|
extern "js" fn ffi_opts_do_storage_failpoint_testing_options(
  is_armed : (@ffi.Js) -> @ffi.Js,
  evict : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (isArmed, evict) => {
  #|   const _o = {};
  #|   if (isArmed !== undefined) _o["isArmed"] = isArmed;
  #|   if (evict !== undefined) _o["evict"] = evict;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-storage-cloudflare/testing/do-storage-failpoint-testing")
extern "js" fn ffi_do_storage_failpoint_testing_eviction_failpoint_handler(
  options : @ffi.Js,
) -> DoStorageFailpointHandler = "evictionFailpointHandler"

///|
extern "js" fn ffi_make_do_message_delivery_store_limits(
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
extern "js" fn ffi_make_do_storage_options(
  storage : @ffi.Js,
  observation_poll_interval : @ffi.Js,
  max_stored_value_bytes : @ffi.Js,
  verify_on_open : @ffi.Js,
  failpoint : @ffi.Js,
) -> @ffi.Js =
  #| (storage, observationPollInterval, maxStoredValueBytes, verifyOnOpen, failpoint) => {
  #|   const _o = {};
  #|   if (storage !== undefined) _o["storage"] = storage;
  #|   if (observationPollInterval !== undefined) _o["observationPollInterval"] = observationPollInterval;
  #|   if (maxStoredValueBytes !== undefined) _o["maxStoredValueBytes"] = maxStoredValueBytes;
  #|   if (verifyOnOpen !== undefined) _o["verifyOnOpen"] = verifyOnOpen;
  #|   if (failpoint !== undefined) _o["failpoint"] = failpoint;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_do_thread_store_options_handle(
  storage : @ffi.Js,
) -> @ffi.Js =
  #| (storage) => {
  #|   const _o = {};
  #|   if (storage !== undefined) _o["storage"] = storage;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_get_thread_export_transfer_format(
  self_ : ThreadExport,
) -> String =
  #| (self_) => self_.transferFormat

///|
extern "js" fn ffi_get_thread_export_format(self_ : ThreadExport) -> String =
  #| (self_) => self_.format

///|
extern "js" fn ffi_get_thread_export_thread_id(self_ : ThreadExport) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_thread_export_tail_sequence(
  self_ : ThreadExport,
) -> Double =
  #| (self_) => self_.tailSequence

///|
extern "js" fn ffi_get_thread_export_from_sequence(
  self_ : ThreadExport,
) -> Double =
  #| (self_) => self_.fromSequence

///|
extern "js" fn ffi_get_thread_export_cursor(self_ : ThreadExport) -> @ffi.Js =
  #| (self_) => self_.cursor

///|
extern "js" fn ffi_get_thread_export_dependencies(
  self_ : ThreadExport,
) -> @ffi.Js =
  #| (self_) => self_.dependencies
