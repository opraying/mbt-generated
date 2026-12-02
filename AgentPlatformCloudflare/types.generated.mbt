// Generated auxiliary types and named string-union enums by scripts/gen-agent.mjs for AgentPlatformCloudflare. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type AbortCommand

///|
/// Read the `submissionId` field of `AbortCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeAbortCommand` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn AbortCommand::submission_id(self : AbortCommand) -> String {
  ffi_get_abort_command_submission_id(self)
}

///|
/// Read the `author` field of `AbortCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeAbortCommand` (`author: string`).
pub fn AbortCommand::author(self : AbortCommand) -> String {
  ffi_get_abort_command_author(self)
}

///|
/// Read the `reason` field of `AbortCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeAbortCommand` (`reason: string`).
pub fn AbortCommand::reason(self : AbortCommand) -> String {
  ffi_get_abort_command_reason(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type AbortIntent

///|
/// Read the `submissionId` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.abort` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn AbortIntent::submission_id(self : AbortIntent) -> String {
  ffi_get_abort_intent_submission_id(self)
}

///|
/// Read the `author` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.abort` (`author: string`).
pub fn AbortIntent::author(self : AbortIntent) -> String {
  ffi_get_abort_intent_author(self)
}

///|
/// Read the `reason` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.abort` (`reason: string`).
pub fn AbortIntent::reason(self : AbortIntent) -> String {
  ffi_get_abort_intent_reason(self)
}

///|
/// Read the `requestedAt` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.abort` (`requestedAt: Utc`).
pub fn AbortIntent::requested_at(self : AbortIntent) -> @Data.Utc {
  ffi_get_abort_intent_requested_at(self).cast()
}

///|
/// Read the `canonicalRecordId` field of `AbortIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.abort` (`canonicalRecordId?: (string & Brand<"@effect-agent/thread/RecordId">) | undefined`).
pub fn AbortIntent::canonical_record_id(self : AbortIntent) -> String? {
  let _jo0 = ffi_get_abort_intent_canonical_record_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type AbortSignal

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type AdminExplainRequest

///|
/// Read the `submissionId` field of `AdminExplainRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/thread-object.decodeAdminExplainRequest` (`submissionId?: (string & Brand<"@effect-agent/core/SubmissionId">) | undefined`).
pub fn AdminExplainRequest::submission_id(
  self : AdminExplainRequest,
) -> String? {
  let _jo0 = ffi_get_admin_explain_request_submission_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type AdminVerifyRequest

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type AlarmStatus

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type AlarmTransactionOptions

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ApprovalDecisionCommand

///|
/// Read the `submissionId` field of `ApprovalDecisionCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeApprovalDecisionCommand` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn ApprovalDecisionCommand::submission_id(
  self : ApprovalDecisionCommand,
) -> String {
  ffi_get_approval_decision_command_submission_id(self)
}

///|
/// Read the `toolCallId` field of `ApprovalDecisionCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeApprovalDecisionCommand` (`toolCallId: string & Brand<"@effect-agent/core/ToolCallId">`).
pub fn ApprovalDecisionCommand::tool_call_id(
  self : ApprovalDecisionCommand,
) -> String {
  ffi_get_approval_decision_command_tool_call_id(self)
}

///|
/// Read the `decision` field of `ApprovalDecisionCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeApprovalDecisionCommand` (`decision: "approved" | "denied"`).
pub fn ApprovalDecisionCommand::decision(
  self : ApprovalDecisionCommand,
) -> String {
  ffi_get_approval_decision_command_decision(self)
}

///|
/// Read the `resolver` field of `ApprovalDecisionCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeApprovalDecisionCommand` (`resolver: string`).
pub fn ApprovalDecisionCommand::resolver(
  self : ApprovalDecisionCommand,
) -> String {
  ffi_get_approval_decision_command_resolver(self)
}

///|
/// Read the `reason` field of `ApprovalDecisionCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeApprovalDecisionCommand` (`reason: string`).
pub fn ApprovalDecisionCommand::reason(
  self : ApprovalDecisionCommand,
) -> String {
  ffi_get_approval_decision_command_reason(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ApprovalDecisionIntent

///|
/// Read the `submissionId` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveApproval` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn ApprovalDecisionIntent::submission_id(
  self : ApprovalDecisionIntent,
) -> String {
  ffi_get_approval_decision_intent_submission_id(self)
}

///|
/// Read the `toolCallId` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveApproval` (`toolCallId: string & Brand<"@effect-agent/core/ToolCallId">`).
pub fn ApprovalDecisionIntent::tool_call_id(
  self : ApprovalDecisionIntent,
) -> String {
  ffi_get_approval_decision_intent_tool_call_id(self)
}

///|
/// Read the `decision` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveApproval` (`decision: "approved" | "denied"`).
pub fn ApprovalDecisionIntent::decision(
  self : ApprovalDecisionIntent,
) -> String {
  ffi_get_approval_decision_intent_decision(self)
}

///|
/// Read the `resolver` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveApproval` (`resolver: string`).
pub fn ApprovalDecisionIntent::resolver(
  self : ApprovalDecisionIntent,
) -> String {
  ffi_get_approval_decision_intent_resolver(self)
}

///|
/// Read the `reason` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveApproval` (`reason: string`).
pub fn ApprovalDecisionIntent::reason(self : ApprovalDecisionIntent) -> String {
  ffi_get_approval_decision_intent_reason(self)
}

///|
/// Read the `decidedAt` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveApproval` (`decidedAt: Utc`).
pub fn ApprovalDecisionIntent::decided_at(
  self : ApprovalDecisionIntent,
) -> @Data.Utc {
  ffi_get_approval_decision_intent_decided_at(self).cast()
}

///|
/// Read the `canonicalRecordId` field of `ApprovalDecisionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveApproval` (`canonicalRecordId?: (string & Brand<"@effect-agent/thread/RecordId">) | undefined`).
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
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type AwaitProgressRequest

///|
/// Read the `afterSequence` field of `AwaitProgressRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeAwaitProgressRequest` (`afterSequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn AwaitProgressRequest::after_sequence(
  self : AwaitProgressRequest,
) -> Double {
  ffi_get_await_progress_request_after_sequence(self)
}

///|
/// Read the `waiterId` field of `AwaitProgressRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeAwaitProgressRequest` (`waiterId: string`).
pub fn AwaitProgressRequest::waiter_id(self : AwaitProgressRequest) -> String {
  ffi_get_await_progress_request_waiter_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type AwaitSettlementRequest

///|
/// Read the `receiptId` field of `AwaitSettlementRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeAwaitSettlementRequest` (`receiptId: string & Brand<"@effect-agent/core/ReceiptId">`).
pub fn AwaitSettlementRequest::receipt_id(
  self : AwaitSettlementRequest,
) -> String {
  ffi_get_await_settlement_request_receipt_id(self)
}

///|
/// Read the `submissionId` field of `AwaitSettlementRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeAwaitSettlementRequest` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn AwaitSettlementRequest::submission_id(
  self : AwaitSettlementRequest,
) -> String {
  ffi_get_await_settlement_request_submission_id(self)
}

///|
/// Read the `threadId` field of `AwaitSettlementRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeAwaitSettlementRequest` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn AwaitSettlementRequest::thread_id(
  self : AwaitSettlementRequest,
) -> String {
  ffi_get_await_settlement_request_thread_id(self)
}

///|
/// Read the `queueSequence` field of `AwaitSettlementRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeAwaitSettlementRequest` (`queueSequence: number & Brand<"@effect-agent/thread/QueueSequence">`).
pub fn AwaitSettlementRequest::queue_sequence(
  self : AwaitSettlementRequest,
) -> Double {
  ffi_get_await_settlement_request_queue_sequence(self)
}

///|
/// Read the `waiterId` field of `AwaitSettlementRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeAwaitSettlementRequest` (`waiterId?: string | undefined`).
pub fn AwaitSettlementRequest::waiter_id(
  self : AwaitSettlementRequest,
) -> String? {
  let _jo0 = ffi_get_await_settlement_request_waiter_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserCredentialAccessResolveResult

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserRunContentOptions

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserRunInteractiveAcquisition

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserRunInteractiveBindingAcquireOut

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserRunInteractiveBindingConnectOut

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserRunInteractiveCheckpoint

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserRunInteractiveSession

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserRunMarkdownOptions

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserRunScreenshotOptions

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserSession

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserSessionOptions

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserSessionReference

///|
/// Read the `sessionId` field of `BrowserSessionReference`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/browser-session.BrowserSessions.create` (`sessionId: Redacted<string>`).
pub fn BrowserSessionReference::session_id(
  self : BrowserSessionReference,
) -> @Providers.Redacted[String] {
  ffi_get_browser_session_reference_session_id(self).cast()
}

///|
/// Read the `contextId` field of `BrowserSessionReference`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/browser-session.BrowserSessions.create` (`contextId: Redacted<string>`).
pub fn BrowserSessionReference::context_id(
  self : BrowserSessionReference,
) -> @Providers.Redacted[String] {
  ffi_get_browser_session_reference_context_id(self).cast()
}

///|
/// Read the `targetId` field of `BrowserSessionReference`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/browser-session.BrowserSessions.create` (`targetId: Redacted<string>`).
pub fn BrowserSessionReference::target_id(
  self : BrowserSessionReference,
) -> @Providers.Redacted[String] {
  ffi_get_browser_session_reference_target_id(self).cast()
}

///|
/// Read the `expiresAt` field of `BrowserSessionReference`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/browser-session.BrowserSessions.create` (`expiresAt: number`).
pub fn BrowserSessionReference::expires_at(
  self : BrowserSessionReference,
) -> Double {
  ffi_get_browser_session_reference_expires_at(self)
}

///|
/// Read the `commandTimeoutMillis` field of `BrowserSessionReference`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/browser-session.BrowserSessions.create` (`commandTimeoutMillis: number`).
pub fn BrowserSessionReference::command_timeout_millis(
  self : BrowserSessionReference,
) -> Double {
  ffi_get_browser_session_reference_command_timeout_millis(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserUseMakeResult

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserUseOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type BrowserUseSession

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CancelProgressRequest

///|
/// Read the `waiterId` field of `CancelProgressRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeCancelProgressRequest` (`waiterId: string`).
pub fn CancelProgressRequest::waiter_id(self : CancelProgressRequest) -> String {
  ffi_get_cancel_progress_request_waiter_id(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CanonicalRecordEnvelope

///|
/// Read the `threadId` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.readPage` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn CanonicalRecordEnvelope::thread_id(
  self : CanonicalRecordEnvelope,
) -> String {
  ffi_get_canonical_record_envelope_thread_id(self)
}

///|
/// Read the `batchId` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.readPage` (`batchId: string & Brand<"@effect-agent/thread/BatchId">`).
pub fn CanonicalRecordEnvelope::batch_id(
  self : CanonicalRecordEnvelope,
) -> String {
  ffi_get_canonical_record_envelope_batch_id(self)
}

///|
/// Read the `sequence` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.readPage` (`sequence: number & Brand<"@effect-agent/thread/CanonicalSequence">`).
pub fn CanonicalRecordEnvelope::sequence(
  self : CanonicalRecordEnvelope,
) -> Double {
  ffi_get_canonical_record_envelope_sequence(self)
}

///|
/// Read the `offset` field of `CanonicalRecordEnvelope`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.readPage` (`offset: string & Brand<"@effect-agent/thread/ObservationOffset">`).
pub fn CanonicalRecordEnvelope::offset(
  self : CanonicalRecordEnvelope,
) -> String {
  ffi_get_canonical_record_envelope_offset(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ClientOptions

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareAiGatewayProvideOut

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareBindingsInvoke

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareDurableRuntimeOptions

///|
/// Construct a `CloudflareDurableRuntimeOptions` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `CloudflareDurableRuntimeOptions`.
pub fn CloudflareDurableRuntimeOptions::make(
  deployment_id~ : String,
  producer_prefix~ : String,
  recovery_window_millis? : Double,
  alarm_backoff_base? : Double,
  alarm_backoff_cap? : Double,
  settlement_poll_interval? : Double,
  abort_poll_interval? : Double,
  observation_poll_interval? : Double,
  projection_dispatch_timeout_millis? : Double,
  max_stored_value_bytes? : Double,
  verify_on_open? : Bool,
  max_queue_depth_per_lane? : Double,
  max_input_bytes? : Double,
  max_database_bytes? : Double,
) -> CloudflareDurableRuntimeOptions {
  ffi_make_cloudflare_durable_runtime_options(
    @ffi.js(deployment_id),
    @ffi.js(producer_prefix),
    match recovery_window_millis {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match alarm_backoff_base {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match alarm_backoff_cap {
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
    match observation_poll_interval {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match projection_dispatch_timeout_millis {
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
    match max_queue_depth_per_lane {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match max_input_bytes {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match max_database_bytes {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `CloudflareDurableRuntimeOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn CloudflareDurableRuntimeOptions::from_json(
  json : Json,
) -> CloudflareDurableRuntimeOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareSubscriptionsLimits

///|
/// Construct a `CloudflareSubscriptionsLimits` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `CloudflareSubscriptionsLimits`.
pub fn CloudflareSubscriptionsLimits::make(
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
) -> CloudflareSubscriptionsLimits {
  ffi_make_cloudflare_subscriptions_limits(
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
/// Construct a `CloudflareSubscriptionsLimits` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn CloudflareSubscriptionsLimits::from_json(
  json : Json,
) -> CloudflareSubscriptionsLimits {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareSubscriptionsOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientDecodeHostResponseResult

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientDecodeLiveTextElem

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientEncodeAbortCommandResult

///|
/// Read the `submissionId` field of `CloudflareThreadClientEncodeAbortCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeAbortCommand` (`submissionId: string`).
pub fn CloudflareThreadClientEncodeAbortCommandResult::submission_id(
  self : CloudflareThreadClientEncodeAbortCommandResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_abort_command_result_submission_id(
    self,
  )
}

///|
/// Read the `author` field of `CloudflareThreadClientEncodeAbortCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeAbortCommand` (`author: string`).
pub fn CloudflareThreadClientEncodeAbortCommandResult::author(
  self : CloudflareThreadClientEncodeAbortCommandResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_abort_command_result_author(self)
}

///|
/// Read the `reason` field of `CloudflareThreadClientEncodeAbortCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeAbortCommand` (`reason: string`).
pub fn CloudflareThreadClientEncodeAbortCommandResult::reason(
  self : CloudflareThreadClientEncodeAbortCommandResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_abort_command_result_reason(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientEncodeApprovalDecisionCommandResult

///|
/// Read the `submissionId` field of `CloudflareThreadClientEncodeApprovalDecisionCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeApprovalDecisionCommand` (`submissionId: string`).
pub fn CloudflareThreadClientEncodeApprovalDecisionCommandResult::submission_id(
  self : CloudflareThreadClientEncodeApprovalDecisionCommandResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_approval_decision_command_result_submission_id(
    self,
  )
}

///|
/// Read the `toolCallId` field of `CloudflareThreadClientEncodeApprovalDecisionCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeApprovalDecisionCommand` (`toolCallId: string`).
pub fn CloudflareThreadClientEncodeApprovalDecisionCommandResult::tool_call_id(
  self : CloudflareThreadClientEncodeApprovalDecisionCommandResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_approval_decision_command_result_tool_call_id(
    self,
  )
}

///|
/// Read the `decision` field of `CloudflareThreadClientEncodeApprovalDecisionCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeApprovalDecisionCommand` (`decision: "approved" | "denied"`).
pub fn CloudflareThreadClientEncodeApprovalDecisionCommandResult::decision(
  self : CloudflareThreadClientEncodeApprovalDecisionCommandResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_approval_decision_command_result_decision(
    self,
  )
}

///|
/// Read the `resolver` field of `CloudflareThreadClientEncodeApprovalDecisionCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeApprovalDecisionCommand` (`resolver: string`).
pub fn CloudflareThreadClientEncodeApprovalDecisionCommandResult::resolver(
  self : CloudflareThreadClientEncodeApprovalDecisionCommandResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_approval_decision_command_result_resolver(
    self,
  )
}

///|
/// Read the `reason` field of `CloudflareThreadClientEncodeApprovalDecisionCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeApprovalDecisionCommand` (`reason: string`).
pub fn CloudflareThreadClientEncodeApprovalDecisionCommandResult::reason(
  self : CloudflareThreadClientEncodeApprovalDecisionCommandResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_approval_decision_command_result_reason(
    self,
  )
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientEncodeAwaitProgressRequestResult

///|
/// Read the `afterSequence` field of `CloudflareThreadClientEncodeAwaitProgressRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeAwaitProgressRequest` (`afterSequence: number`).
pub fn CloudflareThreadClientEncodeAwaitProgressRequestResult::after_sequence(
  self : CloudflareThreadClientEncodeAwaitProgressRequestResult,
) -> Double {
  ffi_get_cloudflare_thread_client_encode_await_progress_request_result_after_sequence(
    self,
  )
}

///|
/// Read the `waiterId` field of `CloudflareThreadClientEncodeAwaitProgressRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeAwaitProgressRequest` (`waiterId: string`).
pub fn CloudflareThreadClientEncodeAwaitProgressRequestResult::waiter_id(
  self : CloudflareThreadClientEncodeAwaitProgressRequestResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_await_progress_request_result_waiter_id(
    self,
  )
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientEncodeAwaitSettlementRequestResult

///|
/// Read the `receiptId` field of `CloudflareThreadClientEncodeAwaitSettlementRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeAwaitSettlementRequest` (`receiptId: string`).
pub fn CloudflareThreadClientEncodeAwaitSettlementRequestResult::receipt_id(
  self : CloudflareThreadClientEncodeAwaitSettlementRequestResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_await_settlement_request_result_receipt_id(
    self,
  )
}

///|
/// Read the `submissionId` field of `CloudflareThreadClientEncodeAwaitSettlementRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeAwaitSettlementRequest` (`submissionId: string`).
pub fn CloudflareThreadClientEncodeAwaitSettlementRequestResult::submission_id(
  self : CloudflareThreadClientEncodeAwaitSettlementRequestResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_await_settlement_request_result_submission_id(
    self,
  )
}

///|
/// Read the `threadId` field of `CloudflareThreadClientEncodeAwaitSettlementRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeAwaitSettlementRequest` (`threadId: string`).
pub fn CloudflareThreadClientEncodeAwaitSettlementRequestResult::thread_id(
  self : CloudflareThreadClientEncodeAwaitSettlementRequestResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_await_settlement_request_result_thread_id(
    self,
  )
}

///|
/// Read the `queueSequence` field of `CloudflareThreadClientEncodeAwaitSettlementRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeAwaitSettlementRequest` (`queueSequence: number`).
pub fn CloudflareThreadClientEncodeAwaitSettlementRequestResult::queue_sequence(
  self : CloudflareThreadClientEncodeAwaitSettlementRequestResult,
) -> Double {
  ffi_get_cloudflare_thread_client_encode_await_settlement_request_result_queue_sequence(
    self,
  )
}

///|
/// Read the `waiterId` field of `CloudflareThreadClientEncodeAwaitSettlementRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeAwaitSettlementRequest` (`waiterId?: string | undefined`).
pub fn CloudflareThreadClientEncodeAwaitSettlementRequestResult::waiter_id(
  self : CloudflareThreadClientEncodeAwaitSettlementRequestResult,
) -> String? {
  let _jo0 = ffi_get_cloudflare_thread_client_encode_await_settlement_request_result_waiter_id(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientEncodeCancelProgressRequestResult

///|
/// Read the `waiterId` field of `CloudflareThreadClientEncodeCancelProgressRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeCancelProgressRequest` (`waiterId: string`).
pub fn CloudflareThreadClientEncodeCancelProgressRequestResult::waiter_id(
  self : CloudflareThreadClientEncodeCancelProgressRequestResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_cancel_progress_request_result_waiter_id(
    self,
  )
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientEncodeHostResponseResult

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientEncodeObservePageRequestResult

///|
/// Read the `afterSequence` field of `CloudflareThreadClientEncodeObservePageRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeObservePageRequest` (`afterSequence?: number | undefined`).
pub fn CloudflareThreadClientEncodeObservePageRequestResult::after_sequence(
  self : CloudflareThreadClientEncodeObservePageRequestResult,
) -> Double? {
  let _jo0 = ffi_get_cloudflare_thread_client_encode_observe_page_request_result_after_sequence(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `limit` field of `CloudflareThreadClientEncodeObservePageRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeObservePageRequest` (`limit: number`).
pub fn CloudflareThreadClientEncodeObservePageRequestResult::limit(
  self : CloudflareThreadClientEncodeObservePageRequestResult,
) -> Double {
  ffi_get_cloudflare_thread_client_encode_observe_page_request_result_limit(
    self,
  )
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientEncodeReceiptResult

///|
/// Read the `receiptId` field of `CloudflareThreadClientEncodeReceiptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeReceipt` (`receiptId: string`).
pub fn CloudflareThreadClientEncodeReceiptResult::receipt_id(
  self : CloudflareThreadClientEncodeReceiptResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_receipt_result_receipt_id(self)
}

///|
/// Read the `submissionId` field of `CloudflareThreadClientEncodeReceiptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeReceipt` (`submissionId: string`).
pub fn CloudflareThreadClientEncodeReceiptResult::submission_id(
  self : CloudflareThreadClientEncodeReceiptResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_receipt_result_submission_id(self)
}

///|
/// Read the `threadId` field of `CloudflareThreadClientEncodeReceiptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeReceipt` (`threadId: string`).
pub fn CloudflareThreadClientEncodeReceiptResult::thread_id(
  self : CloudflareThreadClientEncodeReceiptResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_receipt_result_thread_id(self)
}

///|
/// Read the `queueSequence` field of `CloudflareThreadClientEncodeReceiptResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeReceipt` (`queueSequence: number`).
pub fn CloudflareThreadClientEncodeReceiptResult::queue_sequence(
  self : CloudflareThreadClientEncodeReceiptResult,
) -> Double {
  ffi_get_cloudflare_thread_client_encode_receipt_result_queue_sequence(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientEncodeSubmitRequestResult

///|
/// Read the `agentId` field of `CloudflareThreadClientEncodeSubmitRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeSubmitRequest` (`agentId: string`).
pub fn CloudflareThreadClientEncodeSubmitRequestResult::agent_id(
  self : CloudflareThreadClientEncodeSubmitRequestResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_submit_request_result_agent_id(self)
}

///|
/// Read the `principal` field of `CloudflareThreadClientEncodeSubmitRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeSubmitRequest` (`principal: string`).
pub fn CloudflareThreadClientEncodeSubmitRequestResult::principal(
  self : CloudflareThreadClientEncodeSubmitRequestResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_submit_request_result_principal(self)
}

///|
/// Read the `idempotencyKey` field of `CloudflareThreadClientEncodeSubmitRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeSubmitRequest` (`idempotencyKey: string`).
pub fn CloudflareThreadClientEncodeSubmitRequestResult::idempotency_key(
  self : CloudflareThreadClientEncodeSubmitRequestResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_submit_request_result_idempotency_key(
    self,
  )
}

///|
/// Read the `admissionGroup` field of `CloudflareThreadClientEncodeSubmitRequestResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeSubmitRequest` (`admissionGroup?: string | undefined`).
pub fn CloudflareThreadClientEncodeSubmitRequestResult::admission_group(
  self : CloudflareThreadClientEncodeSubmitRequestResult,
) -> String? {
  let _jo0 = ffi_get_cloudflare_thread_client_encode_submit_request_result_admission_group(
    self,
  )
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientEncodeUnknownResolutionCommandResult

///|
/// Read the `submissionId` field of `CloudflareThreadClientEncodeUnknownResolutionCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeUnknownResolutionCommand` (`submissionId: string`).
pub fn CloudflareThreadClientEncodeUnknownResolutionCommandResult::submission_id(
  self : CloudflareThreadClientEncodeUnknownResolutionCommandResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_unknown_resolution_command_result_submission_id(
    self,
  )
}

///|
/// Read the `toolCallId` field of `CloudflareThreadClientEncodeUnknownResolutionCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeUnknownResolutionCommand` (`toolCallId: string`).
pub fn CloudflareThreadClientEncodeUnknownResolutionCommandResult::tool_call_id(
  self : CloudflareThreadClientEncodeUnknownResolutionCommandResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_unknown_resolution_command_result_tool_call_id(
    self,
  )
}

///|
/// Read the `author` field of `CloudflareThreadClientEncodeUnknownResolutionCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeUnknownResolutionCommand` (`author: string`).
pub fn CloudflareThreadClientEncodeUnknownResolutionCommandResult::author(
  self : CloudflareThreadClientEncodeUnknownResolutionCommandResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_unknown_resolution_command_result_author(
    self,
  )
}

///|
/// Read the `reason` field of `CloudflareThreadClientEncodeUnknownResolutionCommandResult`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.encodeUnknownResolutionCommand` (`reason: string`).
pub fn CloudflareThreadClientEncodeUnknownResolutionCommandResult::reason(
  self : CloudflareThreadClientEncodeUnknownResolutionCommandResult,
) -> String {
  ffi_get_cloudflare_thread_client_encode_unknown_resolution_command_result_reason(
    self,
  )
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientInput

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientSubmissionStatusResult

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CloudflareThreadClientWatchTextElem

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type CredentialAccessRequest

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type DefinedAlarmTransaction

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type DurableObjectNamespace

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type DurableSubmitAgent

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type DurableSubmitOptions

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type DynamicWorkerCodeExecutorOptions

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type Entries

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type InteractiveBrowserPolicy

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type LiveTextDecodeLiveTextElem

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type MemoryRpcLimits

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ObligationThresholds

///|
/// Read the `agingSeconds` field of `ObligationThresholds`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/thread-object.decodeObligationThresholds` (`agingSeconds: number`).
pub fn ObligationThresholds::aging_seconds(
  self : ObligationThresholds,
) -> Double {
  ffi_get_obligation_thresholds_aging_seconds(self)
}

///|
/// Read the `overdueSeconds` field of `ObligationThresholds`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/thread-object.decodeObligationThresholds` (`overdueSeconds: number`).
pub fn ObligationThresholds::overdue_seconds(
  self : ObligationThresholds,
) -> Double {
  ffi_get_obligation_thresholds_overdue_seconds(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ObservePageRequest

///|
/// Read the `afterSequence` field of `ObservePageRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeObservePageRequest` (`afterSequence?: (number & Brand<"@effect-agent/thread/CanonicalSequence">) | undefined`).
pub fn ObservePageRequest::after_sequence(self : ObservePageRequest) -> Double? {
  let _jo0 = ffi_get_observe_page_request_after_sequence(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `limit` field of `ObservePageRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeObservePageRequest` (`limit: number`).
pub fn ObservePageRequest::limit(self : ObservePageRequest) -> Double {
  ffi_get_observe_page_request_limit(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type R2ToolResultBucket

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type Receipt

///|
/// Read the `receiptId` field of `Receipt`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeReceipt` (`receiptId: string & Brand<"@effect-agent/core/ReceiptId">`).
pub fn Receipt::receipt_id(self : Receipt) -> String {
  ffi_get_receipt_receipt_id(self)
}

///|
/// Read the `submissionId` field of `Receipt`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeReceipt` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn Receipt::submission_id(self : Receipt) -> String {
  ffi_get_receipt_submission_id(self)
}

///|
/// Read the `threadId` field of `Receipt`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeReceipt` (`threadId: string & Brand<"@effect-agent/core/ThreadId">`).
pub fn Receipt::thread_id(self : Receipt) -> String {
  ffi_get_receipt_thread_id(self)
}

///|
/// Read the `queueSequence` field of `Receipt`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeReceipt` (`queueSequence: number & Brand<"@effect-agent/thread/QueueSequence">`).
pub fn Receipt::queue_sequence(self : Receipt) -> Double {
  ffi_get_receipt_queue_sequence(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type Response

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type RetryCommand

///|
/// Read the `submissionId` field of `RetryCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/thread-object.decodeRetryCommand` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn RetryCommand::submission_id(self : RetryCommand) -> String {
  ffi_get_retry_command_submission_id(self)
}

///|
/// Read the `author` field of `RetryCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/thread-object.decodeRetryCommand` (`author: string`).
pub fn RetryCommand::author(self : RetryCommand) -> String {
  ffi_get_retry_command_author(self)
}

///|
/// Read the `reason` field of `RetryCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/thread-object.decodeRetryCommand` (`reason: string`).
pub fn RetryCommand::reason(self : RetryCommand) -> String {
  ffi_get_retry_command_reason(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type RouteOptions

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type Settlement

///|
/// Read the `submissionId` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.awaitSettlement` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn Settlement::submission_id(self : Settlement) -> String {
  ffi_get_settlement_submission_id(self)
}

///|
/// Read the `settlementId` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.awaitSettlement` (`settlementId: string & Brand<"@effect-agent/core/SettlementId">`).
pub fn Settlement::settlement_id(self : Settlement) -> String {
  ffi_get_settlement_settlement_id(self)
}

///|
/// Read the `receiptId` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.awaitSettlement` (`receiptId: string & Brand<"@effect-agent/core/ReceiptId">`).
pub fn Settlement::receipt_id(self : Settlement) -> String {
  ffi_get_settlement_receipt_id(self)
}

///|
/// Read the `outcome` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.awaitSettlement` (`outcome: "aborted" | "completed" | "failed"`).
pub fn Settlement::outcome(self : Settlement) -> String {
  ffi_get_settlement_outcome(self)
}

///|
/// Read the `settledAt` field of `Settlement`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.awaitSettlement` (`settledAt: Utc`).
pub fn Settlement::settled_at(self : Settlement) -> @Data.Utc {
  ffi_get_settlement_settled_at(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type SubmissionSettledRecord

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type SubmissionSnapshot

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type SubmitRequest

///|
/// Read the `agentId` field of `SubmitRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeSubmitRequest` (`agentId: string & Brand<"@effect-agent/core/AgentId">`).
pub fn SubmitRequest::agent_id(self : SubmitRequest) -> String {
  ffi_get_submit_request_agent_id(self)
}

///|
/// Read the `principal` field of `SubmitRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeSubmitRequest` (`principal: string & Brand<"@effect-agent/thread/Principal">`).
pub fn SubmitRequest::principal(self : SubmitRequest) -> String {
  ffi_get_submit_request_principal(self)
}

///|
/// Read the `idempotencyKey` field of `SubmitRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeSubmitRequest` (`idempotencyKey: string & Brand<"@effect-agent/thread/IdempotencyKey">`).
pub fn SubmitRequest::idempotency_key(self : SubmitRequest) -> String {
  ffi_get_submit_request_idempotency_key(self)
}

///|
/// Read the `admissionGroup` field of `SubmitRequest`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeSubmitRequest` (`admissionGroup?: string | undefined`).
pub fn SubmitRequest::admission_group(self : SubmitRequest) -> String? {
  let _jo0 = ffi_get_submit_request_admission_group(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type SubscriptionPartitionAlarmHandler

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ThreadMutationGateObserveChangeOut

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ThreadObjectClient

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ThreadObjectDecodeAdminResponseResult

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ThreadObjectEncodeAdminResponseResult

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ThreadObjectInput

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ThreadObjectOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ThreadObjectPortsHandleResult

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ThreadObjectPortsRequest

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type ThreadRecoveryFaultEvent

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type UnknownResolutionCommand

///|
/// Read the `submissionId` field of `UnknownResolutionCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeUnknownResolutionCommand` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn UnknownResolutionCommand::submission_id(
  self : UnknownResolutionCommand,
) -> String {
  ffi_get_unknown_resolution_command_submission_id(self)
}

///|
/// Read the `toolCallId` field of `UnknownResolutionCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeUnknownResolutionCommand` (`toolCallId: string & Brand<"@effect-agent/core/ToolCallId">`).
pub fn UnknownResolutionCommand::tool_call_id(
  self : UnknownResolutionCommand,
) -> String {
  ffi_get_unknown_resolution_command_tool_call_id(self)
}

///|
/// Read the `author` field of `UnknownResolutionCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeUnknownResolutionCommand` (`author: string`).
pub fn UnknownResolutionCommand::author(
  self : UnknownResolutionCommand,
) -> String {
  ffi_get_unknown_resolution_command_author(self)
}

///|
/// Read the `reason` field of `UnknownResolutionCommand`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.decodeUnknownResolutionCommand` (`reason: string`).
pub fn UnknownResolutionCommand::reason(
  self : UnknownResolutionCommand,
) -> String {
  ffi_get_unknown_resolution_command_reason(self)
}

///|
/// - **Extension**: Generated opaque handle for `AgentPlatformCloudflare`.
#external
pub type UnknownResolutionIntent

///|
/// Read the `submissionId` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveUnknown` (`submissionId: string & Brand<"@effect-agent/core/SubmissionId">`).
pub fn UnknownResolutionIntent::submission_id(
  self : UnknownResolutionIntent,
) -> String {
  ffi_get_unknown_resolution_intent_submission_id(self)
}

///|
/// Read the `toolCallId` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveUnknown` (`toolCallId: string & Brand<"@effect-agent/core/ToolCallId">`).
pub fn UnknownResolutionIntent::tool_call_id(
  self : UnknownResolutionIntent,
) -> String {
  ffi_get_unknown_resolution_intent_tool_call_id(self)
}

///|
/// Read the `author` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveUnknown` (`author: string`).
pub fn UnknownResolutionIntent::author(
  self : UnknownResolutionIntent,
) -> String {
  ffi_get_unknown_resolution_intent_author(self)
}

///|
/// Read the `reason` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveUnknown` (`reason: string`).
pub fn UnknownResolutionIntent::reason(
  self : UnknownResolutionIntent,
) -> String {
  ffi_get_unknown_resolution_intent_reason(self)
}

///|
/// Read the `resolvedAt` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveUnknown` (`resolvedAt: Utc`).
pub fn UnknownResolutionIntent::resolved_at(
  self : UnknownResolutionIntent,
) -> @Data.Utc {
  ffi_get_unknown_resolution_intent_resolved_at(self).cast()
}

///|
/// Read the `canonicalRecordId` field of `UnknownResolutionIntent`.
///
/// - **Extension**: Generated data-record field getter for `@yielded/agent-platform-cloudflare/cloudflare-thread-client.CloudflareThreadClient.resolveUnknown` (`canonicalRecordId?: (string & Brand<"@effect-agent/thread/RecordId">) | undefined`).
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
