// Generated FFI declarations by scripts/gen-agent.mjs for AgentStoragePostgres. Do not edit.

///|
extern "js" fn ffi_opts_postgres_storage_options(
  schema : @ffi.Js,
  observation_poll_interval : @ffi.Js,
  lock_timeout : @ffi.Js,
  verify_on_open : @ffi.Js,
  failpoint : @ffi.Js,
  activity_failpoint : @ffi.Js,
) -> @ffi.Js =
  #| (schema, observationPollInterval, lockTimeout, verifyOnOpen, failpoint, activityFailpoint) => {
  #|   const _o = {};
  #|   if (schema !== undefined) _o["schema"] = schema;
  #|   if (observationPollInterval !== undefined) _o["observationPollInterval"] = observationPollInterval;
  #|   if (lockTimeout !== undefined) _o["lockTimeout"] = lockTimeout;
  #|   if (verifyOnOpen !== undefined) _o["verifyOnOpen"] = verifyOnOpen;
  #|   if (failpoint !== undefined) _o["failpoint"] = failpoint;
  #|   if (activityFailpoint !== undefined) _o["activityFailpoint"] = activityFailpoint;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent-storage-postgres/postgres-storage")
extern "js" fn ffi_postgres_storage_activity_store_layer(
  options : @ffi.Js,
) -> @ffi.Js = "activityStoreLayer"

///|
fn _gen_try_decode_union_a0f97347(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ActivityMutationFailure" => {
      let _e : Error = @Agent.ActivityMutationFailure::from_raw(_raw)
      Some(_e)
    }
    "ActivityStoreError" => {
      let _e : Error = @Agent.ActivityStoreError::from_raw(_raw)
      Some(_e)
    }
    "PostgresStorageError" => {
      let _e : Error = PostgresStorageError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent-storage-postgres/postgres-storage")
extern "js" fn ffi_postgres_storage_export_thread(
  request : ThreadExportRequest,
  options : @ffi.Js,
) -> @ffi.Js = "exportThread"

///|
fn _gen_try_decode_union_0406bb51(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "PostgresStorageCompatibilityError" => {
      let _e : Error = PostgresStorageCompatibilityError::from_raw(_raw)
      Some(_e)
    }
    "PostgresStorageCorruptionError" => {
      let _e : Error = PostgresStorageCorruptionError::from_raw(_raw)
      Some(_e)
    }
    "PostgresStorageError" => {
      let _e : Error = PostgresStorageError::from_raw(_raw)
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
extern "js" fn ffi_postgres_storage_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-storage-postgres/postgres-storage").then((m) => m.layer)

///|
fn _gen_try_decode_union_d836130f(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "PostgresStorageCompatibilityError" => {
      let _e : Error = PostgresStorageCompatibilityError::from_raw(_raw)
      Some(_e)
    }
    "PostgresStorageCorruptionError" => {
      let _e : Error = PostgresStorageCorruptionError::from_raw(_raw)
      Some(_e)
    }
    "PostgresStorageError" => {
      let _e : Error = PostgresStorageError::from_raw(_raw)
      Some(_e)
    }
    "PostgresWriteContention" => {
      let _e : Error = PostgresWriteContention::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent-storage-postgres/postgres-storage")
extern "js" fn ffi_postgres_storage_layer_with(options : @ffi.Js) -> @ffi.Js = "layerWith"

///|
extern "js" fn ffi_opts_postgres_storage_options_2(
  schema : @ffi.Js,
  observation_poll_interval : @ffi.Js,
  lock_timeout : @ffi.Js,
  verify_on_open : @ffi.Js,
  failpoint : @ffi.Js,
  activity_failpoint : @ffi.Js,
  limits : @ffi.Js,
) -> @ffi.Js =
  #| (schema, observationPollInterval, lockTimeout, verifyOnOpen, failpoint, activityFailpoint, limits) => {
  #|   const _o = {};
  #|   if (schema !== undefined) _o["schema"] = schema;
  #|   if (observationPollInterval !== undefined) _o["observationPollInterval"] = observationPollInterval;
  #|   if (lockTimeout !== undefined) _o["lockTimeout"] = lockTimeout;
  #|   if (verifyOnOpen !== undefined) _o["verifyOnOpen"] = verifyOnOpen;
  #|   if (failpoint !== undefined) _o["failpoint"] = failpoint;
  #|   if (activityFailpoint !== undefined) _o["activityFailpoint"] = activityFailpoint;
  #|   if (limits !== undefined) _o["limits"] = limits;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent-storage-postgres/postgres-storage")
extern "js" fn ffi_postgres_storage_message_delivery_store_layer(
  options : @ffi.Js,
) -> @ffi.Js = "messageDeliveryStoreLayer"

///|
fn _gen_try_decode_union_503d6ef7(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "MessageDeliveryError" => {
      let _e : Error = @Agent.MessageDeliveryError::from_raw(_raw)
      Some(_e)
    }
    "PostgresStorageCompatibilityError" => {
      let _e : Error = PostgresStorageCompatibilityError::from_raw(_raw)
      Some(_e)
    }
    "PostgresStorageCorruptionError" => {
      let _e : Error = PostgresStorageCorruptionError::from_raw(_raw)
      Some(_e)
    }
    "PostgresStorageError" => {
      let _e : Error = PostgresStorageError::from_raw(_raw)
      Some(_e)
    }
    "PostgresWriteContention" => {
      let _e : Error = PostgresWriteContention::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent-storage-postgres/postgres-storage")
extern "js" fn ffi_postgres_storage_schedule_store_layer(
  options : @ffi.Js,
) -> @ffi.Js = "scheduleStoreLayer"

///|
#module("@yielded/agent-storage-postgres/postgres-storage")
extern "js" fn ffi_postgres_storage_submission_ledger_layer(
  options : @ffi.Js,
) -> @ffi.Js = "submissionLedgerLayer"

///|
extern "js" fn ffi_opts_postgres_storage_owned(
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
#module("@yielded/agent-storage-postgres/postgres-storage")
extern "js" fn ffi_postgres_storage_subscription_store_layer(
  owned : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "subscriptionStoreLayer"

///|
fn _gen_try_decode_union_f4f59886(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "PostgresStorageCompatibilityError" => {
      let _e : Error = PostgresStorageCompatibilityError::from_raw(_raw)
      Some(_e)
    }
    "PostgresStorageCorruptionError" => {
      let _e : Error = PostgresStorageCorruptionError::from_raw(_raw)
      Some(_e)
    }
    "PostgresStorageError" => {
      let _e : Error = PostgresStorageError::from_raw(_raw)
      Some(_e)
    }
    "PostgresWriteContention" => {
      let _e : Error = PostgresWriteContention::from_raw(_raw)
      Some(_e)
    }
    "SubscriptionError" => {
      let _e : Error = @Agent.SubscriptionError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent-storage-postgres/postgres-storage")
extern "js" fn ffi_postgres_storage_thread_store_layer(
  options : @ffi.Js,
) -> @ffi.Js = "threadStoreLayer"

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
