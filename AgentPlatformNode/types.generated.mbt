// Generated auxiliary types and named string-union enums by scripts/gen-agent.mjs for AgentPlatformNode. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformNode`.
#external
pub type AbortCommand

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformNode`.
#external
pub type AbortIntent

///|
/// Read the `submissionId` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.abort` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn AbortIntent::submission_id(self : AbortIntent) -> String {
  ffi_get_abort_intent_submission_id(self)
}

///|
/// Read the `author` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.abort` (`author: string`).
pub fn AbortIntent::author(self : AbortIntent) -> String {
  ffi_get_abort_intent_author(self)
}

///|
/// Read the `reason` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.abort` (`reason: string`).
pub fn AbortIntent::reason(self : AbortIntent) -> String {
  ffi_get_abort_intent_reason(self)
}

///|
/// Read the `requestedAt` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.abort` (`requestedAt: Utc`).
pub fn AbortIntent::requested_at(self : AbortIntent) -> @Data.Utc {
  ffi_get_abort_intent_requested_at(self).cast()
}

///|
/// Read the `canonicalRecordId` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.abort` (`canonicalRecordId?: (string & Brand<"@effect-agent/thread/RecordId">) | undefined`).
pub fn AbortIntent::canonical_record_id(self : AbortIntent) -> String? {
  let _jo0 = ffi_get_abort_intent_canonical_record_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformNode`.
#external
pub type CanonicalRecordEnvelope

///|
/// Read the `threadId` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.observe` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn CanonicalRecordEnvelope::thread_id(
  self : CanonicalRecordEnvelope,
) -> String {
  ffi_get_canonical_record_envelope_thread_id(self)
}

///|
/// Read the `batchId` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.observe` (`batchId: string & Brand<"@effect-agent/thread/BatchId">`).
pub fn CanonicalRecordEnvelope::batch_id(
  self : CanonicalRecordEnvelope,
) -> String {
  ffi_get_canonical_record_envelope_batch_id(self)
}

///|
/// Read the `sequence` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.observe` (`sequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn CanonicalRecordEnvelope::sequence(
  self : CanonicalRecordEnvelope,
) -> Double {
  ffi_get_canonical_record_envelope_sequence(self)
}

///|
/// Read the `offset` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.observe` (`offset: string & Brand<"@effect-agent/thread/ObservationOffset">`).
pub fn CanonicalRecordEnvelope::offset(
  self : CanonicalRecordEnvelope,
) -> String {
  ffi_get_canonical_record_envelope_offset(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformNode`.
#external
pub type DurableSubmitAgent

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformNode`.
#external
pub type DurableSubmitOptions

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformNode`.
#external
pub type Entries

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformNode`.
#external
pub type NodeDurableAgentRuntimeOptions

///|
/// Construct a `NodeDurableAgentRuntimeOptions` option/configuration handle.
///
/// - **Allowed `synchronous`**: `"FULL"` | `"NORMAL"`
///
/// - **Extension**: Generated typed constructor for opaque handle `NodeDurableAgentRuntimeOptions`.
pub fn NodeDurableAgentRuntimeOptions::make(
  filename~ : String,
  deployment_id~ : String,
  producer_id~ : String,
  worker_concurrency? : Double,
  wake_scan_interval? : Double,
  settlement_poll_interval? : Double,
  abort_poll_interval? : Double,
  busy_timeout? : Double,
  synchronous? : String,
  observation_poll_interval? : Double,
  verify_on_open? : Bool,
  storage_failpoint? : (String) -> @Effect.Effect[
    Unit,
    @AgentStorageSqlite.SqliteStorageFailpointError,
    @Effect.NoEnv,
  ],
  runtime_failpoint? : (String) -> @Effect.Effect[
    Unit,
    @Agent.DurableRuntimeFailpointError,
    @Effect.NoEnv,
  ],
) -> NodeDurableAgentRuntimeOptions {
  ffi_make_node_durable_agent_runtime_options(
    @ffi.js(filename),
    @ffi.js(deployment_id),
    @ffi.js(producer_id),
    match worker_concurrency {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match wake_scan_interval {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match settlement_poll_interval {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match abort_poll_interval {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match busy_timeout {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match synchronous {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match observation_poll_interval {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match verify_on_open {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match storage_failpoint {
      Some(_cb) =>
        @ffi.js(fn(_fx : @ffi.Js) -> @ffi.Js { @ffi.js(_cb(_fx.cast())) })
      None => @ffi.ffi_undefined()
    },
    match runtime_failpoint {
      Some(_cb) =>
        @ffi.js(fn(_fx : @ffi.Js) -> @ffi.Js { @ffi.js(_cb(_fx.cast())) })
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `NodeDurableAgentRuntimeOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn NodeDurableAgentRuntimeOptions::from_json(
  json : Json,
) -> NodeDurableAgentRuntimeOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformNode`.
#external
pub type NodeDurableHostInput

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformNode`.
#external
pub type NodeDurableHostSubmissionStatusResult

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformNode`.
#external
pub type Receipt

///|
/// Read the `receiptId` field of `Receipt`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.submit` (`receiptId: string & Brand<"@effect-agent/core/ReceiptId">`).
pub fn Receipt::receipt_id(self : Receipt) -> String {
  ffi_get_receipt_receipt_id(self)
}

///|
/// Read the `submissionId` field of `Receipt`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.submit` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn Receipt::submission_id(self : Receipt) -> String {
  ffi_get_receipt_submission_id(self)
}

///|
/// Read the `threadId` field of `Receipt`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.submit` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn Receipt::thread_id(self : Receipt) -> String {
  ffi_get_receipt_thread_id(self)
}

///|
/// Read the `queueSequence` field of `Receipt`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.submit` (`queueSequence: number & Brand<"@effect-agent/thread/QueueSequence">`).
pub fn Receipt::queue_sequence(self : Receipt) -> Double {
  ffi_get_receipt_queue_sequence(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformNode`.
#external
pub type Settlement

///|
/// Read the `submissionId` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.awaitSettlement` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn Settlement::submission_id(self : Settlement) -> String {
  ffi_get_settlement_submission_id(self)
}

///|
/// Read the `settlementId` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.awaitSettlement` (`settlementId: string & Brand<"@effect-agent/core/SettlementId">`).
pub fn Settlement::settlement_id(self : Settlement) -> String {
  ffi_get_settlement_settlement_id(self)
}

///|
/// Read the `receiptId` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.awaitSettlement` (`receiptId: string & Brand<"@effect-agent/core/ReceiptId">`).
pub fn Settlement::receipt_id(self : Settlement) -> String {
  ffi_get_settlement_receipt_id(self)
}

///|
/// Read the `outcome` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.awaitSettlement` (`outcome: "aborted" | "completed" | "failed"`).
pub fn Settlement::outcome(self : Settlement) -> String {
  ffi_get_settlement_outcome(self)
}

///|
/// Read the `settledAt` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-node/node-durable-host.NodeDurableHost.awaitSettlement` (`settledAt: Utc`).
pub fn Settlement::settled_at(self : Settlement) -> @Data.Utc {
  ffi_get_settlement_settled_at(self).cast()
}
