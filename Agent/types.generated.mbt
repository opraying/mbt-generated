// Generated auxiliary types and named string-union enums by scripts/gen-agent.mjs for Agent. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AbortCommand

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AbortIntent

///|
/// Read the `submissionId` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.abort` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn AbortIntent::submission_id(self : AbortIntent) -> String {
  ffi_get_abort_intent_submission_id(self)
}

///|
/// Read the `author` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.abort` (`author: string`).
pub fn AbortIntent::author(self : AbortIntent) -> String {
  ffi_get_abort_intent_author(self)
}

///|
/// Read the `reason` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.abort` (`reason: string`).
pub fn AbortIntent::reason(self : AbortIntent) -> String {
  ffi_get_abort_intent_reason(self)
}

///|
/// Read the `requestedAt` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.abort` (`requestedAt: Utc`).
pub fn AbortIntent::requested_at(self : AbortIntent) -> @Data.Utc {
  ffi_get_abort_intent_requested_at(self).cast()
}

///|
/// Read the `canonicalRecordId` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.abort` (`canonicalRecordId?: (string & Brand<"@effect-agent/thread/RecordId">) | undefined`).
pub fn AbortIntent::canonical_record_id(self : AbortIntent) -> String? {
  let _jo0 = ffi_get_abort_intent_canonical_record_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AbortIntentRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ActivityPassResult

///|
/// Read the `key` field of `ActivityPassResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/committed-activity.processCommittedActivity` (`key: ActivityProcessorKey`).
pub fn ActivityPassResult::key(
  self : ActivityPassResult,
) -> ActivityProcessorKey {
  ffi_get_activity_pass_result_key(self)
}

///|
/// Read the `capturedTail` field of `ActivityPassResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/committed-activity.processCommittedActivity` (`capturedTail: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ActivityPassResult::captured_tail(self : ActivityPassResult) -> Double {
  ffi_get_activity_pass_result_captured_tail(self)
}

///|
/// Read the `throughSequence` field of `ActivityPassResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/committed-activity.processCommittedActivity` (`throughSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ActivityPassResult::through_sequence(
  self : ActivityPassResult,
) -> Double {
  ffi_get_activity_pass_result_through_sequence(self)
}

///|
/// Read the `processed` field of `ActivityPassResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/committed-activity.processCommittedActivity` (`processed: number`).
pub fn ActivityPassResult::processed(self : ActivityPassResult) -> Double {
  ffi_get_activity_pass_result_processed(self)
}

///|
/// Read the `pendingRecords` field of `ActivityPassResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/committed-activity.processCommittedActivity` (`pendingRecords: number`).
pub fn ActivityPassResult::pending_records(self : ActivityPassResult) -> Double {
  ffi_get_activity_pass_result_pending_records(self)
}

///|
/// Read the `startedAt` field of `ActivityPassResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/committed-activity.processCommittedActivity` (`startedAt: number`).
pub fn ActivityPassResult::started_at(self : ActivityPassResult) -> Double {
  ffi_get_activity_pass_result_started_at(self)
}

