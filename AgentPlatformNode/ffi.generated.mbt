// Generated FFI declarations by scripts/gen-agent.mjs for AgentPlatformNode. Do not edit.

///|
extern "js" fn ffi_svc_node_durable_host_submit(
  self_ : NodeDurableHost,
  agent : DurableSubmitAgent,
  input : NodeDurableHostInput,
  options : DurableSubmitOptions,
) -> @ffi.Js =
  #| (self_, agent, input, options) => self_.submit(agent, input, options)

///|
fn _gen_try_decode_union_ca0d2e32(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "AdmissionClosed" => {
      let _e : Error = AdmissionClosed::from_raw(_raw)
      Some(_e)
    }
    "AgentInputError" => {
      let _e : Error = @Agent.AgentInputError::from_raw(_raw)
      Some(_e)
    }
    "DigestError" => {
      let _e : Error = @Agent.DigestError::from_raw(_raw)
      Some(_e)
    }
    "AdmissionConflict" => {
      let _e : Error = @Agent.AdmissionConflict::from_raw(_raw)
      Some(_e)
    }
    "AdmissionPolicyError" => {
      let _e : Error = @Agent.AdmissionPolicyError::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = @Agent.LedgerError::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = @Agent.OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = @Agent.ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = @Agent.ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "AppendConflict" => {
      let _e : Error = @Agent.AppendConflict::from_raw(_raw)
      Some(_e)
    }
    "DurableRuntimeFailpointError" => {
      let _e : Error = @Agent.DurableRuntimeFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_node_durable_host_submission_status(
  self_ : NodeDurableHost,
  receipt : Receipt,
) -> @ffi.Js =
  #| (self_, receipt) => self_.submissionStatus(receipt)

///|
fn _gen_try_decode_union_15200575(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "LedgerError" => {
      let _e : Error = @Agent.LedgerError::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = @Agent.SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    "OperationDenied" => {
      let _e : Error = @Agent.OperationDenied::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_node_durable_host_await_settlement(
  self_ : NodeDurableHost,
  receipt : Receipt,
) -> @ffi.Js =
  #| (self_, receipt) => self_.awaitSettlement(receipt)

///|
extern "js" fn ffi_opts_node_durable_host_options(after : @ffi.Js) -> @ffi.Js =
  #| (after) => {
  #|   const _o = {};
  #|   if (after !== undefined) _o["after"] = after;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_node_durable_host_observe(
  self_ : NodeDurableHost,
  receipt : Receipt,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, receipt, options) => self_.observe(receipt, options)

///|
fn _gen_try_decode_union_b881dc98(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "OperationDenied" => {
      let _e : Error = @Agent.OperationDenied::from_raw(_raw)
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
fn _gen_try_decode_union_b881dc98_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(
      @Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_b881dc98),
    )
  }
}

///|
extern "js" fn ffi_svc_node_durable_host_abort(
  self_ : NodeDurableHost,
  command : AbortCommand,
) -> @ffi.Js =
  #| (self_, command) => self_.abort(command)

///|
fn _gen_try_decode_union_be0c96de(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "OperationDenied" => {
      let _e : Error = @Agent.OperationDenied::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = @Agent.LedgerError::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = @Agent.SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    "JoinedToHost" => {
      let _e : Error = @Agent.JoinedToHost::from_raw(_raw)
      Some(_e)
    }
    "DurableRuntimeFailpointError" => {
      let _e : Error = @Agent.DurableRuntimeFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_node_durable_host_run_workers(
  self_ : NodeDurableHost,
  worker : @ffi.Js,
) -> @ffi.Js =
  #| (self_, worker) => self_.runWorkers(worker)

///|
#module("@yielded/agent-platform-node/node-durable-host")
extern "js" fn ffi_node_durable_host_layer(
  registrations : Entries,
  options : NodeDurableAgentRuntimeOptions,
) -> @ffi.Js = "layer"

///|
fn _gen_try_decode_union_c32b18ac(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "MessageDeliveryError" => {
      let _e : Error = @Agent.MessageDeliveryError::from_raw(_raw)
      Some(_e)
    }
    "NodePlatformConfigError" => {
      let _e : Error = NodePlatformConfigError::from_raw(_raw)
      Some(_e)
    }
    "AdmissionPolicyError" => {
      let _e : Error = @Agent.AdmissionPolicyError::from_raw(_raw)
      Some(_e)
    }
    "ApprovalSuspensionError" => {
      let _e : Error = @Agent.ApprovalSuspensionError::from_raw(_raw)
      Some(_e)
    }
    "DigestError" => {
      let _e : Error = @Agent.DigestError::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = @Agent.LedgerError::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = @Agent.OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = @Agent.SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = @Agent.ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = @Agent.ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "AppendConflict" => {
      let _e : Error = @Agent.AppendConflict::from_raw(_raw)
      Some(_e)
    }
    "RunJournalError" => {
      let _e : Error = @Agent.RunJournalError::from_raw(_raw)
      Some(_e)
    }
    "WorkDiscoveryUnavailable" => {
      let _e : Error = @Agent.WorkDiscoveryUnavailable::from_raw(_raw)
      Some(_e)
    }
    "RecoveryBlocked" => {
      let _e : Error = @Agent.RecoveryBlocked::from_raw(_raw)
      Some(_e)
    }
    "DurableRuntimeFailpointError" => {
      let _e : Error = @Agent.DurableRuntimeFailpointError::from_raw(_raw)
      Some(_e)
    }
    "SqliteStorageCompatibilityError" => {
      let _e : Error = @AgentStorageSqlite.SqliteStorageCompatibilityError::from_raw(
        _raw,
      )
      Some(_e)
    }
    "SqliteStorageCorruptionError" => {
      let _e : Error = @AgentStorageSqlite.SqliteStorageCorruptionError::from_raw(
        _raw,
      )
      Some(_e)
    }
    "SqliteStorageError" => {
      let _e : Error = @AgentStorageSqlite.SqliteStorageError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_node_scheduling_node_schedule_wake_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-platform-node/node-scheduling").then((m) => m.nodeScheduleWakeLayer)

///|
extern "js" fn ffi_node_subscriptions_node_prepared_input_admission_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-platform-node/node-subscriptions").then((m) => m.nodePreparedInputAdmissionLayer)

///|
extern "js" fn ffi_node_wake_scheduler_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-platform-node/node-wake-scheduler").then((m) => m.nodeWakeSchedulerLayer)

///|
extern "js" fn ffi_make_node_durable_agent_runtime_options(
  filename : @ffi.Js,
  deployment_id : @ffi.Js,
  producer_id : @ffi.Js,
  worker_concurrency : @ffi.Js,
  wake_scan_interval : @ffi.Js,
  settlement_poll_interval : @ffi.Js,
  abort_poll_interval : @ffi.Js,
  busy_timeout : @ffi.Js,
  synchronous : @ffi.Js,
  observation_poll_interval : @ffi.Js,
  verify_on_open : @ffi.Js,
  storage_failpoint : @ffi.Js,
  runtime_failpoint : @ffi.Js,
) -> @ffi.Js =
  #| (filename, deploymentId, producerId, workerConcurrency, wakeScanInterval, settlementPollInterval, abortPollInterval, busyTimeout, synchronous, observationPollInterval, verifyOnOpen, storageFailpoint, runtimeFailpoint) => {
  #|   const _o = {};
  #|   if (filename !== undefined) _o["filename"] = filename;
  #|   if (deploymentId !== undefined) _o["deploymentId"] = deploymentId;
  #|   if (producerId !== undefined) _o["producerId"] = producerId;
  #|   if (workerConcurrency !== undefined) _o["workerConcurrency"] = workerConcurrency;
  #|   if (wakeScanInterval !== undefined) _o["wakeScanInterval"] = wakeScanInterval;
  #|   if (settlementPollInterval !== undefined) _o["settlementPollInterval"] = settlementPollInterval;
  #|   if (abortPollInterval !== undefined) _o["abortPollInterval"] = abortPollInterval;
  #|   if (busyTimeout !== undefined) _o["busyTimeout"] = busyTimeout;
  #|   if (synchronous !== undefined) _o["synchronous"] = synchronous;
  #|   if (observationPollInterval !== undefined) _o["observationPollInterval"] = observationPollInterval;
  #|   if (verifyOnOpen !== undefined) _o["verifyOnOpen"] = verifyOnOpen;
  #|   if (storageFailpoint !== undefined) _o["storageFailpoint"] = storageFailpoint;
  #|   if (runtimeFailpoint !== undefined) _o["runtimeFailpoint"] = runtimeFailpoint;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_get_abort_intent_submission_id(
  self_ : AbortIntent,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_abort_intent_author(self_ : AbortIntent) -> String =
  #| (self_) => self_.author

///|
extern "js" fn ffi_get_abort_intent_reason(self_ : AbortIntent) -> String =
  #| (self_) => self_.reason

///|
extern "js" fn ffi_get_abort_intent_requested_at(
  self_ : AbortIntent,
) -> @ffi.Js =
  #| (self_) => self_.requestedAt

///|
extern "js" fn ffi_get_abort_intent_canonical_record_id(
  self_ : AbortIntent,
) -> @ffi.Js =
  #| (self_) => self_.canonicalRecordId

///|
extern "js" fn ffi_get_canonical_record_envelope_thread_id(
  self_ : CanonicalRecordEnvelope,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_canonical_record_envelope_batch_id(
  self_ : CanonicalRecordEnvelope,
) -> String =
  #| (self_) => self_.batchId

///|
extern "js" fn ffi_get_canonical_record_envelope_sequence(
  self_ : CanonicalRecordEnvelope,
) -> Double =
  #| (self_) => self_.sequence

///|
extern "js" fn ffi_get_canonical_record_envelope_offset(
  self_ : CanonicalRecordEnvelope,
) -> String =
  #| (self_) => self_.offset

///|
extern "js" fn ffi_get_receipt_receipt_id(self_ : Receipt) -> String =
  #| (self_) => self_.receiptId

///|
extern "js" fn ffi_get_receipt_submission_id(self_ : Receipt) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_receipt_thread_id(self_ : Receipt) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_receipt_queue_sequence(self_ : Receipt) -> Double =
  #| (self_) => self_.queueSequence

///|
extern "js" fn ffi_get_settlement_submission_id(self_ : Settlement) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_settlement_settlement_id(self_ : Settlement) -> String =
  #| (self_) => self_.settlementId

///|
extern "js" fn ffi_get_settlement_receipt_id(self_ : Settlement) -> String =
  #| (self_) => self_.receiptId

///|
extern "js" fn ffi_get_settlement_outcome(self_ : Settlement) -> String =
  #| (self_) => self_.outcome

///|
extern "js" fn ffi_get_settlement_settled_at(self_ : Settlement) -> @ffi.Js =
  #| (self_) => self_.settledAt
