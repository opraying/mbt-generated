// Generated FFI declarations by scripts/gen-agent.mjs for AgentStorageSqlite. Do not edit.

///|
extern "js" fn ffi_sqlite_activity_store_activity_processor_store_layer_with_failpoints() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-sqlite/sqlite-activity-store").then((m) => m.activityProcessorStoreLayerWithFailpoints)

///|
fn _gen_try_decode_union_8d6855b2(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ActivityStoreError" => {
      let _e : Error = @Agent.ActivityStoreError::from_raw(_raw)
      Some(_e)
    }
    "ActivityMutationFailure" => {
      let _e : Error = @Agent.ActivityMutationFailure::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_sqlite_activity_store_activity_processor_store_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-sqlite/sqlite-activity-store").then((m) => m.activityProcessorStoreLayer)

///|
#module("@yielded/agent-storage-sqlite/sqlite-message-delivery-store")
extern "js" fn ffi_sqlite_message_delivery_store_message_delivery_store_layer(
  limits : @ffi.Js,
) -> @ffi.Js = "messageDeliveryStoreLayer"

///|
fn _gen_try_decode_union_cd1dc04b(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "MessageDeliveryError" => {
      let _e : Error = @Agent.MessageDeliveryError::from_raw(_raw)
      Some(_e)
    }
    "SqliteStorageCompatibilityError" => {
      let _e : Error = SqliteStorageCompatibilityError::from_raw(_raw)
      Some(_e)
    }
    "SqliteStorageCorruptionError" => {
      let _e : Error = SqliteStorageCorruptionError::from_raw(_raw)
      Some(_e)
    }
    "SqliteStorageError" => {
      let _e : Error = SqliteStorageError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_sqlite_schedule_store_schedule_store_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-sqlite/sqlite-schedule-store").then((m) => m.scheduleStoreLayer)

///|
fn _gen_try_decode_union_3bb423b1(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SqliteStorageCompatibilityError" => {
      let _e : Error = SqliteStorageCompatibilityError::from_raw(_raw)
      Some(_e)
    }
    "SqliteStorageCorruptionError" => {
      let _e : Error = SqliteStorageCorruptionError::from_raw(_raw)
      Some(_e)
    }
    "SqliteStorageError" => {
      let _e : Error = SqliteStorageError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_sqlite_storage_failpoint_hit(
  self_ : SqliteStorageFailpoint,
  location : String,
) -> @ffi.Js =
  #| (self_, location) => self_.hit(location)

///|
extern "js" fn ffi_sqlite_submission_ledger_submission_ledger_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-sqlite/sqlite-submission-ledger").then((m) => m.submissionLedgerLayer)

///|
extern "js" fn ffi_opts_sqlite_submission_ledger_options(
  filename : @ffi.Js,
  observation_poll_interval : @ffi.Js,
  busy_timeout : @ffi.Js,
  synchronous : @ffi.Js,
  verify_on_open : @ffi.Js,
  failpoint : @ffi.Js,
) -> @ffi.Js =
  #| (filename, observationPollInterval, busyTimeout, synchronous, verifyOnOpen, failpoint) => {
  #|   const _o = {};
  #|   if (filename !== undefined) _o["filename"] = filename;
  #|   if (observationPollInterval !== undefined) _o["observationPollInterval"] = observationPollInterval;
  #|   if (busyTimeout !== undefined) _o["busyTimeout"] = busyTimeout;
  #|   if (synchronous !== undefined) _o["synchronous"] = synchronous;
  #|   if (verifyOnOpen !== undefined) _o["verifyOnOpen"] = verifyOnOpen;
  #|   if (failpoint !== undefined) _o["failpoint"] = failpoint;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-storage-sqlite/sqlite-submission-ledger")
extern "js" fn ffi_sqlite_submission_ledger_ledger_layer(
  options : @ffi.Js,
) -> @ffi.Js = "ledgerLayer"

///|
extern "js" fn ffi_opts_sqlite_subscription_store_partition(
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
#module("@yielded/agent-storage-sqlite/sqlite-subscription-store")
extern "js" fn ffi_sqlite_subscription_store_subscription_store_layer(
  partition : @ffi.Js,
) -> @ffi.Js = "subscriptionStoreLayer"

///|
fn _gen_try_decode_union_1cb5b815(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SubscriptionError" => {
      let _e : Error = @Agent.SubscriptionError::from_raw(_raw)
      Some(_e)
    }
    "SqliteStorageCompatibilityError" => {
      let _e : Error = SqliteStorageCompatibilityError::from_raw(_raw)
      Some(_e)
    }
    "SqliteStorageCorruptionError" => {
      let _e : Error = SqliteStorageCorruptionError::from_raw(_raw)
      Some(_e)
    }
    "SqliteStorageError" => {
      let _e : Error = SqliteStorageError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_sqlite_thread_store_exclusive_host_client_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-sqlite/sqlite-thread-store").then((m) => m.exclusiveHostClientLayer)

///|
extern "js" fn ffi_sqlite_thread_store_thread_store_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-sqlite/sqlite-thread-store").then((m) => m.threadStoreLayer)

///|
extern "js" fn ffi_sqlite_thread_store_exclusive_run_storage_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-sqlite/sqlite-thread-store").then((m) => m.exclusiveRunStorageLayer)

///|
#module("@yielded/agent-storage-sqlite/sqlite-thread-store")
extern "js" fn ffi_sqlite_thread_store_storage_config_layer(
  options : @ffi.Js,
) -> @ffi.Js = "storageConfigLayer"

///|
#module("@yielded/agent-storage-sqlite/sqlite-thread-store")
extern "js" fn ffi_sqlite_thread_store_storage_failpoint_layer(
  options : @ffi.Js,
) -> @ffi.Js = "storageFailpointLayer"

///|
#module("@yielded/agent-storage-sqlite/sqlite-thread-store")
extern "js" fn ffi_sqlite_thread_store_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_sqlite_thread_store_options(
  filename : @ffi.Js,
  busy_timeout : @ffi.Js,
) -> @ffi.Js =
  #| (filename, busyTimeout) => {
  #|   const _o = {};
  #|   if (filename !== undefined) _o["filename"] = filename;
  #|   if (busyTimeout !== undefined) _o["busyTimeout"] = busyTimeout;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-storage-sqlite/sqlite-thread-store")
extern "js" fn ffi_sqlite_thread_store_export_thread(
  options : @ffi.Js,
  request : ThreadExportRequest,
) -> @ffi.Js = "exportThread"

///|
fn _gen_try_decode_union_a1291311(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SqliteStorageCompatibilityError" => {
      let _e : Error = SqliteStorageCompatibilityError::from_raw(_raw)
      Some(_e)
    }
    "SqliteStorageCorruptionError" => {
      let _e : Error = SqliteStorageCorruptionError::from_raw(_raw)
      Some(_e)
    }
    "SqliteStorageError" => {
      let _e : Error = SqliteStorageError::from_raw(_raw)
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
#module("@yielded/agent-storage-sqlite/sqlite-thread-store")
extern "js" fn ffi_sqlite_thread_store_export_source_layer(
  options : @ffi.Js,
) -> @ffi.Js = "exportSourceLayer"

///|
extern "js" fn ffi_make_sqlite_message_delivery_store_limits(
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