///|
/// Read the `finishedAt` field of `ActivityPassResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/committed-activity.processCommittedActivity` (`finishedAt: number`).
pub fn ActivityPassResult::finished_at(self : ActivityPassResult) -> Double {
  ffi_get_activity_pass_result_finished_at(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ActivityProcessorKey

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ActivityProgress

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ActivitySession

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AdminDecision

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AdmissionRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AdmissionResult

///|
/// Read the `submissionId` field of `AdmissionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.admit` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn AdmissionResult::submission_id(self : AdmissionResult) -> String {
  ffi_get_admission_result_submission_id(self)
}

///|
/// Read the `receiptId` field of `AdmissionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.admit` (`receiptId: string & Brand<"@effect-agent/core/ReceiptId">`).
pub fn AdmissionResult::receipt_id(self : AdmissionResult) -> String {
  ffi_get_admission_result_receipt_id(self)
}

///|
/// Read the `queueSequence` field of `AdmissionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.admit` (`queueSequence: number & Brand<"@effect-agent/thread/QueueSequence">`).
pub fn AdmissionResult::queue_sequence(self : AdmissionResult) -> Double {
  ffi_get_admission_result_queue_sequence(self)
}

///|
/// Read the `state` field of `AdmissionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.admit` (`state: "admitted" | "input-applied" | "joined" | "joining" | "ready" | "settled" | "suspended" | "unknown"`).
pub fn AdmissionResult::state(self : AdmissionResult) -> String {
  ffi_get_admission_result_state(self)
}

///|
/// Read the `replayed` field of `AdmissionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.admit` (`replayed: boolean`).
pub fn AdmissionResult::replayed(self : AdmissionResult) -> Bool {
  @ffi.ffi_to_bool(ffi_get_admission_result_replayed(self))
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AgentAny

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AgentJson

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AgentRegistrationCompileBindingContractsResult

///|
/// Read the `digests` field of `AgentRegistrationCompileBindingContractsResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-registration.compileBindingContracts` (`digests: DefinitionDigests`).
pub fn AgentRegistrationCompileBindingContractsResult::digests(
  self : AgentRegistrationCompileBindingContractsResult,
) -> DefinitionDigests {
  ffi_get_agent_registration_compile_binding_contracts_result_digests(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AgentRuntimeRunUnknownResult

///|
/// Read the `finishReason` field of `AgentRuntimeRunUnknownResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-runtime.runUnknown` (`finishReason: "budget-exhausted" | "completed" | "model-stop"`).
pub fn AgentRuntimeRunUnknownResult::finish_reason(
  self : AgentRuntimeRunUnknownResult,
) -> String {
  ffi_get_agent_runtime_run_unknown_result_finish_reason(self)
}

///|
/// Read the `exhausted` field of `AgentRuntimeRunUnknownResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-runtime.runUnknown` (`exhausted?: "tokens" | "tool-calls" | "turns" | undefined`).
pub fn AgentRuntimeRunUnknownResult::exhausted(
  self : AgentRuntimeRunUnknownResult,
) -> String? {
  let _jo0 = ffi_get_agent_runtime_run_unknown_result_exhausted(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `runDisposition` field of `AgentRuntimeRunUnknownResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-runtime.runUnknown` (`runDisposition?: Json | undefined`).
pub fn AgentRuntimeRunUnknownResult::run_disposition(
  self : AgentRuntimeRunUnknownResult,
) -> AgentJson? {
  let _jo0 = ffi_get_agent_runtime_run_unknown_result_run_disposition(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `threadId` field of `AgentRuntimeRunUnknownResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-runtime.runUnknown` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn AgentRuntimeRunUnknownResult::thread_id(
  self : AgentRuntimeRunUnknownResult,
) -> String {
  ffi_get_agent_runtime_run_unknown_result_thread_id(self)
}

///|
/// Read the `runId` field of `AgentRuntimeRunUnknownResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-runtime.runUnknown` (`runId: string & Brand<"@effect-agent/core/RunId">`).
pub fn AgentRuntimeRunUnknownResult::run_id(
  self : AgentRuntimeRunUnknownResult,
) -> String {
  ffi_get_agent_runtime_run_unknown_result_run_id(self)
}

///|
/// Read the `turns` field of `AgentRuntimeRunUnknownResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-runtime.runUnknown` (`turns: number`).
pub fn AgentRuntimeRunUnknownResult::turns(
  self : AgentRuntimeRunUnknownResult,
) -> Double {
  ffi_get_agent_runtime_run_unknown_result_turns(self)
}

///|
/// Read the `usage` field of `AgentRuntimeRunUnknownResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-runtime.runUnknown` (`usage?: RunTotals | undefined`).
pub fn AgentRuntimeRunUnknownResult::usage(
  self : AgentRuntimeRunUnknownResult,
) -> RunTotals? {
  let _jo0 = ffi_get_agent_runtime_run_unknown_result_usage(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `delegatedUsage` field of `AgentRuntimeRunUnknownResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-runtime.runUnknown` (`delegatedUsage?: RunTotals | undefined`).
pub fn AgentRuntimeRunUnknownResult::delegated_usage(
  self : AgentRuntimeRunUnknownResult,
) -> RunTotals? {
  let _jo0 = ffi_get_agent_runtime_run_unknown_result_delegated_usage(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AgentRuntimeStreamUnknownElem

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AgentUpdatesDecodeResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AgentUpdatesObserveElem

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AgentUpdatesValue

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AppendRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AppendResult

///|
/// Read the `firstSequence` field of `AppendResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.CurrentRunWriter.append` (`firstSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn AppendResult::first_sequence(self : AppendResult) -> Double {
  ffi_get_append_result_first_sequence(self)
}

///|
/// Read the `lastSequence` field of `AppendResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.CurrentRunWriter.append` (`lastSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn AppendResult::last_sequence(self : AppendResult) -> Double {
  ffi_get_append_result_last_sequence(self)
}

///|
/// Read the `replayed` field of `AppendResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.CurrentRunWriter.append` (`replayed: boolean`).
pub fn AppendResult::replayed(self : AppendResult) -> Bool {
  @ffi.ffi_to_bool(ffi_get_append_result_replayed(self))
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ApprovalDecisionCommand

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ApprovalDecisionIntent

///|
/// Read the `submissionId` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveApproval` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn ApprovalDecisionIntent::submission_id(
  self : ApprovalDecisionIntent,
) -> String {
  ffi_get_approval_decision_intent_submission_id(self)
}

///|
/// Read the `toolCallId` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveApproval` (`toolCallId: string & Brand<"@effect-agent/core/ToolCallId">`).
pub fn ApprovalDecisionIntent::tool_call_id(
  self : ApprovalDecisionIntent,
) -> String {
  ffi_get_approval_decision_intent_tool_call_id(self)
}

///|
/// Read the `decision` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveApproval` (`decision: "approved" | "denied"`).
pub fn ApprovalDecisionIntent::decision(
  self : ApprovalDecisionIntent,
) -> String {
  ffi_get_approval_decision_intent_decision(self)
}

///|
/// Read the `resolver` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveApproval` (`resolver: string`).
pub fn ApprovalDecisionIntent::resolver(
  self : ApprovalDecisionIntent,
) -> String {
  ffi_get_approval_decision_intent_resolver(self)
}

///|
/// Read the `reason` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveApproval` (`reason: string`).
pub fn ApprovalDecisionIntent::reason(self : ApprovalDecisionIntent) -> String {
  ffi_get_approval_decision_intent_reason(self)
}

///|
/// Read the `decidedAt` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveApproval` (`decidedAt: Utc`).
pub fn ApprovalDecisionIntent::decided_at(
  self : ApprovalDecisionIntent,
) -> @Data.Utc {
  ffi_get_approval_decision_intent_decided_at(self).cast()
}

///|
/// Read the `canonicalRecordId` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveApproval` (`canonicalRecordId?: (string & Brand<"@effect-agent/thread/RecordId">) | undefined`).
pub fn ApprovalDecisionIntent::canonical_record_id(
  self : ApprovalDecisionIntent,
) -> String? {
  let _jo0 = ffi_get_approval_decision_intent_canonical_record_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type AttachChildToReservationRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type BeginChildBudgetReleaseRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Binding

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type BodyError

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type BoundSource

///|
/// Construct a `BoundSource` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn BoundSource::from_json(json : Json) -> BoundSource {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type BrowserCdpFramesResultItem

///|
/// Read the `frameId` field of `BrowserCdpFramesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/browser-use.BrowserCdp.frames` (`frameId: string`).
pub fn BrowserCdpFramesResultItem::frame_id(
  self : BrowserCdpFramesResultItem,
) -> String {
  ffi_get_browser_cdp_frames_result_item_frame_id(self)
}

///|
/// Read the `parentFrameId` field of `BrowserCdpFramesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/browser-use.BrowserCdp.frames` (`parentFrameId: string | null`).
pub fn BrowserCdpFramesResultItem::parent_frame_id(
  self : BrowserCdpFramesResultItem,
) -> String? {
  let _jo0 = ffi_get_browser_cdp_frames_result_item_parent_frame_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `url` field of `BrowserCdpFramesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/browser-use.BrowserCdp.frames` (`url: string`).
pub fn BrowserCdpFramesResultItem::url(
  self : BrowserCdpFramesResultItem,
) -> String {
  ffi_get_browser_cdp_frames_result_item_url(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type BrowserHandle

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type CanonicalBatch

///|
/// Read the `batchId` field of `CanonicalBatch`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-journal.turnCanonicalBatch` (`batchId: string & Brand<"@effect-agent/thread/BatchId">`).
pub fn CanonicalBatch::batch_id(self : CanonicalBatch) -> String {
  ffi_get_canonical_batch_batch_id(self)
}

///|
/// Read the `producerId` field of `CanonicalBatch`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-journal.turnCanonicalBatch` (`producerId: string & Brand<"@effect-agent/thread/ProducerId">`).
pub fn CanonicalBatch::producer_id(self : CanonicalBatch) -> String {
  ffi_get_canonical_batch_producer_id(self)
}

///|
/// Read the `records` field of `CanonicalBatch`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-journal.turnCanonicalBatch` (`records: readonly [RecordEnvelope, ...RecordEnvelope[]]`).
pub fn CanonicalBatch::records(self : CanonicalBatch) -> Array[RecordEnvelope] {
  let _ja0 : FixedArray[RecordEnvelope] = ffi_get_canonical_batch_records(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type CanonicalRecordEnvelope

///|
/// Read the `threadId` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.observe` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn CanonicalRecordEnvelope::thread_id(
  self : CanonicalRecordEnvelope,
) -> String {
  ffi_get_canonical_record_envelope_thread_id(self)
}

///|
/// Read the `batchId` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.observe` (`batchId: string & Brand<"@effect-agent/thread/BatchId">`).
pub fn CanonicalRecordEnvelope::batch_id(
  self : CanonicalRecordEnvelope,
) -> String {
  ffi_get_canonical_record_envelope_batch_id(self)
}

///|
/// Read the `sequence` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.observe` (`sequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn CanonicalRecordEnvelope::sequence(
  self : CanonicalRecordEnvelope,
) -> Double {
  ffi_get_canonical_record_envelope_sequence(self)
}

///|
/// Read the `offset` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.observe` (`offset: string & Brand<"@effect-agent/thread/ObservationOffset">`).
pub fn CanonicalRecordEnvelope::offset(
  self : CanonicalRecordEnvelope,
) -> String {
  ffi_get_canonical_record_envelope_offset(self)
}

///|
/// Read the `record` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.observe` (`record: RecordEnvelope`).
pub fn CanonicalRecordEnvelope::record(
  self : CanonicalRecordEnvelope,
) -> RecordEnvelope {
  ffi_get_canonical_record_envelope_record(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ChildBudgetReservationRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ChildBudgetReservationSnapshot

///|
/// Read the `reservationId` field of `ChildBudgetReservationSnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.attachChildToReservation` (`reservationId: string & Brand<"@effect-agent/thread/ChildReservationId">`).
pub fn ChildBudgetReservationSnapshot::reservation_id(
  self : ChildBudgetReservationSnapshot,
) -> String {
  ffi_get_child_budget_reservation_snapshot_reservation_id(self)
}

///|
/// Read the `parentSubmissionId` field of `ChildBudgetReservationSnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.attachChildToReservation` (`parentSubmissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn ChildBudgetReservationSnapshot::parent_submission_id(
  self : ChildBudgetReservationSnapshot,
) -> String {
  ffi_get_child_budget_reservation_snapshot_parent_submission_id(self)
}

///|
/// Read the `parentToolCallId` field of `ChildBudgetReservationSnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.attachChildToReservation` (`parentToolCallId: string & Brand<"@effect-agent/core/ToolCallId">`).
pub fn ChildBudgetReservationSnapshot::parent_tool_call_id(
  self : ChildBudgetReservationSnapshot,
) -> String {
  ffi_get_child_budget_reservation_snapshot_parent_tool_call_id(self)
}

///|
/// Read the `childSubmissionId` field of `ChildBudgetReservationSnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.attachChildToReservation` (`childSubmissionId?: (string & Brand<"@effect-agent/core/SubmissionId">) | undefined`).
pub fn ChildBudgetReservationSnapshot::child_submission_id(
  self : ChildBudgetReservationSnapshot,
) -> String? {
  let _jo0 = ffi_get_child_budget_reservation_snapshot_child_submission_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `status` field of `ChildBudgetReservationSnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.attachChildToReservation` (`status: "releasePending" | "released" | "reserved"`).
pub fn ChildBudgetReservationSnapshot::status(
  self : ChildBudgetReservationSnapshot,
) -> String {
  ffi_get_child_budget_reservation_snapshot_status(self)
}

///|
/// Read the `allocation` field of `ChildBudgetReservationSnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.attachChildToReservation` (`allocation: Json`).
pub fn ChildBudgetReservationSnapshot::allocation(
  self : ChildBudgetReservationSnapshot,
) -> AgentJson? {
  let _jo0 = ffi_get_child_budget_reservation_snapshot_allocation(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `allocationDigest` field of `ChildBudgetReservationSnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.attachChildToReservation` (`allocationDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn ChildBudgetReservationSnapshot::allocation_digest(
  self : ChildBudgetReservationSnapshot,
) -> String {
  ffi_get_child_budget_reservation_snapshot_allocation_digest(self)
}

///|
/// Read the `accounting` field of `ChildBudgetReservationSnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.attachChildToReservation` (`accounting?: Json | undefined`).
pub fn ChildBudgetReservationSnapshot::accounting(
  self : ChildBudgetReservationSnapshot,
) -> AgentJson? {
  let _jo0 = ffi_get_child_budget_reservation_snapshot_accounting(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `reservedAt` field of `ChildBudgetReservationSnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.attachChildToReservation` (`reservedAt: Utc`).
pub fn ChildBudgetReservationSnapshot::reserved_at(
  self : ChildBudgetReservationSnapshot,
) -> @Data.Utc {
  ffi_get_child_budget_reservation_snapshot_reserved_at(self).cast()
}

///|
/// Read the `releaseBeganAt` field of `ChildBudgetReservationSnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.attachChildToReservation` (`releaseBeganAt?: Utc | undefined`).
pub fn ChildBudgetReservationSnapshot::release_began_at(
  self : ChildBudgetReservationSnapshot,
) -> @Data.Utc? {
  let _jo0 = ffi_get_child_budget_reservation_snapshot_release_began_at(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `releasedAt` field of `ChildBudgetReservationSnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.attachChildToReservation` (`releasedAt?: Utc | undefined`).
pub fn ChildBudgetReservationSnapshot::released_at(
  self : ChildBudgetReservationSnapshot,
) -> @Data.Utc? {
  let _jo0 = ffi_get_child_budget_reservation_snapshot_released_at(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ChildSettledNotification

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Claim

///|
/// Read the `submissionId` field of `Claim`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.selectHead` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn Claim::submission_id(self : Claim) -> String {
  ffi_get_claim_submission_id(self)
}

///|
/// Read the `attemptId` field of `Claim`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.selectHead` (`attemptId: string & Brand<"@effect-agent/core/AttemptId">`).
pub fn Claim::attempt_id(self : Claim) -> String {
  ffi_get_claim_attempt_id(self)
}

///|
/// Read the `inputPayload` field of `Claim`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.selectHead` (`inputPayload: Json`).
pub fn Claim::input_payload(self : Claim) -> AgentJson? {
  let _jo0 = ffi_get_claim_input_payload(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ClaimJoiningRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ClaimRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type CodeExecutionHostCallResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type CodeExecutionRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type CodeExecutionResult

///|
/// Read the `value` field of `CodeExecutionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/code-executor.CodeExecutor.execute` (`value: Json`).
pub fn CodeExecutionResult::value(self : CodeExecutionResult) -> AgentJson? {
  let _jo0 = ffi_get_code_execution_result_value(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `logs` field of `CodeExecutionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/code-executor.CodeExecutor.execute` (`logs: readonly string[]`).
pub fn CodeExecutionResult::logs(self : CodeExecutionResult) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_code_execution_result_logs(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type CodeHostCall

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type CodeModeDefinition

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type CodeModeOptions

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type CommitBatch

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type CommittedActivityProcessor

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type CompactionRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ContextCompactorCompactElem

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ContextHistoryBoundary

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ContextHistoryEvidence

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ContextHistoryHit

///|
/// Read the `recordId` field of `ContextHistoryHit`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/context-history.ContextHistory.search` (`recordId: string`).
pub fn ContextHistoryHit::record_id(self : ContextHistoryHit) -> String {
  ffi_get_context_history_hit_record_id(self)
}

///|
/// Read the `windowId` field of `ContextHistoryHit`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/context-history.ContextHistory.search` (`windowId: string`).
pub fn ContextHistoryHit::window_id(self : ContextHistoryHit) -> String {
  ffi_get_context_history_hit_window_id(self)
}

///|
/// Read the `text` field of `ContextHistoryHit`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/context-history.ContextHistory.search` (`text: string`).
pub fn ContextHistoryHit::text(self : ContextHistoryHit) -> String {
  ffi_get_context_history_hit_text(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ContextHistoryPage

///|
/// Read the `recordId` field of `ContextHistoryPage`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/context-history.ContextHistory.read` (`recordId: string`).
pub fn ContextHistoryPage::record_id(self : ContextHistoryPage) -> String {
  ffi_get_context_history_page_record_id(self)
}

///|
/// Read the `windowId` field of `ContextHistoryPage`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/context-history.ContextHistory.read` (`windowId: string`).
pub fn ContextHistoryPage::window_id(self : ContextHistoryPage) -> String {
  ffi_get_context_history_page_window_id(self)
}

///|
/// Read the `text` field of `ContextHistoryPage`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/context-history.ContextHistory.read` (`text: string`).
pub fn ContextHistoryPage::text(self : ContextHistoryPage) -> String {
  ffi_get_context_history_page_text(self)
}

///|
/// Read the `nextOffset` field of `ContextHistoryPage`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/context-history.ContextHistory.read` (`nextOffset: number | null`).
pub fn ContextHistoryPage::next_offset(self : ContextHistoryPage) -> Double? {
  let _jo0 = ffi_get_context_history_page_next_offset(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ContextHistoryProjection

///|
/// Read the `evidence` field of `ContextHistoryProjection`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-context-history-projection.project` (`evidence?: ContextHistoryEvidence | undefined`).
pub fn ContextHistoryProjection::evidence(
  self : ContextHistoryProjection,
) -> ContextHistoryEvidence? {
  let _jo0 = ffi_get_context_history_projection_evidence(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `boundary` field of `ContextHistoryProjection`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-context-history-projection.project` (`boundary?: ContextHistoryBoundary | undefined`).
pub fn ContextHistoryProjection::boundary(
  self : ContextHistoryProjection,
) -> ContextHistoryBoundary? {
  let _jo0 = ffi_get_context_history_projection_boundary(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ContextHistoryRead

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ContextHistorySearch

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Declaration

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DeclaredToolCallEvidence

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Definition

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DefinitionDigestInput

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DefinitionDigests

///|
/// Read the `agent` field of `DefinitionDigests`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/digest.digestDefinitions` (`agent: string & Brand<"@effect-agent/thread/Digest">`).
pub fn DefinitionDigests::agent(self : DefinitionDigests) -> String {
  ffi_get_definition_digests_agent(self)
}

///|
/// Read the `model` field of `DefinitionDigests`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/digest.digestDefinitions` (`model: string & Brand<"@effect-agent/thread/Digest">`).
pub fn DefinitionDigests::model(self : DefinitionDigests) -> String {
  ffi_get_definition_digests_model(self)
}

///|
/// Read the `tools` field of `DefinitionDigests`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/digest.digestDefinitions` (`tools: string & Brand<"@effect-agent/thread/Digest">`).
pub fn DefinitionDigests::tools(self : DefinitionDigests) -> String {
  ffi_get_definition_digests_tools(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DefinitionValue

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DetachedRun

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Diagnostic

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableAgentRuntimeDiscoverWorkResult

///|
/// Read the `cursor` field of `DurableAgentRuntimeDiscoverWorkResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.discoverWork` (`cursor?: string | undefined`).
pub fn DurableAgentRuntimeDiscoverWorkResult::cursor(
  self : DurableAgentRuntimeDiscoverWorkResult,
) -> String? {
  let _jo0 = ffi_get_durable_agent_runtime_discover_work_result_cursor(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableAgentRuntimeDiscoverWorkThreadsResult

///|
/// Read the `threadIds` field of `DurableAgentRuntimeDiscoverWorkThreadsResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.discoverWorkThreads` (`threadIds: readonly (string & Brand<"@effect-agent/core/ThreadId">)[]`).
pub fn DurableAgentRuntimeDiscoverWorkThreadsResult::thread_ids(
  self : DurableAgentRuntimeDiscoverWorkThreadsResult,
) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_durable_agent_runtime_discover_work_threads_result_thread_ids(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `afterThreadId` field of `DurableAgentRuntimeDiscoverWorkThreadsResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.discoverWorkThreads` (`afterThreadId?: (string & Brand<"@effect-agent/core/ThreadId">) | undefined`).
pub fn DurableAgentRuntimeDiscoverWorkThreadsResult::after_thread_id(
  self : DurableAgentRuntimeDiscoverWorkThreadsResult,
) -> String? {
  let _jo0 = ffi_get_durable_agent_runtime_discover_work_threads_result_after_thread_id(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableAgentRuntimeInput

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableAgentRuntimeInspectSubmissionStatusResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableAgentRuntimeMessagingHostResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableAgentRuntimeRebuildWorkIndexResult

///|
/// Read the `threadId` field of `DurableAgentRuntimeRebuildWorkIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.rebuildWorkIndex` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn DurableAgentRuntimeRebuildWorkIndexResult::thread_id(
  self : DurableAgentRuntimeRebuildWorkIndexResult,
) -> String {
  ffi_get_durable_agent_runtime_rebuild_work_index_result_thread_id(self)
}

///|
/// Read the `state` field of `DurableAgentRuntimeRebuildWorkIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.rebuildWorkIndex` (`state: "ready" | "rebuilding"`).
pub fn DurableAgentRuntimeRebuildWorkIndexResult::state(
  self : DurableAgentRuntimeRebuildWorkIndexResult,
) -> String {
  ffi_get_durable_agent_runtime_rebuild_work_index_result_state(self)
}

///|
/// Read the `throughSequence` field of `DurableAgentRuntimeRebuildWorkIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.rebuildWorkIndex` (`throughSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn DurableAgentRuntimeRebuildWorkIndexResult::through_sequence(
  self : DurableAgentRuntimeRebuildWorkIndexResult,
) -> Double {
  ffi_get_durable_agent_runtime_rebuild_work_index_result_through_sequence(self)
}

///|
/// Read the `tailSequence` field of `DurableAgentRuntimeRebuildWorkIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.rebuildWorkIndex` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn DurableAgentRuntimeRebuildWorkIndexResult::tail_sequence(
  self : DurableAgentRuntimeRebuildWorkIndexResult,
) -> Double {
  ffi_get_durable_agent_runtime_rebuild_work_index_result_tail_sequence(self)
}

///|
/// Read the `processedRecords` field of `DurableAgentRuntimeRebuildWorkIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.rebuildWorkIndex` (`processedRecords: number`).
pub fn DurableAgentRuntimeRebuildWorkIndexResult::processed_records(
  self : DurableAgentRuntimeRebuildWorkIndexResult,
) -> Double {
  ffi_get_durable_agent_runtime_rebuild_work_index_result_processed_records(
    self,
  )
}

///|
/// Read the `processedBytes` field of `DurableAgentRuntimeRebuildWorkIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.rebuildWorkIndex` (`processedBytes: number`).
pub fn DurableAgentRuntimeRebuildWorkIndexResult::processed_bytes(
  self : DurableAgentRuntimeRebuildWorkIndexResult,
) -> Double {
  ffi_get_durable_agent_runtime_rebuild_work_index_result_processed_bytes(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableAgentRuntimeSubmissionStatusResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableAgentRuntimeWorkerHostResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableRuntimeFailpointHandler

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableStepDoResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableStepExecute

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableSubmitAgent

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type DurableSubmitOptions

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type EmitterRequest

///|
/// Construct a `EmitterRequest` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn EmitterRequest::from_json(json : Json) -> EmitterRequest {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type EncodedInput

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type EnginePromptTransform

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Entries

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type EventSource

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type EventSourceOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ExecutionCheckpoint

///|
/// Read the `progress` field of `ExecutionCheckpoint`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.readExecution` (`progress: RunContinuation`).
pub fn ExecutionCheckpoint::progress(
  self : ExecutionCheckpoint,
) -> RunContinuation {
  ffi_get_execution_checkpoint_progress(self)
}

///|
/// Read the `operational` field of `ExecutionCheckpoint`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.readExecution` (`operational: readonly RecordEnvelope[]`).
pub fn ExecutionCheckpoint::operational(
  self : ExecutionCheckpoint,
) -> Array[RecordEnvelope] {
  let _ja0 : FixedArray[RecordEnvelope] = ffi_get_execution_checkpoint_operational(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `canonicalRecords` field of `ExecutionCheckpoint`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.readExecution` (`canonicalRecords: number`).
pub fn ExecutionCheckpoint::canonical_records(
  self : ExecutionCheckpoint,
) -> Double {
  ffi_get_execution_checkpoint_canonical_records(self)
}

///|
/// Read the `originalSequence` field of `ExecutionCheckpoint`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.readExecution` (`originalSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ExecutionCheckpoint::original_sequence(
  self : ExecutionCheckpoint,
) -> Double {
  ffi_get_execution_checkpoint_original_sequence(self)
}

///|
/// Read the `throughSequence` field of `ExecutionCheckpoint`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.readExecution` (`throughSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ExecutionCheckpoint::through_sequence(
  self : ExecutionCheckpoint,
) -> Double {
  ffi_get_execution_checkpoint_through_sequence(self)
}

///|
/// Read the `batchId` field of `ExecutionCheckpoint`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.readExecution` (`batchId: string & Brand<"@effect-agent/thread/BatchId">`).
pub fn ExecutionCheckpoint::batch_id(self : ExecutionCheckpoint) -> String {
  ffi_get_execution_checkpoint_batch_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ExecutionRead

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ExecutionUpdate

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ExportedRecord

///|
/// Read the `recordId` field of `ExportedRecord`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/record-format.decodeExportRecord` (`recordId: string & Brand<"@effect-agent/thread/RecordId">`).
pub fn ExportedRecord::record_id(self : ExportedRecord) -> String {
  ffi_get_exported_record_record_id(self)
}

///|
/// Read the `family` field of `ExportedRecord`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/record-format.decodeExportRecord` (`family: "thread"`).
pub fn ExportedRecord::family(self : ExportedRecord) -> String {
  ffi_get_exported_record_family(self)
}

///|
/// Read the `createdAt` field of `ExportedRecord`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/record-format.decodeExportRecord` (`createdAt: Utc`).
pub fn ExportedRecord::created_at(self : ExportedRecord) -> @Data.Utc {
  ffi_get_exported_record_created_at(self).cast()
}

///|
/// Read the `deploymentId` field of `ExportedRecord`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/record-format.decodeExportRecord` (`deploymentId: string & Brand<"@effect-agent/thread/DeploymentId">`).
pub fn ExportedRecord::deployment_id(self : ExportedRecord) -> String {
  ffi_get_exported_record_deployment_id(self)
}

///|
/// Read the `wire` field of `ExportedRecord`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/record-format.decodeExportRecord` (`wire: Json`).
pub fn ExportedRecord::wire(self : ExportedRecord) -> AgentJson? {
  let _jo0 = ffi_get_exported_record_wire(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type FailureDiagnosticCaptureContextOut

///|
/// Read the `agentId` field of `FailureDiagnosticCaptureContextOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/failure-diagnostic.captureContext` (`agentId?: string | undefined`).
pub fn FailureDiagnosticCaptureContextOut::agent_id(
  self : FailureDiagnosticCaptureContextOut,
) -> String? {
  let _jo0 = ffi_get_failure_diagnostic_capture_context_out_agent_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `threadId` field of `FailureDiagnosticCaptureContextOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/failure-diagnostic.captureContext` (`threadId?: string | undefined`).
pub fn FailureDiagnosticCaptureContextOut::thread_id(
  self : FailureDiagnosticCaptureContextOut,
) -> String? {
  let _jo0 = ffi_get_failure_diagnostic_capture_context_out_thread_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `runId` field of `FailureDiagnosticCaptureContextOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/failure-diagnostic.captureContext` (`runId?: string | undefined`).
pub fn FailureDiagnosticCaptureContextOut::run_id(
  self : FailureDiagnosticCaptureContextOut,
) -> String? {
  let _jo0 = ffi_get_failure_diagnostic_capture_context_out_run_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `submissionId` field of `FailureDiagnosticCaptureContextOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/failure-diagnostic.captureContext` (`submissionId?: string | undefined`).
pub fn FailureDiagnosticCaptureContextOut::submission_id(
  self : FailureDiagnosticCaptureContextOut,
) -> String? {
  let _jo0 = ffi_get_failure_diagnostic_capture_context_out_submission_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `attemptId` field of `FailureDiagnosticCaptureContextOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/failure-diagnostic.captureContext` (`attemptId?: string | undefined`).
pub fn FailureDiagnosticCaptureContextOut::attempt_id(
  self : FailureDiagnosticCaptureContextOut,
) -> String? {
  let _jo0 = ffi_get_failure_diagnostic_capture_context_out_attempt_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `turnId` field of `FailureDiagnosticCaptureContextOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/failure-diagnostic.captureContext` (`turnId?: string | undefined`).
pub fn FailureDiagnosticCaptureContextOut::turn_id(
  self : FailureDiagnosticCaptureContextOut,
) -> String? {
  let _jo0 = ffi_get_failure_diagnostic_capture_context_out_turn_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `toolCallId` field of `FailureDiagnosticCaptureContextOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/failure-diagnostic.captureContext` (`toolCallId?: string | undefined`).
pub fn FailureDiagnosticCaptureContextOut::tool_call_id(
  self : FailureDiagnosticCaptureContextOut,
) -> String? {
  let _jo0 = ffi_get_failure_diagnostic_capture_context_out_tool_call_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `toolName` field of `FailureDiagnosticCaptureContextOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/failure-diagnostic.captureContext` (`toolName?: string | undefined`).
pub fn FailureDiagnosticCaptureContextOut::tool_name(
  self : FailureDiagnosticCaptureContextOut,
) -> String? {
  let _jo0 = ffi_get_failure_diagnostic_capture_context_out_tool_name(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `callId` field of `FailureDiagnosticCaptureContextOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/failure-diagnostic.captureContext` (`callId?: string | undefined`).
pub fn FailureDiagnosticCaptureContextOut::call_id(
  self : FailureDiagnosticCaptureContextOut,
) -> String? {
  let _jo0 = ffi_get_failure_diagnostic_capture_context_out_call_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `check` field of `FailureDiagnosticCaptureContextOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/failure-diagnostic.captureContext` (`check?: string | undefined`).
pub fn FailureDiagnosticCaptureContextOut::check(
  self : FailureDiagnosticCaptureContextOut,
) -> String? {
  let _jo0 = ffi_get_failure_diagnostic_capture_context_out_check(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `operation` field of `FailureDiagnosticCaptureContextOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/failure-diagnostic.captureContext` (`operation?: string | undefined`).
pub fn FailureDiagnosticCaptureContextOut::operation(
  self : FailureDiagnosticCaptureContextOut,
) -> String? {
  let _jo0 = ffi_get_failure_diagnostic_capture_context_out_operation(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type InputPromptValue

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type IntegrityReport

///|
/// Read the `threadId` field of `IntegrityReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.verify` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn IntegrityReport::thread_id(self : IntegrityReport) -> String {
  ffi_get_integrity_report_thread_id(self)
}

///|
/// Read the `tailSequence` field of `IntegrityReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.verify` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn IntegrityReport::tail_sequence(self : IntegrityReport) -> Double {
  ffi_get_integrity_report_tail_sequence(self)
}

///|
/// Read the `recordCount` field of `IntegrityReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.verify` (`recordCount: number`).
pub fn IntegrityReport::record_count(self : IntegrityReport) -> Double {
  ffi_get_integrity_report_record_count(self)
}

///|
/// Read the `submissionCount` field of `IntegrityReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.verify` (`submissionCount: number`).
pub fn IntegrityReport::submission_count(self : IntegrityReport) -> Double {
  ffi_get_integrity_report_submission_count(self)
}

///|
/// Read the `ok` field of `IntegrityReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.verify` (`ok: boolean`).
pub fn IntegrityReport::ok(self : IntegrityReport) -> Bool {
  @ffi.ffi_to_bool(ffi_get_integrity_report_ok(self))
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type InteractiveBrowserPolicy

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type JoiningClaim

///|
/// Read the `submissionId` field of `JoiningClaim`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.claimJoining` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn JoiningClaim::submission_id(self : JoiningClaim) -> String {
  ffi_get_joining_claim_submission_id(self)
}

///|
/// Read the `queueSequence` field of `JoiningClaim`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.claimJoining` (`queueSequence: number & Brand<"@effect-agent/thread/QueueSequence">`).
pub fn JoiningClaim::queue_sequence(self : JoiningClaim) -> Double {
  ffi_get_joining_claim_queue_sequence(self)
}

///|
/// Read the `inputPayload` field of `JoiningClaim`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.claimJoining` (`inputPayload: Json`).
pub fn JoiningClaim::input_payload(self : JoiningClaim) -> AgentJson? {
  let _jo0 = ffi_get_joining_claim_input_payload(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type JournalBoundary

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type JournalMetadata

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type LifecyclePublication

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type LifecyclePublicationStorage

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MarkInputAppliedRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MarkJoinedRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MarkReadyRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MarkUnknownRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryDocument

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryIndexQuery

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryIndexReplacement

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryIndexSearch

///|
/// Read the `scannedChunks` field of `MemoryIndexSearch`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory-index.SemanticMemoryIndex.search` (`scannedChunks: number`).
pub fn MemoryIndexSearch::scanned_chunks(self : MemoryIndexSearch) -> Double {
  ffi_get_memory_index_search_scanned_chunks(self)
}

///|
/// Construct a `MemoryIndexSearch` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn MemoryIndexSearch::from_json(json : Json) -> MemoryIndexSearch {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryIndexSource

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryKey

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryNamespaceDefineOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryNamespaceOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryNamespaceRight

///|
/// Construct a `MemoryNamespaceRight` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `MemoryNamespaceRight`.
pub fn MemoryNamespaceRight::make(address~ : String) -> MemoryNamespaceRight {
  ffi_opts_memory_namespace_left(@ffi.js(address)).cast()
}

///|
/// Construct a `MemoryNamespaceRight` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn MemoryNamespaceRight::from_json(json : Json) -> MemoryNamespaceRight {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryNotesOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryRecallLimits

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryRecallSource

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryRevalidationLookup

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryRevalidationRevalidateMemoryLookupResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MemoryWrite

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Message

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryApplyMessageDeliveryChangeOutOk

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryChange

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryDriverProcessResult

///|
/// Read the `envelopeDigest` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`envelopeDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn MessageDeliveryDriverProcessResult::envelope_digest(
  self : MessageDeliveryDriverProcessResult,
) -> String {
  ffi_get_message_delivery_driver_process_result_envelope_digest(self)
}

///|
/// Read the `predecessor` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`predecessor?: (string & Brand<"@effect-agent/thread/IdempotencyKey">) | undefined`).
pub fn MessageDeliveryDriverProcessResult::predecessor(
  self : MessageDeliveryDriverProcessResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_driver_process_result_predecessor(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`createdAtMillis: number`).
pub fn MessageDeliveryDriverProcessResult::created_at_millis(
  self : MessageDeliveryDriverProcessResult,
) -> Double {
  ffi_get_message_delivery_driver_process_result_created_at_millis(self)
}

///|
/// Read the `initialDeadlineAtMillis` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`initialDeadlineAtMillis: number`).
pub fn MessageDeliveryDriverProcessResult::initial_deadline_at_millis(
  self : MessageDeliveryDriverProcessResult,
) -> Double {
  ffi_get_message_delivery_driver_process_result_initial_deadline_at_millis(
    self,
  )
}

///|
/// Read the `deadlineAtMillis` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`deadlineAtMillis: number`).
pub fn MessageDeliveryDriverProcessResult::deadline_at_millis(
  self : MessageDeliveryDriverProcessResult,
) -> Double {
  ffi_get_message_delivery_driver_process_result_deadline_at_millis(self)
}

///|
/// Read the `version` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`version: number`).
pub fn MessageDeliveryDriverProcessResult::version(
  self : MessageDeliveryDriverProcessResult,
) -> Double {
  ffi_get_message_delivery_driver_process_result_version(self)
}

///|
/// Read the `status` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`status: "accepted" | "parked" | "pending" | "processed" | "refused"`).
pub fn MessageDeliveryDriverProcessResult::status(
  self : MessageDeliveryDriverProcessResult,
) -> String {
  ffi_get_message_delivery_driver_process_result_status(self)
}

///|
/// Read the `receipt` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`receipt: Receipt | null`).
pub fn MessageDeliveryDriverProcessResult::receipt(
  self : MessageDeliveryDriverProcessResult,
) -> Receipt? {
  let _jo0 = ffi_get_message_delivery_driver_process_result_receipt(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `settlement` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`settlement: Settlement | null`).
pub fn MessageDeliveryDriverProcessResult::settlement(
  self : MessageDeliveryDriverProcessResult,
) -> Settlement? {
  let _jo0 = ffi_get_message_delivery_driver_process_result_settlement(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `refusal` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`refusal: string | null`).
pub fn MessageDeliveryDriverProcessResult::refusal(
  self : MessageDeliveryDriverProcessResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_driver_process_result_refusal(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `parkReason` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`parkReason: "awaiting-settlement" | "deadline" | "exhausted" | "status-unavailable" | null`).
pub fn MessageDeliveryDriverProcessResult::park_reason(
  self : MessageDeliveryDriverProcessResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_driver_process_result_park_reason(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `leaseUntilMillis` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`leaseUntilMillis: number | null`).
pub fn MessageDeliveryDriverProcessResult::lease_until_millis(
  self : MessageDeliveryDriverProcessResult,
) -> Double? {
  let _jo0 = ffi_get_message_delivery_driver_process_result_lease_until_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lastFailureDiagnostic` field of `MessageDeliveryDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.process` (`lastFailureDiagnostic?: Diagnostic | undefined`).
pub fn MessageDeliveryDriverProcessResult::last_failure_diagnostic(
  self : MessageDeliveryDriverProcessResult,
) -> Diagnostic? {
  let _jo0 = ffi_get_message_delivery_driver_process_result_last_failure_diagnostic(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryDriverRetryResult

///|
/// Read the `envelopeDigest` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`envelopeDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn MessageDeliveryDriverRetryResult::envelope_digest(
  self : MessageDeliveryDriverRetryResult,
) -> String {
  ffi_get_message_delivery_driver_retry_result_envelope_digest(self)
}

///|
/// Read the `predecessor` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`predecessor?: (string & Brand<"@effect-agent/thread/IdempotencyKey">) | undefined`).
pub fn MessageDeliveryDriverRetryResult::predecessor(
  self : MessageDeliveryDriverRetryResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_driver_retry_result_predecessor(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`createdAtMillis: number`).
pub fn MessageDeliveryDriverRetryResult::created_at_millis(
  self : MessageDeliveryDriverRetryResult,
) -> Double {
  ffi_get_message_delivery_driver_retry_result_created_at_millis(self)
}

///|
/// Read the `initialDeadlineAtMillis` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`initialDeadlineAtMillis: number`).
pub fn MessageDeliveryDriverRetryResult::initial_deadline_at_millis(
  self : MessageDeliveryDriverRetryResult,
) -> Double {
  ffi_get_message_delivery_driver_retry_result_initial_deadline_at_millis(self)
}

///|
/// Read the `deadlineAtMillis` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`deadlineAtMillis: number`).
pub fn MessageDeliveryDriverRetryResult::deadline_at_millis(
  self : MessageDeliveryDriverRetryResult,
) -> Double {
  ffi_get_message_delivery_driver_retry_result_deadline_at_millis(self)
}

///|
/// Read the `version` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`version: number`).
pub fn MessageDeliveryDriverRetryResult::version(
  self : MessageDeliveryDriverRetryResult,
) -> Double {
  ffi_get_message_delivery_driver_retry_result_version(self)
}

///|
/// Read the `status` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`status: "accepted" | "parked" | "pending" | "processed" | "refused"`).
pub fn MessageDeliveryDriverRetryResult::status(
  self : MessageDeliveryDriverRetryResult,
) -> String {
  ffi_get_message_delivery_driver_retry_result_status(self)
}

///|
/// Read the `receipt` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`receipt: Receipt | null`).
pub fn MessageDeliveryDriverRetryResult::receipt(
  self : MessageDeliveryDriverRetryResult,
) -> Receipt? {
  let _jo0 = ffi_get_message_delivery_driver_retry_result_receipt(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `settlement` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`settlement: Settlement | null`).
pub fn MessageDeliveryDriverRetryResult::settlement(
  self : MessageDeliveryDriverRetryResult,
) -> Settlement? {
  let _jo0 = ffi_get_message_delivery_driver_retry_result_settlement(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `refusal` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`refusal: string | null`).
pub fn MessageDeliveryDriverRetryResult::refusal(
  self : MessageDeliveryDriverRetryResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_driver_retry_result_refusal(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `parkReason` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`parkReason: "awaiting-settlement" | "deadline" | "exhausted" | "status-unavailable" | null`).
pub fn MessageDeliveryDriverRetryResult::park_reason(
  self : MessageDeliveryDriverRetryResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_driver_retry_result_park_reason(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `leaseUntilMillis` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`leaseUntilMillis: number | null`).
pub fn MessageDeliveryDriverRetryResult::lease_until_millis(
  self : MessageDeliveryDriverRetryResult,
) -> Double? {
  let _jo0 = ffi_get_message_delivery_driver_retry_result_lease_until_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lastFailureDiagnostic` field of `MessageDeliveryDriverRetryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.retry` (`lastFailureDiagnostic?: Diagnostic | undefined`).
pub fn MessageDeliveryDriverRetryResult::last_failure_diagnostic(
  self : MessageDeliveryDriverRetryResult,
) -> Diagnostic? {
  let _jo0 = ffi_get_message_delivery_driver_retry_result_last_failure_diagnostic(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryDriverRunDueResultItem

///|
/// Read the `envelopeDigest` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`envelopeDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn MessageDeliveryDriverRunDueResultItem::envelope_digest(
  self : MessageDeliveryDriverRunDueResultItem,
) -> String {
  ffi_get_message_delivery_driver_run_due_result_item_envelope_digest(self)
}

///|
/// Read the `predecessor` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`predecessor?: (string & Brand<"@effect-agent/thread/IdempotencyKey">) | undefined`).
pub fn MessageDeliveryDriverRunDueResultItem::predecessor(
  self : MessageDeliveryDriverRunDueResultItem,
) -> String? {
  let _jo0 = ffi_get_message_delivery_driver_run_due_result_item_predecessor(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`createdAtMillis: number`).
pub fn MessageDeliveryDriverRunDueResultItem::created_at_millis(
  self : MessageDeliveryDriverRunDueResultItem,
) -> Double {
  ffi_get_message_delivery_driver_run_due_result_item_created_at_millis(self)
}

///|
/// Read the `initialDeadlineAtMillis` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`initialDeadlineAtMillis: number`).
pub fn MessageDeliveryDriverRunDueResultItem::initial_deadline_at_millis(
  self : MessageDeliveryDriverRunDueResultItem,
) -> Double {
  ffi_get_message_delivery_driver_run_due_result_item_initial_deadline_at_millis(
    self,
  )
}

///|
/// Read the `deadlineAtMillis` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`deadlineAtMillis: number`).
pub fn MessageDeliveryDriverRunDueResultItem::deadline_at_millis(
  self : MessageDeliveryDriverRunDueResultItem,
) -> Double {
  ffi_get_message_delivery_driver_run_due_result_item_deadline_at_millis(self)
}

///|
/// Read the `version` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`version: number`).
pub fn MessageDeliveryDriverRunDueResultItem::version(
  self : MessageDeliveryDriverRunDueResultItem,
) -> Double {
  ffi_get_message_delivery_driver_run_due_result_item_version(self)
}

///|
/// Read the `status` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`status: "accepted" | "parked" | "pending" | "processed" | "refused"`).
pub fn MessageDeliveryDriverRunDueResultItem::status(
  self : MessageDeliveryDriverRunDueResultItem,
) -> String {
  ffi_get_message_delivery_driver_run_due_result_item_status(self)
}

///|
/// Read the `receipt` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`receipt: Receipt | null`).
pub fn MessageDeliveryDriverRunDueResultItem::receipt(
  self : MessageDeliveryDriverRunDueResultItem,
) -> Receipt? {
  let _jo0 = ffi_get_message_delivery_driver_run_due_result_item_receipt(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `settlement` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`settlement: Settlement | null`).
pub fn MessageDeliveryDriverRunDueResultItem::settlement(
  self : MessageDeliveryDriverRunDueResultItem,
) -> Settlement? {
  let _jo0 = ffi_get_message_delivery_driver_run_due_result_item_settlement(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `refusal` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`refusal: string | null`).
pub fn MessageDeliveryDriverRunDueResultItem::refusal(
  self : MessageDeliveryDriverRunDueResultItem,
) -> String? {
  let _jo0 = ffi_get_message_delivery_driver_run_due_result_item_refusal(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `parkReason` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`parkReason: "awaiting-settlement" | "deadline" | "exhausted" | "status-unavailable" | null`).
pub fn MessageDeliveryDriverRunDueResultItem::park_reason(
  self : MessageDeliveryDriverRunDueResultItem,
) -> String? {
  let _jo0 = ffi_get_message_delivery_driver_run_due_result_item_park_reason(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `leaseUntilMillis` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`leaseUntilMillis: number | null`).
pub fn MessageDeliveryDriverRunDueResultItem::lease_until_millis(
  self : MessageDeliveryDriverRunDueResultItem,
) -> Double? {
  let _jo0 = ffi_get_message_delivery_driver_run_due_result_item_lease_until_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lastFailureDiagnostic` field of `MessageDeliveryDriverRunDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryDriver.runDue` (`lastFailureDiagnostic?: Diagnostic | undefined`).
pub fn MessageDeliveryDriverRunDueResultItem::last_failure_diagnostic(
  self : MessageDeliveryDriverRunDueResultItem,
) -> Diagnostic? {
  let _jo0 = ffi_get_message_delivery_driver_run_due_result_item_last_failure_diagnostic(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryLeft

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryMessageDeliveryCapacityOut

///|
/// Read the `pending` field of `MessageDeliveryMessageDeliveryCapacityOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.messageDeliveryCapacity` (`pending: number`).
pub fn MessageDeliveryMessageDeliveryCapacityOut::pending(
  self : MessageDeliveryMessageDeliveryCapacityOut,
) -> Double {
  ffi_get_message_delivery_message_delivery_capacity_out_pending(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem

///|
/// Read the `envelopeDigest` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`envelopeDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::envelope_digest(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> String {
  ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_envelope_digest(
    self,
  )
}

///|
/// Read the `predecessor` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`predecessor?: (string & Brand<"@effect-agent/thread/IdempotencyKey">) | undefined`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::predecessor(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> String? {
  let _jo0 = ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_predecessor(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`createdAtMillis: number`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::created_at_millis(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> Double {
  ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_created_at_millis(
    self,
  )
}

///|
/// Read the `initialDeadlineAtMillis` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`initialDeadlineAtMillis: number`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::initial_deadline_at_millis(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> Double {
  ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_initial_deadline_at_millis(
    self,
  )
}

///|
/// Read the `deadlineAtMillis` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`deadlineAtMillis: number`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::deadline_at_millis(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> Double {
  ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_deadline_at_millis(
    self,
  )
}

///|
/// Read the `version` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`version: number`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::version(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> Double {
  ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_version(
    self,
  )
}

///|
/// Read the `status` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`status: "accepted" | "parked" | "pending" | "processed" | "refused"`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::status(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> String {
  ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_status(
    self,
  )
}

///|
/// Read the `receipt` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`receipt: Receipt | null`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::receipt(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> Receipt? {
  let _jo0 = ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_receipt(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `settlement` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`settlement: Settlement | null`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::settlement(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> Settlement? {
  let _jo0 = ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_settlement(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `refusal` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`refusal: string | null`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::refusal(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> String? {
  let _jo0 = ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_refusal(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `parkReason` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`parkReason: "awaiting-settlement" | "deadline" | "exhausted" | "status-unavailable" | null`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::park_reason(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> String? {
  let _jo0 = ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_park_reason(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `leaseUntilMillis` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`leaseUntilMillis: number | null`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::lease_until_millis(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> Double? {
  let _jo0 = ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_lease_until_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lastFailureDiagnostic` field of `MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareCanonicalMessageDeliveries` (`lastFailureDiagnostic?: Diagnostic | undefined`).
pub fn MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem::last_failure_diagnostic(
  self : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> Diagnostic? {
  let _jo0 = ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_last_failure_diagnostic(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryPrepareMessageDeliveryResult

///|
/// Read the `envelopeDigest` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`envelopeDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::envelope_digest(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> String {
  ffi_get_message_delivery_prepare_message_delivery_result_envelope_digest(self)
}

///|
/// Read the `predecessor` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`predecessor?: (string & Brand<"@effect-agent/thread/IdempotencyKey">) | undefined`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::predecessor(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_prepare_message_delivery_result_predecessor(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`createdAtMillis: number`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::created_at_millis(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> Double {
  ffi_get_message_delivery_prepare_message_delivery_result_created_at_millis(
    self,
  )
}

///|
/// Read the `initialDeadlineAtMillis` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`initialDeadlineAtMillis: number`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::initial_deadline_at_millis(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> Double {
  ffi_get_message_delivery_prepare_message_delivery_result_initial_deadline_at_millis(
    self,
  )
}

///|
/// Read the `deadlineAtMillis` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`deadlineAtMillis: number`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::deadline_at_millis(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> Double {
  ffi_get_message_delivery_prepare_message_delivery_result_deadline_at_millis(
    self,
  )
}

///|
/// Read the `version` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`version: number`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::version(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> Double {
  ffi_get_message_delivery_prepare_message_delivery_result_version(self)
}

///|
/// Read the `status` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`status: "accepted" | "parked" | "pending" | "processed" | "refused"`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::status(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> String {
  ffi_get_message_delivery_prepare_message_delivery_result_status(self)
}

///|
/// Read the `receipt` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`receipt: Receipt | null`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::receipt(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> Receipt? {
  let _jo0 = ffi_get_message_delivery_prepare_message_delivery_result_receipt(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `settlement` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`settlement: Settlement | null`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::settlement(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> Settlement? {
  let _jo0 = ffi_get_message_delivery_prepare_message_delivery_result_settlement(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `refusal` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`refusal: string | null`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::refusal(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_prepare_message_delivery_result_refusal(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `parkReason` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`parkReason: "awaiting-settlement" | "deadline" | "exhausted" | "status-unavailable" | null`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::park_reason(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_prepare_message_delivery_result_park_reason(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `leaseUntilMillis` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`leaseUntilMillis: number | null`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::lease_until_millis(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> Double? {
  let _jo0 = ffi_get_message_delivery_prepare_message_delivery_result_lease_until_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lastFailureDiagnostic` field of `MessageDeliveryPrepareMessageDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.prepareMessageDelivery` (`lastFailureDiagnostic?: Diagnostic | undefined`).
pub fn MessageDeliveryPrepareMessageDeliveryResult::last_failure_diagnostic(
  self : MessageDeliveryPrepareMessageDeliveryResult,
) -> Diagnostic? {
  let _jo0 = ffi_get_message_delivery_prepare_message_delivery_result_last_failure_diagnostic(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryReadPendingResultItem

///|
/// Read the `envelopeDigest` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`envelopeDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn MessageDeliveryReadPendingResultItem::envelope_digest(
  self : MessageDeliveryReadPendingResultItem,
) -> String {
  ffi_get_message_delivery_read_pending_result_item_envelope_digest(self)
}

///|
/// Read the `predecessor` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`predecessor?: (string & Brand<"@effect-agent/thread/IdempotencyKey">) | undefined`).
pub fn MessageDeliveryReadPendingResultItem::predecessor(
  self : MessageDeliveryReadPendingResultItem,
) -> String? {
  let _jo0 = ffi_get_message_delivery_read_pending_result_item_predecessor(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`createdAtMillis: number`).
pub fn MessageDeliveryReadPendingResultItem::created_at_millis(
  self : MessageDeliveryReadPendingResultItem,
) -> Double {
  ffi_get_message_delivery_read_pending_result_item_created_at_millis(self)
}

///|
/// Read the `initialDeadlineAtMillis` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`initialDeadlineAtMillis: number`).
pub fn MessageDeliveryReadPendingResultItem::initial_deadline_at_millis(
  self : MessageDeliveryReadPendingResultItem,
) -> Double {
  ffi_get_message_delivery_read_pending_result_item_initial_deadline_at_millis(
    self,
  )
}

///|
/// Read the `deadlineAtMillis` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`deadlineAtMillis: number`).
pub fn MessageDeliveryReadPendingResultItem::deadline_at_millis(
  self : MessageDeliveryReadPendingResultItem,
) -> Double {
  ffi_get_message_delivery_read_pending_result_item_deadline_at_millis(self)
}

///|
/// Read the `version` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`version: number`).
pub fn MessageDeliveryReadPendingResultItem::version(
  self : MessageDeliveryReadPendingResultItem,
) -> Double {
  ffi_get_message_delivery_read_pending_result_item_version(self)
}

///|
/// Read the `status` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`status: "accepted" | "parked" | "pending" | "processed" | "refused"`).
pub fn MessageDeliveryReadPendingResultItem::status(
  self : MessageDeliveryReadPendingResultItem,
) -> String {
  ffi_get_message_delivery_read_pending_result_item_status(self)
}

///|
/// Read the `receipt` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`receipt: Receipt | null`).
pub fn MessageDeliveryReadPendingResultItem::receipt(
  self : MessageDeliveryReadPendingResultItem,
) -> Receipt? {
  let _jo0 = ffi_get_message_delivery_read_pending_result_item_receipt(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `settlement` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`settlement: Settlement | null`).
pub fn MessageDeliveryReadPendingResultItem::settlement(
  self : MessageDeliveryReadPendingResultItem,
) -> Settlement? {
  let _jo0 = ffi_get_message_delivery_read_pending_result_item_settlement(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `refusal` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`refusal: string | null`).
pub fn MessageDeliveryReadPendingResultItem::refusal(
  self : MessageDeliveryReadPendingResultItem,
) -> String? {
  let _jo0 = ffi_get_message_delivery_read_pending_result_item_refusal(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `parkReason` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`parkReason: "awaiting-settlement" | "deadline" | "exhausted" | "status-unavailable" | null`).
pub fn MessageDeliveryReadPendingResultItem::park_reason(
  self : MessageDeliveryReadPendingResultItem,
) -> String? {
  let _jo0 = ffi_get_message_delivery_read_pending_result_item_park_reason(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `leaseUntilMillis` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`leaseUntilMillis: number | null`).
pub fn MessageDeliveryReadPendingResultItem::lease_until_millis(
  self : MessageDeliveryReadPendingResultItem,
) -> Double? {
  let _jo0 = ffi_get_message_delivery_read_pending_result_item_lease_until_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lastFailureDiagnostic` field of `MessageDeliveryReadPendingResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.readPending` (`lastFailureDiagnostic?: Diagnostic | undefined`).
pub fn MessageDeliveryReadPendingResultItem::last_failure_diagnostic(
  self : MessageDeliveryReadPendingResultItem,
) -> Diagnostic? {
  let _jo0 = ffi_get_message_delivery_read_pending_result_item_last_failure_diagnostic(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryRecord

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryRight

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryStoreChange

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryStoreChangeResult

///|
/// Read the `envelopeDigest` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`envelopeDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn MessageDeliveryStoreChangeResult::envelope_digest(
  self : MessageDeliveryStoreChangeResult,
) -> String {
  ffi_get_message_delivery_store_change_result_envelope_digest(self)
}

///|
/// Read the `predecessor` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`predecessor?: (string & Brand<"@effect-agent/thread/IdempotencyKey">) | undefined`).
pub fn MessageDeliveryStoreChangeResult::predecessor(
  self : MessageDeliveryStoreChangeResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_change_result_predecessor(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`createdAtMillis: number`).
pub fn MessageDeliveryStoreChangeResult::created_at_millis(
  self : MessageDeliveryStoreChangeResult,
) -> Double {
  ffi_get_message_delivery_store_change_result_created_at_millis(self)
}

///|
/// Read the `initialDeadlineAtMillis` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`initialDeadlineAtMillis: number`).
pub fn MessageDeliveryStoreChangeResult::initial_deadline_at_millis(
  self : MessageDeliveryStoreChangeResult,
) -> Double {
  ffi_get_message_delivery_store_change_result_initial_deadline_at_millis(self)
}

///|
/// Read the `deadlineAtMillis` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`deadlineAtMillis: number`).
pub fn MessageDeliveryStoreChangeResult::deadline_at_millis(
  self : MessageDeliveryStoreChangeResult,
) -> Double {
  ffi_get_message_delivery_store_change_result_deadline_at_millis(self)
}

///|
/// Read the `version` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`version: number`).
pub fn MessageDeliveryStoreChangeResult::version(
  self : MessageDeliveryStoreChangeResult,
) -> Double {
  ffi_get_message_delivery_store_change_result_version(self)
}

///|
/// Read the `status` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`status: "accepted" | "parked" | "pending" | "processed" | "refused"`).
pub fn MessageDeliveryStoreChangeResult::status(
  self : MessageDeliveryStoreChangeResult,
) -> String {
  ffi_get_message_delivery_store_change_result_status(self)
}

///|
/// Read the `receipt` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`receipt: Receipt | null`).
pub fn MessageDeliveryStoreChangeResult::receipt(
  self : MessageDeliveryStoreChangeResult,
) -> Receipt? {
  let _jo0 = ffi_get_message_delivery_store_change_result_receipt(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `settlement` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`settlement: Settlement | null`).
pub fn MessageDeliveryStoreChangeResult::settlement(
  self : MessageDeliveryStoreChangeResult,
) -> Settlement? {
  let _jo0 = ffi_get_message_delivery_store_change_result_settlement(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `refusal` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`refusal: string | null`).
pub fn MessageDeliveryStoreChangeResult::refusal(
  self : MessageDeliveryStoreChangeResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_change_result_refusal(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `parkReason` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`parkReason: "awaiting-settlement" | "deadline" | "exhausted" | "status-unavailable" | null`).
pub fn MessageDeliveryStoreChangeResult::park_reason(
  self : MessageDeliveryStoreChangeResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_change_result_park_reason(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `leaseUntilMillis` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`leaseUntilMillis: number | null`).
pub fn MessageDeliveryStoreChangeResult::lease_until_millis(
  self : MessageDeliveryStoreChangeResult,
) -> Double? {
  let _jo0 = ffi_get_message_delivery_store_change_result_lease_until_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lastFailureDiagnostic` field of `MessageDeliveryStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.change` (`lastFailureDiagnostic?: Diagnostic | undefined`).
pub fn MessageDeliveryStoreChangeResult::last_failure_diagnostic(
  self : MessageDeliveryStoreChangeResult,
) -> Diagnostic? {
  let _jo0 = ffi_get_message_delivery_store_change_result_last_failure_diagnostic(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult

///|
/// Read the `envelopeDigest` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`envelopeDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::envelope_digest(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> String {
  ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_envelope_digest(
    self,
  )
}

///|
/// Read the `predecessor` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`predecessor?: (string & Brand<"@effect-agent/thread/IdempotencyKey">) | undefined`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::predecessor(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_predecessor(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`createdAtMillis: number`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::created_at_millis(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> Double {
  ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_created_at_millis(
    self,
  )
}

///|
/// Read the `initialDeadlineAtMillis` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`initialDeadlineAtMillis: number`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::initial_deadline_at_millis(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> Double {
  ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_initial_deadline_at_millis(
    self,
  )
}

///|
/// Read the `deadlineAtMillis` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`deadlineAtMillis: number`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::deadline_at_millis(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> Double {
  ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_deadline_at_millis(
    self,
  )
}

///|
/// Read the `version` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`version: number`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::version(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> Double {
  ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_version(
    self,
  )
}

///|
/// Read the `status` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`status: "accepted" | "parked" | "pending" | "processed" | "refused"`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::status(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> String {
  ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_status(
    self,
  )
}

///|
/// Read the `receipt` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`receipt: Receipt | null`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::receipt(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> Receipt? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_receipt(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `settlement` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`settlement: Settlement | null`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::settlement(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> Settlement? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_settlement(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `refusal` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`refusal: string | null`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::refusal(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_refusal(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `parkReason` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`parkReason: "awaiting-settlement" | "deadline" | "exhausted" | "status-unavailable" | null`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::park_reason(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_park_reason(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `leaseUntilMillis` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`leaseUntilMillis: number | null`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::lease_until_millis(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> Double? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_lease_until_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lastFailureDiagnostic` field of `MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeMessageDeliveryFixture` (`lastFailureDiagnostic?: Diagnostic | undefined`).
pub fn MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult::last_failure_diagnostic(
  self : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> Diagnostic? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_last_failure_diagnostic(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult

///|
/// Read the `envelopeDigest` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`envelopeDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::envelope_digest(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> String {
  ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_envelope_digest(
    self,
  )
}

///|
/// Read the `predecessor` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`predecessor?: (string & Brand<"@effect-agent/thread/IdempotencyKey">) | undefined`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::predecessor(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_predecessor(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`createdAtMillis: number`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::created_at_millis(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> Double {
  ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_created_at_millis(
    self,
  )
}

///|
/// Read the `initialDeadlineAtMillis` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`initialDeadlineAtMillis: number`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::initial_deadline_at_millis(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> Double {
  ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_initial_deadline_at_millis(
    self,
  )
}

///|
/// Read the `deadlineAtMillis` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`deadlineAtMillis: number`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::deadline_at_millis(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> Double {
  ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_deadline_at_millis(
    self,
  )
}

///|
/// Read the `version` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`version: number`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::version(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> Double {
  ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_version(
    self,
  )
}

///|
/// Read the `status` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`status: "accepted" | "parked" | "pending" | "processed" | "refused"`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::status(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> String {
  ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_status(
    self,
  )
}

///|
/// Read the `receipt` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`receipt: Receipt | null`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::receipt(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> Receipt? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_receipt(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `settlement` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`settlement: Settlement | null`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::settlement(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> Settlement? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_settlement(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `refusal` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`refusal: string | null`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::refusal(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_refusal(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `parkReason` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`parkReason: "awaiting-settlement" | "deadline" | "exhausted" | "status-unavailable" | null`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::park_reason(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_park_reason(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `leaseUntilMillis` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`leaseUntilMillis: number | null`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::lease_until_millis(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> Double? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_lease_until_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lastFailureDiagnostic` field of `MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/message-delivery-store-conformance.makeWorkerUpdateDeliveryFixture` (`lastFailureDiagnostic?: Diagnostic | undefined`).
pub fn MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult::last_failure_diagnostic(
  self : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> Diagnostic? {
  let _jo0 = ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_last_failure_diagnostic(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryStoreDueResultItem

///|
/// Read the `ownerThreadId` field of `MessageDeliveryStoreDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.due` (`ownerThreadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn MessageDeliveryStoreDueResultItem::owner_thread_id(
  self : MessageDeliveryStoreDueResultItem,
) -> String {
  ffi_get_message_delivery_store_due_result_item_owner_thread_id(self)
}

///|
/// Read the `messageId` field of `MessageDeliveryStoreDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.due` (`messageId: string & Brand<"@effect-agent/thread/IdempotencyKey">`).
pub fn MessageDeliveryStoreDueResultItem::message_id(
  self : MessageDeliveryStoreDueResultItem,
) -> String {
  ffi_get_message_delivery_store_due_result_item_message_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryStoreGetResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryStoreInsertResult

///|
/// Read the `envelopeDigest` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`envelopeDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn MessageDeliveryStoreInsertResult::envelope_digest(
  self : MessageDeliveryStoreInsertResult,
) -> String {
  ffi_get_message_delivery_store_insert_result_envelope_digest(self)
}

///|
/// Read the `predecessor` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`predecessor?: (string & Brand<"@effect-agent/thread/IdempotencyKey">) | undefined`).
pub fn MessageDeliveryStoreInsertResult::predecessor(
  self : MessageDeliveryStoreInsertResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_insert_result_predecessor(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`createdAtMillis: number`).
pub fn MessageDeliveryStoreInsertResult::created_at_millis(
  self : MessageDeliveryStoreInsertResult,
) -> Double {
  ffi_get_message_delivery_store_insert_result_created_at_millis(self)
}

///|
/// Read the `initialDeadlineAtMillis` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`initialDeadlineAtMillis: number`).
pub fn MessageDeliveryStoreInsertResult::initial_deadline_at_millis(
  self : MessageDeliveryStoreInsertResult,
) -> Double {
  ffi_get_message_delivery_store_insert_result_initial_deadline_at_millis(self)
}

///|
/// Read the `deadlineAtMillis` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`deadlineAtMillis: number`).
pub fn MessageDeliveryStoreInsertResult::deadline_at_millis(
  self : MessageDeliveryStoreInsertResult,
) -> Double {
  ffi_get_message_delivery_store_insert_result_deadline_at_millis(self)
}

///|
/// Read the `version` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`version: number`).
pub fn MessageDeliveryStoreInsertResult::version(
  self : MessageDeliveryStoreInsertResult,
) -> Double {
  ffi_get_message_delivery_store_insert_result_version(self)
}

///|
/// Read the `status` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`status: "accepted" | "parked" | "pending" | "processed" | "refused"`).
pub fn MessageDeliveryStoreInsertResult::status(
  self : MessageDeliveryStoreInsertResult,
) -> String {
  ffi_get_message_delivery_store_insert_result_status(self)
}

///|
/// Read the `receipt` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`receipt: Receipt | null`).
pub fn MessageDeliveryStoreInsertResult::receipt(
  self : MessageDeliveryStoreInsertResult,
) -> Receipt? {
  let _jo0 = ffi_get_message_delivery_store_insert_result_receipt(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `settlement` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`settlement: Settlement | null`).
pub fn MessageDeliveryStoreInsertResult::settlement(
  self : MessageDeliveryStoreInsertResult,
) -> Settlement? {
  let _jo0 = ffi_get_message_delivery_store_insert_result_settlement(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `refusal` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`refusal: string | null`).
pub fn MessageDeliveryStoreInsertResult::refusal(
  self : MessageDeliveryStoreInsertResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_insert_result_refusal(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `parkReason` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`parkReason: "awaiting-settlement" | "deadline" | "exhausted" | "status-unavailable" | null`).
pub fn MessageDeliveryStoreInsertResult::park_reason(
  self : MessageDeliveryStoreInsertResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_insert_result_park_reason(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `leaseUntilMillis` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`leaseUntilMillis: number | null`).
pub fn MessageDeliveryStoreInsertResult::lease_until_millis(
  self : MessageDeliveryStoreInsertResult,
) -> Double? {
  let _jo0 = ffi_get_message_delivery_store_insert_result_lease_until_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `lastFailureDiagnostic` field of `MessageDeliveryStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.insert` (`lastFailureDiagnostic?: Diagnostic | undefined`).
pub fn MessageDeliveryStoreInsertResult::last_failure_diagnostic(
  self : MessageDeliveryStoreInsertResult,
) -> Diagnostic? {
  let _jo0 = ffi_get_message_delivery_store_insert_result_last_failure_diagnostic(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryStoreListResult

///|
/// Read the `next` field of `MessageDeliveryStoreListResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/message-delivery.MessageDeliveryStore.list` (`next: (string & Brand<"@effect-agent/thread/IdempotencyKey">) | null`).
pub fn MessageDeliveryStoreListResult::next(
  self : MessageDeliveryStoreListResult,
) -> String? {
  let _jo0 = ffi_get_message_delivery_store_list_result_next(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessageDeliveryStoreRecord

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingHostInboxResult

///|
/// Read the `next` field of `MessagingHostInboxResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/messaging-host.MessagingHost.inbox` (`next: number | null`).
pub fn MessagingHostInboxResult::next(
  self : MessagingHostInboxResult,
) -> Double? {
  let _jo0 = ffi_get_messaging_host_inbox_result_next(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingHostInspectResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingHostReplyResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingHostRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingHostRetryResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingHostSendResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingInboxResult

///|
/// Read the `next` field of `MessagingInboxResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/messaging.inbox` (`next: number | null`).
pub fn MessagingInboxResult::next(self : MessagingInboxResult) -> Double? {
  let _jo0 = ffi_get_messaging_inbox_result_next(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingInboxToolOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingInput

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingInspectResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingInspectToolOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingReplyResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingReplyToolOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingRetryResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingRetryToolOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingSendResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MessagingSendToolOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ModelCallUsage

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ModelResponseRecorded

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type MutationGate

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type NativeModel

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type None

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ObligationReport

///|
/// Read the `thresholds` field of `ObligationReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.scanObligations` (`thresholds: ObligationThresholds`).
pub fn ObligationReport::thresholds(
  self : ObligationReport,
) -> ObligationThresholds {
  ffi_get_obligation_report_thresholds(self)
}

///|
/// Read the `generatedAt` field of `ObligationReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.scanObligations` (`generatedAt: Utc`).
pub fn ObligationReport::generated_at(self : ObligationReport) -> @Data.Utc {
  ffi_get_obligation_report_generated_at(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ObligationThresholds

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type OperationAuthorizerService

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type OutputTextOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type OwnerGeneration

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type PageCaptureRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type PageCaptureResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type PageScreenshotRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type PageScreenshotResult

///|
/// Read the `mediaType` field of `PageScreenshotResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/page-screenshot.PageScreenshot.capture` (`mediaType: "image/png"`).
pub fn PageScreenshotResult::media_type(self : PageScreenshotResult) -> String {
  ffi_get_page_screenshot_result_media_type(self)
}

///|
/// Read the `bytes` field of `PageScreenshotResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/page-screenshot.PageScreenshot.capture` (`bytes: Uint8Array<ArrayBufferLike>`).
pub fn PageScreenshotResult::bytes(self : PageScreenshotResult) -> Bytes {
  ffi_get_page_screenshot_result_bytes(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Peer

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type PendingApprovalEvidence

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type PreparedInputAdmissionAdmitPreparedInputResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type PreparedInputAdmissionEnvelope

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type PreparedInputFailure

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ProgressAppendRecord

///|
/// Read the `recordId` field of `ProgressAppendRecord`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.prepareProgressAppend` (`recordId: string & Brand<"@effect-agent/thread/RecordId">`).
pub fn ProgressAppendRecord::record_id(self : ProgressAppendRecord) -> String {
  ffi_get_progress_append_record_record_id(self)
}

///|
/// Read the `runIds` field of `ProgressAppendRecord`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.prepareProgressAppend` (`runIds: readonly (string & Brand<"@effect-agent/core/RunId">)[]`).
pub fn ProgressAppendRecord::run_ids(
  self : ProgressAppendRecord,
) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_progress_append_record_run_ids(self).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `recordBytes` field of `ProgressAppendRecord`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.prepareProgressAppend` (`recordBytes: number`).
pub fn ProgressAppendRecord::record_bytes(
  self : ProgressAppendRecord,
) -> Double {
  ffi_get_progress_append_record_record_bytes(self)
}

///|
/// Read the `terminalUsageBytes` field of `ProgressAppendRecord`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.prepareProgressAppend` (`terminalUsageBytes: number`).
pub fn ProgressAppendRecord::terminal_usage_bytes(
  self : ProgressAppendRecord,
) -> Double {
  ffi_get_progress_append_record_terminal_usage_bytes(self)
}

///|
/// Read the `preContinuation` field of `ProgressAppendRecord`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.prepareProgressAppend` (`preContinuation: boolean`).
pub fn ProgressAppendRecord::pre_continuation(
  self : ProgressAppendRecord,
) -> Bool {
  @ffi.ffi_to_bool(ffi_get_progress_append_record_pre_continuation(self))
}

///|
/// Read the `terminal` field of `ProgressAppendRecord`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.prepareProgressAppend` (`terminal: boolean`).
pub fn ProgressAppendRecord::terminal(self : ProgressAppendRecord) -> Bool {
  @ffi.ffi_to_bool(ffi_get_progress_append_record_terminal(self))
}

///|
/// Read the `continuation` field of `ProgressAppendRecord`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.prepareProgressAppend` (`continuation?: RunContinuation | undefined`).
pub fn ProgressAppendRecord::continuation(
  self : ProgressAppendRecord,
) -> RunContinuation? {
  let _jo0 = ffi_get_progress_append_record_continuation(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RawInput

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RebuiltSubmission

///|
/// Read the `admission` field of `RebuiltSubmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.rebuildClosedSubmission` (`admission: ThreadAdmission`).
pub fn RebuiltSubmission::admission(
  self : RebuiltSubmission,
) -> ThreadAdmission {
  ffi_get_rebuilt_submission_admission(self)
}

///|
/// Read the `state` field of `RebuiltSubmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.rebuildClosedSubmission` (`state: "admitted" | "input-applied" | "joined" | "joining" | "ready" | "settled" | "suspended" | "unknown"`).
pub fn RebuiltSubmission::state(self : RebuiltSubmission) -> String {
  ffi_get_rebuilt_submission_state(self)
}

///|
/// Read the `joinedHostSubmissionId` field of `RebuiltSubmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.rebuildClosedSubmission` (`joinedHostSubmissionId?: (string & Brand<"@effect-agent/core/SubmissionId">) | undefined`).
pub fn RebuiltSubmission::joined_host_submission_id(
  self : RebuiltSubmission,
) -> String? {
  let _jo0 = ffi_get_rebuilt_submission_joined_host_submission_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `settlement` field of `RebuiltSubmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.rebuildClosedSubmission` (`settlement?: RecordEnvelope | undefined`).
pub fn RebuiltSubmission::settlement(
  self : RebuiltSubmission,
) -> RecordEnvelope? {
  let _jo0 = ffi_get_rebuilt_submission_settlement(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `unknownToolCallIds` field of `RebuiltSubmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.rebuildClosedSubmission` (`unknownToolCallIds: readonly (string & Brand<"@effect-agent/core/ToolCallId">)[]`).
pub fn RebuiltSubmission::unknown_tool_call_ids(
  self : RebuiltSubmission,
) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_rebuilt_submission_unknown_tool_call_ids(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `abort` field of `RebuiltSubmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.rebuildClosedSubmission` (`abort?: AbortIntent | undefined`).
pub fn RebuiltSubmission::abort(self : RebuiltSubmission) -> AbortIntent? {
  let _jo0 = ffi_get_rebuilt_submission_abort(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `approvals` field of `RebuiltSubmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.rebuildClosedSubmission` (`approvals: readonly ApprovalDecisionIntent[]`).
pub fn RebuiltSubmission::approvals(
  self : RebuiltSubmission,
) -> Array[ApprovalDecisionIntent] {
  let _ja0 : FixedArray[ApprovalDecisionIntent] = ffi_get_rebuilt_submission_approvals(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `resolutions` field of `RebuiltSubmission`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.rebuildClosedSubmission` (`resolutions: readonly UnknownResolutionIntent[]`).
pub fn RebuiltSubmission::resolutions(
  self : RebuiltSubmission,
) -> Array[UnknownResolutionIntent] {
  let _ja0 : FixedArray[UnknownResolutionIntent] = ffi_get_rebuilt_submission_resolutions(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RecalledMemory

///|
/// Read the `text` field of `RecalledMemory`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/memory.recall` (`text: string`).
pub fn RecalledMemory::text(self : RecalledMemory) -> String {
  ffi_get_recalled_memory_text(self)
}

///|
/// Read the `bytes` field of `RecalledMemory`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/memory.recall` (`bytes: number`).
pub fn RecalledMemory::bytes(self : RecalledMemory) -> Double {
  ffi_get_recalled_memory_bytes(self)
}

///|
/// Read the `estimatedTokens` field of `RecalledMemory`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/memory.recall` (`estimatedTokens: number`).
pub fn RecalledMemory::estimated_tokens(self : RecalledMemory) -> Double {
  ffi_get_recalled_memory_estimated_tokens(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Receipt

///|
/// Read the `receiptId` field of `Receipt`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.submitRegistered` (`receiptId: string & Brand<"@effect-agent/core/ReceiptId">`).
pub fn Receipt::receipt_id(self : Receipt) -> String {
  ffi_get_receipt_receipt_id(self)
}

///|
/// Read the `submissionId` field of `Receipt`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.submitRegistered` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn Receipt::submission_id(self : Receipt) -> String {
  ffi_get_receipt_submission_id(self)
}

///|
/// Read the `threadId` field of `Receipt`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.submitRegistered` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn Receipt::thread_id(self : Receipt) -> String {
  ffi_get_receipt_thread_id(self)
}

///|
/// Read the `queueSequence` field of `Receipt`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.submitRegistered` (`queueSequence: number & Brand<"@effect-agent/thread/QueueSequence">`).
pub fn Receipt::queue_sequence(self : Receipt) -> Double {
  ffi_get_receipt_queue_sequence(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RecordEnvelope

///|
/// Read the `recordId` field of `RecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.ProgressAppendReader.initial` (`recordId: string & Brand<"@effect-agent/thread/RecordId">`).
pub fn RecordEnvelope::record_id(self : RecordEnvelope) -> String {
  ffi_get_record_envelope_record_id(self)
}

///|
/// Read the `family` field of `RecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.ProgressAppendReader.initial` (`family: "thread"`).
pub fn RecordEnvelope::family(self : RecordEnvelope) -> String {
  ffi_get_record_envelope_family(self)
}

///|
/// Read the `createdAt` field of `RecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.ProgressAppendReader.initial` (`createdAt: Utc`).
pub fn RecordEnvelope::created_at(self : RecordEnvelope) -> @Data.Utc {
  ffi_get_record_envelope_created_at(self).cast()
}

///|
/// Read the `deploymentId` field of `RecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.ProgressAppendReader.initial` (`deploymentId: string & Brand<"@effect-agent/thread/DeploymentId">`).
pub fn RecordEnvelope::deployment_id(self : RecordEnvelope) -> String {
  ffi_get_record_envelope_deployment_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RecoveryClassifyRecoveryOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RecoveryEvidence

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RecoveryExplanation

///|
/// Read the `decisionMeaning` field of `RecoveryExplanation`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.explain` (`decisionMeaning: string`).
pub fn RecoveryExplanation::decision_meaning(
  self : RecoveryExplanation,
) -> String {
  ffi_get_recovery_explanation_decision_meaning(self)
}

///|
/// Read the `disposition` field of `RecoveryExplanation`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.explain` (`disposition: "deferred" | "none" | "repaired" | "unknown"`).
pub fn RecoveryExplanation::disposition(self : RecoveryExplanation) -> String {
  ffi_get_recovery_explanation_disposition(self)
}

///|
/// Read the `explainedAt` field of `RecoveryExplanation`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.explain` (`explainedAt: Utc`).
pub fn RecoveryExplanation::explained_at(
  self : RecoveryExplanation,
) -> @Data.Utc {
  ffi_get_recovery_explanation_explained_at(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RecoveryFailure

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RecoveryReport

///|
/// Read the `submissionId` field of `RecoveryReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.retry` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn RecoveryReport::submission_id(self : RecoveryReport) -> String {
  ffi_get_recovery_report_submission_id(self)
}

///|
/// Read the `threadId` field of `RecoveryReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.retry` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn RecoveryReport::thread_id(self : RecoveryReport) -> String {
  ffi_get_recovery_report_thread_id(self)
}

///|
/// Read the `disposition` field of `RecoveryReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.retry` (`disposition: "deferred" | "none" | "repaired" | "unknown"`).
pub fn RecoveryReport::disposition(self : RecoveryReport) -> String {
  ffi_get_recovery_report_disposition(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RecoverySnapshot

///|
/// Read the `submission` field of `RecoverySnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.loadRecoverySnapshot` (`submission: SubmissionSnapshot`).
pub fn RecoverySnapshot::submission(
  self : RecoverySnapshot,
) -> SubmissionSnapshot {
  ffi_get_recovery_snapshot_submission(self)
}

///|
/// Read the `hasOwner` field of `RecoverySnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.loadRecoverySnapshot` (`hasOwner: boolean`).
pub fn RecoverySnapshot::has_owner(self : RecoverySnapshot) -> Bool {
  @ffi.ffi_to_bool(ffi_get_recovery_snapshot_has_owner(self))
}

///|
/// Read the `abortIntent` field of `RecoverySnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.loadRecoverySnapshot` (`abortIntent?: AbortIntent | undefined`).
pub fn RecoverySnapshot::abort_intent(self : RecoverySnapshot) -> AbortIntent? {
  let _jo0 = ffi_get_recovery_snapshot_abort_intent(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `hostSubmissionId` field of `RecoverySnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.loadRecoverySnapshot` (`hostSubmissionId?: (string & Brand<"@effect-agent/core/SubmissionId">) | undefined`).
pub fn RecoverySnapshot::host_submission_id(self : RecoverySnapshot) -> String? {
  let _jo0 = ffi_get_recovery_snapshot_host_submission_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `approvalDecisions` field of `RecoverySnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.loadRecoverySnapshot` (`approvalDecisions: readonly ApprovalDecisionIntent[]`).
pub fn RecoverySnapshot::approval_decisions(
  self : RecoverySnapshot,
) -> Array[ApprovalDecisionIntent] {
  let _ja0 : FixedArray[ApprovalDecisionIntent] = ffi_get_recovery_snapshot_approval_decisions(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `unknownResolutions` field of `RecoverySnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.loadRecoverySnapshot` (`unknownResolutions: readonly UnknownResolutionIntent[]`).
pub fn RecoverySnapshot::unknown_resolutions(
  self : RecoverySnapshot,
) -> Array[UnknownResolutionIntent] {
  let _ja0 : FixedArray[UnknownResolutionIntent] = ffi_get_recovery_snapshot_unknown_resolutions(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `childReservations` field of `RecoverySnapshot`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.loadRecoverySnapshot` (`childReservations: readonly ChildBudgetReservationSnapshot[]`).
pub fn RecoverySnapshot::child_reservations(
  self : RecoverySnapshot,
) -> Array[ChildBudgetReservationSnapshot] {
  let _ja0 : FixedArray[ChildBudgetReservationSnapshot] = ffi_get_recovery_snapshot_child_reservations(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RecoverySnapshotRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RecoverySweepResult

///|
/// Read the `reports` field of `RecoverySweepResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.runRecovery` (`reports: readonly RecoveryReport[]`).
pub fn RecoverySweepResult::reports(
  self : RecoverySweepResult,
) -> Array[RecoveryReport] {
  let _ja0 : FixedArray[RecoveryReport] = ffi_get_recovery_sweep_result_reports(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `blocked` field of `RecoverySweepResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.runRecovery` (`blocked: readonly RecoveryBlocked[]`).
pub fn RecoverySweepResult::blocked(
  self : RecoverySweepResult,
) -> Array[RecoveryBlocked] {
  let _ja0 : FixedArray[@ffi.Js] = ffi_get_recovery_sweep_result_blocked(self).cast()
  Array::makei(_ja0.length(), fn(_ji0) {
    @Effect.decode_raw_error(_ja0[_ji0].cast(), RecoveryBlocked::from_raw)
  })
}

///|
/// Read the `workReports` field of `RecoverySweepResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.runRecovery` (`workReports?: readonly WorkRecoveryReport[] | undefined`).
pub fn RecoverySweepResult::work_reports(
  self : RecoverySweepResult,
) -> Array[WorkRecoveryReport]? {
  let _jo0 = ffi_get_recovery_sweep_result_work_reports(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(
      {
        let _ja1 : FixedArray[WorkRecoveryReport] = _jo0.cast()
        Array::from_fixed_array(_ja1)
      },
    )
  }
}

///|
/// Read the `cursor` field of `RecoverySweepResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.runRecovery` (`cursor?: string | undefined`).
pub fn RecoverySweepResult::cursor(self : RecoverySweepResult) -> String? {
  let _jo0 = ffi_get_recovery_sweep_result_cursor(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Refine

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ReleaseChildBudgetRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RememberingStoreRight

///|
/// Construct a `RememberingStoreRight` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `RememberingStoreRight`.
pub fn RememberingStoreRight::make(
  authority_generation~ : String,
  sequence~ : Double,
) -> RememberingStoreRight {
  ffi_opts_remembering_store_left(
    @ffi.js(authority_generation),
    @ffi.js(sequence),
  ).cast()
}

///|
/// Construct a `RememberingStoreRight` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn RememberingStoreRight::from_json(json : Json) -> RememberingStoreRight {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ReplayVersions

///|
/// Construct a `ReplayVersions` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `ReplayVersions`.
pub fn ReplayVersions::make(tools~ : Json) -> ReplayVersions {
  ffi_make_replay_versions(@ffi.ffi_json_to_js(tools)).cast()
}

///|
/// Construct a `ReplayVersions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ReplayVersions::from_json(json : Json) -> ReplayVersions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ReservedChildBudget

///|
/// Read the `reservation` field of `ReservedChildBudget`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.reserveChildBudget` (`reservation: ChildBudgetReservationSnapshot`).
pub fn ReservedChildBudget::reservation(
  self : ReservedChildBudget,
) -> ChildBudgetReservationSnapshot {
  ffi_get_reserved_child_budget_reservation(self)
}

///|
/// Read the `replayed` field of `ReservedChildBudget`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/submission-ledger.SubmissionLedger.reserveChildBudget` (`replayed: boolean`).
pub fn ReservedChildBudget::replayed(self : ReservedChildBudget) -> Bool {
  @ffi.ffi_to_bool(ffi_get_reserved_child_budget_replayed(self))
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ResolvedBinding

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RetryCommand

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RevertJoiningRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunBudgetHook

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunContextHook

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunContinuation

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunContinuationMakeProgressWriterResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunContinuationReferenceResult

///|
/// Read the `recordId` field of `RunContinuationReferenceResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.reference` (`recordId: string & Brand<"@effect-agent/thread/RecordId">`).
pub fn RunContinuationReferenceResult::record_id(
  self : RunContinuationReferenceResult,
) -> String {
  ffi_get_run_continuation_reference_result_record_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunHooksToRunThreadOptionsResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunJournalContext

///|
/// Construct a `RunJournalContext` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `RunJournalContext`.
pub fn RunJournalContext::make(
  run_id~ : String,
  prompt~ : @Ai.Prompt,
  prior_history_length~ : Double,
  history_from~ : Double,
  boundaries~ : ArrayView[JournalBoundary],
  context_window_id? : String,
  record_id~ : String,
) -> RunJournalContext {
  ffi_make_run_journal_context(
    @ffi.js(run_id),
    @ffi.js(prompt),
    @ffi.js(prior_history_length),
    @ffi.js(history_from),
    @ffi.js(FixedArray::from_array(boundaries)),
    match context_window_id {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    @ffi.js(record_id),
  ).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunJournalProjection

///|
/// Read the `prompt` field of `RunJournalProjection`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-journal.initialRunJournal` (`prompt: Prompt`).
pub fn RunJournalProjection::prompt(self : RunJournalProjection) -> @Ai.Prompt {
  ffi_get_run_journal_projection_prompt(self).cast()
}

///|
/// Read the `historyBefore` field of `RunJournalProjection`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-journal.initialRunJournal` (`historyBefore: Prompt`).
pub fn RunJournalProjection::history_before(
  self : RunJournalProjection,
) -> @Ai.Prompt {
  ffi_get_run_journal_projection_history_before(self).cast()
}

///|
/// Read the `historyFrom` field of `RunJournalProjection`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-journal.initialRunJournal` (`historyFrom: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn RunJournalProjection::history_from(
  self : RunJournalProjection,
) -> Double {
  ffi_get_run_journal_projection_history_from(self)
}

///|
/// Read the `committedTurns` field of `RunJournalProjection`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-journal.initialRunJournal` (`committedTurns: number`).
pub fn RunJournalProjection::committed_turns(
  self : RunJournalProjection,
) -> Double {
  ffi_get_run_journal_projection_committed_turns(self)
}

///|
/// Read the `contextWindowId` field of `RunJournalProjection`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-journal.initialRunJournal` (`contextWindowId?: string | undefined`).
pub fn RunJournalProjection::context_window_id(
  self : RunJournalProjection,
) -> String? {
  let _jo0 = ffi_get_run_journal_projection_context_window_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `protectedContext` field of `RunJournalProjection`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-journal.initialRunJournal` (`protectedContext?: Prompt | undefined`).
pub fn RunJournalProjection::protected_context(
  self : RunJournalProjection,
) -> @Ai.Prompt? {
  let _jo0 = ffi_get_run_journal_projection_protected_context(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `pendingContextToolCallId` field of `RunJournalProjection`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-journal.initialRunJournal` (`pendingContextToolCallId?: string | undefined`).
pub fn RunJournalProjection::pending_context_tool_call_id(
  self : RunJournalProjection,
) -> String? {
  let _jo0 = ffi_get_run_journal_projection_pending_context_tool_call_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunJournalWorker

///|
/// Construct a `RunJournalWorker` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn RunJournalWorker::from_json(json : Json) -> RunJournalWorker {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunSchedulingHook

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunStorageMakeRunWriterResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunStorageSession

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RuntimeBinding

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunToolAuthorizationDecision

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunToolAuthorizationRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunToolFailureObserver

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunTotals

///|
/// Read the `modelCalls` field of `RunTotals`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.emptyRunTotals` (`modelCalls: number`).
pub fn RunTotals::model_calls(self : RunTotals) -> Double {
  ffi_get_run_totals_model_calls(self)
}

///|
/// Read the `inputTokens` field of `RunTotals`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.emptyRunTotals` (`inputTokens: number`).
pub fn RunTotals::input_tokens(self : RunTotals) -> Double {
  ffi_get_run_totals_input_tokens(self)
}

///|
/// Read the `outputTokens` field of `RunTotals`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.emptyRunTotals` (`outputTokens: number`).
pub fn RunTotals::output_tokens(self : RunTotals) -> Double {
  ffi_get_run_totals_output_tokens(self)
}

///|
/// Read the `webSearchCalls` field of `RunTotals`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.emptyRunTotals` (`webSearchCalls?: number | undefined`).
pub fn RunTotals::web_search_calls(self : RunTotals) -> Double? {
  let _jo0 = ffi_get_run_totals_web_search_calls(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `costMicrousd` field of `RunTotals`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.emptyRunTotals` (`costMicrousd: number`).
pub fn RunTotals::cost_microusd(self : RunTotals) -> Double {
  ffi_get_run_totals_cost_microusd(self)
}

///|
/// Read the `usageStatus` field of `RunTotals`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.emptyRunTotals` (`usageStatus?: "complete" | "partial" | "unknown" | undefined`).
pub fn RunTotals::usage_status(self : RunTotals) -> String? {
  let _jo0 = ffi_get_run_totals_usage_status(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `pricingStatus` field of `RunTotals`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.emptyRunTotals` (`pricingStatus?: "complete" | "partial" | "unknown" | undefined`).
pub fn RunTotals::pricing_status(self : RunTotals) -> String? {
  let _jo0 = ffi_get_run_totals_pricing_status(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `unobservedModelCalls` field of `RunTotals`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.emptyRunTotals` (`unobservedModelCalls?: number | undefined`).
pub fn RunTotals::unobserved_model_calls(self : RunTotals) -> Double? {
  let _jo0 = ffi_get_run_totals_unobserved_model_calls(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type RunUsageSummary

///|
/// Read the `modelCalls` field of `RunUsageSummary`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.summarizeModelUsage` (`modelCalls: number`).
pub fn RunUsageSummary::model_calls(self : RunUsageSummary) -> Double {
  ffi_get_run_usage_summary_model_calls(self)
}

///|
/// Read the `webSearchCalls` field of `RunUsageSummary`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.summarizeModelUsage` (`webSearchCalls?: number | undefined`).
pub fn RunUsageSummary::web_search_calls(self : RunUsageSummary) -> Double? {
  let _jo0 = ffi_get_run_usage_summary_web_search_calls(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `costMicrousd` field of `RunUsageSummary`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.summarizeModelUsage` (`costMicrousd: number`).
pub fn RunUsageSummary::cost_microusd(self : RunUsageSummary) -> Double {
  ffi_get_run_usage_summary_cost_microusd(self)
}

///|
/// Read the `usageStatus` field of `RunUsageSummary`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.summarizeModelUsage` (`usageStatus?: "complete" | "partial" | "unknown" | undefined`).
pub fn RunUsageSummary::usage_status(self : RunUsageSummary) -> String? {
  let _jo0 = ffi_get_run_usage_summary_usage_status(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `pricingStatus` field of `RunUsageSummary`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.summarizeModelUsage` (`pricingStatus?: "complete" | "partial" | "unknown" | undefined`).
pub fn RunUsageSummary::pricing_status(self : RunUsageSummary) -> String? {
  let _jo0 = ffi_get_run_usage_summary_pricing_status(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `unobservedModelCalls` field of `RunUsageSummary`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/usage.summarizeModelUsage` (`unobservedModelCalls?: number | undefined`).
pub fn RunUsageSummary::unobserved_model_calls(
  self : RunUsageSummary,
) -> Double? {
  let _jo0 = ffi_get_run_usage_summary_unobserved_model_calls(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleAuthorizerPrepareResult

///|
/// Read the `policyId` field of `ScheduleAuthorizerPrepareResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleAuthorizer.prepare` (`policyId: string`).
pub fn ScheduleAuthorizerPrepareResult::policy_id(
  self : ScheduleAuthorizerPrepareResult,
) -> String {
  ffi_get_schedule_authorizer_prepare_result_policy_id(self)
}

///|
/// Read the `decisionId` field of `ScheduleAuthorizerPrepareResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleAuthorizer.prepare` (`decisionId: string`).
pub fn ScheduleAuthorizerPrepareResult::decision_id(
  self : ScheduleAuthorizerPrepareResult,
) -> String {
  ffi_get_schedule_authorizer_prepare_result_decision_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleCreateOptions

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleDriverOwner

///|
/// Construct a `ScheduleDriverOwner` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ScheduleDriverOwner::from_json(json : Json) -> ScheduleDriverOwner {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleDriverProcessResult

///|
/// Read the `scheduleId` field of `ScheduleDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.ScheduleDriver.process` (`scheduleId: string & Brand<"@effect-agent/thread/ScheduleId">`).
pub fn ScheduleDriverProcessResult::schedule_id(
  self : ScheduleDriverProcessResult,
) -> String {
  ffi_get_schedule_driver_process_result_schedule_id(self)
}

///|
/// Read the `creationFingerprint` field of `ScheduleDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.ScheduleDriver.process` (`creationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn ScheduleDriverProcessResult::creation_fingerprint(
  self : ScheduleDriverProcessResult,
) -> String {
  ffi_get_schedule_driver_process_result_creation_fingerprint(self)
}

///|
/// Read the `createdBy` field of `ScheduleDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.ScheduleDriver.process` (`createdBy: string & Brand<"@effect-agent/thread/Principal">`).
pub fn ScheduleDriverProcessResult::created_by(
  self : ScheduleDriverProcessResult,
) -> String {
  ffi_get_schedule_driver_process_result_created_by(self)
}

///|
/// Read the `createdAtMillis` field of `ScheduleDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.ScheduleDriver.process` (`createdAtMillis: number`).
pub fn ScheduleDriverProcessResult::created_at_millis(
  self : ScheduleDriverProcessResult,
) -> Double {
  ffi_get_schedule_driver_process_result_created_at_millis(self)
}

///|
/// Read the `updatedAtMillis` field of `ScheduleDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.ScheduleDriver.process` (`updatedAtMillis: number`).
pub fn ScheduleDriverProcessResult::updated_at_millis(
  self : ScheduleDriverProcessResult,
) -> Double {
  ffi_get_schedule_driver_process_result_updated_at_millis(self)
}

///|
/// Read the `configurationRevision` field of `ScheduleDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.ScheduleDriver.process` (`configurationRevision: number`).
pub fn ScheduleDriverProcessResult::configuration_revision(
  self : ScheduleDriverProcessResult,
) -> Double {
  ffi_get_schedule_driver_process_result_configuration_revision(self)
}

///|
/// Read the `version` field of `ScheduleDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.ScheduleDriver.process` (`version: number`).
pub fn ScheduleDriverProcessResult::version(
  self : ScheduleDriverProcessResult,
) -> Double {
  ffi_get_schedule_driver_process_result_version(self)
}

///|
/// Read the `state` field of `ScheduleDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.ScheduleDriver.process` (`state: "active" | "cancelled" | "paused"`).
pub fn ScheduleDriverProcessResult::state(
  self : ScheduleDriverProcessResult,
) -> String {
  ffi_get_schedule_driver_process_result_state(self)
}

///|
/// Read the `nextAtMillis` field of `ScheduleDriverProcessResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.ScheduleDriver.process` (`nextAtMillis: number | null`).
pub fn ScheduleDriverProcessResult::next_at_millis(
  self : ScheduleDriverProcessResult,
) -> Double? {
  let _jo0 = ffi_get_schedule_driver_process_result_next_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleDriverRunDueResult

///|
/// Read the `processed` field of `ScheduleDriverRunDueResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.ScheduleDriver.runDue` (`processed: number`).
pub fn ScheduleDriverRunDueResult::processed(
  self : ScheduleDriverRunDueResult,
) -> Double {
  ffi_get_schedule_driver_run_due_result_processed(self)
}

///|
/// Read the `failed` field of `ScheduleDriverRunDueResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.ScheduleDriver.runDue` (`failed: number`).
pub fn ScheduleDriverRunDueResult::failed(
  self : ScheduleDriverRunDueResult,
) -> Double {
  ffi_get_schedule_driver_run_due_result_failed(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleOccurrenceAuthorization

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleStoreAfter

///|
/// Construct a `ScheduleStoreAfter` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ScheduleStoreAfter::from_json(json : Json) -> ScheduleStoreAfter {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleStoreChange

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleStoreChangeResult

///|
/// Read the `scheduleId` field of `ScheduleStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.change` (`scheduleId: string & Brand<"@effect-agent/thread/ScheduleId">`).
pub fn ScheduleStoreChangeResult::schedule_id(
  self : ScheduleStoreChangeResult,
) -> String {
  ffi_get_schedule_store_change_result_schedule_id(self)
}

///|
/// Read the `creationFingerprint` field of `ScheduleStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.change` (`creationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn ScheduleStoreChangeResult::creation_fingerprint(
  self : ScheduleStoreChangeResult,
) -> String {
  ffi_get_schedule_store_change_result_creation_fingerprint(self)
}

///|
/// Read the `createdBy` field of `ScheduleStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.change` (`createdBy: string & Brand<"@effect-agent/thread/Principal">`).
pub fn ScheduleStoreChangeResult::created_by(
  self : ScheduleStoreChangeResult,
) -> String {
  ffi_get_schedule_store_change_result_created_by(self)
}

///|
/// Read the `createdAtMillis` field of `ScheduleStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.change` (`createdAtMillis: number`).
pub fn ScheduleStoreChangeResult::created_at_millis(
  self : ScheduleStoreChangeResult,
) -> Double {
  ffi_get_schedule_store_change_result_created_at_millis(self)
}

///|
/// Read the `updatedAtMillis` field of `ScheduleStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.change` (`updatedAtMillis: number`).
pub fn ScheduleStoreChangeResult::updated_at_millis(
  self : ScheduleStoreChangeResult,
) -> Double {
  ffi_get_schedule_store_change_result_updated_at_millis(self)
}

///|
/// Read the `configurationRevision` field of `ScheduleStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.change` (`configurationRevision: number`).
pub fn ScheduleStoreChangeResult::configuration_revision(
  self : ScheduleStoreChangeResult,
) -> Double {
  ffi_get_schedule_store_change_result_configuration_revision(self)
}

///|
/// Read the `version` field of `ScheduleStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.change` (`version: number`).
pub fn ScheduleStoreChangeResult::version(
  self : ScheduleStoreChangeResult,
) -> Double {
  ffi_get_schedule_store_change_result_version(self)
}

///|
/// Read the `state` field of `ScheduleStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.change` (`state: "active" | "cancelled" | "paused"`).
pub fn ScheduleStoreChangeResult::state(
  self : ScheduleStoreChangeResult,
) -> String {
  ffi_get_schedule_store_change_result_state(self)
}

///|
/// Read the `nextAtMillis` field of `ScheduleStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.change` (`nextAtMillis: number | null`).
pub fn ScheduleStoreChangeResult::next_at_millis(
  self : ScheduleStoreChangeResult,
) -> Double? {
  let _jo0 = ffi_get_schedule_store_change_result_next_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleStoreDueResultItem

///|
/// Read the `scheduleId` field of `ScheduleStoreDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.due` (`scheduleId: string & Brand<"@effect-agent/thread/ScheduleId">`).
pub fn ScheduleStoreDueResultItem::schedule_id(
  self : ScheduleStoreDueResultItem,
) -> String {
  ffi_get_schedule_store_due_result_item_schedule_id(self)
}

///|
/// Read the `deadlineAtMillis` field of `ScheduleStoreDueResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.due` (`deadlineAtMillis: number`).
pub fn ScheduleStoreDueResultItem::deadline_at_millis(
  self : ScheduleStoreDueResultItem,
) -> Double {
  ffi_get_schedule_store_due_result_item_deadline_at_millis(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleStoreGetResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleStoreInsertResult

///|
/// Read the `scheduleId` field of `ScheduleStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.insert` (`scheduleId: string & Brand<"@effect-agent/thread/ScheduleId">`).
pub fn ScheduleStoreInsertResult::schedule_id(
  self : ScheduleStoreInsertResult,
) -> String {
  ffi_get_schedule_store_insert_result_schedule_id(self)
}

///|
/// Read the `creationFingerprint` field of `ScheduleStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.insert` (`creationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn ScheduleStoreInsertResult::creation_fingerprint(
  self : ScheduleStoreInsertResult,
) -> String {
  ffi_get_schedule_store_insert_result_creation_fingerprint(self)
}

///|
/// Read the `createdBy` field of `ScheduleStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.insert` (`createdBy: string & Brand<"@effect-agent/thread/Principal">`).
pub fn ScheduleStoreInsertResult::created_by(
  self : ScheduleStoreInsertResult,
) -> String {
  ffi_get_schedule_store_insert_result_created_by(self)
}

///|
/// Read the `createdAtMillis` field of `ScheduleStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.insert` (`createdAtMillis: number`).
pub fn ScheduleStoreInsertResult::created_at_millis(
  self : ScheduleStoreInsertResult,
) -> Double {
  ffi_get_schedule_store_insert_result_created_at_millis(self)
}

///|
/// Read the `updatedAtMillis` field of `ScheduleStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.insert` (`updatedAtMillis: number`).
pub fn ScheduleStoreInsertResult::updated_at_millis(
  self : ScheduleStoreInsertResult,
) -> Double {
  ffi_get_schedule_store_insert_result_updated_at_millis(self)
}

///|
/// Read the `configurationRevision` field of `ScheduleStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.insert` (`configurationRevision: number`).
pub fn ScheduleStoreInsertResult::configuration_revision(
  self : ScheduleStoreInsertResult,
) -> Double {
  ffi_get_schedule_store_insert_result_configuration_revision(self)
}

///|
/// Read the `version` field of `ScheduleStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.insert` (`version: number`).
pub fn ScheduleStoreInsertResult::version(
  self : ScheduleStoreInsertResult,
) -> Double {
  ffi_get_schedule_store_insert_result_version(self)
}

///|
/// Read the `state` field of `ScheduleStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.insert` (`state: "active" | "cancelled" | "paused"`).
pub fn ScheduleStoreInsertResult::state(
  self : ScheduleStoreInsertResult,
) -> String {
  ffi_get_schedule_store_insert_result_state(self)
}

///|
/// Read the `nextAtMillis` field of `ScheduleStoreInsertResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.insert` (`nextAtMillis: number | null`).
pub fn ScheduleStoreInsertResult::next_at_millis(
  self : ScheduleStoreInsertResult,
) -> Double? {
  let _jo0 = ffi_get_schedule_store_insert_result_next_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleStoreListResult

///|
/// Read the `next` field of `ScheduleStoreListResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule.ScheduleStore.list` (`next: (string & Brand<"@effect-agent/thread/ScheduleId">) | null`).
pub fn ScheduleStoreListResult::next(self : ScheduleStoreListResult) -> String? {
  let _jo0 = ffi_get_schedule_store_list_result_next(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleStoreOwner

///|
/// Construct a `ScheduleStoreOwner` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ScheduleStoreOwner::from_json(json : Json) -> ScheduleStoreOwner {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleStoreRecord

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleTransitionApplyScheduleChangeOutOk

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleTransitionChange

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleTransitionRecord

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleTransitionRight

///|
/// Construct a `ScheduleTransitionRight` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `ScheduleTransitionRight`.
pub fn ScheduleTransitionRight::make(
  owner~ : Json,
  schedule_id~ : String,
) -> ScheduleTransitionRight {
  ffi_opts_schedule_store_key(@ffi.ffi_json_to_js(owner), @ffi.js(schedule_id)).cast()
}

///|
/// Construct a `ScheduleTransitionRight` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ScheduleTransitionRight::from_json(
  json : Json,
) -> ScheduleTransitionRight {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleTransitionScheduleKeyOfOut

///|
/// Read the `scheduleId` field of `ScheduleTransitionScheduleKeyOfOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/schedule-transition.scheduleKeyOf` (`scheduleId: string & Brand<"@effect-agent/thread/ScheduleId">`).
pub fn ScheduleTransitionScheduleKeyOfOut::schedule_id(
  self : ScheduleTransitionScheduleKeyOfOut,
) -> String {
  ffi_get_schedule_transition_schedule_key_of_out_schedule_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ScheduleUpdateOptions

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SchedulingCancelResult

///|
/// Read the `scheduleId` field of `SchedulingCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.cancel` (`scheduleId: string & Brand<"@effect-agent/thread/ScheduleId">`).
pub fn SchedulingCancelResult::schedule_id(
  self : SchedulingCancelResult,
) -> String {
  ffi_get_scheduling_cancel_result_schedule_id(self)
}

///|
/// Read the `createdAtMillis` field of `SchedulingCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.cancel` (`createdAtMillis: number`).
pub fn SchedulingCancelResult::created_at_millis(
  self : SchedulingCancelResult,
) -> Double {
  ffi_get_scheduling_cancel_result_created_at_millis(self)
}

///|
/// Read the `updatedAtMillis` field of `SchedulingCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.cancel` (`updatedAtMillis: number`).
pub fn SchedulingCancelResult::updated_at_millis(
  self : SchedulingCancelResult,
) -> Double {
  ffi_get_scheduling_cancel_result_updated_at_millis(self)
}

///|
/// Read the `configurationRevision` field of `SchedulingCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.cancel` (`configurationRevision: number`).
pub fn SchedulingCancelResult::configuration_revision(
  self : SchedulingCancelResult,
) -> Double {
  ffi_get_scheduling_cancel_result_configuration_revision(self)
}

///|
/// Read the `state` field of `SchedulingCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.cancel` (`state: "active" | "cancelled" | "paused"`).
pub fn SchedulingCancelResult::state(self : SchedulingCancelResult) -> String {
  ffi_get_scheduling_cancel_result_state(self)
}

///|
/// Read the `nextAtMillis` field of `SchedulingCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.cancel` (`nextAtMillis: number | null`).
pub fn SchedulingCancelResult::next_at_millis(
  self : SchedulingCancelResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_cancel_result_next_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `observedAtMillis` field of `SchedulingCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.cancel` (`observedAtMillis: number`).
pub fn SchedulingCancelResult::observed_at_millis(
  self : SchedulingCancelResult,
) -> Double {
  ffi_get_scheduling_cancel_result_observed_at_millis(self)
}

///|
/// Read the `pendingAgeMillis` field of `SchedulingCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.cancel` (`pendingAgeMillis: number | null`).
pub fn SchedulingCancelResult::pending_age_millis(
  self : SchedulingCancelResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_cancel_result_pending_age_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `latenessMillis` field of `SchedulingCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.cancel` (`latenessMillis: number`).
pub fn SchedulingCancelResult::lateness_millis(
  self : SchedulingCancelResult,
) -> Double {
  ffi_get_scheduling_cancel_result_lateness_millis(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SchedulingCreateResult

///|
/// Read the `scheduleId` field of `SchedulingCreateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.create` (`scheduleId: string & Brand<"@effect-agent/thread/ScheduleId">`).
pub fn SchedulingCreateResult::schedule_id(
  self : SchedulingCreateResult,
) -> String {
  ffi_get_scheduling_create_result_schedule_id(self)
}

///|
/// Read the `createdAtMillis` field of `SchedulingCreateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.create` (`createdAtMillis: number`).
pub fn SchedulingCreateResult::created_at_millis(
  self : SchedulingCreateResult,
) -> Double {
  ffi_get_scheduling_create_result_created_at_millis(self)
}

///|
/// Read the `updatedAtMillis` field of `SchedulingCreateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.create` (`updatedAtMillis: number`).
pub fn SchedulingCreateResult::updated_at_millis(
  self : SchedulingCreateResult,
) -> Double {
  ffi_get_scheduling_create_result_updated_at_millis(self)
}

///|
/// Read the `configurationRevision` field of `SchedulingCreateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.create` (`configurationRevision: number`).
pub fn SchedulingCreateResult::configuration_revision(
  self : SchedulingCreateResult,
) -> Double {
  ffi_get_scheduling_create_result_configuration_revision(self)
}

///|
/// Read the `state` field of `SchedulingCreateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.create` (`state: "active" | "cancelled" | "paused"`).
pub fn SchedulingCreateResult::state(self : SchedulingCreateResult) -> String {
  ffi_get_scheduling_create_result_state(self)
}

///|
/// Read the `nextAtMillis` field of `SchedulingCreateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.create` (`nextAtMillis: number | null`).
pub fn SchedulingCreateResult::next_at_millis(
  self : SchedulingCreateResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_create_result_next_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `observedAtMillis` field of `SchedulingCreateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.create` (`observedAtMillis: number`).
pub fn SchedulingCreateResult::observed_at_millis(
  self : SchedulingCreateResult,
) -> Double {
  ffi_get_scheduling_create_result_observed_at_millis(self)
}

///|
/// Read the `pendingAgeMillis` field of `SchedulingCreateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.create` (`pendingAgeMillis: number | null`).
pub fn SchedulingCreateResult::pending_age_millis(
  self : SchedulingCreateResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_create_result_pending_age_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `latenessMillis` field of `SchedulingCreateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.create` (`latenessMillis: number`).
pub fn SchedulingCreateResult::lateness_millis(
  self : SchedulingCreateResult,
) -> Double {
  ffi_get_scheduling_create_result_lateness_millis(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SchedulingGetResult

///|
/// Read the `scheduleId` field of `SchedulingGetResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.get` (`scheduleId: string & Brand<"@effect-agent/thread/ScheduleId">`).
pub fn SchedulingGetResult::schedule_id(self : SchedulingGetResult) -> String {
  ffi_get_scheduling_get_result_schedule_id(self)
}

///|
/// Read the `createdAtMillis` field of `SchedulingGetResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.get` (`createdAtMillis: number`).
pub fn SchedulingGetResult::created_at_millis(
  self : SchedulingGetResult,
) -> Double {
  ffi_get_scheduling_get_result_created_at_millis(self)
}

///|
/// Read the `updatedAtMillis` field of `SchedulingGetResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.get` (`updatedAtMillis: number`).
pub fn SchedulingGetResult::updated_at_millis(
  self : SchedulingGetResult,
) -> Double {
  ffi_get_scheduling_get_result_updated_at_millis(self)
}

///|
/// Read the `configurationRevision` field of `SchedulingGetResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.get` (`configurationRevision: number`).
pub fn SchedulingGetResult::configuration_revision(
  self : SchedulingGetResult,
) -> Double {
  ffi_get_scheduling_get_result_configuration_revision(self)
}

///|
/// Read the `state` field of `SchedulingGetResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.get` (`state: "active" | "cancelled" | "paused"`).
pub fn SchedulingGetResult::state(self : SchedulingGetResult) -> String {
  ffi_get_scheduling_get_result_state(self)
}

///|
/// Read the `nextAtMillis` field of `SchedulingGetResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.get` (`nextAtMillis: number | null`).
pub fn SchedulingGetResult::next_at_millis(
  self : SchedulingGetResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_get_result_next_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `observedAtMillis` field of `SchedulingGetResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.get` (`observedAtMillis: number`).
pub fn SchedulingGetResult::observed_at_millis(
  self : SchedulingGetResult,
) -> Double {
  ffi_get_scheduling_get_result_observed_at_millis(self)
}

///|
/// Read the `pendingAgeMillis` field of `SchedulingGetResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.get` (`pendingAgeMillis: number | null`).
pub fn SchedulingGetResult::pending_age_millis(
  self : SchedulingGetResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_get_result_pending_age_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `latenessMillis` field of `SchedulingGetResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.get` (`latenessMillis: number`).
pub fn SchedulingGetResult::lateness_millis(
  self : SchedulingGetResult,
) -> Double {
  ffi_get_scheduling_get_result_lateness_millis(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SchedulingInput

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SchedulingListResult

///|
/// Read the `next` field of `SchedulingListResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.list` (`next: (string & Brand<"@effect-agent/thread/ScheduleId">) | null`).
pub fn SchedulingListResult::next(self : SchedulingListResult) -> String? {
  let _jo0 = ffi_get_scheduling_list_result_next(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SchedulingPauseResult

///|
/// Read the `scheduleId` field of `SchedulingPauseResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.pause` (`scheduleId: string & Brand<"@effect-agent/thread/ScheduleId">`).
pub fn SchedulingPauseResult::schedule_id(
  self : SchedulingPauseResult,
) -> String {
  ffi_get_scheduling_pause_result_schedule_id(self)
}

///|
/// Read the `createdAtMillis` field of `SchedulingPauseResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.pause` (`createdAtMillis: number`).
pub fn SchedulingPauseResult::created_at_millis(
  self : SchedulingPauseResult,
) -> Double {
  ffi_get_scheduling_pause_result_created_at_millis(self)
}

///|
/// Read the `updatedAtMillis` field of `SchedulingPauseResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.pause` (`updatedAtMillis: number`).
pub fn SchedulingPauseResult::updated_at_millis(
  self : SchedulingPauseResult,
) -> Double {
  ffi_get_scheduling_pause_result_updated_at_millis(self)
}

///|
/// Read the `configurationRevision` field of `SchedulingPauseResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.pause` (`configurationRevision: number`).
pub fn SchedulingPauseResult::configuration_revision(
  self : SchedulingPauseResult,
) -> Double {
  ffi_get_scheduling_pause_result_configuration_revision(self)
}

///|
/// Read the `state` field of `SchedulingPauseResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.pause` (`state: "active" | "cancelled" | "paused"`).
pub fn SchedulingPauseResult::state(self : SchedulingPauseResult) -> String {
  ffi_get_scheduling_pause_result_state(self)
}

///|
/// Read the `nextAtMillis` field of `SchedulingPauseResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.pause` (`nextAtMillis: number | null`).
pub fn SchedulingPauseResult::next_at_millis(
  self : SchedulingPauseResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_pause_result_next_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `observedAtMillis` field of `SchedulingPauseResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.pause` (`observedAtMillis: number`).
pub fn SchedulingPauseResult::observed_at_millis(
  self : SchedulingPauseResult,
) -> Double {
  ffi_get_scheduling_pause_result_observed_at_millis(self)
}

///|
/// Read the `pendingAgeMillis` field of `SchedulingPauseResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.pause` (`pendingAgeMillis: number | null`).
pub fn SchedulingPauseResult::pending_age_millis(
  self : SchedulingPauseResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_pause_result_pending_age_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `latenessMillis` field of `SchedulingPauseResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.pause` (`latenessMillis: number`).
pub fn SchedulingPauseResult::lateness_millis(
  self : SchedulingPauseResult,
) -> Double {
  ffi_get_scheduling_pause_result_lateness_millis(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SchedulingRecoverResult

///|
/// Read the `scheduleId` field of `SchedulingRecoverResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.recover` (`scheduleId: string & Brand<"@effect-agent/thread/ScheduleId">`).
pub fn SchedulingRecoverResult::schedule_id(
  self : SchedulingRecoverResult,
) -> String {
  ffi_get_scheduling_recover_result_schedule_id(self)
}

///|
/// Read the `createdAtMillis` field of `SchedulingRecoverResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.recover` (`createdAtMillis: number`).
pub fn SchedulingRecoverResult::created_at_millis(
  self : SchedulingRecoverResult,
) -> Double {
  ffi_get_scheduling_recover_result_created_at_millis(self)
}

///|
/// Read the `updatedAtMillis` field of `SchedulingRecoverResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.recover` (`updatedAtMillis: number`).
pub fn SchedulingRecoverResult::updated_at_millis(
  self : SchedulingRecoverResult,
) -> Double {
  ffi_get_scheduling_recover_result_updated_at_millis(self)
}

///|
/// Read the `configurationRevision` field of `SchedulingRecoverResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.recover` (`configurationRevision: number`).
pub fn SchedulingRecoverResult::configuration_revision(
  self : SchedulingRecoverResult,
) -> Double {
  ffi_get_scheduling_recover_result_configuration_revision(self)
}

///|
/// Read the `state` field of `SchedulingRecoverResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.recover` (`state: "active" | "cancelled" | "paused"`).
pub fn SchedulingRecoverResult::state(self : SchedulingRecoverResult) -> String {
  ffi_get_scheduling_recover_result_state(self)
}

///|
/// Read the `nextAtMillis` field of `SchedulingRecoverResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.recover` (`nextAtMillis: number | null`).
pub fn SchedulingRecoverResult::next_at_millis(
  self : SchedulingRecoverResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_recover_result_next_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `observedAtMillis` field of `SchedulingRecoverResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.recover` (`observedAtMillis: number`).
pub fn SchedulingRecoverResult::observed_at_millis(
  self : SchedulingRecoverResult,
) -> Double {
  ffi_get_scheduling_recover_result_observed_at_millis(self)
}

///|
/// Read the `pendingAgeMillis` field of `SchedulingRecoverResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.recover` (`pendingAgeMillis: number | null`).
pub fn SchedulingRecoverResult::pending_age_millis(
  self : SchedulingRecoverResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_recover_result_pending_age_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `latenessMillis` field of `SchedulingRecoverResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.recover` (`latenessMillis: number`).
pub fn SchedulingRecoverResult::lateness_millis(
  self : SchedulingRecoverResult,
) -> Double {
  ffi_get_scheduling_recover_result_lateness_millis(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SchedulingResumeResult

///|
/// Read the `scheduleId` field of `SchedulingResumeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.resume` (`scheduleId: string & Brand<"@effect-agent/thread/ScheduleId">`).
pub fn SchedulingResumeResult::schedule_id(
  self : SchedulingResumeResult,
) -> String {
  ffi_get_scheduling_resume_result_schedule_id(self)
}

///|
/// Read the `createdAtMillis` field of `SchedulingResumeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.resume` (`createdAtMillis: number`).
pub fn SchedulingResumeResult::created_at_millis(
  self : SchedulingResumeResult,
) -> Double {
  ffi_get_scheduling_resume_result_created_at_millis(self)
}

///|
/// Read the `updatedAtMillis` field of `SchedulingResumeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.resume` (`updatedAtMillis: number`).
pub fn SchedulingResumeResult::updated_at_millis(
  self : SchedulingResumeResult,
) -> Double {
  ffi_get_scheduling_resume_result_updated_at_millis(self)
}

///|
/// Read the `configurationRevision` field of `SchedulingResumeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.resume` (`configurationRevision: number`).
pub fn SchedulingResumeResult::configuration_revision(
  self : SchedulingResumeResult,
) -> Double {
  ffi_get_scheduling_resume_result_configuration_revision(self)
}

///|
/// Read the `state` field of `SchedulingResumeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.resume` (`state: "active" | "cancelled" | "paused"`).
pub fn SchedulingResumeResult::state(self : SchedulingResumeResult) -> String {
  ffi_get_scheduling_resume_result_state(self)
}

///|
/// Read the `nextAtMillis` field of `SchedulingResumeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.resume` (`nextAtMillis: number | null`).
pub fn SchedulingResumeResult::next_at_millis(
  self : SchedulingResumeResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_resume_result_next_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `observedAtMillis` field of `SchedulingResumeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.resume` (`observedAtMillis: number`).
pub fn SchedulingResumeResult::observed_at_millis(
  self : SchedulingResumeResult,
) -> Double {
  ffi_get_scheduling_resume_result_observed_at_millis(self)
}

///|
/// Read the `pendingAgeMillis` field of `SchedulingResumeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.resume` (`pendingAgeMillis: number | null`).
pub fn SchedulingResumeResult::pending_age_millis(
  self : SchedulingResumeResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_resume_result_pending_age_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `latenessMillis` field of `SchedulingResumeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.resume` (`latenessMillis: number`).
pub fn SchedulingResumeResult::lateness_millis(
  self : SchedulingResumeResult,
) -> Double {
  ffi_get_scheduling_resume_result_lateness_millis(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SchedulingUpdateResult

///|
/// Read the `scheduleId` field of `SchedulingUpdateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.update` (`scheduleId: string & Brand<"@effect-agent/thread/ScheduleId">`).
pub fn SchedulingUpdateResult::schedule_id(
  self : SchedulingUpdateResult,
) -> String {
  ffi_get_scheduling_update_result_schedule_id(self)
}

///|
/// Read the `createdAtMillis` field of `SchedulingUpdateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.update` (`createdAtMillis: number`).
pub fn SchedulingUpdateResult::created_at_millis(
  self : SchedulingUpdateResult,
) -> Double {
  ffi_get_scheduling_update_result_created_at_millis(self)
}

///|
/// Read the `updatedAtMillis` field of `SchedulingUpdateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.update` (`updatedAtMillis: number`).
pub fn SchedulingUpdateResult::updated_at_millis(
  self : SchedulingUpdateResult,
) -> Double {
  ffi_get_scheduling_update_result_updated_at_millis(self)
}

///|
/// Read the `configurationRevision` field of `SchedulingUpdateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.update` (`configurationRevision: number`).
pub fn SchedulingUpdateResult::configuration_revision(
  self : SchedulingUpdateResult,
) -> Double {
  ffi_get_scheduling_update_result_configuration_revision(self)
}

///|
/// Read the `state` field of `SchedulingUpdateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.update` (`state: "active" | "cancelled" | "paused"`).
pub fn SchedulingUpdateResult::state(self : SchedulingUpdateResult) -> String {
  ffi_get_scheduling_update_result_state(self)
}

///|
/// Read the `nextAtMillis` field of `SchedulingUpdateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.update` (`nextAtMillis: number | null`).
pub fn SchedulingUpdateResult::next_at_millis(
  self : SchedulingUpdateResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_update_result_next_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `observedAtMillis` field of `SchedulingUpdateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.update` (`observedAtMillis: number`).
pub fn SchedulingUpdateResult::observed_at_millis(
  self : SchedulingUpdateResult,
) -> Double {
  ffi_get_scheduling_update_result_observed_at_millis(self)
}

///|
/// Read the `pendingAgeMillis` field of `SchedulingUpdateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.update` (`pendingAgeMillis: number | null`).
pub fn SchedulingUpdateResult::pending_age_millis(
  self : SchedulingUpdateResult,
) -> Double? {
  let _jo0 = ffi_get_scheduling_update_result_pending_age_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `latenessMillis` field of `SchedulingUpdateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/scheduling.Scheduling.update` (`latenessMillis: number`).
pub fn SchedulingUpdateResult::lateness_millis(
  self : SchedulingUpdateResult,
) -> Double {
  ffi_get_scheduling_update_result_lateness_millis(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SemanticCandidateLimits

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SemanticCandidateResult

///|
/// Read the `scannedChunks` field of `SemanticCandidateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory-revalidation.revalidateSemanticMemoryCandidates` (`scannedChunks: number`).
pub fn SemanticCandidateResult::scanned_chunks(
  self : SemanticCandidateResult,
) -> Double {
  ffi_get_semantic_candidate_result_scanned_chunks(self)
}

///|
/// Read the `staleExcluded` field of `SemanticCandidateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory-revalidation.revalidateSemanticMemoryCandidates` (`staleExcluded: number`).
pub fn SemanticCandidateResult::stale_excluded(
  self : SemanticCandidateResult,
) -> Double {
  ffi_get_semantic_candidate_result_stale_excluded(self)
}

///|
/// Read the `unauthorizedExcluded` field of `SemanticCandidateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory-revalidation.revalidateSemanticMemoryCandidates` (`unauthorizedExcluded: number`).
pub fn SemanticCandidateResult::unauthorized_excluded(
  self : SemanticCandidateResult,
) -> Double {
  ffi_get_semantic_candidate_result_unauthorized_excluded(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SemanticIndexLimits

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SemanticIndexResult

///|
/// Read the `status` field of `SemanticIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.indexMemorySource` (`status: "Indexed" | "Missing" | "Withdrawn"`).
pub fn SemanticIndexResult::status(self : SemanticIndexResult) -> String {
  ffi_get_semantic_index_result_status(self)
}

///|
/// Read the `embeddedChunks` field of `SemanticIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.indexMemorySource` (`embeddedChunks: number`).
pub fn SemanticIndexResult::embedded_chunks(
  self : SemanticIndexResult,
) -> Double {
  ffi_get_semantic_index_result_embedded_chunks(self)
}

///|
/// Read the `embeddedBytes` field of `SemanticIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.indexMemorySource` (`embeddedBytes: number`).
pub fn SemanticIndexResult::embedded_bytes(
  self : SemanticIndexResult,
) -> Double {
  ffi_get_semantic_index_result_embedded_bytes(self)
}

///|
/// Read the `inputTokens` field of `SemanticIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.indexMemorySource` (`inputTokens: number | null`).
pub fn SemanticIndexResult::input_tokens(self : SemanticIndexResult) -> Double? {
  let _jo0 = ffi_get_semantic_index_result_input_tokens(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `startedAt` field of `SemanticIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.indexMemorySource` (`startedAt: number`).
pub fn SemanticIndexResult::started_at(self : SemanticIndexResult) -> Double {
  ffi_get_semantic_index_result_started_at(self)
}

///|
/// Read the `finishedAt` field of `SemanticIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.indexMemorySource` (`finishedAt: number`).
pub fn SemanticIndexResult::finished_at(self : SemanticIndexResult) -> Double {
  ffi_get_semantic_index_result_finished_at(self)
}

///|
/// Read the `key` field of `SemanticIndexResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.indexMemorySource` (`key: MemoryKey<Namespace>`).
pub fn SemanticIndexResult::key(self : SemanticIndexResult) -> MemoryKey {
  ffi_get_semantic_index_result_key(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SemanticMemoryProfile

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SemanticQueryLimits

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SemanticQueryResult

///|
/// Read the `scannedChunks` field of `SemanticQueryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.querySemanticMemory` (`scannedChunks: number`).
pub fn SemanticQueryResult::scanned_chunks(
  self : SemanticQueryResult,
) -> Double {
  ffi_get_semantic_query_result_scanned_chunks(self)
}

///|
/// Read the `staleExcluded` field of `SemanticQueryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.querySemanticMemory` (`staleExcluded: number`).
pub fn SemanticQueryResult::stale_excluded(
  self : SemanticQueryResult,
) -> Double {
  ffi_get_semantic_query_result_stale_excluded(self)
}

///|
/// Read the `unauthorizedExcluded` field of `SemanticQueryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.querySemanticMemory` (`unauthorizedExcluded: number`).
pub fn SemanticQueryResult::unauthorized_excluded(
  self : SemanticQueryResult,
) -> Double {
  ffi_get_semantic_query_result_unauthorized_excluded(self)
}

///|
/// Read the `queryBytes` field of `SemanticQueryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.querySemanticMemory` (`queryBytes: number`).
pub fn SemanticQueryResult::query_bytes(self : SemanticQueryResult) -> Double {
  ffi_get_semantic_query_result_query_bytes(self)
}

///|
/// Read the `inputTokens` field of `SemanticQueryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.querySemanticMemory` (`inputTokens: number | null`).
pub fn SemanticQueryResult::input_tokens(self : SemanticQueryResult) -> Double? {
  let _jo0 = ffi_get_semantic_query_result_input_tokens(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `startedAt` field of `SemanticQueryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.querySemanticMemory` (`startedAt: number`).
pub fn SemanticQueryResult::started_at(self : SemanticQueryResult) -> Double {
  ffi_get_semantic_query_result_started_at(self)
}

///|
/// Read the `finishedAt` field of `SemanticQueryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/semantic-memory.querySemanticMemory` (`finishedAt: number`).
pub fn SemanticQueryResult::finished_at(self : SemanticQueryResult) -> Double {
  ffi_get_semantic_query_result_finished_at(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SendPeerMessage

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Settlement

///|
/// Read the `submissionId` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.awaitSettlement` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn Settlement::submission_id(self : Settlement) -> String {
  ffi_get_settlement_submission_id(self)
}

///|
/// Read the `settlementId` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.awaitSettlement` (`settlementId: string & Brand<"@effect-agent/core/SettlementId">`).
pub fn Settlement::settlement_id(self : Settlement) -> String {
  ffi_get_settlement_settlement_id(self)
}

///|
/// Read the `receiptId` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.awaitSettlement` (`receiptId: string & Brand<"@effect-agent/core/ReceiptId">`).
pub fn Settlement::receipt_id(self : Settlement) -> String {
  ffi_get_settlement_receipt_id(self)
}

///|
/// Read the `outcome` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.awaitSettlement` (`outcome: "aborted" | "completed" | "failed"`).
pub fn Settlement::outcome(self : Settlement) -> String {
  ffi_get_settlement_outcome(self)
}

///|
/// Read the `runDisposition` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.awaitSettlement` (`runDisposition?: Json | undefined`).
pub fn Settlement::run_disposition(self : Settlement) -> AgentJson? {
  let _jo0 = ffi_get_settlement_run_disposition(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `usageSummary` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.awaitSettlement` (`usageSummary?: RunUsageSummary | undefined`).
pub fn Settlement::usage_summary(self : Settlement) -> RunUsageSummary? {
  let _jo0 = ffi_get_settlement_usage_summary(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `settledAt` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.awaitSettlement` (`settledAt: Utc`).
pub fn Settlement::settled_at(self : Settlement) -> @Data.Utc {
  ffi_get_settlement_settled_at(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SettlementFinalization

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SettlementPublication

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SettlementPublicationResult

///|
/// Read the `record` field of `SettlementPublicationResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.CurrentRunSettlement.publishSettlement` (`record: RecordEnvelope`).
pub fn SettlementPublicationResult::record(
  self : SettlementPublicationResult,
) -> RecordEnvelope {
  ffi_get_settlement_publication_result_record(self)
}

///|
/// Read the `tailSequence` field of `SettlementPublicationResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.CurrentRunSettlement.publishSettlement` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn SettlementPublicationResult::tail_sequence(
  self : SettlementPublicationResult,
) -> Double {
  ffi_get_settlement_publication_result_tail_sequence(self)
}

///|
/// Read the `replayed` field of `SettlementPublicationResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/run-continuation.CurrentRunSettlement.publishSettlement` (`replayed: boolean`).
pub fn SettlementPublicationResult::replayed(
  self : SettlementPublicationResult,
) -> Bool {
  @ffi.ffi_to_bool(ffi_get_settlement_publication_result_replayed(self))
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SettlementPublisherValidatePublicationResult

///|
/// Read the `record` field of `SettlementPublisherValidatePublicationResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/settlement-publisher.validatePublication` (`record: RecordEnvelope`).
pub fn SettlementPublisherValidatePublicationResult::record(
  self : SettlementPublisherValidatePublicationResult,
) -> RecordEnvelope {
  ffi_get_settlement_publisher_validate_publication_result_record(self)
}

///|
/// Read the `settlement` field of `SettlementPublisherValidatePublicationResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/settlement-publisher.validatePublication` (`settlement: SubmissionSettledRecord`).
pub fn SettlementPublisherValidatePublicationResult::settlement(
  self : SettlementPublisherValidatePublicationResult,
) -> SubmissionSettledRecord {
  ffi_get_settlement_publisher_validate_publication_result_settlement(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SpawnedChildRun

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type StorageOwnerService

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Struct

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentAwaitResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentCancelToolOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentDeclaration

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentDelegation

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentDelegationCaps

///|
/// Read the `maxTotalChildInvocations` field of `SubagentDelegationCaps`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationCapsFromPolicy` (`maxTotalChildInvocations?: number | undefined`).
pub fn SubagentDelegationCaps::max_total_child_invocations(
  self : SubagentDelegationCaps,
) -> Double? {
  let _jo0 = ffi_get_subagent_delegation_caps_max_total_child_invocations(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `maxConcurrentChildren` field of `SubagentDelegationCaps`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationCapsFromPolicy` (`maxConcurrentChildren?: number | undefined`).
pub fn SubagentDelegationCaps::max_concurrent_children(
  self : SubagentDelegationCaps,
) -> Double? {
  let _jo0 = ffi_get_subagent_delegation_caps_max_concurrent_children(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `maxTurns` field of `SubagentDelegationCaps`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationCapsFromPolicy` (`maxTurns?: number | undefined`).
pub fn SubagentDelegationCaps::max_turns(
  self : SubagentDelegationCaps,
) -> Double? {
  let _jo0 = ffi_get_subagent_delegation_caps_max_turns(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `maxToolCalls` field of `SubagentDelegationCaps`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationCapsFromPolicy` (`maxToolCalls?: number | undefined`).
pub fn SubagentDelegationCaps::max_tool_calls(
  self : SubagentDelegationCaps,
) -> Double? {
  let _jo0 = ffi_get_subagent_delegation_caps_max_tool_calls(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `maxDurationMillis` field of `SubagentDelegationCaps`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationCapsFromPolicy` (`maxDurationMillis?: number | undefined`).
pub fn SubagentDelegationCaps::max_duration_millis(
  self : SubagentDelegationCaps,
) -> Double? {
  let _jo0 = ffi_get_subagent_delegation_caps_max_duration_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `maxInputTokens` field of `SubagentDelegationCaps`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationCapsFromPolicy` (`maxInputTokens?: number | undefined`).
pub fn SubagentDelegationCaps::max_input_tokens(
  self : SubagentDelegationCaps,
) -> Double? {
  let _jo0 = ffi_get_subagent_delegation_caps_max_input_tokens(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `maxOutputTokens` field of `SubagentDelegationCaps`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationCapsFromPolicy` (`maxOutputTokens?: number | undefined`).
pub fn SubagentDelegationCaps::max_output_tokens(
  self : SubagentDelegationCaps,
) -> Double? {
  let _jo0 = ffi_get_subagent_delegation_caps_max_output_tokens(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `maxCostMicrousd` field of `SubagentDelegationCaps`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationCapsFromPolicy` (`maxCostMicrousd?: number | undefined`).
pub fn SubagentDelegationCaps::max_cost_microusd(
  self : SubagentDelegationCaps,
) -> Double? {
  let _jo0 = ffi_get_subagent_delegation_caps_max_cost_microusd(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `maxResultBytes` field of `SubagentDelegationCaps`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationCapsFromPolicy` (`maxResultBytes?: number | undefined`).
pub fn SubagentDelegationCaps::max_result_bytes(
  self : SubagentDelegationCaps,
) -> Double? {
  let _jo0 = ffi_get_subagent_delegation_caps_max_result_bytes(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentEventPayload

///|
/// Construct a `SubagentEventPayload` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SubagentEventPayload::from_json(json : Json) -> SubagentEventPayload {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentFollowUpResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentFollowUpToolOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentGrant

///|
/// Read the `allowedToolNames` field of `SubagentGrant`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-contract.narrowSubagentGrant` (`allowedToolNames: readonly string[]`).
pub fn SubagentGrant::allowed_tool_names(self : SubagentGrant) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_subagent_grant_allowed_tool_names(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `maxDepth` field of `SubagentGrant`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-contract.narrowSubagentGrant` (`maxDepth: number`).
pub fn SubagentGrant::max_depth(self : SubagentGrant) -> Double {
  ffi_get_subagent_grant_max_depth(self)
}

///|
/// Read the `childLifetimes` field of `SubagentGrant`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-contract.narrowSubagentGrant` (`childLifetimes?: readonly ("attached" | "background")[] | undefined`).
pub fn SubagentGrant::child_lifetimes(self : SubagentGrant) -> Array[String]? {
  let _jo0 = ffi_get_subagent_grant_child_lifetimes(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(
      {
        let _ja1 : FixedArray[String] = _jo0.cast()
        Array::from_fixed_array(_ja1)
      },
    )
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentHostFollowUpResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentHostInspectResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentHostListResult

///|
/// Read the `next` field of `SubagentHostListResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-host.SubagentHost.list` (`next: (string & Brand<"@effect-agent/core/ThreadId">) | null`).
pub fn SubagentHostListResult::next(self : SubagentHostListResult) -> String? {
  let _jo0 = ffi_get_subagent_host_list_result_next(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentHostObserveElem

///|
/// Read the `sequence` field of `SubagentHostObserveElem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-host.SubagentHost.observe` (`sequence: number`).
pub fn SubagentHostObserveElem::sequence(
  self : SubagentHostObserveElem,
) -> Double {
  ffi_get_subagent_host_observe_elem_sequence(self)
}

///|
/// Read the `recordId` field of `SubagentHostObserveElem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-host.SubagentHost.observe` (`recordId: string`).
pub fn SubagentHostObserveElem::record_id(
  self : SubagentHostObserveElem,
) -> String {
  ffi_get_subagent_host_observe_elem_record_id(self)
}

///|
/// Read the `record` field of `SubagentHostObserveElem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-host.SubagentHost.observe` (`record: Json`).
pub fn SubagentHostObserveElem::record(
  self : SubagentHostObserveElem,
) -> AgentJson? {
  let _jo0 = ffi_get_subagent_host_observe_elem_record(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentHostRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentHostStartResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentHostStopResult

///|
/// Read the `idempotencyKey` field of `SubagentHostStopResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-host.SubagentHost.stop` (`idempotencyKey: string & Brand<"@effect-agent/thread/IdempotencyKey">`).
pub fn SubagentHostStopResult::idempotency_key(
  self : SubagentHostStopResult,
) -> String {
  ffi_get_subagent_host_stop_result_idempotency_key(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentHostSummaryResult

///|
/// Read the `latestReceipt` field of `SubagentHostSummaryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-host.SubagentHost.summary` (`latestReceipt: Receipt | null`).
pub fn SubagentHostSummaryResult::latest_receipt(
  self : SubagentHostSummaryResult,
) -> Receipt? {
  let _jo0 = ffi_get_subagent_host_summary_result_latest_receipt(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `state` field of `SubagentHostSummaryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-host.SubagentHost.summary` (`state: "active" | "cancelled" | "completed" | "failed" | "idle" | "starting" | "stopped" | "stopping" | "unknown"`).
pub fn SubagentHostSummaryResult::state(
  self : SubagentHostSummaryResult,
) -> String {
  ffi_get_subagent_host_summary_result_state(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentInspectResult

///|
/// Read the `latestReceipt` field of `SubagentInspectResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.inspect` (`latestReceipt: Receipt | null`).
pub fn SubagentInspectResult::latest_receipt(
  self : SubagentInspectResult,
) -> Receipt? {
  let _jo0 = ffi_get_subagent_inspect_result_latest_receipt(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `state` field of `SubagentInspectResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.inspect` (`state: "active" | "cancelled" | "completed" | "failed" | "idle" | "starting" | "stopped" | "stopping" | "unknown"`).
pub fn SubagentInspectResult::state(self : SubagentInspectResult) -> String {
  ffi_get_subagent_inspect_result_state(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentInspectToolOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentListResult

///|
/// Read the `next` field of `SubagentListResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.list` (`next: (string & Brand<"@effect-agent/core/ThreadId">) | null`).
pub fn SubagentListResult::next(self : SubagentListResult) -> String? {
  let _jo0 = ffi_get_subagent_list_result_next(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentListToolOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentMakeOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentObservedUsage

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentObserveElem

///|
/// Read the `sequence` field of `SubagentObserveElem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.observe` (`sequence: number`).
pub fn SubagentObserveElem::sequence(self : SubagentObserveElem) -> Double {
  ffi_get_subagent_observe_elem_sequence(self)
}

///|
/// Read the `recordId` field of `SubagentObserveElem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.observe` (`recordId: string`).
pub fn SubagentObserveElem::record_id(self : SubagentObserveElem) -> String {
  ffi_get_subagent_observe_elem_record_id(self)
}

///|
/// Read the `record` field of `SubagentObserveElem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.observe` (`record: Json`).
pub fn SubagentObserveElem::record(self : SubagentObserveElem) -> AgentJson? {
  let _jo0 = ffi_get_subagent_observe_elem_record(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentParameters

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentParentBudgetView

///|
/// Read the `parentRunId` field of `SubagentParentBudgetView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.registerParent` (`parentRunId: string & Brand<"@effect-agent/core/RunId">`).
pub fn SubagentParentBudgetView::parent_run_id(
  self : SubagentParentBudgetView,
) -> String {
  ffi_get_subagent_parent_budget_view_parent_run_id(self)
}

///|
/// Read the `caps` field of `SubagentParentBudgetView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.registerParent` (`caps: SubagentDelegationCaps`).
pub fn SubagentParentBudgetView::caps(
  self : SubagentParentBudgetView,
) -> SubagentDelegationCaps {
  ffi_get_subagent_parent_budget_view_caps(self)
}

///|
/// Read the `totalChildInvocations` field of `SubagentParentBudgetView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.registerParent` (`totalChildInvocations: number`).
pub fn SubagentParentBudgetView::total_child_invocations(
  self : SubagentParentBudgetView,
) -> Double {
  ffi_get_subagent_parent_budget_view_total_child_invocations(self)
}

///|
/// Read the `cumulativeOverrun` field of `SubagentParentBudgetView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.registerParent` (`cumulativeOverrun: SubagentReservationAmounts`).
pub fn SubagentParentBudgetView::cumulative_overrun(
  self : SubagentParentBudgetView,
) -> SubagentReservationAmounts {
  ffi_get_subagent_parent_budget_view_cumulative_overrun(self)
}

///|
/// Read the `reservations` field of `SubagentParentBudgetView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.registerParent` (`reservations: readonly SubagentReservationView[]`).
pub fn SubagentParentBudgetView::reservations(
  self : SubagentParentBudgetView,
) -> Array[SubagentReservationView] {
  let _ja0 : FixedArray[SubagentReservationView] = ffi_get_subagent_parent_budget_view_reservations(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentPolicy

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentReportingOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentReservationAmounts

///|
/// Read the `turns` field of `SubagentReservationAmounts`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationAllocationFromPolicy` (`turns: number`).
pub fn SubagentReservationAmounts::turns(
  self : SubagentReservationAmounts,
) -> Double {
  ffi_get_subagent_reservation_amounts_turns(self)
}

///|
/// Read the `toolCalls` field of `SubagentReservationAmounts`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationAllocationFromPolicy` (`toolCalls: number`).
pub fn SubagentReservationAmounts::tool_calls(
  self : SubagentReservationAmounts,
) -> Double {
  ffi_get_subagent_reservation_amounts_tool_calls(self)
}

///|
/// Read the `durationMillis` field of `SubagentReservationAmounts`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationAllocationFromPolicy` (`durationMillis: number`).
pub fn SubagentReservationAmounts::duration_millis(
  self : SubagentReservationAmounts,
) -> Double {
  ffi_get_subagent_reservation_amounts_duration_millis(self)
}

///|
/// Read the `inputTokens` field of `SubagentReservationAmounts`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationAllocationFromPolicy` (`inputTokens: number`).
pub fn SubagentReservationAmounts::input_tokens(
  self : SubagentReservationAmounts,
) -> Double {
  ffi_get_subagent_reservation_amounts_input_tokens(self)
}

///|
/// Read the `outputTokens` field of `SubagentReservationAmounts`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationAllocationFromPolicy` (`outputTokens: number`).
pub fn SubagentReservationAmounts::output_tokens(
  self : SubagentReservationAmounts,
) -> Double {
  ffi_get_subagent_reservation_amounts_output_tokens(self)
}

///|
/// Read the `costMicrousd` field of `SubagentReservationAmounts`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationAllocationFromPolicy` (`costMicrousd: number`).
pub fn SubagentReservationAmounts::cost_microusd(
  self : SubagentReservationAmounts,
) -> Double {
  ffi_get_subagent_reservation_amounts_cost_microusd(self)
}

///|
/// Read the `resultBytes` field of `SubagentReservationAmounts`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.delegationAllocationFromPolicy` (`resultBytes: number`).
pub fn SubagentReservationAmounts::result_bytes(
  self : SubagentReservationAmounts,
) -> Double {
  ffi_get_subagent_reservation_amounts_result_bytes(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentReservationRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentReservationView

///|
/// Read the `reservationId` field of `SubagentReservationView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.reserve` (`reservationId: string & Brand<"@effect-agent/capabilities/BudgetReservationId">`).
pub fn SubagentReservationView::reservation_id(
  self : SubagentReservationView,
) -> String {
  ffi_get_subagent_reservation_view_reservation_id(self)
}

///|
/// Read the `parentRunId` field of `SubagentReservationView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.reserve` (`parentRunId: string & Brand<"@effect-agent/core/RunId">`).
pub fn SubagentReservationView::parent_run_id(
  self : SubagentReservationView,
) -> String {
  ffi_get_subagent_reservation_view_parent_run_id(self)
}

///|
/// Read the `parentToolCallId` field of `SubagentReservationView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.reserve` (`parentToolCallId: string & Brand<"@effect-agent/core/ToolCallId">`).
pub fn SubagentReservationView::parent_tool_call_id(
  self : SubagentReservationView,
) -> String {
  ffi_get_subagent_reservation_view_parent_tool_call_id(self)
}

///|
/// Read the `status` field of `SubagentReservationView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.reserve` (`status: "released" | "reserved"`).
pub fn SubagentReservationView::status(
  self : SubagentReservationView,
) -> String {
  ffi_get_subagent_reservation_view_status(self)
}

///|
/// Read the `allocated` field of `SubagentReservationView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.reserve` (`allocated: SubagentReservationAmounts`).
pub fn SubagentReservationView::allocated(
  self : SubagentReservationView,
) -> SubagentReservationAmounts {
  ffi_get_subagent_reservation_view_allocated(self)
}

///|
/// Read the `observedConsumed` field of `SubagentReservationView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.reserve` (`observedConsumed: SubagentObservedUsage`).
pub fn SubagentReservationView::observed_consumed(
  self : SubagentReservationView,
) -> SubagentObservedUsage {
  ffi_get_subagent_reservation_view_observed_consumed(self)
}

///|
/// Read the `coveredConsumed` field of `SubagentReservationView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.reserve` (`coveredConsumed: SubagentReservationAmounts`).
pub fn SubagentReservationView::covered_consumed(
  self : SubagentReservationView,
) -> SubagentReservationAmounts {
  ffi_get_subagent_reservation_view_covered_consumed(self)
}

///|
/// Read the `released` field of `SubagentReservationView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.reserve` (`released: SubagentReservationAmounts`).
pub fn SubagentReservationView::released(
  self : SubagentReservationView,
) -> SubagentReservationAmounts {
  ffi_get_subagent_reservation_view_released(self)
}

///|
/// Read the `overrun` field of `SubagentReservationView`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent-reservations.SubagentReservations.reserve` (`overrun: SubagentReservationAmounts`).
pub fn SubagentReservationView::overrun(
  self : SubagentReservationView,
) -> SubagentReservationAmounts {
  ffi_get_subagent_reservation_view_overrun(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentStartResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentStartToolOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentStopResult

///|
/// Read the `idempotencyKey` field of `SubagentStopResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subagent.stop` (`idempotencyKey: string & Brand<"@effect-agent/thread/IdempotencyKey">`).
pub fn SubagentStopResult::idempotency_key(self : SubagentStopResult) -> String {
  ffi_get_subagent_stop_result_idempotency_key(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentSummaryToolOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubagentWorker

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubmissionLedgerRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubmissionLedgerResolution

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubmissionLedgerResolveAdmissionResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubmissionLedgerSettlementFailureFromRecordOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubmissionLookupByKey

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubmissionSettledRecord

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubmissionSnapshot

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubmissionWorkItem

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscribeOptions

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionAuthorizerConfiguration

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionAuthorizerEvent

///|
/// Construct a `SubscriptionAuthorizerEvent` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SubscriptionAuthorizerEvent::from_json(
  json : Json,
) -> SubscriptionAuthorizerEvent {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionAuthorizerPrepareResult

///|
/// Read the `policyId` field of `SubscriptionAuthorizerPrepareResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionAuthorizer.prepare` (`policyId: string`).
pub fn SubscriptionAuthorizerPrepareResult::policy_id(
  self : SubscriptionAuthorizerPrepareResult,
) -> String {
  ffi_get_subscription_authorizer_prepare_result_policy_id(self)
}

///|
/// Read the `decisionId` field of `SubscriptionAuthorizerPrepareResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionAuthorizer.prepare` (`decisionId: string`).
pub fn SubscriptionAuthorizerPrepareResult::decision_id(
  self : SubscriptionAuthorizerPrepareResult,
) -> String {
  ffi_get_subscription_authorizer_prepare_result_decision_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionAuthorizerSubscription

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionInputBinding

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionInputConfiguration

///|
/// Construct a `SubscriptionInputConfiguration` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `SubscriptionInputConfiguration`.
pub fn SubscriptionInputConfiguration::make(
  source~ : Json,
  agent_id~ : String,
  definitions~ : DefinitionDigests,
) -> SubscriptionInputConfiguration {
  ffi_make_subscription_input_configuration(
    @ffi.ffi_json_to_js(source),
    @ffi.js(agent_id),
    @ffi.js(definitions),
  ).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionInputOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionIntakeAcceptResult

///|
/// Read the `eventId` field of `SubscriptionIntakeAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.SubscriptionIntake.accept` (`eventId: string`).
pub fn SubscriptionIntakeAcceptResult::event_id(
  self : SubscriptionIntakeAcceptResult,
) -> String {
  ffi_get_subscription_intake_accept_result_event_id(self)
}

///|
/// Read the `acceptedAtMillis` field of `SubscriptionIntakeAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.SubscriptionIntake.accept` (`acceptedAtMillis: number`).
pub fn SubscriptionIntakeAcceptResult::accepted_at_millis(
  self : SubscriptionIntakeAcceptResult,
) -> Double {
  ffi_get_subscription_intake_accept_result_accepted_at_millis(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionIntakeStatusResult

///|
/// Read the `eventId` field of `SubscriptionIntakeStatusResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.SubscriptionIntake.status` (`eventId: string`).
pub fn SubscriptionIntakeStatusResult::event_id(
  self : SubscriptionIntakeStatusResult,
) -> String {
  ffi_get_subscription_intake_status_result_event_id(self)
}

///|
/// Read the `acceptedAtMillis` field of `SubscriptionIntakeStatusResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.SubscriptionIntake.status` (`acceptedAtMillis: number`).
pub fn SubscriptionIntakeStatusResult::accepted_at_millis(
  self : SubscriptionIntakeStatusResult,
) -> Double {
  ffi_get_subscription_intake_status_result_accepted_at_millis(self)
}

///|
/// Read the `routingComplete` field of `SubscriptionIntakeStatusResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.SubscriptionIntake.status` (`routingComplete: boolean`).
pub fn SubscriptionIntakeStatusResult::routing_complete(
  self : SubscriptionIntakeStatusResult,
) -> Bool {
  @ffi.ffi_to_bool(
    ffi_get_subscription_intake_status_result_routing_complete(self),
  )
}

///|
/// Read the `routingFailure` field of `SubscriptionIntakeStatusResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.SubscriptionIntake.status` (`routingFailure: string | null`).
pub fn SubscriptionIntakeStatusResult::routing_failure(
  self : SubscriptionIntakeStatusResult,
) -> String? {
  let _jo0 = ffi_get_subscription_intake_status_result_routing_failure(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `nextAttemptAtMillis` field of `SubscriptionIntakeStatusResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.SubscriptionIntake.status` (`nextAttemptAtMillis: number`).
pub fn SubscriptionIntakeStatusResult::next_attempt_at_millis(
  self : SubscriptionIntakeStatusResult,
) -> Double {
  ffi_get_subscription_intake_status_result_next_attempt_at_millis(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionsCancelSubscriptionResult

///|
/// Read the `mode` field of `SubscriptionsCancelSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.cancelSubscription` (`mode: "continuous" | "once"`).
pub fn SubscriptionsCancelSubscriptionResult::mode(
  self : SubscriptionsCancelSubscriptionResult,
) -> String {
  ffi_get_subscriptions_cancel_subscription_result_mode(self)
}

///|
/// Read the `state` field of `SubscriptionsCancelSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.cancelSubscription` (`state: "active" | "cancelled" | "consumed" | "expired" | "paused"`).
pub fn SubscriptionsCancelSubscriptionResult::state(
  self : SubscriptionsCancelSubscriptionResult,
) -> String {
  ffi_get_subscriptions_cancel_subscription_result_state(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionsCancelSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.cancelSubscription` (`configurationRevision: number`).
pub fn SubscriptionsCancelSubscriptionResult::configuration_revision(
  self : SubscriptionsCancelSubscriptionResult,
) -> Double {
  ffi_get_subscriptions_cancel_subscription_result_configuration_revision(self)
}

///|
/// Read the `configurationFingerprint` field of `SubscriptionsCancelSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.cancelSubscription` (`configurationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionsCancelSubscriptionResult::configuration_fingerprint(
  self : SubscriptionsCancelSubscriptionResult,
) -> String {
  ffi_get_subscriptions_cancel_subscription_result_configuration_fingerprint(
    self,
  )
}

///|
/// Read the `admissionGroup` field of `SubscriptionsCancelSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.cancelSubscription` (`admissionGroup?: string | undefined`).
pub fn SubscriptionsCancelSubscriptionResult::admission_group(
  self : SubscriptionsCancelSubscriptionResult,
) -> String? {
  let _jo0 = ffi_get_subscriptions_cancel_subscription_result_admission_group(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `SubscriptionsCancelSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.cancelSubscription` (`createdAtMillis: number`).
pub fn SubscriptionsCancelSubscriptionResult::created_at_millis(
  self : SubscriptionsCancelSubscriptionResult,
) -> Double {
  ffi_get_subscriptions_cancel_subscription_result_created_at_millis(self)
}

///|
/// Read the `expiresAtMillis` field of `SubscriptionsCancelSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.cancelSubscription` (`expiresAtMillis: number | null`).
pub fn SubscriptionsCancelSubscriptionResult::expires_at_millis(
  self : SubscriptionsCancelSubscriptionResult,
) -> Double? {
  let _jo0 = ffi_get_subscriptions_cancel_subscription_result_expires_at_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionsGetSubscriptionResult

///|
/// Read the `mode` field of `SubscriptionsGetSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.getSubscription` (`mode: "continuous" | "once"`).
pub fn SubscriptionsGetSubscriptionResult::mode(
  self : SubscriptionsGetSubscriptionResult,
) -> String {
  ffi_get_subscriptions_get_subscription_result_mode(self)
}

///|
/// Read the `state` field of `SubscriptionsGetSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.getSubscription` (`state: "active" | "cancelled" | "consumed" | "expired" | "paused"`).
pub fn SubscriptionsGetSubscriptionResult::state(
  self : SubscriptionsGetSubscriptionResult,
) -> String {
  ffi_get_subscriptions_get_subscription_result_state(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionsGetSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.getSubscription` (`configurationRevision: number`).
pub fn SubscriptionsGetSubscriptionResult::configuration_revision(
  self : SubscriptionsGetSubscriptionResult,
) -> Double {
  ffi_get_subscriptions_get_subscription_result_configuration_revision(self)
}

///|
/// Read the `configurationFingerprint` field of `SubscriptionsGetSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.getSubscription` (`configurationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionsGetSubscriptionResult::configuration_fingerprint(
  self : SubscriptionsGetSubscriptionResult,
) -> String {
  ffi_get_subscriptions_get_subscription_result_configuration_fingerprint(self)
}

///|
/// Read the `admissionGroup` field of `SubscriptionsGetSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.getSubscription` (`admissionGroup?: string | undefined`).
pub fn SubscriptionsGetSubscriptionResult::admission_group(
  self : SubscriptionsGetSubscriptionResult,
) -> String? {
  let _jo0 = ffi_get_subscriptions_get_subscription_result_admission_group(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `SubscriptionsGetSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.getSubscription` (`createdAtMillis: number`).
pub fn SubscriptionsGetSubscriptionResult::created_at_millis(
  self : SubscriptionsGetSubscriptionResult,
) -> Double {
  ffi_get_subscriptions_get_subscription_result_created_at_millis(self)
}

///|
/// Read the `expiresAtMillis` field of `SubscriptionsGetSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.getSubscription` (`expiresAtMillis: number | null`).
pub fn SubscriptionsGetSubscriptionResult::expires_at_millis(
  self : SubscriptionsGetSubscriptionResult,
) -> Double? {
  let _jo0 = ffi_get_subscriptions_get_subscription_result_expires_at_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionsKey

///|
/// Construct a `SubscriptionsKey` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SubscriptionsKey::from_json(json : Json) -> SubscriptionsKey {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionsListDeliveriesResult

///|
/// Read the `next` field of `SubscriptionsListDeliveriesResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.listDeliveries` (`next: string | null`).
pub fn SubscriptionsListDeliveriesResult::next(
  self : SubscriptionsListDeliveriesResult,
) -> String? {
  let _jo0 = ffi_get_subscriptions_list_deliveries_result_next(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionsListSubscriptionsResult

///|
/// Read the `next` field of `SubscriptionsListSubscriptionsResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.listSubscriptions` (`next: number | null`).
pub fn SubscriptionsListSubscriptionsResult::next(
  self : SubscriptionsListSubscriptionsResult,
) -> Double? {
  let _jo0 = ffi_get_subscriptions_list_subscriptions_result_next(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionsOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionsPauseSubscriptionResult

///|
/// Read the `mode` field of `SubscriptionsPauseSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.pauseSubscription` (`mode: "continuous" | "once"`).
pub fn SubscriptionsPauseSubscriptionResult::mode(
  self : SubscriptionsPauseSubscriptionResult,
) -> String {
  ffi_get_subscriptions_pause_subscription_result_mode(self)
}

///|
/// Read the `state` field of `SubscriptionsPauseSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.pauseSubscription` (`state: "active" | "cancelled" | "consumed" | "expired" | "paused"`).
pub fn SubscriptionsPauseSubscriptionResult::state(
  self : SubscriptionsPauseSubscriptionResult,
) -> String {
  ffi_get_subscriptions_pause_subscription_result_state(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionsPauseSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.pauseSubscription` (`configurationRevision: number`).
pub fn SubscriptionsPauseSubscriptionResult::configuration_revision(
  self : SubscriptionsPauseSubscriptionResult,
) -> Double {
  ffi_get_subscriptions_pause_subscription_result_configuration_revision(self)
}

///|
/// Read the `configurationFingerprint` field of `SubscriptionsPauseSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.pauseSubscription` (`configurationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionsPauseSubscriptionResult::configuration_fingerprint(
  self : SubscriptionsPauseSubscriptionResult,
) -> String {
  ffi_get_subscriptions_pause_subscription_result_configuration_fingerprint(
    self,
  )
}

///|
/// Read the `admissionGroup` field of `SubscriptionsPauseSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.pauseSubscription` (`admissionGroup?: string | undefined`).
pub fn SubscriptionsPauseSubscriptionResult::admission_group(
  self : SubscriptionsPauseSubscriptionResult,
) -> String? {
  let _jo0 = ffi_get_subscriptions_pause_subscription_result_admission_group(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `SubscriptionsPauseSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.pauseSubscription` (`createdAtMillis: number`).
pub fn SubscriptionsPauseSubscriptionResult::created_at_millis(
  self : SubscriptionsPauseSubscriptionResult,
) -> Double {
  ffi_get_subscriptions_pause_subscription_result_created_at_millis(self)
}

///|
/// Read the `expiresAtMillis` field of `SubscriptionsPauseSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.pauseSubscription` (`expiresAtMillis: number | null`).
pub fn SubscriptionsPauseSubscriptionResult::expires_at_millis(
  self : SubscriptionsPauseSubscriptionResult,
) -> Double? {
  let _jo0 = ffi_get_subscriptions_pause_subscription_result_expires_at_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionsRecoverDeliveryResult

///|
/// Read the `state` field of `SubscriptionsRecoverDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.recoverDelivery` (`state: "delivered" | "prepared" | "refused" | "selected"`).
pub fn SubscriptionsRecoverDeliveryResult::state(
  self : SubscriptionsRecoverDeliveryResult,
) -> String {
  ffi_get_subscriptions_recover_delivery_result_state(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionsRecoverDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.recoverDelivery` (`configurationRevision: number`).
pub fn SubscriptionsRecoverDeliveryResult::configuration_revision(
  self : SubscriptionsRecoverDeliveryResult,
) -> Double {
  ffi_get_subscriptions_recover_delivery_result_configuration_revision(self)
}

///|
/// Read the `observeSettlement` field of `SubscriptionsRecoverDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.recoverDelivery` (`observeSettlement?: boolean | undefined`).
pub fn SubscriptionsRecoverDeliveryResult::observe_settlement(
  self : SubscriptionsRecoverDeliveryResult,
) -> Bool? {
  let _jb0 = ffi_get_subscriptions_recover_delivery_result_observe_settlement(
    self,
  )
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `settledAtMillis` field of `SubscriptionsRecoverDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.recoverDelivery` (`settledAtMillis?: number | undefined`).
pub fn SubscriptionsRecoverDeliveryResult::settled_at_millis(
  self : SubscriptionsRecoverDeliveryResult,
) -> Double? {
  let _jo0 = ffi_get_subscriptions_recover_delivery_result_settled_at_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `receipt` field of `SubscriptionsRecoverDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.recoverDelivery` (`receipt: Receipt | null`).
pub fn SubscriptionsRecoverDeliveryResult::receipt(
  self : SubscriptionsRecoverDeliveryResult,
) -> Receipt? {
  let _jo0 = ffi_get_subscriptions_recover_delivery_result_receipt(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionsRecoverSubscriptionResult

///|
/// Read the `mode` field of `SubscriptionsRecoverSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.recoverSubscription` (`mode: "continuous" | "once"`).
pub fn SubscriptionsRecoverSubscriptionResult::mode(
  self : SubscriptionsRecoverSubscriptionResult,
) -> String {
  ffi_get_subscriptions_recover_subscription_result_mode(self)
}

///|
/// Read the `state` field of `SubscriptionsRecoverSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.recoverSubscription` (`state: "active" | "cancelled" | "consumed" | "expired" | "paused"`).
pub fn SubscriptionsRecoverSubscriptionResult::state(
  self : SubscriptionsRecoverSubscriptionResult,
) -> String {
  ffi_get_subscriptions_recover_subscription_result_state(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionsRecoverSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.recoverSubscription` (`configurationRevision: number`).
pub fn SubscriptionsRecoverSubscriptionResult::configuration_revision(
  self : SubscriptionsRecoverSubscriptionResult,
) -> Double {
  ffi_get_subscriptions_recover_subscription_result_configuration_revision(self)
}

///|
/// Read the `configurationFingerprint` field of `SubscriptionsRecoverSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.recoverSubscription` (`configurationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionsRecoverSubscriptionResult::configuration_fingerprint(
  self : SubscriptionsRecoverSubscriptionResult,
) -> String {
  ffi_get_subscriptions_recover_subscription_result_configuration_fingerprint(
    self,
  )
}

///|
/// Read the `admissionGroup` field of `SubscriptionsRecoverSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.recoverSubscription` (`admissionGroup?: string | undefined`).
pub fn SubscriptionsRecoverSubscriptionResult::admission_group(
  self : SubscriptionsRecoverSubscriptionResult,
) -> String? {
  let _jo0 = ffi_get_subscriptions_recover_subscription_result_admission_group(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `SubscriptionsRecoverSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.recoverSubscription` (`createdAtMillis: number`).
pub fn SubscriptionsRecoverSubscriptionResult::created_at_millis(
  self : SubscriptionsRecoverSubscriptionResult,
) -> Double {
  ffi_get_subscriptions_recover_subscription_result_created_at_millis(self)
}

///|
/// Read the `expiresAtMillis` field of `SubscriptionsRecoverSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.recoverSubscription` (`expiresAtMillis: number | null`).
pub fn SubscriptionsRecoverSubscriptionResult::expires_at_millis(
  self : SubscriptionsRecoverSubscriptionResult,
) -> Double? {
  let _jo0 = ffi_get_subscriptions_recover_subscription_result_expires_at_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionsResumeSubscriptionResult

///|
/// Read the `mode` field of `SubscriptionsResumeSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.resumeSubscription` (`mode: "continuous" | "once"`).
pub fn SubscriptionsResumeSubscriptionResult::mode(
  self : SubscriptionsResumeSubscriptionResult,
) -> String {
  ffi_get_subscriptions_resume_subscription_result_mode(self)
}

///|
/// Read the `state` field of `SubscriptionsResumeSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.resumeSubscription` (`state: "active" | "cancelled" | "consumed" | "expired" | "paused"`).
pub fn SubscriptionsResumeSubscriptionResult::state(
  self : SubscriptionsResumeSubscriptionResult,
) -> String {
  ffi_get_subscriptions_resume_subscription_result_state(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionsResumeSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.resumeSubscription` (`configurationRevision: number`).
pub fn SubscriptionsResumeSubscriptionResult::configuration_revision(
  self : SubscriptionsResumeSubscriptionResult,
) -> Double {
  ffi_get_subscriptions_resume_subscription_result_configuration_revision(self)
}

///|
/// Read the `configurationFingerprint` field of `SubscriptionsResumeSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.resumeSubscription` (`configurationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionsResumeSubscriptionResult::configuration_fingerprint(
  self : SubscriptionsResumeSubscriptionResult,
) -> String {
  ffi_get_subscriptions_resume_subscription_result_configuration_fingerprint(
    self,
  )
}

///|
/// Read the `admissionGroup` field of `SubscriptionsResumeSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.resumeSubscription` (`admissionGroup?: string | undefined`).
pub fn SubscriptionsResumeSubscriptionResult::admission_group(
  self : SubscriptionsResumeSubscriptionResult,
) -> String? {
  let _jo0 = ffi_get_subscriptions_resume_subscription_result_admission_group(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `SubscriptionsResumeSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.resumeSubscription` (`createdAtMillis: number`).
pub fn SubscriptionsResumeSubscriptionResult::created_at_millis(
  self : SubscriptionsResumeSubscriptionResult,
) -> Double {
  ffi_get_subscriptions_resume_subscription_result_created_at_millis(self)
}

///|
/// Read the `expiresAtMillis` field of `SubscriptionsResumeSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.resumeSubscription` (`expiresAtMillis: number | null`).
pub fn SubscriptionsResumeSubscriptionResult::expires_at_millis(
  self : SubscriptionsResumeSubscriptionResult,
) -> Double? {
  let _jo0 = ffi_get_subscriptions_resume_subscription_result_expires_at_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionsSubscribeResult

///|
/// Read the `mode` field of `SubscriptionsSubscribeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.subscribe` (`mode: "continuous" | "once"`).
pub fn SubscriptionsSubscribeResult::mode(
  self : SubscriptionsSubscribeResult,
) -> String {
  ffi_get_subscriptions_subscribe_result_mode(self)
}

///|
/// Read the `state` field of `SubscriptionsSubscribeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.subscribe` (`state: "active" | "cancelled" | "consumed" | "expired" | "paused"`).
pub fn SubscriptionsSubscribeResult::state(
  self : SubscriptionsSubscribeResult,
) -> String {
  ffi_get_subscriptions_subscribe_result_state(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionsSubscribeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.subscribe` (`configurationRevision: number`).
pub fn SubscriptionsSubscribeResult::configuration_revision(
  self : SubscriptionsSubscribeResult,
) -> Double {
  ffi_get_subscriptions_subscribe_result_configuration_revision(self)
}

///|
/// Read the `configurationFingerprint` field of `SubscriptionsSubscribeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.subscribe` (`configurationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionsSubscribeResult::configuration_fingerprint(
  self : SubscriptionsSubscribeResult,
) -> String {
  ffi_get_subscriptions_subscribe_result_configuration_fingerprint(self)
}

///|
/// Read the `admissionGroup` field of `SubscriptionsSubscribeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.subscribe` (`admissionGroup?: string | undefined`).
pub fn SubscriptionsSubscribeResult::admission_group(
  self : SubscriptionsSubscribeResult,
) -> String? {
  let _jo0 = ffi_get_subscriptions_subscribe_result_admission_group(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `SubscriptionsSubscribeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.subscribe` (`createdAtMillis: number`).
pub fn SubscriptionsSubscribeResult::created_at_millis(
  self : SubscriptionsSubscribeResult,
) -> Double {
  ffi_get_subscriptions_subscribe_result_created_at_millis(self)
}

///|
/// Read the `expiresAtMillis` field of `SubscriptionsSubscribeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.subscribe` (`expiresAtMillis: number | null`).
pub fn SubscriptionsSubscribeResult::expires_at_millis(
  self : SubscriptionsSubscribeResult,
) -> Double? {
  let _jo0 = ffi_get_subscriptions_subscribe_result_expires_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreAcceptResult

///|
/// Read the `eventId` field of `SubscriptionStoreAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.accept` (`eventId: string`).
pub fn SubscriptionStoreAcceptResult::event_id(
  self : SubscriptionStoreAcceptResult,
) -> String {
  ffi_get_subscription_store_accept_result_event_id(self)
}

///|
/// Read the `matchingKey` field of `SubscriptionStoreAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.accept` (`matchingKey: string`).
pub fn SubscriptionStoreAcceptResult::matching_key(
  self : SubscriptionStoreAcceptResult,
) -> String {
  ffi_get_subscription_store_accept_result_matching_key(self)
}

///|
/// Read the `payload` field of `SubscriptionStoreAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.accept` (`payload: Json`).
pub fn SubscriptionStoreAcceptResult::payload(
  self : SubscriptionStoreAcceptResult,
) -> AgentJson? {
  let _jo0 = ffi_get_subscription_store_accept_result_payload(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `payloadDigest` field of `SubscriptionStoreAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.accept` (`payloadDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreAcceptResult::payload_digest(
  self : SubscriptionStoreAcceptResult,
) -> String {
  ffi_get_subscription_store_accept_result_payload_digest(self)
}

///|
/// Read the `acceptedAtMillis` field of `SubscriptionStoreAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.accept` (`acceptedAtMillis: number`).
pub fn SubscriptionStoreAcceptResult::accepted_at_millis(
  self : SubscriptionStoreAcceptResult,
) -> Double {
  ffi_get_subscription_store_accept_result_accepted_at_millis(self)
}

///|
/// Read the `occurredAtMillis` field of `SubscriptionStoreAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.accept` (`occurredAtMillis?: number | undefined`).
pub fn SubscriptionStoreAcceptResult::occurred_at_millis(
  self : SubscriptionStoreAcceptResult,
) -> Double? {
  let _jo0 = ffi_get_subscription_store_accept_result_occurred_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `tombstone` field of `SubscriptionStoreAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.accept` (`tombstone?: boolean | undefined`).
pub fn SubscriptionStoreAcceptResult::tombstone(
  self : SubscriptionStoreAcceptResult,
) -> Bool? {
  let _jb0 = ffi_get_subscription_store_accept_result_tombstone(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `cutoff` field of `SubscriptionStoreAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.accept` (`cutoff: number`).
pub fn SubscriptionStoreAcceptResult::cutoff(
  self : SubscriptionStoreAcceptResult,
) -> Double {
  ffi_get_subscription_store_accept_result_cutoff(self)
}

///|
/// Read the `cursor` field of `SubscriptionStoreAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.accept` (`cursor: number`).
pub fn SubscriptionStoreAcceptResult::cursor(
  self : SubscriptionStoreAcceptResult,
) -> Double {
  ffi_get_subscription_store_accept_result_cursor(self)
}

///|
/// Read the `routingComplete` field of `SubscriptionStoreAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.accept` (`routingComplete: boolean`).
pub fn SubscriptionStoreAcceptResult::routing_complete(
  self : SubscriptionStoreAcceptResult,
) -> Bool {
  @ffi.ffi_to_bool(
    ffi_get_subscription_store_accept_result_routing_complete(self),
  )
}

///|
/// Read the `routingFailure` field of `SubscriptionStoreAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.accept` (`routingFailure: string | null`).
pub fn SubscriptionStoreAcceptResult::routing_failure(
  self : SubscriptionStoreAcceptResult,
) -> String? {
  let _jo0 = ffi_get_subscription_store_accept_result_routing_failure(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `nextAttemptAtMillis` field of `SubscriptionStoreAcceptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.accept` (`nextAttemptAtMillis: number`).
pub fn SubscriptionStoreAcceptResult::next_attempt_at_millis(
  self : SubscriptionStoreAcceptResult,
) -> Double {
  ffi_get_subscription_store_accept_result_next_attempt_at_millis(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreCancelResult

///|
/// Read the `creationFingerprint` field of `SubscriptionStoreCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.cancel` (`creationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreCancelResult::creation_fingerprint(
  self : SubscriptionStoreCancelResult,
) -> String {
  ffi_get_subscription_store_cancel_result_creation_fingerprint(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionStoreCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.cancel` (`configurationRevision: number`).
pub fn SubscriptionStoreCancelResult::configuration_revision(
  self : SubscriptionStoreCancelResult,
) -> Double {
  ffi_get_subscription_store_cancel_result_configuration_revision(self)
}

///|
/// Read the `configurationFingerprint` field of `SubscriptionStoreCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.cancel` (`configurationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreCancelResult::configuration_fingerprint(
  self : SubscriptionStoreCancelResult,
) -> String {
  ffi_get_subscription_store_cancel_result_configuration_fingerprint(self)
}

///|
/// Read the `createdBy` field of `SubscriptionStoreCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.cancel` (`createdBy: string & Brand<"@effect-agent/thread/Principal">`).
pub fn SubscriptionStoreCancelResult::created_by(
  self : SubscriptionStoreCancelResult,
) -> String {
  ffi_get_subscription_store_cancel_result_created_by(self)
}

///|
/// Read the `createdAtMillis` field of `SubscriptionStoreCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.cancel` (`createdAtMillis: number`).
pub fn SubscriptionStoreCancelResult::created_at_millis(
  self : SubscriptionStoreCancelResult,
) -> Double {
  ffi_get_subscription_store_cancel_result_created_at_millis(self)
}

///|
/// Read the `ordinal` field of `SubscriptionStoreCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.cancel` (`ordinal: number`).
pub fn SubscriptionStoreCancelResult::ordinal(
  self : SubscriptionStoreCancelResult,
) -> Double {
  ffi_get_subscription_store_cancel_result_ordinal(self)
}

///|
/// Read the `state` field of `SubscriptionStoreCancelResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.cancel` (`state: "active" | "cancelled" | "consumed" | "paused"`).
pub fn SubscriptionStoreCancelResult::state(
  self : SubscriptionStoreCancelResult,
) -> String {
  ffi_get_subscription_store_cancel_result_state(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreCandidatesResultItem

///|
/// Read the `creationFingerprint` field of `SubscriptionStoreCandidatesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.candidates` (`creationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreCandidatesResultItem::creation_fingerprint(
  self : SubscriptionStoreCandidatesResultItem,
) -> String {
  ffi_get_subscription_store_candidates_result_item_creation_fingerprint(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionStoreCandidatesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.candidates` (`configurationRevision: number`).
pub fn SubscriptionStoreCandidatesResultItem::configuration_revision(
  self : SubscriptionStoreCandidatesResultItem,
) -> Double {
  ffi_get_subscription_store_candidates_result_item_configuration_revision(self)
}

///|
/// Read the `configurationFingerprint` field of `SubscriptionStoreCandidatesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.candidates` (`configurationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreCandidatesResultItem::configuration_fingerprint(
  self : SubscriptionStoreCandidatesResultItem,
) -> String {
  ffi_get_subscription_store_candidates_result_item_configuration_fingerprint(
    self,
  )
}

///|
/// Read the `createdBy` field of `SubscriptionStoreCandidatesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.candidates` (`createdBy: string & Brand<"@effect-agent/thread/Principal">`).
pub fn SubscriptionStoreCandidatesResultItem::created_by(
  self : SubscriptionStoreCandidatesResultItem,
) -> String {
  ffi_get_subscription_store_candidates_result_item_created_by(self)
}

///|
/// Read the `createdAtMillis` field of `SubscriptionStoreCandidatesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.candidates` (`createdAtMillis: number`).
pub fn SubscriptionStoreCandidatesResultItem::created_at_millis(
  self : SubscriptionStoreCandidatesResultItem,
) -> Double {
  ffi_get_subscription_store_candidates_result_item_created_at_millis(self)
}

///|
/// Read the `ordinal` field of `SubscriptionStoreCandidatesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.candidates` (`ordinal: number`).
pub fn SubscriptionStoreCandidatesResultItem::ordinal(
  self : SubscriptionStoreCandidatesResultItem,
) -> Double {
  ffi_get_subscription_store_candidates_result_item_ordinal(self)
}

///|
/// Read the `state` field of `SubscriptionStoreCandidatesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.candidates` (`state: "active" | "cancelled" | "consumed" | "paused"`).
pub fn SubscriptionStoreCandidatesResultItem::state(
  self : SubscriptionStoreCandidatesResultItem,
) -> String {
  ffi_get_subscription_store_candidates_result_item_state(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreChange

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreChangeDeliveryResult

///|
/// Read the `deliveryId` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`deliveryId: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreChangeDeliveryResult::delivery_id(
  self : SubscriptionStoreChangeDeliveryResult,
) -> String {
  ffi_get_subscription_store_change_delivery_result_delivery_id(self)
}

///|
/// Read the `subscriptionFingerprint` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`subscriptionFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreChangeDeliveryResult::subscription_fingerprint(
  self : SubscriptionStoreChangeDeliveryResult,
) -> String {
  ffi_get_subscription_store_change_delivery_result_subscription_fingerprint(
    self,
  )
}

///|
/// Read the `configurationRevision` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`configurationRevision: number`).
pub fn SubscriptionStoreChangeDeliveryResult::configuration_revision(
  self : SubscriptionStoreChangeDeliveryResult,
) -> Double {
  ffi_get_subscription_store_change_delivery_result_configuration_revision(self)
}

///|
/// Read the `eventDigest` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`eventDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreChangeDeliveryResult::event_digest(
  self : SubscriptionStoreChangeDeliveryResult,
) -> String {
  ffi_get_subscription_store_change_delivery_result_event_digest(self)
}

///|
/// Read the `threadId` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn SubscriptionStoreChangeDeliveryResult::thread_id(
  self : SubscriptionStoreChangeDeliveryResult,
) -> String {
  ffi_get_subscription_store_change_delivery_result_thread_id(self)
}

///|
/// Read the `admissionKey` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`admissionKey: string & Brand<"@effect-agent/thread/IdempotencyKey">`).
pub fn SubscriptionStoreChangeDeliveryResult::admission_key(
  self : SubscriptionStoreChangeDeliveryResult,
) -> String {
  ffi_get_subscription_store_change_delivery_result_admission_key(self)
}

///|
/// Read the `selectedAtMillis` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`selectedAtMillis: number`).
pub fn SubscriptionStoreChangeDeliveryResult::selected_at_millis(
  self : SubscriptionStoreChangeDeliveryResult,
) -> Double {
  ffi_get_subscription_store_change_delivery_result_selected_at_millis(self)
}

///|
/// Read the `observeSettlement` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`observeSettlement?: boolean | undefined`).
pub fn SubscriptionStoreChangeDeliveryResult::observe_settlement(
  self : SubscriptionStoreChangeDeliveryResult,
) -> Bool? {
  let _jb0 = ffi_get_subscription_store_change_delivery_result_observe_settlement(
    self,
  )
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `settledAtMillis` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`settledAtMillis?: number | undefined`).
pub fn SubscriptionStoreChangeDeliveryResult::settled_at_millis(
  self : SubscriptionStoreChangeDeliveryResult,
) -> Double? {
  let _jo0 = ffi_get_subscription_store_change_delivery_result_settled_at_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `completedAtMillis` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`completedAtMillis?: number | undefined`).
pub fn SubscriptionStoreChangeDeliveryResult::completed_at_millis(
  self : SubscriptionStoreChangeDeliveryResult,
) -> Double? {
  let _jo0 = ffi_get_subscription_store_change_delivery_result_completed_at_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `state` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`state: "delivered" | "prepared" | "refused" | "selected"`).
pub fn SubscriptionStoreChangeDeliveryResult::state(
  self : SubscriptionStoreChangeDeliveryResult,
) -> String {
  ffi_get_subscription_store_change_delivery_result_state(self)
}

///|
/// Read the `envelopeDigest` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`envelopeDigest: (string & Brand<"@effect-agent/thread/Digest">) | null`).
pub fn SubscriptionStoreChangeDeliveryResult::envelope_digest(
  self : SubscriptionStoreChangeDeliveryResult,
) -> String? {
  let _jo0 = ffi_get_subscription_store_change_delivery_result_envelope_digest(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `receipt` field of `SubscriptionStoreChangeDeliveryResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.changeDelivery` (`receipt: Receipt | null`).
pub fn SubscriptionStoreChangeDeliveryResult::receipt(
  self : SubscriptionStoreChangeDeliveryResult,
) -> Receipt? {
  let _jo0 = ffi_get_subscription_store_change_delivery_result_receipt(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreChangeResult

///|
/// Read the `creationFingerprint` field of `SubscriptionStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.change` (`creationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreChangeResult::creation_fingerprint(
  self : SubscriptionStoreChangeResult,
) -> String {
  ffi_get_subscription_store_change_result_creation_fingerprint(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.change` (`configurationRevision: number`).
pub fn SubscriptionStoreChangeResult::configuration_revision(
  self : SubscriptionStoreChangeResult,
) -> Double {
  ffi_get_subscription_store_change_result_configuration_revision(self)
}

///|
/// Read the `configurationFingerprint` field of `SubscriptionStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.change` (`configurationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreChangeResult::configuration_fingerprint(
  self : SubscriptionStoreChangeResult,
) -> String {
  ffi_get_subscription_store_change_result_configuration_fingerprint(self)
}

///|
/// Read the `createdBy` field of `SubscriptionStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.change` (`createdBy: string & Brand<"@effect-agent/thread/Principal">`).
pub fn SubscriptionStoreChangeResult::created_by(
  self : SubscriptionStoreChangeResult,
) -> String {
  ffi_get_subscription_store_change_result_created_by(self)
}

///|
/// Read the `createdAtMillis` field of `SubscriptionStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.change` (`createdAtMillis: number`).
pub fn SubscriptionStoreChangeResult::created_at_millis(
  self : SubscriptionStoreChangeResult,
) -> Double {
  ffi_get_subscription_store_change_result_created_at_millis(self)
}

///|
/// Read the `ordinal` field of `SubscriptionStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.change` (`ordinal: number`).
pub fn SubscriptionStoreChangeResult::ordinal(
  self : SubscriptionStoreChangeResult,
) -> Double {
  ffi_get_subscription_store_change_result_ordinal(self)
}

///|
/// Read the `state` field of `SubscriptionStoreChangeResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.change` (`state: "active" | "cancelled" | "consumed" | "paused"`).
pub fn SubscriptionStoreChangeResult::state(
  self : SubscriptionStoreChangeResult,
) -> String {
  ffi_get_subscription_store_change_result_state(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreDeliveriesItem

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreDelivery

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreDeliveryResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreEvent

///|
/// Construct a `SubscriptionStoreEvent` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SubscriptionStoreEvent::from_json(json : Json) -> SubscriptionStoreEvent {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreEventResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreGetResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreLimits

///|
/// Construct a `SubscriptionStoreLimits` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SubscriptionStoreLimits::from_json(
  json : Json,
) -> SubscriptionStoreLimits {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreListDeliveriesResultItem

///|
/// Read the `deliveryId` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`deliveryId: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreListDeliveriesResultItem::delivery_id(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> String {
  ffi_get_subscription_store_list_deliveries_result_item_delivery_id(self)
}

///|
/// Read the `subscriptionFingerprint` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`subscriptionFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreListDeliveriesResultItem::subscription_fingerprint(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> String {
  ffi_get_subscription_store_list_deliveries_result_item_subscription_fingerprint(
    self,
  )
}

///|
/// Read the `configurationRevision` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`configurationRevision: number`).
pub fn SubscriptionStoreListDeliveriesResultItem::configuration_revision(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> Double {
  ffi_get_subscription_store_list_deliveries_result_item_configuration_revision(
    self,
  )
}

///|
/// Read the `eventDigest` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`eventDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreListDeliveriesResultItem::event_digest(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> String {
  ffi_get_subscription_store_list_deliveries_result_item_event_digest(self)
}

///|
/// Read the `threadId` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn SubscriptionStoreListDeliveriesResultItem::thread_id(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> String {
  ffi_get_subscription_store_list_deliveries_result_item_thread_id(self)
}

///|
/// Read the `admissionKey` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`admissionKey: string & Brand<"@effect-agent/thread/IdempotencyKey">`).
pub fn SubscriptionStoreListDeliveriesResultItem::admission_key(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> String {
  ffi_get_subscription_store_list_deliveries_result_item_admission_key(self)
}

///|
/// Read the `selectedAtMillis` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`selectedAtMillis: number`).
pub fn SubscriptionStoreListDeliveriesResultItem::selected_at_millis(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> Double {
  ffi_get_subscription_store_list_deliveries_result_item_selected_at_millis(
    self,
  )
}

///|
/// Read the `observeSettlement` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`observeSettlement?: boolean | undefined`).
pub fn SubscriptionStoreListDeliveriesResultItem::observe_settlement(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> Bool? {
  let _jb0 = ffi_get_subscription_store_list_deliveries_result_item_observe_settlement(
    self,
  )
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `settledAtMillis` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`settledAtMillis?: number | undefined`).
pub fn SubscriptionStoreListDeliveriesResultItem::settled_at_millis(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> Double? {
  let _jo0 = ffi_get_subscription_store_list_deliveries_result_item_settled_at_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `completedAtMillis` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`completedAtMillis?: number | undefined`).
pub fn SubscriptionStoreListDeliveriesResultItem::completed_at_millis(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> Double? {
  let _jo0 = ffi_get_subscription_store_list_deliveries_result_item_completed_at_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `state` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`state: "delivered" | "prepared" | "refused" | "selected"`).
pub fn SubscriptionStoreListDeliveriesResultItem::state(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> String {
  ffi_get_subscription_store_list_deliveries_result_item_state(self)
}

///|
/// Read the `envelopeDigest` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`envelopeDigest: (string & Brand<"@effect-agent/thread/Digest">) | null`).
pub fn SubscriptionStoreListDeliveriesResultItem::envelope_digest(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> String? {
  let _jo0 = ffi_get_subscription_store_list_deliveries_result_item_envelope_digest(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `receipt` field of `SubscriptionStoreListDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.listDeliveries` (`receipt: Receipt | null`).
pub fn SubscriptionStoreListDeliveriesResultItem::receipt(
  self : SubscriptionStoreListDeliveriesResultItem,
) -> Receipt? {
  let _jo0 = ffi_get_subscription_store_list_deliveries_result_item_receipt(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreListResultItem

///|
/// Read the `creationFingerprint` field of `SubscriptionStoreListResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.list` (`creationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreListResultItem::creation_fingerprint(
  self : SubscriptionStoreListResultItem,
) -> String {
  ffi_get_subscription_store_list_result_item_creation_fingerprint(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionStoreListResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.list` (`configurationRevision: number`).
pub fn SubscriptionStoreListResultItem::configuration_revision(
  self : SubscriptionStoreListResultItem,
) -> Double {
  ffi_get_subscription_store_list_result_item_configuration_revision(self)
}

///|
/// Read the `configurationFingerprint` field of `SubscriptionStoreListResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.list` (`configurationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreListResultItem::configuration_fingerprint(
  self : SubscriptionStoreListResultItem,
) -> String {
  ffi_get_subscription_store_list_result_item_configuration_fingerprint(self)
}

///|
/// Read the `createdBy` field of `SubscriptionStoreListResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.list` (`createdBy: string & Brand<"@effect-agent/thread/Principal">`).
pub fn SubscriptionStoreListResultItem::created_by(
  self : SubscriptionStoreListResultItem,
) -> String {
  ffi_get_subscription_store_list_result_item_created_by(self)
}

///|
/// Read the `createdAtMillis` field of `SubscriptionStoreListResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.list` (`createdAtMillis: number`).
pub fn SubscriptionStoreListResultItem::created_at_millis(
  self : SubscriptionStoreListResultItem,
) -> Double {
  ffi_get_subscription_store_list_result_item_created_at_millis(self)
}

///|
/// Read the `ordinal` field of `SubscriptionStoreListResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.list` (`ordinal: number`).
pub fn SubscriptionStoreListResultItem::ordinal(
  self : SubscriptionStoreListResultItem,
) -> Double {
  ffi_get_subscription_store_list_result_item_ordinal(self)
}

///|
/// Read the `state` field of `SubscriptionStoreListResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.list` (`state: "active" | "cancelled" | "consumed" | "paused"`).
pub fn SubscriptionStoreListResultItem::state(
  self : SubscriptionStoreListResultItem,
) -> String {
  ffi_get_subscription_store_list_result_item_state(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStorePendingDeliveriesResultItem

///|
/// Read the `eventId` field of `SubscriptionStorePendingDeliveriesResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.pendingDeliveries` (`eventId: string`).
pub fn SubscriptionStorePendingDeliveriesResultItem::event_id(
  self : SubscriptionStorePendingDeliveriesResultItem,
) -> String {
  ffi_get_subscription_store_pending_deliveries_result_item_event_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreRecord

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreRecoveringResultItem

///|
/// Read the `ordinal` field of `SubscriptionStoreRecoveringResultItem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.recovering` (`ordinal: number`).
pub fn SubscriptionStoreRecoveringResultItem::ordinal(
  self : SubscriptionStoreRecoveringResultItem,
) -> Double {
  ffi_get_subscription_store_recovering_result_item_ordinal(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionStoreRegisterResult

///|
/// Read the `creationFingerprint` field of `SubscriptionStoreRegisterResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.register` (`creationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreRegisterResult::creation_fingerprint(
  self : SubscriptionStoreRegisterResult,
) -> String {
  ffi_get_subscription_store_register_result_creation_fingerprint(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionStoreRegisterResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.register` (`configurationRevision: number`).
pub fn SubscriptionStoreRegisterResult::configuration_revision(
  self : SubscriptionStoreRegisterResult,
) -> Double {
  ffi_get_subscription_store_register_result_configuration_revision(self)
}

///|
/// Read the `configurationFingerprint` field of `SubscriptionStoreRegisterResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.register` (`configurationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionStoreRegisterResult::configuration_fingerprint(
  self : SubscriptionStoreRegisterResult,
) -> String {
  ffi_get_subscription_store_register_result_configuration_fingerprint(self)
}

///|
/// Read the `createdBy` field of `SubscriptionStoreRegisterResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.register` (`createdBy: string & Brand<"@effect-agent/thread/Principal">`).
pub fn SubscriptionStoreRegisterResult::created_by(
  self : SubscriptionStoreRegisterResult,
) -> String {
  ffi_get_subscription_store_register_result_created_by(self)
}

///|
/// Read the `createdAtMillis` field of `SubscriptionStoreRegisterResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.register` (`createdAtMillis: number`).
pub fn SubscriptionStoreRegisterResult::created_at_millis(
  self : SubscriptionStoreRegisterResult,
) -> Double {
  ffi_get_subscription_store_register_result_created_at_millis(self)
}

///|
/// Read the `ordinal` field of `SubscriptionStoreRegisterResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.register` (`ordinal: number`).
pub fn SubscriptionStoreRegisterResult::ordinal(
  self : SubscriptionStoreRegisterResult,
) -> Double {
  ffi_get_subscription_store_register_result_ordinal(self)
}

///|
/// Read the `state` field of `SubscriptionStoreRegisterResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscription.SubscriptionStore.register` (`state: "active" | "cancelled" | "consumed" | "paused"`).
pub fn SubscriptionStoreRegisterResult::state(
  self : SubscriptionStoreRegisterResult,
) -> String {
  ffi_get_subscription_store_register_result_state(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionsUpdateSubscriptionResult

///|
/// Read the `mode` field of `SubscriptionsUpdateSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.updateSubscription` (`mode: "continuous" | "once"`).
pub fn SubscriptionsUpdateSubscriptionResult::mode(
  self : SubscriptionsUpdateSubscriptionResult,
) -> String {
  ffi_get_subscriptions_update_subscription_result_mode(self)
}

///|
/// Read the `state` field of `SubscriptionsUpdateSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.updateSubscription` (`state: "active" | "cancelled" | "consumed" | "expired" | "paused"`).
pub fn SubscriptionsUpdateSubscriptionResult::state(
  self : SubscriptionsUpdateSubscriptionResult,
) -> String {
  ffi_get_subscriptions_update_subscription_result_state(self)
}

///|
/// Read the `configurationRevision` field of `SubscriptionsUpdateSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.updateSubscription` (`configurationRevision: number`).
pub fn SubscriptionsUpdateSubscriptionResult::configuration_revision(
  self : SubscriptionsUpdateSubscriptionResult,
) -> Double {
  ffi_get_subscriptions_update_subscription_result_configuration_revision(self)
}

///|
/// Read the `configurationFingerprint` field of `SubscriptionsUpdateSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.updateSubscription` (`configurationFingerprint: string & Brand<"@effect-agent/thread/Digest">`).
pub fn SubscriptionsUpdateSubscriptionResult::configuration_fingerprint(
  self : SubscriptionsUpdateSubscriptionResult,
) -> String {
  ffi_get_subscriptions_update_subscription_result_configuration_fingerprint(
    self,
  )
}

///|
/// Read the `admissionGroup` field of `SubscriptionsUpdateSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.updateSubscription` (`admissionGroup?: string | undefined`).
pub fn SubscriptionsUpdateSubscriptionResult::admission_group(
  self : SubscriptionsUpdateSubscriptionResult,
) -> String? {
  let _jo0 = ffi_get_subscriptions_update_subscription_result_admission_group(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdAtMillis` field of `SubscriptionsUpdateSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.updateSubscription` (`createdAtMillis: number`).
pub fn SubscriptionsUpdateSubscriptionResult::created_at_millis(
  self : SubscriptionsUpdateSubscriptionResult,
) -> Double {
  ffi_get_subscriptions_update_subscription_result_created_at_millis(self)
}

///|
/// Read the `expiresAtMillis` field of `SubscriptionsUpdateSubscriptionResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/subscriptions.Subscriptions.updateSubscription` (`expiresAtMillis: number | null`).
pub fn SubscriptionsUpdateSubscriptionResult::expires_at_millis(
  self : SubscriptionsUpdateSubscriptionResult,
) -> Double? {
  let _jo0 = ffi_get_subscriptions_update_subscription_result_expires_at_millis(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionTransitionApplySubscriptionChangeOutOk

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionTransitionApplySubscriptionDeliveryChangeOutOk

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionTransitionChange

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionTransitionDelivery

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionTransitionEvent

///|
/// Construct a `SubscriptionTransitionEvent` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SubscriptionTransitionEvent::from_json(
  json : Json,
) -> SubscriptionTransitionEvent {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionTransitionExisting

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionTransitionLeft

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionTransitionLimits

///|
/// Construct a `SubscriptionTransitionLimits` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `SubscriptionTransitionLimits`.
pub fn SubscriptionTransitionLimits::make(
  retention? : Json,
  max_registrations~ : Double,
  max_registrations_per_owner~ : Double,
  max_events~ : Double,
  max_deliveries~ : Double,
  max_deliveries_per_owner~ : Double,
  max_payload_bytes~ : Double,
  max_context_bytes~ : Double,
  max_lifetime_millis~ : Double,
  batch_size~ : Double,
  concurrency~ : Double,
  retry_millis~ : Double,
  max_automatic_attempts? : Double,
  operation_timeout_millis~ : Double,
) -> SubscriptionTransitionLimits {
  ffi_make_subscription_transition_limits(
    match retention {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    @ffi.js(max_registrations),
    @ffi.js(max_registrations_per_owner),
    @ffi.js(max_events),
    @ffi.js(max_deliveries),
    @ffi.js(max_deliveries_per_owner),
    @ffi.js(max_payload_bytes),
    @ffi.js(max_context_bytes),
    @ffi.js(max_lifetime_millis),
    @ffi.js(batch_size),
    @ffi.js(concurrency),
    @ffi.js(retry_millis),
    match max_automatic_attempts {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    @ffi.js(operation_timeout_millis),
  ).cast()
}

///|
/// Construct a `SubscriptionTransitionLimits` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn SubscriptionTransitionLimits::from_json(
  json : Json,
) -> SubscriptionTransitionLimits {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionTransitionRight

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SubscriptionTransitionSubscription

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Success

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type SuspendRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Thread

///|
/// Read the `threadId` field of `Thread`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread.Store.create` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn Thread::thread_id(self : Thread) -> String {
  ffi_get_thread_thread_id(self)
}

///|
/// Read the `nextSequence` field of `Thread`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread.Store.create` (`nextSequence: number`).
pub fn Thread::next_sequence(self : Thread) -> Double {
  ffi_get_thread_next_sequence(self)
}

///|
/// Read the `contentBytes` field of `Thread`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread.Store.create` (`contentBytes: number`).
pub fn Thread::content_bytes(self : Thread) -> Double {
  ffi_get_thread_content_bytes(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadAdmission

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadAppend

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadExport

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadExporterReaderBatchResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadExporterReaderFactsResult

///|
/// Read the `after` field of `ThreadExporterReaderFactsResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-transfer.ThreadExporterReader.facts` (`after: string`).
pub fn ThreadExporterReaderFactsResult::after(
  self : ThreadExporterReaderFactsResult,
) -> String {
  ffi_get_thread_exporter_reader_facts_result_after(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadExportRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadHistoryRun

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadIdentity

///|
/// Read the `threadId` field of `ThreadIdentity`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.readIdentity` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn ThreadIdentity::thread_id(self : ThreadIdentity) -> String {
  ffi_get_thread_identity_thread_id(self)
}

///|
/// Read the `tailSequence` field of `ThreadIdentity`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.readIdentity` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadIdentity::tail_sequence(self : ThreadIdentity) -> Double {
  ffi_get_thread_identity_tail_sequence(self)
}

///|
/// Read the `hasAdmissions` field of `ThreadIdentity`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.readIdentity` (`hasAdmissions: boolean`).
pub fn ThreadIdentity::has_admissions(self : ThreadIdentity) -> Bool {
  @ffi.ffi_to_bool(ffi_get_thread_identity_has_admissions(self))
}

///|
/// Read the `records` field of `ThreadIdentity`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.readIdentity` (`records: readonly CanonicalRecordEnvelope[]`).
pub fn ThreadIdentity::records(
  self : ThreadIdentity,
) -> Array[CanonicalRecordEnvelope] {
  let _ja0 : FixedArray[CanonicalRecordEnvelope] = ffi_get_thread_identity_records(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadIdentityRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadImportInput

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadImportPages

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadImportPrepareImportPageResult

///|
/// Read the `records` field of `ThreadImportPrepareImportPageResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.prepareImportPage` (`records: CanonicalRecordEnvelope[]`).
pub fn ThreadImportPrepareImportPageResult::records(
  self : ThreadImportPrepareImportPageResult,
) -> Array[CanonicalRecordEnvelope] {
  let _ja0 : FixedArray[CanonicalRecordEnvelope] = ffi_get_thread_import_prepare_import_page_result_records(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadImportProgress

///|
/// Read the `sequence` field of `ThreadImportProgress`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.makeThreadImportProgress` (`sequence: number`).
pub fn ThreadImportProgress::sequence(self : ThreadImportProgress) -> Double {
  ffi_get_thread_import_progress_sequence(self)
}

///|
/// Read the `ended` field of `ThreadImportProgress`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.makeThreadImportProgress` (`ended: boolean`).
pub fn ThreadImportProgress::ended(self : ThreadImportProgress) -> Bool {
  @ffi.ffi_to_bool(ffi_get_thread_import_progress_ended(self))
}

///|
/// Read the `cursor` field of `ThreadImportProgress`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.makeThreadImportProgress` (`cursor?: string | undefined`).
pub fn ThreadImportProgress::cursor(self : ThreadImportProgress) -> String? {
  let _jo0 = ffi_get_thread_import_progress_cursor(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadImportReaderCommandsResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadImportReaderDeliveryResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadImportReaderRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadImportResult

///|
/// Read the `threadId` field of `ThreadImportResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.ThreadImport.import` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn ThreadImportResult::thread_id(self : ThreadImportResult) -> String {
  ffi_get_thread_import_result_thread_id(self)
}

///|
/// Read the `format` field of `ThreadImportResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.ThreadImport.import` (`format: string`).
pub fn ThreadImportResult::format(self : ThreadImportResult) -> String {
  ffi_get_thread_import_result_format(self)
}

///|
/// Read the `tailSequence` field of `ThreadImportResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.ThreadImport.import` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadImportResult::tail_sequence(self : ThreadImportResult) -> Double {
  ffi_get_thread_import_result_tail_sequence(self)
}

///|
/// Read the `recordCount` field of `ThreadImportResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.ThreadImport.import` (`recordCount: number`).
pub fn ThreadImportResult::record_count(self : ThreadImportResult) -> Double {
  ffi_get_thread_import_result_record_count(self)
}

///|
/// Read the `submissionCount` field of `ThreadImportResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-import.ThreadImport.import` (`submissionCount: number`).
pub fn ThreadImportResult::submission_count(
  self : ThreadImportResult,
) -> Double {
  ffi_get_thread_import_result_submission_count(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadImportUse

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadInvariantInput

///|
/// Construct a `ThreadInvariantInput` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `ThreadInvariantInput`.
pub fn ThreadInvariantInput::make(
  thread_id~ : String,
  pages~ : @Stream.Stream[ThreadExport, @Schema.Unknown, @Schema.Unknown],
  submissions~ : @Stream.Stream[
    SubmissionSnapshot,
    @Schema.Unknown,
    @Schema.Unknown,
  ],
  runs~ : @Stream.Stream[String, @Schema.Unknown, @Schema.Unknown],
  executions~ : @Stream.Stream[
    ExecutionCheckpoint,
    @Schema.Unknown,
    @Schema.Unknown,
  ],
  require_all_settled? : Bool,
) -> ThreadInvariantInput {
  ffi_make_thread_invariant_input(
    @ffi.js(thread_id),
    @ffi.js(pages),
    @ffi.js(submissions),
    @ffi.js(runs),
    @ffi.js(executions),
    match require_all_settled {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadMaterialization

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadObservation

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadReaderReadPromptElem

///|
/// Read the `threadId` field of `ThreadReaderReadPromptElem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.readPrompt` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn ThreadReaderReadPromptElem::thread_id(
  self : ThreadReaderReadPromptElem,
) -> String {
  ffi_get_thread_reader_read_prompt_elem_thread_id(self)
}

///|
/// Read the `sequence` field of `ThreadReaderReadPromptElem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.readPrompt` (`sequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadReaderReadPromptElem::sequence(
  self : ThreadReaderReadPromptElem,
) -> Double {
  ffi_get_thread_reader_read_prompt_elem_sequence(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadReaderReadWorkerStateResult

///|
/// Read the `threadId` field of `ThreadReaderReadWorkerStateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.readWorkerState` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn ThreadReaderReadWorkerStateResult::thread_id(
  self : ThreadReaderReadWorkerStateResult,
) -> String {
  ffi_get_thread_reader_read_worker_state_result_thread_id(self)
}

///|
/// Read the `tailSequence` field of `ThreadReaderReadWorkerStateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.readWorkerState` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadReaderReadWorkerStateResult::tail_sequence(
  self : ThreadReaderReadWorkerStateResult,
) -> Double {
  ffi_get_thread_reader_read_worker_state_result_tail_sequence(self)
}

///|
/// Read the `records` field of `ThreadReaderReadWorkerStateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.readWorkerState` (`records: CanonicalRecordEnvelope[]`).
pub fn ThreadReaderReadWorkerStateResult::records(
  self : ThreadReaderReadWorkerStateResult,
) -> Array[CanonicalRecordEnvelope] {
  let _ja0 : FixedArray[CanonicalRecordEnvelope] = ffi_get_thread_reader_read_worker_state_result_records(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadReaderRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadStoreBatch

///|
/// Construct a `ThreadStoreBatch` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `ThreadStoreBatch`.
pub fn ThreadStoreBatch::make(
  batch_id~ : String,
  records~ : ArrayView[RecordEnvelope],
) -> ThreadStoreBatch {
  ffi_make_thread_store_batch(
    @ffi.js(batch_id),
    @ffi.js(FixedArray::from_array(records)),
  ).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadStoreConformanceReadTestThreadResult

///|
/// Read the `threadId` field of `ThreadStoreConformanceReadTestThreadResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/thread-store-conformance.readTestThread` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn ThreadStoreConformanceReadTestThreadResult::thread_id(
  self : ThreadStoreConformanceReadTestThreadResult,
) -> String {
  ffi_get_thread_store_conformance_read_test_thread_result_thread_id(self)
}

///|
/// Read the `tailSequence` field of `ThreadStoreConformanceReadTestThreadResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/thread-store-conformance.readTestThread` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadStoreConformanceReadTestThreadResult::tail_sequence(
  self : ThreadStoreConformanceReadTestThreadResult,
) -> Double {
  ffi_get_thread_store_conformance_read_test_thread_result_tail_sequence(self)
}

///|
/// Read the `records` field of `ThreadStoreConformanceReadTestThreadResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/testing/thread-store-conformance.readTestThread` (`records: CanonicalRecordEnvelope[]`).
pub fn ThreadStoreConformanceReadTestThreadResult::records(
  self : ThreadStoreConformanceReadTestThreadResult,
) -> Array[CanonicalRecordEnvelope] {
  let _ja0 : FixedArray[CanonicalRecordEnvelope] = ffi_get_thread_store_conformance_read_test_thread_result_records(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadStoreConformanceStore

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadStoreMakeTransferFactCheckOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadStoreReadPromptElem

///|
/// Read the `threadId` field of `ThreadStoreReadPromptElem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-store.ThreadStore.readPrompt` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn ThreadStoreReadPromptElem::thread_id(
  self : ThreadStoreReadPromptElem,
) -> String {
  ffi_get_thread_store_read_prompt_elem_thread_id(self)
}

///|
/// Read the `sequence` field of `ThreadStoreReadPromptElem`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-store.ThreadStore.readPrompt` (`sequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadStoreReadPromptElem::sequence(
  self : ThreadStoreReadPromptElem,
) -> Double {
  ffi_get_thread_store_read_prompt_elem_sequence(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadStoreReadWorkerStateResult

///|
/// Read the `threadId` field of `ThreadStoreReadWorkerStateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-store.readWorkerState` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn ThreadStoreReadWorkerStateResult::thread_id(
  self : ThreadStoreReadWorkerStateResult,
) -> String {
  ffi_get_thread_store_read_worker_state_result_thread_id(self)
}

///|
/// Read the `tailSequence` field of `ThreadStoreReadWorkerStateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-store.readWorkerState` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadStoreReadWorkerStateResult::tail_sequence(
  self : ThreadStoreReadWorkerStateResult,
) -> Double {
  ffi_get_thread_store_read_worker_state_result_tail_sequence(self)
}

///|
/// Read the `records` field of `ThreadStoreReadWorkerStateResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-store.readWorkerState` (`records: CanonicalRecordEnvelope[]`).
pub fn ThreadStoreReadWorkerStateResult::records(
  self : ThreadStoreReadWorkerStateResult,
) -> Array[CanonicalRecordEnvelope] {
  let _ja0 : FixedArray[CanonicalRecordEnvelope] = ffi_get_thread_store_read_worker_state_result_records(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadStoreRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadTail

///|
/// Read the `threadId` field of `ThreadTail`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.inspectTail` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn ThreadTail::thread_id(self : ThreadTail) -> String {
  ffi_get_thread_tail_thread_id(self)
}

///|
/// Read the `tailSequence` field of `ThreadTail`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-reader.ThreadReader.inspectTail` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadTail::tail_sequence(self : ThreadTail) -> Double {
  ffi_get_thread_tail_tail_sequence(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadTailRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadTransferThat

///|
/// Construct a `ThreadTransferThat` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `ThreadTransferThat`.
pub fn ThreadTransferThat::make(
  thread_id~ : String,
  format~ : String,
  tail_sequence~ : Double,
  snapshot~ : Json,
  worker_seal? : Json,
) -> ThreadTransferThat {
  ffi_opts_thread_transfer_self_(
    @ffi.js(thread_id),
    @ffi.js(format),
    @ffi.js(tail_sequence),
    @ffi.ffi_json_to_js(snapshot),
    match worker_seal {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `ThreadTransferThat` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ThreadTransferThat::from_json(json : Json) -> ThreadTransferThat {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadWorkAdmissionWorkOut

///|
/// Read the `id` field of `ThreadWorkAdmissionWorkOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.admissionWork` (`id: string`).
pub fn ThreadWorkAdmissionWorkOut::id(
  self : ThreadWorkAdmissionWorkOut,
) -> String {
  ffi_get_thread_work_admission_work_out_id(self)
}

///|
/// Read the `state` field of `ThreadWorkAdmissionWorkOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.admissionWork` (`state: "handoff" | "ready" | "unknown" | "waiting"`).
pub fn ThreadWorkAdmissionWorkOut::state(
  self : ThreadWorkAdmissionWorkOut,
) -> String {
  ffi_get_thread_work_admission_work_out_state(self)
}

///|
/// Read the `wait` field of `ThreadWorkAdmissionWorkOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.admissionWork` (`wait?: "admission" | "approval" | "capacity" | "child" | "destination" | "effect-resolution" | "input" | "ownership" | "parked" | "worker" | undefined`).
pub fn ThreadWorkAdmissionWorkOut::wait(
  self : ThreadWorkAdmissionWorkOut,
) -> String? {
  let _jo0 = ffi_get_thread_work_admission_work_out_wait(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `notBeforeMillis` field of `ThreadWorkAdmissionWorkOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.admissionWork` (`notBeforeMillis?: number | undefined`).
pub fn ThreadWorkAdmissionWorkOut::not_before_millis(
  self : ThreadWorkAdmissionWorkOut,
) -> Double? {
  let _jo0 = ffi_get_thread_work_admission_work_out_not_before_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `receiptId` field of `ThreadWorkAdmissionWorkOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.admissionWork` (`receiptId?: (string & Brand<"@effect-agent/core/ReceiptId">) | undefined`).
pub fn ThreadWorkAdmissionWorkOut::receipt_id(
  self : ThreadWorkAdmissionWorkOut,
) -> String? {
  let _jo0 = ffi_get_thread_work_admission_work_out_receipt_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `queueSequence` field of `ThreadWorkAdmissionWorkOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.admissionWork` (`queueSequence?: (number & Brand<"@effect-agent/thread/QueueSequence">) | undefined`).
pub fn ThreadWorkAdmissionWorkOut::queue_sequence(
  self : ThreadWorkAdmissionWorkOut,
) -> Double? {
  let _jo0 = ffi_get_thread_work_admission_work_out_queue_sequence(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `originRecordId` field of `ThreadWorkAdmissionWorkOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.admissionWork` (`originRecordId?: (string & Brand<"@effect-agent/thread/RecordId">) | undefined`).
pub fn ThreadWorkAdmissionWorkOut::origin_record_id(
  self : ThreadWorkAdmissionWorkOut,
) -> String? {
  let _jo0 = ffi_get_thread_work_admission_work_out_origin_record_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `partition` field of `ThreadWorkAdmissionWorkOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.admissionWork` (`partition?: "ordinary" | "update" | undefined`).
pub fn ThreadWorkAdmissionWorkOut::partition(
  self : ThreadWorkAdmissionWorkOut,
) -> String? {
  let _jo0 = ffi_get_thread_work_admission_work_out_partition(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadWorkAdvanceWorkEntryOut

///|
/// Read the `id` field of `ThreadWorkAdvanceWorkEntryOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.advanceWorkEntry` (`id: string`).
pub fn ThreadWorkAdvanceWorkEntryOut::id(
  self : ThreadWorkAdvanceWorkEntryOut,
) -> String {
  ffi_get_thread_work_advance_work_entry_out_id(self)
}

///|
/// Read the `state` field of `ThreadWorkAdvanceWorkEntryOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.advanceWorkEntry` (`state: "handoff" | "ready" | "unknown" | "waiting"`).
pub fn ThreadWorkAdvanceWorkEntryOut::state(
  self : ThreadWorkAdvanceWorkEntryOut,
) -> String {
  ffi_get_thread_work_advance_work_entry_out_state(self)
}

///|
/// Read the `wait` field of `ThreadWorkAdvanceWorkEntryOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.advanceWorkEntry` (`wait?: "admission" | "approval" | "capacity" | "child" | "destination" | "effect-resolution" | "input" | "ownership" | "parked" | "worker" | undefined`).
pub fn ThreadWorkAdvanceWorkEntryOut::wait(
  self : ThreadWorkAdvanceWorkEntryOut,
) -> String? {
  let _jo0 = ffi_get_thread_work_advance_work_entry_out_wait(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `notBeforeMillis` field of `ThreadWorkAdvanceWorkEntryOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.advanceWorkEntry` (`notBeforeMillis?: number | undefined`).
pub fn ThreadWorkAdvanceWorkEntryOut::not_before_millis(
  self : ThreadWorkAdvanceWorkEntryOut,
) -> Double? {
  let _jo0 = ffi_get_thread_work_advance_work_entry_out_not_before_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `receiptId` field of `ThreadWorkAdvanceWorkEntryOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.advanceWorkEntry` (`receiptId?: (string & Brand<"@effect-agent/core/ReceiptId">) | undefined`).
pub fn ThreadWorkAdvanceWorkEntryOut::receipt_id(
  self : ThreadWorkAdvanceWorkEntryOut,
) -> String? {
  let _jo0 = ffi_get_thread_work_advance_work_entry_out_receipt_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `queueSequence` field of `ThreadWorkAdvanceWorkEntryOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.advanceWorkEntry` (`queueSequence?: (number & Brand<"@effect-agent/thread/QueueSequence">) | undefined`).
pub fn ThreadWorkAdvanceWorkEntryOut::queue_sequence(
  self : ThreadWorkAdvanceWorkEntryOut,
) -> Double? {
  let _jo0 = ffi_get_thread_work_advance_work_entry_out_queue_sequence(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `partition` field of `ThreadWorkAdvanceWorkEntryOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.advanceWorkEntry` (`partition?: "ordinary" | "update" | undefined`).
pub fn ThreadWorkAdvanceWorkEntryOut::partition(
  self : ThreadWorkAdvanceWorkEntryOut,
) -> String? {
  let _jo0 = ffi_get_thread_work_advance_work_entry_out_partition(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `createdSequence` field of `ThreadWorkAdvanceWorkEntryOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.advanceWorkEntry` (`createdSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadWorkAdvanceWorkEntryOut::created_sequence(
  self : ThreadWorkAdvanceWorkEntryOut,
) -> Double {
  ffi_get_thread_work_advance_work_entry_out_created_sequence(self)
}

///|
/// Read the `updatedSequence` field of `ThreadWorkAdvanceWorkEntryOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.advanceWorkEntry` (`updatedSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadWorkAdvanceWorkEntryOut::updated_sequence(
  self : ThreadWorkAdvanceWorkEntryOut,
) -> Double {
  ffi_get_thread_work_advance_work_entry_out_updated_sequence(self)
}

///|
/// Read the `originRecordId` field of `ThreadWorkAdvanceWorkEntryOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.advanceWorkEntry` (`originRecordId: string & Brand<"@effect-agent/thread/RecordId">`).
pub fn ThreadWorkAdvanceWorkEntryOut::origin_record_id(
  self : ThreadWorkAdvanceWorkEntryOut,
) -> String {
  ffi_get_thread_work_advance_work_entry_out_origin_record_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadWorkDecodeWorkCursorResult

///|
/// Read the `threadDigest` field of `ThreadWorkDecodeWorkCursorResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.decodeWorkCursor` (`threadDigest: string & Brand<"@effect-agent/thread/Digest">`).
pub fn ThreadWorkDecodeWorkCursorResult::thread_digest(
  self : ThreadWorkDecodeWorkCursorResult,
) -> String {
  ffi_get_thread_work_decode_work_cursor_result_thread_digest(self)
}

///|
/// Read the `source` field of `ThreadWorkDecodeWorkCursorResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.decodeWorkCursor` (`source: "admissions" | "canonical" | "deliveries"`).
pub fn ThreadWorkDecodeWorkCursorResult::source(
  self : ThreadWorkDecodeWorkCursorResult,
) -> String {
  ffi_get_thread_work_decode_work_cursor_result_source(self)
}

///|
/// Read the `after` field of `ThreadWorkDecodeWorkCursorResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.decodeWorkCursor` (`after?: string | undefined`).
pub fn ThreadWorkDecodeWorkCursorResult::after(
  self : ThreadWorkDecodeWorkCursorResult,
) -> String? {
  let _jo0 = ffi_get_thread_work_decode_work_cursor_result_after(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadWorkDiscoveryPageResult

///|
/// Read the `cursor` field of `ThreadWorkDiscoveryPageResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.ThreadWorkDiscovery.page` (`cursor?: string | undefined`).
pub fn ThreadWorkDiscoveryPageResult::cursor(
  self : ThreadWorkDiscoveryPageResult,
) -> String? {
  let _jo0 = ffi_get_thread_work_discovery_page_result_cursor(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadWorkDiscoveryRebuildResult

///|
/// Read the `threadId` field of `ThreadWorkDiscoveryRebuildResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.ThreadWorkDiscovery.rebuild` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn ThreadWorkDiscoveryRebuildResult::thread_id(
  self : ThreadWorkDiscoveryRebuildResult,
) -> String {
  ffi_get_thread_work_discovery_rebuild_result_thread_id(self)
}

///|
/// Read the `state` field of `ThreadWorkDiscoveryRebuildResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.ThreadWorkDiscovery.rebuild` (`state: "ready" | "rebuilding"`).
pub fn ThreadWorkDiscoveryRebuildResult::state(
  self : ThreadWorkDiscoveryRebuildResult,
) -> String {
  ffi_get_thread_work_discovery_rebuild_result_state(self)
}

///|
/// Read the `throughSequence` field of `ThreadWorkDiscoveryRebuildResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.ThreadWorkDiscovery.rebuild` (`throughSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadWorkDiscoveryRebuildResult::through_sequence(
  self : ThreadWorkDiscoveryRebuildResult,
) -> Double {
  ffi_get_thread_work_discovery_rebuild_result_through_sequence(self)
}

///|
/// Read the `tailSequence` field of `ThreadWorkDiscoveryRebuildResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.ThreadWorkDiscovery.rebuild` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn ThreadWorkDiscoveryRebuildResult::tail_sequence(
  self : ThreadWorkDiscoveryRebuildResult,
) -> Double {
  ffi_get_thread_work_discovery_rebuild_result_tail_sequence(self)
}

///|
/// Read the `processedRecords` field of `ThreadWorkDiscoveryRebuildResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.ThreadWorkDiscovery.rebuild` (`processedRecords: number`).
pub fn ThreadWorkDiscoveryRebuildResult::processed_records(
  self : ThreadWorkDiscoveryRebuildResult,
) -> Double {
  ffi_get_thread_work_discovery_rebuild_result_processed_records(self)
}

///|
/// Read the `processedBytes` field of `ThreadWorkDiscoveryRebuildResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.ThreadWorkDiscovery.rebuild` (`processedBytes: number`).
pub fn ThreadWorkDiscoveryRebuildResult::processed_bytes(
  self : ThreadWorkDiscoveryRebuildResult,
) -> Double {
  ffi_get_thread_work_discovery_rebuild_result_processed_bytes(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadWorkDiscoveryThreadsResult

///|
/// Read the `threadIds` field of `ThreadWorkDiscoveryThreadsResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.ThreadWorkDiscovery.threads` (`threadIds: readonly (string & Brand<"@effect-agent/core/ThreadId">)[]`).
pub fn ThreadWorkDiscoveryThreadsResult::thread_ids(
  self : ThreadWorkDiscoveryThreadsResult,
) -> Array[String] {
  let _ja0 : FixedArray[String] = ffi_get_thread_work_discovery_threads_result_thread_ids(
    self,
  ).cast()
  Array::from_fixed_array(_ja0)
}

///|
/// Read the `afterThreadId` field of `ThreadWorkDiscoveryThreadsResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.ThreadWorkDiscovery.threads` (`afterThreadId?: (string & Brand<"@effect-agent/core/ThreadId">) | undefined`).
pub fn ThreadWorkDiscoveryThreadsResult::after_thread_id(
  self : ThreadWorkDiscoveryThreadsResult,
) -> String? {
  let _jo0 = ffi_get_thread_work_discovery_threads_result_after_thread_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadWorkInput

///|
/// Construct a `ThreadWorkInput` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ThreadWorkInput::from_json(json : Json) -> ThreadWorkInput {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadWorkPage

///|
/// Construct a `ThreadWorkPage` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ThreadWorkPage::from_json(json : Json) -> ThreadWorkPage {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadWorkPrevious

///|
/// Construct a `ThreadWorkPrevious` option/configuration handle.
///
/// - **Allowed `state`**: `"handoff"` | `"ready"` | `"unknown"` | `"waiting"`
/// - **Allowed `wait`**: `"admission"` | `"approval"` | `"capacity"` | `"child"` | `"destination"` | `"effect-resolution"` | `"input"` | `"ownership"` | `"parked"` | `"worker"`
/// - **Allowed `partition`**: `"ordinary"` | `"update"`
///
/// - **Extension**: Generated typed constructor for opaque handle `ThreadWorkPrevious`.
pub fn ThreadWorkPrevious::make(
  id~ : String,
  owner~ : Json,
  state_reference~ : Json,
  state~ : String,
  wait? : String,
  not_before_millis? : Double,
  receipt_id? : String,
  queue_sequence? : Double,
  partition? : String,
  created_sequence~ : Double,
  updated_sequence~ : Double,
  origin_record_id~ : String,
) -> ThreadWorkPrevious {
  ffi_opts_thread_work_next(
    @ffi.js(id),
    @ffi.ffi_json_to_js(owner),
    @ffi.ffi_json_to_js(state_reference),
    @ffi.js(state),
    match wait {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match not_before_millis {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match receipt_id {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match queue_sequence {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match partition {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    @ffi.js(created_sequence),
    @ffi.js(updated_sequence),
    @ffi.js(origin_record_id),
  ).cast()
}

///|
/// Construct a `ThreadWorkPrevious` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn ThreadWorkPrevious::from_json(json : Json) -> ThreadWorkPrevious {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ThreadWorkValidateWorkPageResult

///|
/// Read the `cursor` field of `ThreadWorkValidateWorkPageResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-work.validateWorkPage` (`cursor?: string | undefined`).
pub fn ThreadWorkValidateWorkPageResult::cursor(
  self : ThreadWorkValidateWorkPageResult,
) -> String? {
  let _jo0 = ffi_get_thread_work_validate_work_page_result_cursor(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ToolBrokerPass

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ToolCallSettled

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ToolDiscoveryMakeOut

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ToolReconcilerReconcileResult

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ToolResultBounds

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type ToolResultUnserializableToolResultOut

///|
/// Read the `reason` field of `ToolResultUnserializableToolResultOut`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/tool-result.unserializableToolResult` (`reason: string`).
pub fn ToolResultUnserializableToolResultOut::reason(
  self : ToolResultUnserializableToolResultOut,
) -> String {
  ffi_get_tool_result_unserializable_tool_result_out_reason(self)
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type TransferManifest

///|
/// Read the `format` field of `TransferManifest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-transfer.ThreadExporterReader.snapshot` (`format: string`).
pub fn TransferManifest::format(self : TransferManifest) -> String {
  ffi_get_transfer_manifest_format(self)
}

///|
/// Read the `threadId` field of `TransferManifest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-transfer.ThreadExporterReader.snapshot` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn TransferManifest::thread_id(self : TransferManifest) -> String {
  ffi_get_transfer_manifest_thread_id(self)
}

///|
/// Read the `tailSequence` field of `TransferManifest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/thread-transfer.ThreadExporterReader.snapshot` (`tailSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn TransferManifest::tail_sequence(self : TransferManifest) -> Double {
  ffi_get_transfer_manifest_tail_sequence(self)
}

///|
/// Construct a `TransferManifest` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn TransferManifest::from_json(json : Json) -> TransferManifest {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type TurnCommitInput

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Union

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type UnknownResolutionCommand

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type UnknownResolutionIntent

///|
/// Read the `submissionId` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveUnknown` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn UnknownResolutionIntent::submission_id(
  self : UnknownResolutionIntent,
) -> String {
  ffi_get_unknown_resolution_intent_submission_id(self)
}

///|
/// Read the `toolCallId` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveUnknown` (`toolCallId: string & Brand<"@effect-agent/core/ToolCallId">`).
pub fn UnknownResolutionIntent::tool_call_id(
  self : UnknownResolutionIntent,
) -> String {
  ffi_get_unknown_resolution_intent_tool_call_id(self)
}

///|
/// Read the `author` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveUnknown` (`author: string`).
pub fn UnknownResolutionIntent::author(
  self : UnknownResolutionIntent,
) -> String {
  ffi_get_unknown_resolution_intent_author(self)
}

///|
/// Read the `reason` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveUnknown` (`reason: string`).
pub fn UnknownResolutionIntent::reason(
  self : UnknownResolutionIntent,
) -> String {
  ffi_get_unknown_resolution_intent_reason(self)
}

///|
/// Read the `resolvedAt` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveUnknown` (`resolvedAt: Utc`).
pub fn UnknownResolutionIntent::resolved_at(
  self : UnknownResolutionIntent,
) -> @Data.Utc {
  ffi_get_unknown_resolution_intent_resolved_at(self).cast()
}

///|
/// Read the `canonicalRecordId` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.resolveUnknown` (`canonicalRecordId?: (string & Brand<"@effect-agent/thread/RecordId">) | undefined`).
pub fn UnknownResolutionIntent::canonical_record_id(
  self : UnknownResolutionIntent,
) -> String? {
  let _jo0 = ffi_get_unknown_resolution_intent_canonical_record_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type Update

///|
/// Read the `agentId` field of `Update`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-updates.Emitter.emit` (`agentId: string & Brand<"@effect-agent/core/AgentId">`).
pub fn Update::agent_id(self : Update) -> String {
  ffi_get_update_agent_id(self)
}

///|
/// Read the `threadId` field of `Update`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-updates.Emitter.emit` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn Update::thread_id(self : Update) -> String {
  ffi_get_update_thread_id(self)
}

///|
/// Read the `runId` field of `Update`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-updates.Emitter.emit` (`runId: string & Brand<"@effect-agent/core/RunId">`).
pub fn Update::run_id(self : Update) -> String {
  ffi_get_update_run_id(self)
}

///|
/// Read the `updateId` field of `Update`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-updates.Emitter.emit` (`updateId: string & Brand<"@effect-agent/thread/IdempotencyKey">`).
pub fn Update::update_id(self : Update) -> String {
  ffi_get_update_update_id(self)
}

///|
/// Read the `sequence` field of `Update`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-updates.Emitter.emit` (`sequence: number`).
pub fn Update::sequence(self : Update) -> Double {
  ffi_get_update_sequence(self)
}

///|
/// Read the `value` field of `Update`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/agent-updates.Emitter.emit` (`value: Json`).
pub fn Update::value(self : Update) -> AgentJson? {
  let _jo0 = ffi_get_update_value(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type UsageBudgetLimits

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type UsageBudgetNode

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type UsageBudgetNodeConfig

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type WithHandler

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type WorkerAdmissionRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type WorkerObservation

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type WorkerReceiptRequest

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type WorkIndexChange

///|
/// - **Extension**: Generated opaque handle for `Agent`.
#external
pub type WorkRecoveryReport

///|
/// Read the `threadId` field of `WorkRecoveryReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.recoverWork` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn WorkRecoveryReport::thread_id(self : WorkRecoveryReport) -> String {
  ffi_get_work_recovery_report_thread_id(self)
}

///|
/// Read the `workId` field of `WorkRecoveryReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.recoverWork` (`workId: string`).
pub fn WorkRecoveryReport::work_id(self : WorkRecoveryReport) -> String {
  ffi_get_work_recovery_report_work_id(self)
}

///|
/// Read the `disposition` field of `WorkRecoveryReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.recoverWork` (`disposition: "deferred" | "none" | "repaired" | "unknown"`).
pub fn WorkRecoveryReport::disposition(self : WorkRecoveryReport) -> String {
  ffi_get_work_recovery_report_disposition(self)
}

///|
/// Read the `submission` field of `WorkRecoveryReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.recoverWork` (`submission?: RecoveryReport | undefined`).
pub fn WorkRecoveryReport::submission(
  self : WorkRecoveryReport,
) -> RecoveryReport? {
  let _jo0 = ffi_get_work_recovery_report_submission(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `retryAtMillis` field of `WorkRecoveryReport`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent/durable-agent-runtime.DurableAgentRuntime.recoverWork` (`retryAtMillis?: number | undefined`).
pub fn WorkRecoveryReport::retry_at_millis(
  self : WorkRecoveryReport,
) -> Double? {
  let _jo0 = ffi_get_work_recovery_report_retry_at_millis(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}
