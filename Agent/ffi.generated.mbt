// Generated FFI declarations by scripts/gen-agent.mjs for Agent. Do not edit.

///|
extern "js" fn ffi_svc_activity_mutation_failpoint_hit(
  self_ : ActivityMutationFailpoint,
  point : String,
) -> @ffi.Js =
  #| (self_, point) => self_.hit(point)

///|
extern "js" fn ffi_svc_activity_processor_store_inspect(
  self_ : ActivityProcessorStore,
  key : ActivityProcessorKey,
) -> @ffi.Js =
  #| (self_, key) => self_.inspect(key)

///|
extern "js" fn ffi_svc_activity_processor_store_acquire(
  self_ : ActivityProcessorStore,
  key : ActivityProcessorKey,
) -> @ffi.Js =
  #| (self_, key) => self_.acquire(key)

///|
fn _gen_try_decode_union_0d4db6c7(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ActivityStoreError" => {
      let _e : Error = ActivityStoreError::from_raw(_raw)
      Some(_e)
    }
    "ActivityBusy" => {
      let _e : Error = ActivityBusy::from_raw(_raw)
      Some(_e)
    }
    "ActivityOwnershipLost" => {
      let _e : Error = ActivityOwnershipLost::from_raw(_raw)
      Some(_e)
    }
    "ActivityWorkConflict" => {
      let _e : Error = ActivityWorkConflict::from_raw(_raw)
      Some(_e)
    }
    "ActivityMutationFailure" => {
      let _e : Error = ActivityMutationFailure::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/admin")
extern "js" fn ffi_admin_obligation_severity_of(
  age_seconds : Double,
  thresholds : ObligationThresholds,
) -> String = "obligationSeverityOf"

///|
#module("@yielded/agent/admin")
extern "js" fn ffi_admin_predict_recovery_disposition(
  decision : AdminDecision,
  snapshot : RecoverySnapshot,
) -> String = "predictRecoveryDisposition"

///|
#module("@yielded/agent/admin")
extern "js" fn ffi_admin_recovery_decision_meaning(tag : String) -> String = "recoveryDecisionMeaning"

///|
#module("@yielded/agent/admin")
extern "js" fn ffi_admin_render_recovery_explanation(
  explanation : RecoveryExplanation,
) -> String = "renderRecoveryExplanation"

///|
#module("@yielded/agent/agent")
extern "js" fn ffi_with_model(
  definition : DefinitionValue,
  model : NativeModel,
) -> Binding = "withModel"

///|
#module("@yielded/agent/agent-registration")
extern "js" fn ffi_registration_compile_binding_contracts(
  definition : Definition,
  definitions : DefinitionDigestInput,
  versions : @ffi.Js,
) -> @ffi.Js = "compileBindingContracts"

///|
#module("@yielded/agent/agent-registration")
extern "js" fn ffi_registration_compile_registrations(
  entries : Entries,
) -> @ffi.Js = "compileRegistrations"

///|
#module("@yielded/agent/agent-registration")
extern "js" fn ffi_registration_definition_digests_equal(
  left : DefinitionDigests,
  right : DefinitionDigests,
) -> Bool = "definitionDigestsEqual"

///|
#module("@yielded/agent/agent-runtime")
extern "js" fn ffi_runtime_agent_result_schema(output : @ffi.Js) -> Struct = "AgentResultSchema"

///|
extern "js" fn ffi_opts_agent_spawner_delegation(
  delegation_id : @ffi.Js,
  parent_tool_call_id : @ffi.Js,
) -> @ffi.Js =
  #| (delegationId, parentToolCallId) => {
  #|   const _o = {};
  #|   if (delegationId !== undefined) _o["delegationId"] = delegationId;
  #|   if (parentToolCallId !== undefined) _o["parentToolCallId"] = parentToolCallId;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_opts_agent_spawner_options(
  updates : @ffi.Js,
  history : @ffi.Js,
  command_drain_policy : @ffi.Js,
  duration_deadline : @ffi.Js,
  tool_call_allowance : @ffi.Js,
  turn_allowance : @ffi.Js,
  scheduling : @ffi.Js,
  buffer_limits : @ffi.Js,
  delegation_depth : @ffi.Js,
  subagent_budget_scope : @ffi.Js,
) -> @ffi.Js =
  #| (updates, history, commandDrainPolicy, durationDeadline, toolCallAllowance, turnAllowance, scheduling, bufferLimits, delegationDepth, subagentBudgetScope) => {
  #|   const _o = {};
  #|   if (updates !== undefined) _o["updates"] = updates;
  #|   if (history !== undefined) _o["history"] = history;
  #|   if (commandDrainPolicy !== undefined) _o["commandDrainPolicy"] = commandDrainPolicy;
  #|   if (durationDeadline !== undefined) _o["durationDeadline"] = durationDeadline;
  #|   if (toolCallAllowance !== undefined) _o["toolCallAllowance"] = toolCallAllowance;
  #|   if (turnAllowance !== undefined) _o["turnAllowance"] = turnAllowance;
  #|   if (scheduling !== undefined) _o["scheduling"] = scheduling;
  #|   if (bufferLimits !== undefined) _o["bufferLimits"] = bufferLimits;
  #|   if (delegationDepth !== undefined) _o["delegationDepth"] = delegationDepth;
  #|   if (subagentBudgetScope !== undefined) _o["subagentBudgetScope"] = subagentBudgetScope;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_agent_spawner_spawn(
  self_ : AgentSpawner,
  binding : RuntimeBinding,
  input : @ffi.Js,
  delegation : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, binding, input, delegation, options) => self_.spawn(binding, input, delegation, options)

///|
#module("@yielded/agent/agent-runtime")
extern "js" fn ffi_runtime_render_input_prompt(
  input_prompt : InputPromptValue,
  decoded_input : @ffi.Js,
  encoded_input : @ffi.Js,
) -> @ffi.Js = "renderInputPrompt"

///|
fn _gen_try_decode_union_c81a9d40(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "AgentInputError" => {
      let _e : Error = AgentInputError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_agent_runtime_options(
  updates : @ffi.Js,
  before_turn : @ffi.Js,
  thread_id : @ffi.Js,
  run_id : @ffi.Js,
  history : @ffi.Js,
  command_drain_policy : @ffi.Js,
  duration_deadline : @ffi.Js,
  tool_call_allowance : @ffi.Js,
  turn_allowance : @ffi.Js,
  scheduling : @ffi.Js,
  buffer_limits : @ffi.Js,
  on_history : @ffi.Js,
) -> @ffi.Js =
  #| (updates, beforeTurn, threadId, runId, history, commandDrainPolicy, durationDeadline, toolCallAllowance, turnAllowance, scheduling, bufferLimits, onHistory) => {
  #|   const _o = {};
  #|   if (updates !== undefined) _o["updates"] = updates;
  #|   if (beforeTurn !== undefined) _o["beforeTurn"] = beforeTurn;
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (runId !== undefined) _o["runId"] = runId;
  #|   if (history !== undefined) _o["history"] = history;
  #|   if (commandDrainPolicy !== undefined) _o["commandDrainPolicy"] = commandDrainPolicy;
  #|   if (durationDeadline !== undefined) _o["durationDeadline"] = durationDeadline;
  #|   if (toolCallAllowance !== undefined) _o["toolCallAllowance"] = toolCallAllowance;
  #|   if (turnAllowance !== undefined) _o["turnAllowance"] = turnAllowance;
  #|   if (scheduling !== undefined) _o["scheduling"] = scheduling;
  #|   if (bufferLimits !== undefined) _o["bufferLimits"] = bufferLimits;
  #|   if (onHistory !== undefined) _o["onHistory"] = onHistory;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/agent-runtime")
extern "js" fn ffi_runtime_run_unknown(
  agent : @ffi.Js,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "runUnknown"

///|
fn _gen_try_decode_union_01069229(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "AgentApprovalDenied" => {
      let _e : Error = AgentApprovalDenied::from_raw(_raw)
      Some(_e)
    }
    "AgentApprovalPending" => {
      let _e : Error = AgentApprovalPending::from_raw(_raw)
      Some(_e)
    }
    "AgentChildPending" => {
      let _e : Error = AgentChildPending::from_raw(_raw)
      Some(_e)
    }
    "AgentInputDecodeError" => {
      let _e : Error = AgentInputDecodeError::from_raw(_raw)
      Some(_e)
    }
    "AgentInputError" => {
      let _e : Error = AgentInputError::from_raw(_raw)
      Some(_e)
    }
    "AgentOutputError" => {
      let _e : Error = AgentOutputError::from_raw(_raw)
      Some(_e)
    }
    "AgentPersistenceCapacityError" => {
      let _e : Error = AgentPersistenceCapacityError::from_raw(_raw)
      Some(_e)
    }
    "AgentPolicyError" => {
      let _e : Error = AgentPolicyError::from_raw(_raw)
      Some(_e)
    }
    "AgentToolAuthorizationCheckError" => {
      let _e : Error = AgentToolAuthorizationCheckError::from_raw(_raw)
      Some(_e)
    }
    "AgentToolAuthorizationDenied" => {
      let _e : Error = AgentToolAuthorizationDenied::from_raw(_raw)
      Some(_e)
    }
    "AiError" => {
      let _e : Error = @Ai.AiError::from_raw(_raw)
      Some(_e)
    }
    "CompactionError" => {
      let _e : Error = CompactionError::from_raw(_raw)
      Some(_e)
    }
    "ContextBudgetError" => {
      let _e : Error = ContextBudgetError::from_raw(_raw)
      Some(_e)
    }
    "ContextOverflowError" => {
      let _e : Error = ContextOverflowError::from_raw(_raw)
      Some(_e)
    }
    "MemoryRecallError" => {
      let _e : Error = MemoryRecallError::from_raw(_raw)
      Some(_e)
    }
    "ModelProtocolError" => {
      let _e : Error = ModelProtocolError::from_raw(_raw)
      Some(_e)
    }
    "ThreadHistoryError" => {
      let _e : Error = ThreadHistoryError::from_raw(_raw)
      Some(_e)
    }
    "AgentRunDispositionError" => {
      let _e : Error = AgentRunDispositionError::from_raw(_raw)
      Some(_e)
    }
    "AgentUpdateError" => {
      let _e : Error = UpdateError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/agent-runtime")
extern "js" fn ffi_runtime_start(
  agent : @ffi.Js,
  input : EncodedInput,
  options : @ffi.Js,
) -> @ffi.Js = "start"

///|
#module("@yielded/agent/agent-runtime")
extern "js" fn ffi_runtime_start_unknown(
  agent : @ffi.Js,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "startUnknown"

///|
#module("@yielded/agent/agent-runtime")
extern "js" fn ffi_runtime_stream_unknown(
  agent : @ffi.Js,
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "streamUnknown"

///|
fn _gen_try_decode_union_01069229_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(
      @Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_01069229),
    )
  }
}

///|
extern "js" fn ffi_svc_emitter_emit(
  self_ : Emitter,
  request : EmitterRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.emit(request)

///|
#module("@yielded/agent/agent-updates")
extern "js" fn ffi_updates_decode(
  agent : BoundSource,
  update : Update,
) -> @ffi.Js = "decode"

///|
extern "js" fn ffi_opts_agent_updates_options(
  idempotency_key : @ffi.Js,
) -> @ffi.Js =
  #| (idempotencyKey) => {
  #|   const _o = {};
  #|   if (idempotencyKey !== undefined) _o["idempotencyKey"] = idempotencyKey;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/agent-updates")
extern "js" fn ffi_updates_emit(
  agent : BoundSource,
  value : AgentUpdatesValue,
  options : @ffi.Js,
) -> @ffi.Js = "emit"

///|
#module("@yielded/agent/agent-updates")
extern "js" fn ffi_updates_observe(
  agent : BoundSource,
  updates : @ffi.Js,
) -> @ffi.Js = "observe"

///|
fn _gen_try_decode_union_732d48e7(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "AgentUpdateError" => {
      let _e : Error = UpdateError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
fn _gen_try_decode_union_732d48e7_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(
      @Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_732d48e7),
    )
  }
}

///|
extern "js" fn ffi_opts_browser_cdp_request(
  method_ : @ffi.Js,
  params : @ffi.Js,
  target_id : @ffi.Js,
  frame_id : @ffi.Js,
) -> @ffi.Js =
  #| (opt_method, params, targetId, frameId) => {
  #|   const _o = {};
  #|   if (opt_method !== undefined) _o["method"] = opt_method;
  #|   if (params !== undefined) _o["params"] = params;
  #|   if (targetId !== undefined) _o["targetId"] = targetId;
  #|   if (frameId !== undefined) _o["frameId"] = frameId;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_browser_cdp_send(
  self_ : BrowserCdp,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.send(request)

///|
fn _gen_try_decode_union_f35924a5(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "BrowserUseError" => {
      let _e : Error = BrowserUseError::from_raw(_raw)
      Some(_e)
    }
    "BrowserUsePolicyError" => {
      let _e : Error = BrowserUsePolicyError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_browser_cdp_request_2(target_id : @ffi.Js) -> @ffi.Js =
  #| (targetId) => {
  #|   const _o = {};
  #|   if (targetId !== undefined) _o["targetId"] = targetId;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_browser_cdp_frames(
  self_ : BrowserCdp,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.frames(request)

///|
extern "js" fn ffi_opts_browser_cdp_request_3(target_id : @ffi.Js) -> @ffi.Js =
  #| (targetId) => {
  #|   const _o = {};
  #|   if (targetId !== undefined) _o["targetId"] = targetId;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_browser_cdp_close_tab(
  self_ : BrowserCdp,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.closeTab(request)

///|
extern "js" fn ffi_browser_use_layer() -> @ffi.Js =
  #| () => import("@yielded/agent/browser-use").then((m) => m.layer)

///|
extern "js" fn ffi_opts_browser_use_options(
  max_egress_bytes : @ffi.Js,
) -> @ffi.Js =
  #| (maxEgressBytes) => {
  #|   const _o = {};
  #|   if (maxEgressBytes !== undefined) _o["maxEgressBytes"] = maxEgressBytes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/browser-use")
extern "js" fn ffi_browser_use_make(options : @ffi.Js) -> CodeModeDefinition = "make"

///|
#module("@yielded/agent/budget")
extern "js" fn ffi_budget_make_usage_budget_root(
  config : UsageBudgetNodeConfig,
) -> @ffi.Js = "makeUsageBudgetRoot"

///|
#module("@yielded/agent/budget")
extern "js" fn ffi_budget_make_usage_budget(
  limits : UsageBudgetLimits,
) -> @ffi.Js = "makeUsageBudget"

///|
extern "js" fn ffi_svc_code_execution_host_call(
  self_ : CodeExecutionHost,
  call : CodeHostCall,
) -> @ffi.Js =
  #| (self_, call) => self_.call(call)

///|
extern "js" fn ffi_svc_code_executor_execute(
  self_ : CodeExecutor,
  request : CodeExecutionRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.execute(request)

///|
fn _gen_try_decode_union_de12f185(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "CodeExecutionProtocolError" => {
      let _e : Error = CodeExecutionProtocolError::from_raw(_raw)
      Some(_e)
    }
    "CodeExecutionTimeoutError" => {
      let _e : Error = CodeExecutionTimeoutError::from_raw(_raw)
      Some(_e)
    }
    "CodeExecutorStartError" => {
      let _e : Error = CodeExecutorStartError::from_raw(_raw)
      Some(_e)
    }
    "CodeExecutorTerminatedError" => {
      let _e : Error = CodeExecutorTerminatedError::from_raw(_raw)
      Some(_e)
    }
    "CodeExecutorUnsupportedError" => {
      let _e : Error = CodeExecutorUnsupportedError::from_raw(_raw)
      Some(_e)
    }
    "CodeHostCallLimitError" => {
      let _e : Error = CodeHostCallLimitError::from_raw(_raw)
      Some(_e)
    }
    "CodeOutputLimitError" => {
      let _e : Error = CodeOutputLimitError::from_raw(_raw)
      Some(_e)
    }
    "CodeProgramFailedError" => {
      let _e : Error = CodeProgramFailedError::from_raw(_raw)
      Some(_e)
    }
    "CodeSourceError" => {
      let _e : Error = CodeSourceError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/code-mode")
extern "js" fn ffi_code_mode_make(
  name : String,
  options : CodeModeOptions,
) -> CodeModeDefinition = "make"

///|
#module("@yielded/agent/committed-activity")
extern "js" fn ffi_committed_activity_activity_work_id(
  key : ActivityProcessorKey,
  sequence : Double,
) -> @ffi.Js = "activityWorkId"

///|
#module("@yielded/agent/committed-activity")
extern "js" fn ffi_committed_activity_process_committed_activity(
  processor : CommittedActivityProcessor,
) -> @ffi.Js = "processCommittedActivity"

///|
fn _gen_try_decode_union_1255cad5(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ActivityProcessingError" => {
      let _e : Error = ActivityProcessingError::from_raw(_raw)
      Some(_e)
    }
    "DigestError" => {
      let _e : Error = DigestError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ActivityStoreError" => {
      let _e : Error = ActivityStoreError::from_raw(_raw)
      Some(_e)
    }
    "ActivityBusy" => {
      let _e : Error = ActivityBusy::from_raw(_raw)
      Some(_e)
    }
    "ActivityOwnershipLost" => {
      let _e : Error = ActivityOwnershipLost::from_raw(_raw)
      Some(_e)
    }
    "ActivityWorkConflict" => {
      let _e : Error = ActivityWorkConflict::from_raw(_raw)
      Some(_e)
    }
    "ActivityMutationFailure" => {
      let _e : Error = ActivityMutationFailure::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/compaction")
extern "js" fn ffi_compaction_context_window_id(
  run_id : String,
  turn : Double,
) -> String = "contextWindowId"

///|
#module("@yielded/agent/compaction")
extern "js" fn ffi_compaction_context_window_message(
  window_id : String,
  handoff : @ffi.Js,
) -> Message = "contextWindowMessage"

///|
#module("@yielded/agent/compaction")
extern "js" fn ffi_compaction_estimate_message_tokens(
  message : Message,
) -> Double = "estimateMessageTokens"

///|
#module("@yielded/agent/compaction")
extern "js" fn ffi_compaction_estimate_prompt_tokens(
  messages : @ffi.Js,
  estimate : @ffi.Js,
) -> Double = "estimatePromptTokens"

///|
extern "js" fn ffi_svc_context_compactor_estimate(
  self_ : ContextCompactor,
  messages : @ffi.Js,
) -> @ffi.Js =
  #| (self_, messages) => self_.estimate(messages)

///|
extern "js" fn ffi_svc_context_compactor_compact(
  self_ : ContextCompactor,
  request : CompactionRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.compact(request)

///|
fn _gen_try_decode_union_dde99a48(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "CompactionError" => {
      let _e : Error = CompactionError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
fn _gen_try_decode_union_dde99a48_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(
      @Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_dde99a48),
    )
  }
}

///|
extern "js" fn ffi_svc_context_history_search(
  self_ : ContextHistory,
  request : ContextHistorySearch,
) -> @ffi.Js =
  #| (self_, request) => self_.search(request)

///|
extern "js" fn ffi_svc_context_history_read(
  self_ : ContextHistory,
  request : ContextHistoryRead,
) -> @ffi.Js =
  #| (self_, request) => self_.read(request)

///|
extern "js" fn ffi_context_tools_layer() -> @ffi.Js =
  #| () => import("@yielded/agent/context-tools").then((m) => m.layer)

///|
#module("@yielded/agent/digest")
extern "js" fn ffi_digest_canonical_json(value : @ffi.Js) -> String = "canonicalJson"

///|
#module("@yielded/agent/digest")
extern "js" fn ffi_digest_canonical_json_2(json : String) -> @ffi.Js = "digestCanonicalJson"

///|
#module("@yielded/agent/digest")
extern "js" fn ffi_digest_definition(definition : @ffi.Js) -> @ffi.Js = "digestDefinition"

///|
#module("@yielded/agent/digest")
extern "js" fn ffi_digest_definitions(
  definitions : DefinitionDigestInput,
) -> @ffi.Js = "digestDefinitions"

///|
#module("@yielded/agent/digest")
extern "js" fn ffi_digest_json(value : @ffi.Js) -> @ffi.Js = "digestJson"

///|
#module("@yielded/agent/digest")
extern "js" fn ffi_digest_utf8_byte_length(value : String) -> Double = "utf8ByteLength"

///|
extern "js" fn ffi_opts_durable_agent_runtime_request(
  source_thread_id : @ffi.Js,
  principal : @ffi.Js,
  source_submission_id : @ffi.Js,
) -> @ffi.Js =
  #| (sourceThreadId, principal, sourceSubmissionId) => {
  #|   const _o = {};
  #|   if (sourceThreadId !== undefined) _o["sourceThreadId"] = sourceThreadId;
  #|   if (principal !== undefined) _o["principal"] = principal;
  #|   if (sourceSubmissionId !== undefined) _o["sourceSubmissionId"] = sourceSubmissionId;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_durable_agent_runtime_worker_host(
  self_ : DurableAgentRuntime,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.workerHost(request)

///|
extern "js" fn ffi_opts_durable_agent_runtime_request_2(
  source_thread_id : @ffi.Js,
  principal : @ffi.Js,
) -> @ffi.Js =
  #| (sourceThreadId, principal) => {
  #|   const _o = {};
  #|   if (sourceThreadId !== undefined) _o["sourceThreadId"] = sourceThreadId;
  #|   if (principal !== undefined) _o["principal"] = principal;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_durable_agent_runtime_messaging_host(
  self_ : DurableAgentRuntime,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.messagingHost(request)

///|
extern "js" fn ffi_opts_durable_agent_runtime_options(
  thread_id : @ffi.Js,
  principal : @ffi.Js,
  idempotency_key : @ffi.Js,
  admission_group : @ffi.Js,
  admission_fence : @ffi.Js,
) -> @ffi.Js =
  #| (threadId, principal, idempotencyKey, admissionGroup, admissionFence) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (principal !== undefined) _o["principal"] = principal;
  #|   if (idempotencyKey !== undefined) _o["idempotencyKey"] = idempotencyKey;
  #|   if (admissionGroup !== undefined) _o["admissionGroup"] = admissionGroup;
  #|   if (admissionFence !== undefined) _o["admissionFence"] = admissionFence;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_durable_agent_runtime_submit_registered(
  self_ : DurableAgentRuntime,
  agent : DurableSubmitAgent,
  input : DurableAgentRuntimeInput,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, agent, input, options) => self_.submitRegistered(agent, input, options)

///|
fn _gen_try_decode_union_3041b115(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "BindingUnavailable" => {
      let _e : Error = BindingUnavailable::from_raw(_raw)
      Some(_e)
    }
    "AgentInputError" => {
      let _e : Error = AgentInputError::from_raw(_raw)
      Some(_e)
    }
    "DigestError" => {
      let _e : Error = DigestError::from_raw(_raw)
      Some(_e)
    }
    "AdmissionConflict" => {
      let _e : Error = AdmissionConflict::from_raw(_raw)
      Some(_e)
    }
    "AdmissionPolicyError" => {
      let _e : Error = AdmissionPolicyError::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "AppendConflict" => {
      let _e : Error = AppendConflict::from_raw(_raw)
      Some(_e)
    }
    "DurableRuntimeFailpointError" => {
      let _e : Error = DurableRuntimeFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_durable_agent_runtime_settlement_record(
  self_ : DurableAgentRuntime,
  receipt : Receipt,
) -> @ffi.Js =
  #| (self_, receipt) => self_.settlementRecord(receipt)

///|
fn _gen_try_decode_union_15200575(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    "OperationDenied" => {
      let _e : Error = OperationDenied::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_durable_agent_runtime_submit(
  self_ : DurableAgentRuntime,
  agent : DurableSubmitAgent,
  input : DurableAgentRuntimeInput,
  options : DurableSubmitOptions,
) -> @ffi.Js =
  #| (self_, agent, input, options) => self_.submit(agent, input, options)

///|
fn _gen_try_decode_union_e775b14c(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "AgentInputError" => {
      let _e : Error = AgentInputError::from_raw(_raw)
      Some(_e)
    }
    "DigestError" => {
      let _e : Error = DigestError::from_raw(_raw)
      Some(_e)
    }
    "AdmissionConflict" => {
      let _e : Error = AdmissionConflict::from_raw(_raw)
      Some(_e)
    }
    "AdmissionPolicyError" => {
      let _e : Error = AdmissionPolicyError::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "AppendConflict" => {
      let _e : Error = AppendConflict::from_raw(_raw)
      Some(_e)
    }
    "DurableRuntimeFailpointError" => {
      let _e : Error = DurableRuntimeFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_durable_agent_runtime_await_settlement(
  self_ : DurableAgentRuntime,
  receipt : Receipt,
) -> @ffi.Js =
  #| (self_, receipt) => self_.awaitSettlement(receipt)

///|
extern "js" fn ffi_svc_durable_agent_runtime_await_settlement_record(
  self_ : DurableAgentRuntime,
  receipt : Receipt,
) -> @ffi.Js =
  #| (self_, receipt) => self_.awaitSettlementRecord(receipt)

///|
extern "js" fn ffi_svc_durable_agent_runtime_submission_status(
  self_ : DurableAgentRuntime,
  receipt : Receipt,
) -> @ffi.Js =
  #| (self_, receipt) => self_.submissionStatus(receipt)

///|
extern "js" fn ffi_svc_durable_agent_runtime_inspect_submission_status(
  self_ : DurableAgentRuntime,
  receipt : Receipt,
) -> @ffi.Js =
  #| (self_, receipt) => self_.inspectSubmissionStatus(receipt)

///|
extern "js" fn ffi_svc_durable_agent_runtime_await_progress(
  self_ : DurableAgentRuntime,
  thread_id : String,
  after_sequence : Double,
) -> @ffi.Js =
  #| (self_, threadId, afterSequence) => self_.awaitProgress(threadId, afterSequence)

///|
fn _gen_try_decode_union_b881dc98(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "OperationDenied" => {
      let _e : Error = OperationDenied::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_durable_agent_runtime_options_2(
  after : @ffi.Js,
) -> @ffi.Js =
  #| (after) => {
  #|   const _o = {};
  #|   if (after !== undefined) _o["after"] = after;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_durable_agent_runtime_observe(
  self_ : DurableAgentRuntime,
  receipt : Receipt,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, receipt, options) => self_.observe(receipt, options)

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
extern "js" fn ffi_svc_durable_agent_runtime_abort(
  self_ : DurableAgentRuntime,
  command : AbortCommand,
) -> @ffi.Js =
  #| (self_, command) => self_.abort(command)

///|
fn _gen_try_decode_union_be0c96de(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "OperationDenied" => {
      let _e : Error = OperationDenied::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    "JoinedToHost" => {
      let _e : Error = JoinedToHost::from_raw(_raw)
      Some(_e)
    }
    "DurableRuntimeFailpointError" => {
      let _e : Error = DurableRuntimeFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_durable_agent_runtime_resolve_unknown(
  self_ : DurableAgentRuntime,
  command : UnknownResolutionCommand,
) -> @ffi.Js =
  #| (self_, command) => self_.resolveUnknown(command)

///|
fn _gen_try_decode_union_6235f244(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "OperationDenied" => {
      let _e : Error = OperationDenied::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    "UnknownResolutionConflict" => {
      let _e : Error = UnknownResolutionConflict::from_raw(_raw)
      Some(_e)
    }
    "JoinedToHost" => {
      let _e : Error = JoinedToHost::from_raw(_raw)
      Some(_e)
    }
    "DurableRuntimeFailpointError" => {
      let _e : Error = DurableRuntimeFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_durable_agent_runtime_resolve_approval(
  self_ : DurableAgentRuntime,
  command : ApprovalDecisionCommand,
) -> @ffi.Js =
  #| (self_, command) => self_.resolveApproval(command)

///|
fn _gen_try_decode_union_60ae5ba2(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "OperationDenied" => {
      let _e : Error = OperationDenied::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    "ApprovalConflict" => {
      let _e : Error = ApprovalConflict::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_durable_agent_runtime_explain(
  self_ : DurableAgentRuntime,
  submission_id : String,
) -> @ffi.Js =
  #| (self_, submissionId) => self_.explain(submissionId)

///|
fn _gen_try_decode_union_03cf7769(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "RunJournalError" => {
      let _e : Error = RunJournalError::from_raw(_raw)
      Some(_e)
    }
    "OperationDenied" => {
      let _e : Error = OperationDenied::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_durable_agent_runtime_explain_thread(
  self_ : DurableAgentRuntime,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.explainThread(threadId)

///|
extern "js" fn ffi_svc_durable_agent_runtime_verify(
  self_ : DurableAgentRuntime,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.verify(threadId)

///|
fn _gen_try_decode_union_c9d9cf6e(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "OperationDenied" => {
      let _e : Error = OperationDenied::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_durable_agent_runtime_retry(
  self_ : DurableAgentRuntime,
  command : RetryCommand,
) -> @ffi.Js =
  #| (self_, command) => self_.retry(command)

///|
fn _gen_try_decode_union_de434edb(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "RetryRefused" => {
      let _e : Error = RetryRefused::from_raw(_raw)
      Some(_e)
    }
    "OperationDenied" => {
      let _e : Error = OperationDenied::from_raw(_raw)
      Some(_e)
    }
    "AdmissionPolicyError" => {
      let _e : Error = AdmissionPolicyError::from_raw(_raw)
      Some(_e)
    }
    "ApprovalSuspensionError" => {
      let _e : Error = ApprovalSuspensionError::from_raw(_raw)
      Some(_e)
    }
    "DigestError" => {
      let _e : Error = DigestError::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "AppendConflict" => {
      let _e : Error = AppendConflict::from_raw(_raw)
      Some(_e)
    }
    "RunJournalError" => {
      let _e : Error = RunJournalError::from_raw(_raw)
      Some(_e)
    }
    "WorkDiscoveryUnavailable" => {
      let _e : Error = WorkDiscoveryUnavailable::from_raw(_raw)
      Some(_e)
    }
    "RecoveryBlocked" => {
      let _e : Error = RecoveryBlocked::from_raw(_raw)
      Some(_e)
    }
    "DurableRuntimeFailpointError" => {
      let _e : Error = DurableRuntimeFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_durable_agent_runtime_wake(
  self_ : DurableAgentRuntime,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.wake(threadId)

///|
extern "js" fn ffi_svc_durable_agent_runtime_scan_obligations(
  self_ : DurableAgentRuntime,
  thresholds : ObligationThresholds,
) -> @ffi.Js =
  #| (self_, thresholds) => self_.scanObligations(thresholds)

///|
fn _gen_try_decode_union_8a0bfcb9(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "OperationDenied" => {
      let _e : Error = OperationDenied::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_durable_agent_runtime_process_thread(
  self_ : DurableAgentRuntime,
  agent : RuntimeBinding,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, agent, threadId) => self_.processThread(agent, threadId)

///|
fn _gen_try_decode_union_737e953a(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "BindingUnavailable" => {
      let _e : Error = BindingUnavailable::from_raw(_raw)
      Some(_e)
    }
    "AdmissionPolicyError" => {
      let _e : Error = AdmissionPolicyError::from_raw(_raw)
      Some(_e)
    }
    "ApprovalSuspensionError" => {
      let _e : Error = ApprovalSuspensionError::from_raw(_raw)
      Some(_e)
    }
    "DigestError" => {
      let _e : Error = DigestError::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "AppendConflict" => {
      let _e : Error = AppendConflict::from_raw(_raw)
      Some(_e)
    }
    "RunJournalError" => {
      let _e : Error = RunJournalError::from_raw(_raw)
      Some(_e)
    }
    "WorkDiscoveryUnavailable" => {
      let _e : Error = WorkDiscoveryUnavailable::from_raw(_raw)
      Some(_e)
    }
    "RecoveryBlocked" => {
      let _e : Error = RecoveryBlocked::from_raw(_raw)
      Some(_e)
    }
    "DurableRuntimeFailpointError" => {
      let _e : Error = DurableRuntimeFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_durable_agent_runtime_process_thread_resolved(
  self_ : DurableAgentRuntime,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.processThreadResolved(threadId)

///|
extern "js" fn ffi_opts_durable_agent_runtime_options_3(
  yield_after : @ffi.Js,
  admitted_submission_id : @ffi.Js,
) -> @ffi.Js =
  #| (yieldAfter, admittedSubmissionId) => {
  #|   const _o = {};
  #|   if (yieldAfter !== undefined) _o["yieldAfter"] = yieldAfter;
  #|   if (admittedSubmissionId !== undefined) _o["admittedSubmissionId"] = admittedSubmissionId;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_durable_agent_runtime_process_thread_head(
  self_ : DurableAgentRuntime,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.processThreadHead(threadId, options)

///|
extern "js" fn ffi_opts_durable_agent_runtime_options_4(
  thread_id : @ffi.Js,
  defer_unclaimed_admissions : @ffi.Js,
  cursor : @ffi.Js,
) -> @ffi.Js =
  #| (threadId, deferUnclaimedAdmissions, cursor) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (deferUnclaimedAdmissions !== undefined) _o["deferUnclaimedAdmissions"] = deferUnclaimedAdmissions;
  #|   if (cursor !== undefined) _o["cursor"] = cursor;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_durable_agent_runtime_run_recovery(
  self_ : DurableAgentRuntime,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.runRecovery(options)

///|
fn _gen_try_decode_union_58d7eb83(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "AdmissionPolicyError" => {
      let _e : Error = AdmissionPolicyError::from_raw(_raw)
      Some(_e)
    }
    "ApprovalSuspensionError" => {
      let _e : Error = ApprovalSuspensionError::from_raw(_raw)
      Some(_e)
    }
    "DigestError" => {
      let _e : Error = DigestError::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "AppendConflict" => {
      let _e : Error = AppendConflict::from_raw(_raw)
      Some(_e)
    }
    "RunJournalError" => {
      let _e : Error = RunJournalError::from_raw(_raw)
      Some(_e)
    }
    "WorkDiscoveryUnavailable" => {
      let _e : Error = WorkDiscoveryUnavailable::from_raw(_raw)
      Some(_e)
    }
    "RecoveryBlocked" => {
      let _e : Error = RecoveryBlocked::from_raw(_raw)
      Some(_e)
    }
    "DurableRuntimeFailpointError" => {
      let _e : Error = DurableRuntimeFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_durable_agent_runtime_recover_submission(
  self_ : DurableAgentRuntime,
  submission_id : String,
) -> @ffi.Js =
  #| (self_, submissionId) => self_.recoverSubmission(submissionId)

///|
extern "js" fn ffi_opts_durable_agent_runtime_request_3(
  thread_id : @ffi.Js,
  cursor : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (threadId, cursor, limit) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (cursor !== undefined) _o["cursor"] = cursor;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_durable_agent_runtime_discover_work(
  self_ : DurableAgentRuntime,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.discoverWork(request)

///|
fn _gen_try_decode_union_c5c0a0ae(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "WorkDiscoveryUnavailable" => {
      let _e : Error = WorkDiscoveryUnavailable::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_durable_agent_runtime_request_4(
  after_thread_id : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (afterThreadId, limit) => {
  #|   const _o = {};
  #|   if (afterThreadId !== undefined) _o["afterThreadId"] = afterThreadId;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_durable_agent_runtime_discover_work_threads(
  self_ : DurableAgentRuntime,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.discoverWorkThreads(request)

///|
extern "js" fn ffi_opts_durable_agent_runtime_request_5(
  thread_id : @ffi.Js,
  restart : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (threadId, restart, limit) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (restart !== undefined) _o["restart"] = restart;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_durable_agent_runtime_rebuild_work_index(
  self_ : DurableAgentRuntime,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.rebuildWorkIndex(request)

///|
extern "js" fn ffi_opts_durable_agent_runtime_request_6(
  thread_id : @ffi.Js,
  work : @ffi.Js,
) -> @ffi.Js =
  #| (threadId, work) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (work !== undefined) _o["work"] = work;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_durable_agent_runtime_recover_work(
  self_ : DurableAgentRuntime,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.recoverWork(request)

///|
#module("@yielded/agent/durable-agent-runtime")
extern "js" fn ffi_durable_agent_runtime_child_reservation_id_for(
  run_id : String,
  tool_call_id : String,
) -> String = "childReservationIdFor"

///|
extern "js" fn ffi_opts_durable_agent_runtime_options_5(
  timeout : @ffi.Js,
  phase : () -> @ffi.Js,
  operation : @ffi.Js,
) -> @ffi.Js =
  #| (timeout, phase, operation) => {
  #|   const _o = {};
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (phase !== undefined) _o["phase"] = phase;
  #|   if (operation !== undefined) _o["operation"] = operation;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/durable-agent-runtime")
extern "js" fn ffi_durable_agent_runtime_isolate_recovery(
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "isolateRecovery"

///|
#module("@yielded/agent/durable-agent-runtime")
extern "js" fn ffi_durable_agent_runtime_recovery_repair_batch_id(
  submission_id : String,
  decision_tag : String,
) -> String = "recoveryRepairBatchId"

///|
#module("@yielded/agent/durable-agent-runtime")
extern "js" fn ffi_durable_agent_runtime_recovery_repair_record_id(
  submission_id : String,
  decision_tag : String,
) -> String = "recoveryRepairRecordId"

///|
#module("@yielded/agent/durable-agent-runtime")
extern "js" fn ffi_durable_agent_runtime_thread_created_batch_id(
  thread_id : String,
) -> String = "threadCreatedBatchId"

///|
#module("@yielded/agent/durable-agent-runtime")
extern "js" fn ffi_durable_agent_runtime_thread_created_record_id(
  thread_id : String,
) -> String = "threadCreatedRecordId"

///|
extern "js" fn ffi_svc_durable_runtime_failpoint_hit(
  self_ : DurableRuntimeFailpoint,
  location : String,
) -> @ffi.Js =
  #| (self_, location) => self_.hit(location)

///|
extern "js" fn ffi_svc_durable_step_do_(
  self_ : DurableStep,
  name : String,
  output : @ffi.Js,
  execute : @ffi.Js,
) -> @ffi.Js =
  #| (self_, name, output, execute) => self_.do(name, output, execute)

///|
fn _gen_try_decode_union_53856282(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "DurableStepError" => {
      let _e : Error = DurableStepError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/durable-step")
extern "js" fn ffi_durable_step_get_tool_execution_class(
  tool : AgentAny,
) -> String = "getToolExecutionClass"

///|
#module("@yielded/agent/event-source")
extern "js" fn ffi_event_source_make_event_source(
  options : EventSourceOptionsHandle,
) -> @ffi.Js = "makeEventSource"

///|
extern "js" fn ffi_opts_failure_diagnostic_options(
  redact_text : @ffi.Js,
) -> @ffi.Js =
  #| (redactText) => {
  #|   const _o = {};
  #|   if (redactText !== undefined) _o["redactText"] = redactText;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/failure-diagnostic")
extern "js" fn ffi_failure_diagnostic_capture(
  value : @ffi.Js,
  options : @ffi.Js,
) -> Diagnostic = "capture"

///|
extern "js" fn ffi_opts_failure_diagnostic_context(
  agent_id : @ffi.Js,
  thread_id : @ffi.Js,
  run_id : @ffi.Js,
  submission_id : @ffi.Js,
  attempt_id : @ffi.Js,
  turn_id : @ffi.Js,
  tool_call_id : @ffi.Js,
  tool_name : @ffi.Js,
  call_id : @ffi.Js,
  check : @ffi.Js,
  operation : @ffi.Js,
) -> @ffi.Js =
  #| (agentId, threadId, runId, submissionId, attemptId, turnId, toolCallId, toolName, callId, check, operation) => {
  #|   const _o = {};
  #|   if (agentId !== undefined) _o["agentId"] = agentId;
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (runId !== undefined) _o["runId"] = runId;
  #|   if (submissionId !== undefined) _o["submissionId"] = submissionId;
  #|   if (attemptId !== undefined) _o["attemptId"] = attemptId;
  #|   if (turnId !== undefined) _o["turnId"] = turnId;
  #|   if (toolCallId !== undefined) _o["toolCallId"] = toolCallId;
  #|   if (toolName !== undefined) _o["toolName"] = toolName;
  #|   if (callId !== undefined) _o["callId"] = callId;
  #|   if (check !== undefined) _o["check"] = check;
  #|   if (operation !== undefined) _o["operation"] = operation;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/failure-diagnostic")
extern "js" fn ffi_failure_diagnostic_capture_context(
  context : @ffi.Js,
) -> FailureDiagnosticCaptureContextOut = "captureContext"

///|
#module("@yielded/agent/failure-diagnostic")
extern "js" fn ffi_failure_diagnostic_redact_text(text : String) -> String = "redactText"

///|
#module("@yielded/agent/failure-diagnostic")
extern "js" fn ffi_failure_diagnostic_with_cause(
  error : @ffi.Js,
  cause : @ffi.Js,
) -> @ffi.Js = "withCause"

///|
#module("@yielded/agent/failure-diagnostic")
extern "js" fn ffi_failure_diagnostic_with_private_cause(
  error : @ffi.Js,
  cause : @ffi.Js,
) -> @ffi.Js = "withPrivateCause"

///|
extern "js" fn ffi_id_generator_layer() -> @ffi.Js =
  #| () => import("@yielded/agent/id-generator").then((m) => m.layer)

///|
extern "js" fn ffi_in_memory_layer() -> @ffi.Js =
  #| () => import("@yielded/agent/in-memory").then((m) => m.layer)

///|
#module("@yielded/agent/in-memory")
extern "js" fn ffi_in_memory_scoped(effect : @ffi.Js) -> @ffi.Js = "scoped"

///|
fn _gen_try_decode_union_4b6ced45(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "InMemoryScopeError" => {
      let _e : Error = InMemoryScopeError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_interactive_browser_open_(
  self_ : InteractiveBrowser,
  policy : InteractiveBrowserPolicy,
) -> @ffi.Js =
  #| (self_, policy) => self_.open(policy)

///|
fn _gen_try_decode_union_14ad9724(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "InteractiveBrowserActionError" => {
      let _e : Error = InteractiveBrowserActionError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserBusyError" => {
      let _e : Error = InteractiveBrowserBusyError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserCapacityError" => {
      let _e : Error = InteractiveBrowserCapacityError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserExpiredError" => {
      let _e : Error = InteractiveBrowserExpiredError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserLimitError" => {
      let _e : Error = InteractiveBrowserLimitError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserPolicyDeniedError" => {
      let _e : Error = InteractiveBrowserPolicyDeniedError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserProtocolError" => {
      let _e : Error = InteractiveBrowserProtocolError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserUnsupportedError" => {
      let _e : Error = InteractiveBrowserUnsupportedError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_lifecycle_publication_handler_publish(
  self_ : LifecyclePublicationHandler,
  publications : @ffi.Js,
) -> @ffi.Js =
  #| (self_, publications) => self_.publish(publications)

///|
extern "js" fn ffi_opts_lifecycle_publication_options(
  retained_only : @ffi.Js,
) -> @ffi.Js =
  #| (retainedOnly) => {
  #|   const _o = {};
  #|   if (retainedOnly !== undefined) _o["retainedOnly"] = retainedOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/lifecycle-publication")
extern "js" fn ffi_lifecycle_publication_drain_lifecycle_publications(
  storage : LifecyclePublicationStorage,
  timeout_millis : @ffi.Js,
  limit : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "drainLifecyclePublications"

///|
extern "js" fn ffi_lifecycle_publication_layer() -> @ffi.Js =
  #| () => import("@yielded/agent/lifecycle-publication").then((m) => m.lifecyclePublicationLayer)

///|
#module("@yielded/agent/memory")
extern "js" fn ffi_memory_recall(
  sources : @ffi.Js,
  limits : MemoryRecallLimits,
  estimate_tokens : @ffi.Js,
) -> @ffi.Js = "recall"

///|
fn _gen_try_decode_union_974ff744(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "MemoryRecallError" => {
      let _e : Error = MemoryRecallError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/memory-namespace")
extern "js" fn ffi_memory_namespace_define(
  options : MemoryNamespaceOptionsHandle,
) -> MemoryNamespaceDefineOut = "define"

///|
extern "js" fn ffi_opts_memory_namespace_left(address : @ffi.Js) -> @ffi.Js =
  #| (address) => {
  #|   const _o = {};
  #|   if (address !== undefined) _o["address"] = address;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/memory-namespace")
extern "js" fn ffi_memory_namespace_equals(
  left : @ffi.Js,
  right : MemoryNamespaceRight,
) -> Bool = "equals"

///|
#module("@yielded/agent/memory-notes")
extern "js" fn ffi_memory_notes_layer(
  options : MemoryNotesOptionsHandle,
) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_memory_revalidation_access(
  scope : @ffi.Js,
  namespace_ : @ffi.Js,
) -> @ffi.Js =
  #| (scope, opt_namespace) => {
  #|   const _o = {};
  #|   if (scope !== undefined) _o["scope"] = scope;
  #|   if (opt_namespace !== undefined) _o["namespace"] = opt_namespace;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_opts_memory_revalidation_limits(
  max_input_bytes : @ffi.Js,
  max_source_bytes : @ffi.Js,
) -> @ffi.Js =
  #| (maxInputBytes, maxSourceBytes) => {
  #|   const _o = {};
  #|   if (maxInputBytes !== undefined) _o["maxInputBytes"] = maxInputBytes;
  #|   if (maxSourceBytes !== undefined) _o["maxSourceBytes"] = maxSourceBytes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/memory-revalidation")
extern "js" fn ffi_memory_revalidation_revalidate_memory_lookup(
  lookup : MemoryRevalidationLookup,
  access : @ffi.Js,
  limits : @ffi.Js,
) -> @ffi.Js = "revalidateMemoryLookup"

///|
fn _gen_try_decode_union_28136fd9(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "MemoryRecallError" => {
      let _e : Error = MemoryRecallError::from_raw(_raw)
      Some(_e)
    }
    "MemoryStorageError" => {
      let _e : Error = MemoryStorageError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_memory_mutation_failpoint_hit(
  self_ : MemoryMutationFailpoint,
  point : String,
) -> @ffi.Js =
  #| (self_, point) => self_.hit(point)

///|
extern "js" fn ffi_svc_memory_reader_get(
  self_ : MemoryReader,
  key : MemoryKey,
) -> @ffi.Js =
  #| (self_, key) => self_.get(key)

///|
extern "js" fn ffi_svc_memory_writer_change(
  self_ : MemoryWriter,
  write : MemoryWrite,
) -> @ffi.Js =
  #| (self_, write) => self_.change(write)

///|
fn _gen_try_decode_union_8d8ce4ec(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "MemoryStorageError" => {
      let _e : Error = MemoryStorageError::from_raw(_raw)
      Some(_e)
    }
    "MemoryConflict" => {
      let _e : Error = MemoryConflict::from_raw(_raw)
      Some(_e)
    }
    "MemoryWithdrawn" => {
      let _e : Error = MemoryWithdrawn::from_raw(_raw)
      Some(_e)
    }
    "MemoryOperationConflict" => {
      let _e : Error = MemoryOperationConflict::from_raw(_raw)
      Some(_e)
    }
    "MemoryMutationFailure" => {
      let _e : Error = MemoryMutationFailure::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/memory-store")
extern "js" fn ffi_memory_store_apply_memory_write(
  current : @ffi.Js,
  write : MemoryWrite,
  modified_at : Double,
) -> @ffi.Js = "applyMemoryWrite"

///|
fn _gen_try_decode_union_08e058e1(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "MemoryConflict" => {
      let _e : Error = MemoryConflict::from_raw(_raw)
      Some(_e)
    }
    "MemoryStorageError" => {
      let _e : Error = MemoryStorageError::from_raw(_raw)
      Some(_e)
    }
    "MemoryWithdrawn" => {
      let _e : Error = MemoryWithdrawn::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_message_delivery_driver_key(
  owner_thread_id : @ffi.Js,
  message_id : @ffi.Js,
) -> @ffi.Js =
  #| (ownerThreadId, messageId) => {
  #|   const _o = {};
  #|   if (ownerThreadId !== undefined) _o["ownerThreadId"] = ownerThreadId;
  #|   if (messageId !== undefined) _o["messageId"] = messageId;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_message_delivery_driver_process(
  self_ : MessageDeliveryDriver,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.process(key)

///|
fn _gen_try_decode_union_af164980(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "MessageDeliveryError" => {
      let _e : Error = MessageDeliveryError::from_raw(_raw)
      Some(_e)
    }
    "MessageDeliveryFailpointError" => {
      let _e : Error = MessageDeliveryFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_message_delivery_driver_run_due(
  self_ : MessageDeliveryDriver,
  owner_thread_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, ownerThreadId) => self_.runDue(ownerThreadId)

///|
extern "js" fn ffi_svc_message_delivery_driver_retry(
  self_ : MessageDeliveryDriver,
  key : @ffi.Js,
  expected_version : Double,
  deadline_at_millis : Double,
) -> @ffi.Js =
  #| (self_, key, expectedVersion, deadlineAtMillis) => self_.retry(key, expectedVersion, deadlineAtMillis)

///|
extern "js" fn ffi_svc_message_delivery_store_insert(
  self_ : MessageDeliveryStore,
  record : MessageDeliveryStoreRecord,
) -> @ffi.Js =
  #| (self_, record) => self_.insert(record)

///|
extern "js" fn ffi_svc_message_delivery_store_get(
  self_ : MessageDeliveryStore,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.get(key)

///|
extern "js" fn ffi_opts_message_delivery_store_request(
  owner_thread_id : @ffi.Js,
  limit : @ffi.Js,
  after : @ffi.Js,
  pending_only : @ffi.Js,
  worker_starts : @ffi.Js,
  pending_worker : @ffi.Js,
) -> @ffi.Js =
  #| (ownerThreadId, limit, after, pendingOnly, workerStarts, pendingWorker) => {
  #|   const _o = {};
  #|   if (ownerThreadId !== undefined) _o["ownerThreadId"] = ownerThreadId;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   if (after !== undefined) _o["after"] = after;
  #|   if (pendingOnly !== undefined) _o["pendingOnly"] = pendingOnly;
  #|   if (workerStarts !== undefined) _o["workerStarts"] = workerStarts;
  #|   if (pendingWorker !== undefined) _o["pendingWorker"] = pendingWorker;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_message_delivery_store_list(
  self_ : MessageDeliveryStore,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.list(request)

///|
extern "js" fn ffi_svc_message_delivery_store_change(
  self_ : MessageDeliveryStore,
  key : @ffi.Js,
  change : MessageDeliveryStoreChange,
) -> @ffi.Js =
  #| (self_, key, change) => self_.change(key, change)

///|
extern "js" fn ffi_svc_message_delivery_store_due(
  self_ : MessageDeliveryStore,
  now_millis : Double,
  limit : Double,
  owner_thread_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, nowMillis, limit, ownerThreadId) => self_.due(nowMillis, limit, ownerThreadId)

///|
extern "js" fn ffi_svc_message_delivery_store_next_deadline(
  self_ : MessageDeliveryStore,
  owner_thread_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, ownerThreadId) => self_.nextDeadline(ownerThreadId)

///|
#module("@yielded/agent/message-delivery")
extern "js" fn ffi_message_delivery_apply_message_delivery_change(
  record : MessageDeliveryRecord,
  change : MessageDeliveryChange,
) -> @ffi.Js = "applyMessageDeliveryChange"

///|
#module("@yielded/agent/message-delivery")
extern "js" fn ffi_message_delivery_is_worker_update_delivery(
  record : MessageDeliveryRecord,
) -> Bool = "isWorkerUpdateDelivery"

///|
extern "js" fn ffi_opts_message_delivery_limits(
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
#module("@yielded/agent/message-delivery")
extern "js" fn ffi_message_delivery_capacity(
  limits : @ffi.Js,
  update : Bool,
) -> MessageDeliveryMessageDeliveryCapacityOut = "messageDeliveryCapacity"

///|
#module("@yielded/agent/message-delivery")
extern "js" fn ffi_message_delivery_deadline(
  record : MessageDeliveryRecord,
) -> @ffi.Js = "messageDeliveryDeadline"

///|
#module("@yielded/agent/message-delivery")
extern "js" fn ffi_message_delivery_key_string(key : @ffi.Js) -> String = "messageDeliveryKeyString"

///|
#module("@yielded/agent/message-delivery")
extern "js" fn ffi_message_delivery_uses_capacity(
  record : MessageDeliveryRecord,
) -> Bool = "messageDeliveryUsesCapacity"

///|
#module("@yielded/agent/message-delivery")
extern "js" fn ffi_message_delivery_peer_message_retention_deadline(
  record : MessageDeliveryRecord,
) -> @ffi.Js = "peerMessageRetentionDeadline"

///|
#module("@yielded/agent/message-delivery")
extern "js" fn ffi_message_delivery_prepare_canonical_message_deliveries(
  thread_id : String,
  records : @ffi.Js,
) -> @ffi.Js = "prepareCanonicalMessageDeliveries"

///|
#module("@yielded/agent/message-delivery")
extern "js" fn ffi_message_delivery_prepare_message_delivery(
  options : MessageDeliveryOptionsHandle,
) -> @ffi.Js = "prepareMessageDelivery"

///|
extern "js" fn ffi_opts_message_delivery_request(
  owner_thread_id : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (ownerThreadId, limit) => {
  #|   const _o = {};
  #|   if (ownerThreadId !== undefined) _o["ownerThreadId"] = ownerThreadId;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/message-delivery")
extern "js" fn ffi_message_delivery_read_pending(request : @ffi.Js) -> @ffi.Js = "readPending"

///|
#module("@yielded/agent/message-delivery")
extern "js" fn ffi_message_delivery_same_message_delivery_identity(
  left : MessageDeliveryLeft,
  right : MessageDeliveryRight,
) -> Bool = "sameMessageDeliveryIdentity"

///|
#module("@yielded/agent/message-delivery")
extern "js" fn ffi_message_delivery_validate_message_delivery(
  schema : @ffi.Js,
  value : @ffi.Js,
  operation : String,
) -> @ffi.Js = "validateMessageDelivery"

///|
extern "js" fn ffi_opts_messaging_options(
  after : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (after, limit) => {
  #|   const _o = {};
  #|   if (after !== undefined) _o["after"] = after;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/messaging")
extern "js" fn ffi_messaging_inbox(
  declaration : Peer,
  options : @ffi.Js,
) -> @ffi.Js = "inbox"

///|
#module("@yielded/agent/messaging")
extern "js" fn ffi_messaging_inbox_tool(
  declaration : Peer,
) -> MessagingInboxToolOut = "inboxTool"

///|
#module("@yielded/agent/messaging")
extern "js" fn ffi_messaging_inspect(
  declaration : Peer,
  message : @ffi.Js,
) -> @ffi.Js = "inspect"

///|
#module("@yielded/agent/messaging")
extern "js" fn ffi_messaging_inspect_tool(
  declaration : Peer,
) -> MessagingInspectToolOut = "inspectTool"

///|
#module("@yielded/agent/messaging")
extern "js" fn ffi_messaging_peer(
  name : String,
  options : MessagingOptionsHandle,
) -> Peer = "peer"

///|
#module("@yielded/agent/messaging")
extern "js" fn ffi_messaging_reply(
  declaration : Peer,
  in_reply_to : @ffi.Js,
  input : MessagingInput,
  options : @ffi.Js,
) -> @ffi.Js = "reply"

///|
#module("@yielded/agent/messaging")
extern "js" fn ffi_messaging_reply_tool(
  declaration : Peer,
) -> MessagingReplyToolOut = "replyTool"

///|
#module("@yielded/agent/messaging")
extern "js" fn ffi_messaging_retry(
  declaration : Peer,
  message : @ffi.Js,
) -> @ffi.Js = "retry"

///|
#module("@yielded/agent/messaging")
extern "js" fn ffi_messaging_retry_tool(
  declaration : Peer,
) -> MessagingRetryToolOut = "retryTool"

///|
extern "js" fn ffi_opts_messaging_options_2(
  idempotency_key : @ffi.Js,
  in_reply_to : @ffi.Js,
) -> @ffi.Js =
  #| (idempotencyKey, inReplyTo) => {
  #|   const _o = {};
  #|   if (idempotencyKey !== undefined) _o["idempotencyKey"] = idempotencyKey;
  #|   if (inReplyTo !== undefined) _o["inReplyTo"] = inReplyTo;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/messaging")
extern "js" fn ffi_messaging_send(
  declaration : Peer,
  input : MessagingInput,
  options : @ffi.Js,
) -> @ffi.Js = "send"

///|
#module("@yielded/agent/messaging")
extern "js" fn ffi_messaging_send_tool(
  declaration : Peer,
) -> MessagingSendToolOut = "sendTool"

///|
extern "js" fn ffi_svc_messaging_host_send(
  self_ : MessagingHost,
  request : SendPeerMessage,
) -> @ffi.Js =
  #| (self_, request) => self_.send(request)

///|
extern "js" fn ffi_svc_messaging_host_reply(
  self_ : MessagingHost,
  request : MessagingHostRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.reply(request)

///|
extern "js" fn ffi_svc_messaging_host_inbox(
  self_ : MessagingHost,
  request : MessagingHostRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.inbox(request)

///|
extern "js" fn ffi_svc_messaging_host_inspect(
  self_ : MessagingHost,
  request : MessagingHostRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.inspect(request)

///|
extern "js" fn ffi_svc_messaging_host_retry(
  self_ : MessagingHost,
  request : MessagingHostRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.retry(request)

///|
#module("@yielded/agent/operation-authorizer")
extern "js" fn ffi_operation_authorizer_layer(
  service : OperationAuthorizerService,
) -> @ffi.Js = "operationAuthorizerLayer"

///|
#module("@yielded/agent/output")
extern "js" fn ffi_output_text(schema : @ffi.Js) -> OutputTextOut = "text"

///|
extern "js" fn ffi_svc_page_capture_capture(
  self_ : PageCapture,
  request : PageCaptureRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.capture(request)

///|
fn _gen_try_decode_union_77d65972(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "PageCaptureNavigationError" => {
      let _e : Error = PageCaptureNavigationError::from_raw(_raw)
      Some(_e)
    }
    "PageCaptureOutputLimitError" => {
      let _e : Error = PageCaptureOutputLimitError::from_raw(_raw)
      Some(_e)
    }
    "PageCaptureProtocolError" => {
      let _e : Error = PageCaptureProtocolError::from_raw(_raw)
      Some(_e)
    }
    "PageCaptureRateLimitedError" => {
      let _e : Error = PageCaptureRateLimitedError::from_raw(_raw)
      Some(_e)
    }
    "PageCaptureUnsupportedError" => {
      let _e : Error = PageCaptureUnsupportedError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_page_screenshot_capture(
  self_ : PageScreenshot,
  request : PageScreenshotRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.capture(request)

///|
fn _gen_try_decode_union_882677c7(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "PageCaptureNavigationError" => {
      let _e : Error = PageCaptureNavigationError::from_raw(_raw)
      Some(_e)
    }
    "PageCaptureProtocolError" => {
      let _e : Error = PageCaptureProtocolError::from_raw(_raw)
      Some(_e)
    }
    "PageCaptureRateLimitedError" => {
      let _e : Error = PageCaptureRateLimitedError::from_raw(_raw)
      Some(_e)
    }
    "PageCaptureUnsupportedError" => {
      let _e : Error = PageCaptureUnsupportedError::from_raw(_raw)
      Some(_e)
    }
    "PageScreenshotOutputLimitError" => {
      let _e : Error = PageScreenshotOutputLimitError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_persistent_history_layer() -> @ffi.Js =
  #| () => import("@yielded/agent/persistent-history").then((m) => m.layer)

///|
extern "js" fn ffi_svc_prepared_input_admission_submit(
  self_ : PreparedInputAdmission,
  envelope : PreparedInputAdmissionEnvelope,
) -> @ffi.Js =
  #| (self_, envelope) => self_.submit(envelope)

///|
fn _gen_try_decode_union_5c794f87(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "PreparedInputRefused" => {
      let _e : Error = PreparedInputRefused::from_raw(_raw)
      Some(_e)
    }
    "PreparedInputRetryable" => {
      let _e : Error = PreparedInputRetryable::from_raw(_raw)
      Some(_e)
    }
    "ScheduleStorageError" => {
      let _e : Error = ScheduleStorageError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/prepared-input-admission")
extern "js" fn ffi_prepared_input_admission_admit_prepared_input(
  submit : @ffi.Js,
  timeout_millis : Double,
) -> @ffi.Js = "admitPreparedInput"

///|
#module("@yielded/agent/record-format")
extern "js" fn ffi_record_format_decode_export_record(
  format : String,
  input : @ffi.Js,
) -> @ffi.Js = "decodeExportRecord"

///|
#module("@yielded/agent/record-format")
extern "js" fn ffi_record_format_decode_export_record_json(
  encoded : String,
) -> @ffi.Js = "decodeExportRecordJson"

///|
#module("@yielded/agent/recovery")
extern "js" fn ffi_recovery_classify_recovery(
  snapshot : RecoverySnapshot,
  evidence : RecoveryEvidence,
) -> RecoveryClassifyRecoveryOut = "classifyRecovery"

///|
#module("@yielded/agent/recovery")
extern "js" fn ffi_recovery_pending_approval_for_recovery(
  snapshot : RecoverySnapshot,
  evidence : RecoveryEvidence,
) -> @ffi.Js = "pendingApprovalForRecovery"

///|
extern "js" fn ffi_svc_redactor_redact(
  self_ : Redactor,
  decoded_value : @ffi.Js,
) -> @ffi.Js =
  #| (self_, decodedValue) => self_.redact(decodedValue)

///|
extern "js" fn ffi_redaction_structural_redactor_live() -> @ffi.Js =
  #| () => import("@yielded/agent/redaction").then((m) => m.StructuralRedactorLive)

///|
extern "js" fn ffi_opts_remembering_store_left(
  authority_generation : @ffi.Js,
  sequence : @ffi.Js,
) -> @ffi.Js =
  #| (authorityGeneration, sequence) => {
  #|   const _o = {};
  #|   if (authorityGeneration !== undefined) _o["authorityGeneration"] = authorityGeneration;
  #|   if (sequence !== undefined) _o["sequence"] = sequence;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/remembering-store")
extern "js" fn ffi_remembering_store_compare_position(
  left : @ffi.Js,
  right : RememberingStoreRight,
) -> @ffi.Js = "comparePosition"

///|
extern "js" fn ffi_svc_current_run_settlement_with_progress(
  self_ : CurrentRunSettlement,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.withProgress(effect)

///|
fn _gen_try_decode_union_820c6a05(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "AppendConflict" => {
      let _e : Error = AppendConflict::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_current_run_settlement_publish_settlement(
  self_ : CurrentRunSettlement,
  batch : CanonicalBatch,
  executions : @ffi.Js,
) -> @ffi.Js =
  #| (self_, batch, executions) => self_.publishSettlement(batch, executions)

///|
fn _gen_try_decode_union_92681bea(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "AppendConflict" => {
      let _e : Error = AppendConflict::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_current_run_writer_with_progress(
  self_ : CurrentRunWriter,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.withProgress(effect)

///|
extern "js" fn ffi_svc_current_run_writer_append(
  self_ : CurrentRunWriter,
  batch : CommitBatch,
  executions : @ffi.Js,
) -> @ffi.Js =
  #| (self_, batch, executions) => self_.append(batch, executions)

///|
extern "js" fn ffi_svc_progress_append_reader_previous(
  self_ : ProgressAppendReader,
  run_id : String,
) -> @ffi.Js =
  #| (self_, runId) => self_.previous(runId)

///|
extern "js" fn ffi_svc_progress_append_reader_initial(
  self_ : ProgressAppendReader,
  next : RunContinuation,
) -> @ffi.Js =
  #| (self_, next) => self_.initial(next)

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_canonical_record_bytes(
  record : RecordEnvelope,
) -> Double = "canonicalRecordBytes"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_canonical_run_ids(
  p_0 : RecordEnvelope,
) -> @ffi.Js = "canonicalRunIds"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_execution_run_ids(
  record : RecordEnvelope,
) -> @ffi.Js = "executionRunIds"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_is_operational_record(
  p_0 : RecordEnvelope,
) -> Bool = "isOperationalRecord"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_is_pre_continuation_fact(
  record : RecordEnvelope,
) -> Bool = "isPreContinuationFact"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_is_work_handoff(
  p_0 : RecordEnvelope,
) -> Bool = "isWorkHandoff"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_make_progress_writer(
  thread_id : String,
  deployment_id : String,
) -> @ffi.Js = "makeProgressWriter"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_prepare_progress_append(
  records : @ffi.Js,
) -> @ffi.Js = "prepareProgressAppend"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_read_continuation(
  thread_id : String,
  run_id : String,
  through_sequence : Double,
) -> @ffi.Js = "readContinuation"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_read_run_evidence_snapshot(
  thread_id : String,
  submission_id : String,
  through_sequence : Double,
) -> @ffi.Js = "readRunEvidenceSnapshot"

///|
fn _gen_try_decode_union_860e07ae(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_reference(
  record : RecordEnvelope,
) -> @ffi.Js = "reference"

///|
extern "js" fn ffi_opts_run_continuation_ref_(record_id : @ffi.Js) -> @ffi.Js =
  #| (recordId) => {
  #|   const _o = {};
  #|   if (recordId !== undefined) _o["recordId"] = recordId;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_resolve_evidence(
  thread_id : String,
  ref_ : @ffi.Js,
) -> @ffi.Js = "resolveEvidence"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_resolve_execution_evidence(
  thread_id : String,
  checkpoint : ExecutionCheckpoint,
  ref_ : @ffi.Js,
) -> @ffi.Js = "resolveExecutionEvidence"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_run_evidence(
  thread_id : String,
  submission_id : String,
  through_sequence : Double,
  after_sequence : @ffi.Js,
) -> @ffi.Js = "runEvidence"

///|
fn _gen_decode_err_thread_store_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(ThreadStoreError::from_raw(e.cast()))
  }
}

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_terminal_usage_charge(
  calls : @ffi.Js,
) -> Double = "terminalUsageCharge"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_validate_progress_append(
  records : @ffi.Js,
  updates : @ffi.Js,
) -> @ffi.Js = "validateProgressAppend"

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_validate_suffix(
  records : @ffi.Js,
  through : Double,
) -> Bool = "validateSuffix"

///|
extern "js" fn ffi_opts_run_continuation_options(
  verify_context : @ffi.Js,
) -> @ffi.Js =
  #| (verifyContext) => {
  #|   const _o = {};
  #|   if (verifyContext !== undefined) _o["verifyContext"] = verifyContext;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/run-continuation")
extern "js" fn ffi_run_continuation_verify_run_continuations(
  records : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "verifyRunContinuations"

///|
extern "js" fn ffi_svc_run_event_sink_emit(
  self_ : RunEventSink,
  payload : SubagentEventPayload,
) -> @ffi.Js =
  #| (self_, payload) => self_.emit(payload)

///|
#module("@yielded/agent/run-hooks")
extern "js" fn ffi_run_hooks_to_run_budget_hook(
  budget : UsageBudgetNode,
) -> RunBudgetHook = "toRunBudgetHook"

///|
#module("@yielded/agent/run-hooks")
extern "js" fn ffi_run_hooks_to_run_thread_options(
  thread_id : String,
  run_id : String,
) -> @ffi.Js = "toRunThreadOptions"

///|
fn _gen_try_decode_union_09a87c30(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadNotFound" => {
      let _e : Error = ThreadNotFound::from_raw(_raw)
      Some(_e)
    }
    "ThreadOwnershipError" => {
      let _e : Error = ThreadOwnershipError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/run-hooks")
extern "js" fn ffi_run_hooks_to_run_context_hook(
  transform : EnginePromptTransform,
) -> RunContextHook = "toRunContextHook"

///|
#module("@yielded/agent/run-hooks")
extern "js" fn ffi_run_hooks_to_run_scheduling_hook(
  run_override : @ffi.Js,
  tool_requires_sequential : @ffi.Js,
) -> RunSchedulingHook = "toRunSchedulingHook"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_agent_update_record_id(
  thread_id : String,
  run_id : String,
  update_id : String,
) -> @ffi.Js = "agentUpdateRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_approval_decision_batch_id(
  submission_id : String,
  tool_call_id : String,
) -> String = "approvalDecisionBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_child_idempotency_key_for(
  parent_run_id : String,
  tool_call_id : String,
) -> String = "childIdempotencyKeyFor"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_child_thread_id_for(
  parent_submission_id : String,
  tool_call_id : String,
) -> String = "childThreadIdFor"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_compaction_batch_id(
  run_id : String,
  turn : Double,
  kind : String,
) -> String = "compactionBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_compaction_record_id(
  run_id : String,
  turn : Double,
  kind : String,
) -> String = "compactionRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_first_worker_input_record_id(
  worker : RunJournalWorker,
) -> String = "firstWorkerInputRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_initial_run_journal(
  history : @ffi.Js,
) -> RunJournalProjection = "initialRunJournal"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_mark_unknown_batch_id(
  submission_id : String,
  turn : Double,
) -> String = "markUnknownBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_model_response_interrupted_batch_id(
  run_id : String,
) -> String = "modelResponseInterruptedBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_model_response_interrupted_record_id(
  run_id : String,
) -> String = "modelResponseInterruptedRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_model_response_record_id(
  run_id : String,
  turn : Double,
) -> String = "modelResponseRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_peer_message_record_id(
  message_id : String,
) -> String = "peerMessageRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_project_run_journal(
  records : @ffi.Js,
  run_id : String,
) -> @ffi.Js = "projectRunJournal"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_project_run_journal_stream(
  records : @ffi.Js,
  owner_run_id : @ffi.Js,
  on_boundary : @ffi.Js,
  saved_context : @ffi.Js,
  prepared_metadata : @ffi.Js,
  on_evidence : @ffi.Js,
) -> @ffi.Js = "projectRunJournalStream"

///|
fn _gen_try_decode_union_2b1770ac(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "RunJournalError" => {
      let _e : Error = RunJournalError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_prompt_from_canonical_records(
  records : @ffi.Js,
) -> @ffi.Js = "promptFromCanonicalRecords"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_run_completed_record_id(
  run_id : String,
) -> String = "runCompletedRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_run_duration_batch_id(run_id : String) -> String = "runDurationBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_run_duration_record_id(
  run_id : String,
) -> String = "runDurationRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_run_id_for_submission(
  submission_id : String,
) -> String = "runIdForSubmission"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_run_started_batch_id(run_id : String) -> String = "runStartedBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_run_started_record_id(run_id : String) -> String = "runStartedRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_subagent_join_batch_id(
  run_id : String,
  tool_call_id : String,
) -> String = "subagentJoinBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_subagent_joined_record_id(
  run_id : String,
  tool_call_id : String,
) -> String = "subagentJoinedRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_subagent_lineage_batch_id(
  thread_id : String,
) -> String = "subagentLineageBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_subagent_lineage_record_id(
  thread_id : String,
) -> String = "subagentLineageRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_subagent_requested_batch_id(
  run_id : String,
  tool_call_id : String,
) -> String = "subagentRequestedBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_subagent_requested_record_id(
  run_id : String,
  tool_call_id : String,
) -> String = "subagentRequestedRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_subagent_started_batch_id(
  run_id : String,
  tool_call_id : String,
) -> String = "subagentStartedBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_subagent_started_record_id(
  run_id : String,
  tool_call_id : String,
) -> String = "subagentStartedRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_tool_approval_decision_record_id(
  run_id : String,
  turn : Double,
  tool_call_id : String,
) -> String = "toolApprovalDecisionRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_tool_approval_request_record_id(
  run_id : String,
  turn : Double,
  tool_call_id : String,
) -> String = "toolApprovalRequestRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_tool_call_resolution_batch_id(
  submission_id : String,
  tool_call_id : String,
) -> String = "toolCallResolutionBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_tool_call_resolved_record_id(
  run_id : String,
  turn : Double,
  tool_call_id : String,
) -> String = "toolCallResolvedRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_tool_call_result_batch_id(
  run_id : String,
  turn : Double,
  tool_call_id : String,
) -> String = "toolCallResultBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_tool_call_settled_record_id(
  run_id : String,
  turn : Double,
  tool_call_id : String,
) -> String = "toolCallSettledRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_tool_call_unknown_record_id(
  run_id : String,
  turn : Double,
  tool_call_id : String,
) -> String = "toolCallUnknownRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_tool_step_settled_batch_id(
  run_id : String,
  tool_call_id : String,
  step_name : String,
) -> String = "toolStepSettledBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_tool_step_settled_record_id(
  run_id : String,
  tool_call_id : String,
  step_name : String,
) -> String = "toolStepSettledRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_turn_approvals_batch_id(
  run_id : String,
  turn : Double,
) -> String = "turnApprovalsBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_turn_batch_id(
  run_id : String,
  turn : Double,
) -> String = "turnBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_turn_canonical_batch(
  input : TurnCommitInput,
) -> @ffi.Js = "turnCanonicalBatch"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_turn_id_for_run(
  run_id : String,
  turn : Double,
) -> String = "turnIdForRun"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_turn_response_batch(
  input : TurnCommitInput,
) -> @ffi.Js = "turnResponseBatch"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_turn_response_batch_id(
  run_id : String,
  turn : Double,
) -> String = "turnResponseBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_turn_results_batch(
  input : TurnCommitInput,
) -> @ffi.Js = "turnResultsBatch"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_turn_results_batch_id(
  run_id : String,
  turn : Double,
) -> String = "turnResultsBatchId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_worker_input_record_id(
  message_id : String,
) -> String = "workerInputRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_worker_origin_record_id(
  thread_id : String,
) -> String = "workerOriginRecordId"

///|
#module("@yielded/agent/run-journal")
extern "js" fn ffi_run_journal_worker_report_record_id(
  message_id : String,
) -> String = "workerReportRecordId"

///|
extern "js" fn ffi_run_options_run_context_preparation_passthrough() -> @ffi.Js =
  #| () => import("@yielded/agent/run-options").then((m) => m.RunContextPreparationPassthrough)

///|
extern "js" fn ffi_svc_run_tool_authorization_authorize(
  self_ : RunToolAuthorization,
  request : RunToolAuthorizationRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.authorize(request)

///|
#module("@yielded/agent/run-options")
extern "js" fn ffi_run_options_tool_failure_observer_layer(
  observer : RunToolFailureObserver,
) -> @ffi.Js = "toolFailureObserverLayer"

///|
extern "js" fn ffi_svc_run_storage_publish_settlement(
  self_ : RunStorage,
  request : SettlementPublication,
) -> @ffi.Js =
  #| (self_, request) => self_.publishSettlement(request)

///|
extern "js" fn ffi_svc_run_storage_claim(
  self_ : RunStorage,
  request : ClaimRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.claim(request)

///|
fn _gen_try_decode_union_3d892113(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "AppendConflict" => {
      let _e : Error = AppendConflict::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_storage_owner_with_mutation(
  self_ : StorageOwner,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, effect) => self_.withMutation(effect)

///|
extern "js" fn ffi_svc_storage_owner_with_progress(
  self_ : StorageOwner,
  thread_id : String,
  effect : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, effect) => self_.withProgress(threadId, effect)

///|
extern "js" fn ffi_svc_storage_owner_is_closed(self_ : StorageOwner) -> @ffi.Js =
  #| (self_) => self_.isClosed()

///|
extern "js" fn ffi_svc_storage_owner_has_owner(
  self_ : StorageOwner,
  thread_id : String,
  submission_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, submissionId) => self_.hasOwner(threadId, submissionId)

///|
extern "js" fn ffi_svc_storage_owner_close_submission(
  self_ : StorageOwner,
  thread_id : String,
  submission_id : String,
) -> @ffi.Js =
  #| (self_, threadId, submissionId) => self_.closeSubmission(threadId, submissionId)

///|
extern "js" fn ffi_svc_storage_owner_acquire(
  self_ : StorageOwner,
  thread_id : String,
  select : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, select) => self_.acquire(threadId, select)

///|
fn _gen_try_decode_union_6ad053d6(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_run_storage_layer() -> @ffi.Js =
  #| () => import("@yielded/agent/run-storage").then((m) => m.layer)

///|
#module("@yielded/agent/run-storage")
extern "js" fn ffi_run_storage_make_run_writer(thread_id : String) -> @ffi.Js = "makeRunWriter"

///|
#module("@yielded/agent/run-storage")
extern "js" fn ffi_run_storage_make_storage_owner(
  gate : MutationGate,
) -> @ffi.Js = "makeStorageOwner"

///|
extern "js" fn ffi_opts_schedule_authorizer_request(
  operation : @ffi.Js,
  scope : @ffi.Js,
  schedule_id : @ffi.Js,
) -> @ffi.Js =
  #| (operation, scope, scheduleId) => {
  #|   const _o = {};
  #|   if (operation !== undefined) _o["operation"] = operation;
  #|   if (scope !== undefined) _o["scope"] = scope;
  #|   if (scheduleId !== undefined) _o["scheduleId"] = scheduleId;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_schedule_authorizer_manage(
  self_ : ScheduleAuthorizer,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.manage(request)

///|
fn _gen_try_decode_union_01a8ef0e(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ScheduleAuthorizationError" => {
      let _e : Error = ScheduleAuthorizationError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleStorageError" => {
      let _e : Error = ScheduleStorageError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_schedule_authorizer_prepare(
  self_ : ScheduleAuthorizer,
  request : ScheduleOccurrenceAuthorization,
) -> @ffi.Js =
  #| (self_, request) => self_.prepare(request)

///|
extern "js" fn ffi_svc_schedule_store_insert(
  self_ : ScheduleStore,
  record : ScheduleStoreRecord,
  owner_limit : Double,
) -> @ffi.Js =
  #| (self_, record, ownerLimit) => self_.insert(record, ownerLimit)

///|
fn _gen_try_decode_union_e1bbd1e2(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ScheduleStorageError" => {
      let _e : Error = ScheduleStorageError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleConflict" => {
      let _e : Error = ScheduleConflict::from_raw(_raw)
      Some(_e)
    }
    "ScheduleNotFound" => {
      let _e : Error = ScheduleNotFound::from_raw(_raw)
      Some(_e)
    }
    "ScheduleCapacityError" => {
      let _e : Error = ScheduleCapacityError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleFailpointError" => {
      let _e : Error = ScheduleFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_schedule_store_key(
  owner : @ffi.Js,
  schedule_id : @ffi.Js,
) -> @ffi.Js =
  #| (owner, scheduleId) => {
  #|   const _o = {};
  #|   if (owner !== undefined) _o["owner"] = owner;
  #|   if (scheduleId !== undefined) _o["scheduleId"] = scheduleId;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_schedule_store_get(
  self_ : ScheduleStore,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.get(key)

///|
extern "js" fn ffi_opts_schedule_store_request(
  owner : @ffi.Js,
  after : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (owner, after, limit) => {
  #|   const _o = {};
  #|   if (owner !== undefined) _o["owner"] = owner;
  #|   if (after !== undefined) _o["after"] = after;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_schedule_store_list(
  self_ : ScheduleStore,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.list(request)

///|
extern "js" fn ffi_svc_schedule_store_change(
  self_ : ScheduleStore,
  key : @ffi.Js,
  change : ScheduleStoreChange,
  owner_limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, change, ownerLimit) => self_.change(key, change, ownerLimit)

///|
extern "js" fn ffi_svc_schedule_store_due(
  self_ : ScheduleStore,
  now_millis : Double,
  limit : Double,
  owner : @ffi.Js,
  after : @ffi.Js,
) -> @ffi.Js =
  #| (self_, nowMillis, limit, owner, after) => self_.due(nowMillis, limit, owner, after)

///|
extern "js" fn ffi_svc_schedule_store_next_deadline(
  self_ : ScheduleStore,
  owner : @ffi.Js,
) -> @ffi.Js =
  #| (self_, owner) => self_.nextDeadline(owner)

///|
extern "js" fn ffi_opts_schedule_transition_owner(
  tenant_id : @ffi.Js,
  owner_id : @ffi.Js,
) -> @ffi.Js =
  #| (tenantId, ownerId) => {
  #|   const _o = {};
  #|   if (tenantId !== undefined) _o["tenantId"] = tenantId;
  #|   if (ownerId !== undefined) _o["ownerId"] = ownerId;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/schedule-transition")
extern "js" fn ffi_schedule_transition_schedule_owner_key(
  owner : @ffi.Js,
) -> String = "scheduleOwnerKey"

///|
#module("@yielded/agent/schedule-transition")
extern "js" fn ffi_schedule_transition_schedule_key_string(
  key : @ffi.Js,
) -> String = "scheduleKeyString"

///|
#module("@yielded/agent/schedule-transition")
extern "js" fn ffi_schedule_transition_compare_schedule_names(
  left : String,
  right : String,
) -> Double = "compareScheduleNames"

///|
#module("@yielded/agent/schedule-transition")
extern "js" fn ffi_schedule_transition_compare_schedule_keys(
  left : @ffi.Js,
  right : ScheduleTransitionRight,
) -> Double = "compareScheduleKeys"

///|
#module("@yielded/agent/schedule-transition")
extern "js" fn ffi_schedule_transition_schedule_key_of(
  record : ScheduleTransitionRecord,
) -> ScheduleTransitionScheduleKeyOfOut = "scheduleKeyOf"

///|
#module("@yielded/agent/schedule-transition")
extern "js" fn ffi_schedule_transition_schedule_deadline(
  record : ScheduleTransitionRecord,
) -> @ffi.Js = "scheduleDeadline"

///|
#module("@yielded/agent/schedule-transition")
extern "js" fn ffi_schedule_transition_schedule_uses_capacity(
  record : ScheduleTransitionRecord,
) -> Bool = "scheduleUsesCapacity"

///|
#module("@yielded/agent/schedule-transition")
extern "js" fn ffi_schedule_transition_apply_schedule_change(
  record : ScheduleTransitionRecord,
  change : ScheduleTransitionChange,
) -> @ffi.Js = "applyScheduleChange"

///|
extern "js" fn ffi_svc_scheduling_create(
  self_ : Scheduling,
  agent : DurableSubmitAgent,
  input : SchedulingInput,
  options : ScheduleCreateOptions,
) -> @ffi.Js =
  #| (self_, agent, input, options) => self_.create(agent, input, options)

///|
fn _gen_try_decode_union_87171c68(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ScheduleValidationError" => {
      let _e : Error = ScheduleValidationError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleAuthorizationError" => {
      let _e : Error = ScheduleAuthorizationError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleStorageError" => {
      let _e : Error = ScheduleStorageError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleConflict" => {
      let _e : Error = ScheduleConflict::from_raw(_raw)
      Some(_e)
    }
    "ScheduleNotFound" => {
      let _e : Error = ScheduleNotFound::from_raw(_raw)
      Some(_e)
    }
    "ScheduleCapacityError" => {
      let _e : Error = ScheduleCapacityError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleFailpointError" => {
      let _e : Error = ScheduleFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_scheduling_update(
  self_ : Scheduling,
  agent : DurableSubmitAgent,
  input : SchedulingInput,
  options : ScheduleUpdateOptions,
) -> @ffi.Js =
  #| (self_, agent, input, options) => self_.update(agent, input, options)

///|
extern "js" fn ffi_opts_scheduling_scope(
  owner : @ffi.Js,
  principal : @ffi.Js,
) -> @ffi.Js =
  #| (owner, principal) => {
  #|   const _o = {};
  #|   if (owner !== undefined) _o["owner"] = owner;
  #|   if (principal !== undefined) _o["principal"] = principal;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_scheduling_get(
  self_ : Scheduling,
  scope : @ffi.Js,
  schedule_id : String,
) -> @ffi.Js =
  #| (self_, scope, scheduleId) => self_.get(scope, scheduleId)

///|
extern "js" fn ffi_svc_scheduling_list(
  self_ : Scheduling,
  scope : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, scope, options) => self_.list(scope, options)

///|
extern "js" fn ffi_svc_scheduling_pause(
  self_ : Scheduling,
  scope : @ffi.Js,
  schedule_id : String,
  expected_revision : Double,
) -> @ffi.Js =
  #| (self_, scope, scheduleId, expectedRevision) => self_.pause(scope, scheduleId, expectedRevision)

///|
extern "js" fn ffi_svc_scheduling_resume_(
  self_ : Scheduling,
  scope : @ffi.Js,
  schedule_id : String,
  expected_revision : Double,
) -> @ffi.Js =
  #| (self_, scope, scheduleId, expectedRevision) => self_.resume(scope, scheduleId, expectedRevision)

///|
extern "js" fn ffi_svc_scheduling_recover(
  self_ : Scheduling,
  scope : @ffi.Js,
  schedule_id : String,
  expected_revision : Double,
  expected_generation : Double,
) -> @ffi.Js =
  #| (self_, scope, scheduleId, expectedRevision, expectedGeneration) => self_.recover(scope, scheduleId, expectedRevision, expectedGeneration)

///|
extern "js" fn ffi_svc_scheduling_cancel(
  self_ : Scheduling,
  scope : @ffi.Js,
  schedule_id : String,
  expected_revision : Double,
) -> @ffi.Js =
  #| (self_, scope, scheduleId, expectedRevision) => self_.cancel(scope, scheduleId, expectedRevision)

///|
extern "js" fn ffi_scheduling_schedule_wake_noop() -> @ffi.Js =
  #| () => import("@yielded/agent/scheduling").then((m) => m.ScheduleWakeNoop)

///|
extern "js" fn ffi_svc_schedule_driver_process(
  self_ : ScheduleDriver,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.process(key)

///|
fn _gen_try_decode_union_44a54353(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ScheduleValidationError" => {
      let _e : Error = ScheduleValidationError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleStorageError" => {
      let _e : Error = ScheduleStorageError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleConflict" => {
      let _e : Error = ScheduleConflict::from_raw(_raw)
      Some(_e)
    }
    "ScheduleNotFound" => {
      let _e : Error = ScheduleNotFound::from_raw(_raw)
      Some(_e)
    }
    "ScheduleCapacityError" => {
      let _e : Error = ScheduleCapacityError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleFailpointError" => {
      let _e : Error = ScheduleFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_schedule_driver_run_due(
  self_ : ScheduleDriver,
  owner : @ffi.Js,
) -> @ffi.Js =
  #| (self_, owner) => self_.runDue(owner)

///|
#module("@yielded/agent/semantic-memory")
extern "js" fn ffi_semantic_memory_index_memory_source(
  key : MemoryKey,
  limits : SemanticIndexLimits,
) -> @ffi.Js = "indexMemorySource"

///|
fn _gen_try_decode_union_539d4bff(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "AiError" => {
      let _e : Error = @Ai.AiError::from_raw(_raw)
      Some(_e)
    }
    "MemoryIndexError" => {
      let _e : Error = MemoryIndexError::from_raw(_raw)
      Some(_e)
    }
    "MemoryStorageError" => {
      let _e : Error = MemoryStorageError::from_raw(_raw)
      Some(_e)
    }
    "SemanticMemoryError" => {
      let _e : Error = SemanticMemoryError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/semantic-memory")
extern "js" fn ffi_semantic_memory_query_semantic_memory(
  query : String,
  access : @ffi.Js,
  limits : SemanticQueryLimits,
) -> @ffi.Js = "querySemanticMemory"

///|
extern "js" fn ffi_svc_semantic_memory_index_replace(
  self_ : SemanticMemoryIndex,
  request : MemoryIndexReplacement,
) -> @ffi.Js =
  #| (self_, request) => self_.replace(request)

///|
extern "js" fn ffi_svc_semantic_memory_index_withdraw(
  self_ : SemanticMemoryIndex,
  source : MemoryIndexSource,
) -> @ffi.Js =
  #| (self_, source) => self_.withdraw(source)

///|
extern "js" fn ffi_svc_semantic_memory_index_search(
  self_ : SemanticMemoryIndex,
  query : MemoryIndexQuery,
) -> @ffi.Js =
  #| (self_, query) => self_.search(query)

///|
#module("@yielded/agent/semantic-memory-revalidation")
extern "js" fn ffi_semantic_memory_revalidation_revalidate_semantic_memory_candidates(
  found : MemoryIndexSearch,
  access : @ffi.Js,
  profile : SemanticMemoryProfile,
  limits : SemanticCandidateLimits,
) -> @ffi.Js = "revalidateSemanticMemoryCandidates"

///|
fn _gen_try_decode_union_1ae51958(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "MemoryIndexError" => {
      let _e : Error = MemoryIndexError::from_raw(_raw)
      Some(_e)
    }
    "MemoryStorageError" => {
      let _e : Error = MemoryStorageError::from_raw(_raw)
      Some(_e)
    }
    "SemanticMemoryError" => {
      let _e : Error = SemanticMemoryError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_settlement_publisher_publish(
  self_ : SettlementPublisher,
  request : SettlementPublication,
) -> @ffi.Js =
  #| (self_, request) => self_.publish(request)

///|
extern "js" fn ffi_opts_settlement_publisher_expected(
  submission_id : @ffi.Js,
  receipt_id : @ffi.Js,
  run_id : @ffi.Js,
) -> @ffi.Js =
  #| (submissionId, receiptId, runId) => {
  #|   const _o = {};
  #|   if (submissionId !== undefined) _o["submissionId"] = submissionId;
  #|   if (receiptId !== undefined) _o["receiptId"] = receiptId;
  #|   if (runId !== undefined) _o["runId"] = runId;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/settlement-publisher")
extern "js" fn ffi_settlement_publisher_validate_canonical_settlement(
  input : RecordEnvelope,
  expected : @ffi.Js,
) -> @ffi.Js = "validateCanonicalSettlement"

///|
#module("@yielded/agent/settlement-publisher")
extern "js" fn ffi_settlement_publisher_validate_joined_settlement(
  settlement : SubmissionSettledRecord,
  host : SubmissionSettledRecord,
) -> @ffi.Js = "validateJoinedSettlement"

///|
#module("@yielded/agent/settlement-publisher")
extern "js" fn ffi_settlement_publisher_validate_publication(
  input : SettlementPublication,
) -> @ffi.Js = "validatePublication"

///|
extern "js" fn ffi_svc_sql_memory_batch_writer_change_many(
  self_ : SqlMemoryBatchWriter,
  writes : @ffi.Js,
) -> @ffi.Js =
  #| (self_, writes) => self_.changeMany(writes)

///|
extern "js" fn ffi_sql_memory_store_memory_store_layer_with_failpoints() -> @ffi.Js =
  #| () => import("@yielded/agent/sql-memory-store").then((m) => m.memoryStoreLayerWithFailpoints)

///|
fn _gen_try_decode_union_a99349d2(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "MemoryStorageError" => {
      let _e : Error = MemoryStorageError::from_raw(_raw)
      Some(_e)
    }
    "MemoryMutationFailure" => {
      let _e : Error = MemoryMutationFailure::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_sql_memory_store_memory_store_layer() -> @ffi.Js =
  #| () => import("@yielded/agent/sql-memory-store").then((m) => m.memoryStoreLayer)

///|
extern "js" fn ffi_sql_memory_store_memory_reader_layer() -> @ffi.Js =
  #| () => import("@yielded/agent/sql-memory-store").then((m) => m.memoryReaderLayer)

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_result(output : @ffi.Js) -> Struct = "SubagentResult"

///|
extern "js" fn ffi_opts_subagent_declaration(
  name : @ffi.Js,
  delegation_id : @ffi.Js,
  target : @ffi.Js,
) -> @ffi.Js =
  #| (name, delegationId, target) => {
  #|   const _o = {};
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (delegationId !== undefined) _o["delegationId"] = delegationId;
  #|   if (target !== undefined) _o["target"] = target;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_worker(declaration : @ffi.Js) -> Refine = "Worker"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_worker_observation(success : Success) -> Union = "WorkerObservation"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_worker_report(success : Success) -> Union = "WorkerReport"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_await_(
  declaration : Declaration,
  worker : SubagentWorker,
  receipt : Receipt,
) -> @ffi.Js = "await"

///|
fn _gen_try_decode_union_19dc8d13(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SubagentProjectionFailure" => {
      let _e : Error = SubagentProjectionFailure::from_raw(_raw)
      Some(_e)
    }
    "WorkerError" => {
      let _e : Error = WorkerError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_cancel(
  declaration : Declaration,
  worker : SubagentWorker,
  receipt : Receipt,
) -> @ffi.Js = "cancel"

///|
fn _gen_try_decode_union_26d45a63(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "JoinedToHost" => {
      let _e : Error = JoinedToHost::from_raw(_raw)
      Some(_e)
    }
    "WorkerError" => {
      let _e : Error = WorkerError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_cancel_tool(
  declaration : Declaration,
) -> SubagentCancelToolOut = "cancelTool"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_delegation_allocation_from_policy(
  policy : SubagentPolicy,
) -> SubagentReservationAmounts = "delegationAllocationFromPolicy"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_delegation_caps_from_policy(
  policy : SubagentPolicy,
) -> SubagentDelegationCaps = "delegationCapsFromPolicy"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_follow_up(
  declaration : Declaration,
  worker : SubagentWorker,
  parameters : SubagentParameters,
  options : @ffi.Js,
) -> @ffi.Js = "followUp"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_follow_up_tool(
  declaration : Declaration,
) -> SubagentFollowUpToolOut = "followUpTool"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_inspect(
  declaration : Declaration,
  worker : SubagentWorker,
) -> @ffi.Js = "inspect"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_inspect_tool(
  declaration : Declaration,
) -> SubagentInspectToolOut = "inspectTool"

///|
extern "js" fn ffi_opts_subagent_options(child : @ffi.Js) -> @ffi.Js =
  #| (child) => {
  #|   const _o = {};
  #|   if (child !== undefined) _o["child"] = child;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_layer(
  delegation : SubagentDelegation,
  model_or_binding : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_subagent_options_2(
  limit : @ffi.Js,
  after : @ffi.Js,
) -> @ffi.Js =
  #| (limit, after) => {
  #|   const _o = {};
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   if (after !== undefined) _o["after"] = after;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_list(
  declaration : Declaration,
  options : @ffi.Js,
) -> @ffi.Js = "list"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_list_tool(
  declaration : Declaration,
) -> SubagentListToolOut = "listTool"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_make(
  name : String,
  options : SubagentOptionsHandle,
) -> SubagentMakeOut = "make"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_observe(
  declaration : SubagentDeclaration,
  worker : SubagentWorker,
  options : @ffi.Js,
) -> @ffi.Js = "observe"

///|
fn _gen_decode_err_worker_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(WorkerError::from_raw(e.cast()))
  }
}

///|
extern "js" fn ffi_opts_subagent_options_3(report_update : @ffi.Js) -> @ffi.Js =
  #| (reportUpdate) => {
  #|   const _o = {};
  #|   if (reportUpdate !== undefined) _o["reportUpdate"] = reportUpdate;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_reporting(
  declaration : Declaration,
  options : @ffi.Js,
) -> SubagentReportingOut = "reporting"

///|
extern "js" fn ffi_opts_subagent_options_4(
  idempotency_key : @ffi.Js,
  budget_scope : @ffi.Js,
  continuation_of : @ffi.Js,
) -> @ffi.Js =
  #| (idempotencyKey, budgetScope, continuationOf) => {
  #|   const _o = {};
  #|   if (idempotencyKey !== undefined) _o["idempotencyKey"] = idempotencyKey;
  #|   if (budgetScope !== undefined) _o["budgetScope"] = budgetScope;
  #|   if (continuationOf !== undefined) _o["continuationOf"] = continuationOf;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_start(
  declaration : Declaration,
  parameters : SubagentParameters,
  options : @ffi.Js,
) -> @ffi.Js = "start"

///|
fn _gen_try_decode_union_b7d892b0(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SubagentPrestartDenied" => {
      let _e : Error = SubagentPrestartDenied::from_raw(_raw)
      Some(_e)
    }
    "SubagentProjectionFailure" => {
      let _e : Error = SubagentProjectionFailure::from_raw(_raw)
      Some(_e)
    }
    "WorkerError" => {
      let _e : Error = WorkerError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_subagent_options_5(budget_scope : @ffi.Js) -> @ffi.Js =
  #| (budgetScope) => {
  #|   const _o = {};
  #|   if (budgetScope !== undefined) _o["budgetScope"] = budgetScope;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_start_tool(
  declaration : Declaration,
  options : @ffi.Js,
) -> SubagentStartToolOut = "startTool"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_stop(
  declaration : SubagentDeclaration,
  worker : SubagentWorker,
  options : @ffi.Js,
) -> @ffi.Js = "stop"

///|
#module("@yielded/agent/subagent")
extern "js" fn ffi_subagent_summary_tool(
  declaration : Declaration,
) -> SubagentSummaryToolOut = "summaryTool"

///|
#module("@yielded/agent/subagent-contract")
extern "js" fn ffi_subagent_contract_get_tool_execution_kind(
  annotations : @ffi.Js,
) -> String = "getToolExecutionKind"

///|
#module("@yielded/agent/subagent-contract")
extern "js" fn ffi_subagent_contract_is_subagent_tool_allowed(
  grant : @ffi.Js,
  depth : Double,
  name : String,
  annotations : @ffi.Js,
) -> Bool = "isSubagentToolAllowed"

///|
#module("@yielded/agent/subagent-contract")
extern "js" fn ffi_subagent_contract_narrow_subagent_grant(
  declared : SubagentGrant,
  inherited : @ffi.Js,
) -> SubagentGrant = "narrowSubagentGrant"

///|
extern "js" fn ffi_svc_subagent_host_start(
  self_ : SubagentHost,
  request : SubagentHostRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.start(request)

///|
fn _gen_try_decode_union_ab44ac0f(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "WorkerError" => {
      let _e : Error = WorkerError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_subagent_host_follow_up(
  self_ : SubagentHost,
  request : SubagentHostRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.followUp(request)

///|
extern "js" fn ffi_svc_subagent_host_inspect(
  self_ : SubagentHost,
  request : SubagentHostRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.inspect(request)

///|
extern "js" fn ffi_svc_subagent_host_summary(
  self_ : SubagentHost,
  request : SubagentHostRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.summary(request)

///|
extern "js" fn ffi_svc_subagent_host_observe(
  self_ : SubagentHost,
  request : SubagentHostRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.observe(request)

///|
extern "js" fn ffi_svc_subagent_host_await_(
  self_ : SubagentHost,
  request : WorkerReceiptRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.await(request)

///|
extern "js" fn ffi_svc_subagent_host_list(
  self_ : SubagentHost,
  request : SubagentHostRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.list(request)

///|
extern "js" fn ffi_svc_subagent_host_stop(
  self_ : SubagentHost,
  request : SubagentHostRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.stop(request)

///|
extern "js" fn ffi_svc_subagent_host_cancel(
  self_ : SubagentHost,
  request : WorkerReceiptRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.cancel(request)

///|
#module("@yielded/agent/subagent-reservations")
extern "js" fn ffi_subagent_reservations_make_budget_reservation_id(
  parent_run_id : String,
  parent_tool_call_id : String,
) -> String = "makeBudgetReservationId"

///|
extern "js" fn ffi_svc_subagent_reservations_register_parent(
  self_ : SubagentReservations,
  parent_run_id : String,
  caps : SubagentDelegationCaps,
) -> @ffi.Js =
  #| (self_, parentRunId, caps) => self_.registerParent(parentRunId, caps)

///|
extern "js" fn ffi_svc_subagent_reservations_reserve(
  self_ : SubagentReservations,
  request : SubagentReservationRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.reserve(request)

///|
fn _gen_try_decode_union_b57d1ac3(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SubagentBudgetExhausted" => {
      let _e : Error = SubagentBudgetExhausted::from_raw(_raw)
      Some(_e)
    }
    "SubagentParentBudgetUnknown" => {
      let _e : Error = SubagentParentBudgetUnknown::from_raw(_raw)
      Some(_e)
    }
    "SubagentReservationConflict" => {
      let _e : Error = SubagentReservationConflict::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_subagent_reservations_observe(
  self_ : SubagentReservations,
  reservation_id : String,
  usage : SubagentObservedUsage,
) -> @ffi.Js =
  #| (self_, reservationId, usage) => self_.observe(reservationId, usage)

///|
extern "js" fn ffi_svc_subagent_reservations_release(
  self_ : SubagentReservations,
  reservation_id : String,
) -> @ffi.Js =
  #| (self_, reservationId) => self_.release(reservationId)

///|
extern "js" fn ffi_svc_subagent_reservations_acquire_child_slot(
  self_ : SubagentReservations,
  parent_run_id : String,
  slots : @ffi.Js,
) -> @ffi.Js =
  #| (self_, parentRunId, slots) => self_.acquireChildSlot(parentRunId, slots)

///|
fn _gen_try_decode_union_c8161fb9(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SubagentBudgetExhausted" => {
      let _e : Error = SubagentBudgetExhausted::from_raw(_raw)
      Some(_e)
    }
    "SubagentParentBudgetUnknown" => {
      let _e : Error = SubagentParentBudgetUnknown::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_subagent_reservations_retire_parent(
  self_ : SubagentReservations,
  parent_run_id : String,
) -> @ffi.Js =
  #| (self_, parentRunId) => self_.retireParent(parentRunId)

///|
extern "js" fn ffi_svc_subagent_reservations_parent_snapshot(
  self_ : SubagentReservations,
  parent_run_id : String,
) -> @ffi.Js =
  #| (self_, parentRunId) => self_.parentSnapshot(parentRunId)

///|
extern "js" fn ffi_subagent_reservations_memory_live() -> @ffi.Js =
  #| () => import("@yielded/agent/subagent-reservations").then((m) => m.SubagentReservationsMemoryLive)

///|
extern "js" fn ffi_opts_submission_ledger_options(
  ready_if_initialized : @ffi.Js,
) -> @ffi.Js =
  #| (readyIfInitialized) => {
  #|   const _o = {};
  #|   if (readyIfInitialized !== undefined) _o["readyIfInitialized"] = readyIfInitialized;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_submission_ledger_admit(
  self_ : SubmissionLedger,
  request : AdmissionRequest,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request, options) => self_.admit(request, options)

///|
fn _gen_try_decode_union_6b16a667(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "AdmissionConflict" => {
      let _e : Error = AdmissionConflict::from_raw(_raw)
      Some(_e)
    }
    "AdmissionPolicyError" => {
      let _e : Error = AdmissionPolicyError::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_submission_ledger_mark_ready(
  self_ : SubmissionLedger,
  request : MarkReadyRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.markReady(request)

///|
extern "js" fn ffi_svc_submission_ledger_lookup(
  self_ : SubmissionLedger,
  request : SubmissionLedgerRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.lookup(request)

///|
extern "js" fn ffi_svc_submission_ledger_resolve_admission(
  self_ : SubmissionLedger,
  request : SubmissionLookupByKey,
) -> @ffi.Js =
  #| (self_, request) => self_.resolveAdmission(request)

///|
extern "js" fn ffi_svc_submission_ledger_select_head(
  self_ : SubmissionLedger,
  request : ClaimRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.selectHead(request)

///|
extern "js" fn ffi_svc_submission_ledger_mark_input_applied(
  self_ : SubmissionLedger,
  request : MarkInputAppliedRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.markInputApplied(request)

///|
fn _gen_try_decode_union_3ff80803(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_submission_ledger_finalize_settlement(
  self_ : SubmissionLedger,
  request : SettlementFinalization,
) -> @ffi.Js =
  #| (self_, request) => self_.finalizeSettlement(request)

///|
fn _gen_try_decode_union_7783a523(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_submission_ledger_request_abort(
  self_ : SubmissionLedger,
  request : AbortCommand,
) -> @ffi.Js =
  #| (self_, request) => self_.requestAbort(request)

///|
fn _gen_try_decode_union_b67f344b(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "JoinedToHost" => {
      let _e : Error = JoinedToHost::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_submission_ledger_read_abort_intent(
  self_ : SubmissionLedger,
  request : AbortIntentRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.readAbortIntent(request)

///|
extern "js" fn ffi_svc_submission_ledger_claim_joining(
  self_ : SubmissionLedger,
  request : ClaimJoiningRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.claimJoining(request)

///|
extern "js" fn ffi_svc_submission_ledger_mark_joined(
  self_ : SubmissionLedger,
  request : MarkJoinedRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.markJoined(request)

///|
extern "js" fn ffi_svc_submission_ledger_revert_joining(
  self_ : SubmissionLedger,
  request : RevertJoiningRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.revertJoining(request)

///|
extern "js" fn ffi_svc_submission_ledger_suspend(
  self_ : SubmissionLedger,
  request : SuspendRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.suspend(request)

///|
fn _gen_try_decode_union_afaef00b(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_submission_ledger_record_approval_decision(
  self_ : SubmissionLedger,
  command : ApprovalDecisionCommand,
) -> @ffi.Js =
  #| (self_, command) => self_.recordApprovalDecision(command)

///|
fn _gen_try_decode_union_0ff20026(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ApprovalConflict" => {
      let _e : Error = ApprovalConflict::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_submission_ledger_mark_unknown(
  self_ : SubmissionLedger,
  request : MarkUnknownRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.markUnknown(request)

///|
extern "js" fn ffi_svc_submission_ledger_record_unknown_resolution(
  self_ : SubmissionLedger,
  command : UnknownResolutionCommand,
) -> @ffi.Js =
  #| (self_, command) => self_.recordUnknownResolution(command)

///|
fn _gen_try_decode_union_f4d755c7(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "SettlementConflict" => {
      let _e : Error = SettlementConflict::from_raw(_raw)
      Some(_e)
    }
    "UnknownResolutionConflict" => {
      let _e : Error = UnknownResolutionConflict::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_submission_ledger_record_child_settled(
  self_ : SubmissionLedger,
  request : ChildSettledNotification,
) -> @ffi.Js =
  #| (self_, request) => self_.recordChildSettled(request)

///|
extern "js" fn ffi_svc_submission_ledger_reserve_child_budget(
  self_ : SubmissionLedger,
  request : ChildBudgetReservationRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.reserveChildBudget(request)

///|
fn _gen_try_decode_union_39c2a6c0(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ChildReservationConflict" => {
      let _e : Error = ChildReservationConflict::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_submission_ledger_attach_child_to_reservation(
  self_ : SubmissionLedger,
  request : AttachChildToReservationRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.attachChildToReservation(request)

///|
extern "js" fn ffi_svc_submission_ledger_begin_child_budget_release(
  self_ : SubmissionLedger,
  request : BeginChildBudgetReleaseRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.beginChildBudgetRelease(request)

///|
fn _gen_try_decode_union_39990320(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ChildReservationConflict" => {
      let _e : Error = ChildReservationConflict::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_submission_ledger_release_child_budget(
  self_ : SubmissionLedger,
  request : ReleaseChildBudgetRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.releaseChildBudget(request)

///|
extern "js" fn ffi_svc_submission_ledger_load_recovery_snapshot(
  self_ : SubmissionLedger,
  request : RecoverySnapshotRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.loadRecoverySnapshot(request)

///|
#module("@yielded/agent/submission-ledger")
extern "js" fn ffi_submission_ledger_approval_decisions_cover(
  tool_call_ids : @ffi.Js,
  decision_for : (@ffi.Js) -> @ffi.Js,
) -> Bool = "approvalDecisionsCover"

///|
#module("@yielded/agent/submission-ledger")
extern "js" fn ffi_submission_ledger_settlement_failure_from_record(
  record : RecordEnvelope,
) -> @ffi.Js = "settlementFailureFromRecord"

///|
#module("@yielded/agent/submission-ledger")
extern "js" fn ffi_submission_ledger_submission_abort_batch_id(
  submission_id : String,
) -> String = "submissionAbortBatchId"

///|
#module("@yielded/agent/submission-ledger")
extern "js" fn ffi_submission_ledger_submission_abort_record_id(
  submission_id : String,
) -> String = "submissionAbortRecordId"

///|
#module("@yielded/agent/submission-ledger")
extern "js" fn ffi_submission_ledger_submission_input_batch_id(
  submission_id : String,
) -> String = "submissionInputBatchId"

///|
#module("@yielded/agent/submission-ledger")
extern "js" fn ffi_submission_ledger_submission_input_record_id(
  submission_id : String,
) -> String = "submissionInputRecordId"

///|
#module("@yielded/agent/submission-ledger")
extern "js" fn ffi_submission_ledger_submission_settlement_batch_id(
  submission_id : String,
) -> String = "submissionSettlementBatchId"

///|
#module("@yielded/agent/submission-ledger")
extern "js" fn ffi_submission_ledger_submission_settlement_id(
  submission_id : String,
) -> String = "submissionSettlementId"

///|
#module("@yielded/agent/submission-ledger")
extern "js" fn ffi_submission_ledger_submission_settlement_record_id(
  submission_id : String,
) -> String = "submissionSettlementRecordId"

///|
#module("@yielded/agent/submission-ledger")
extern "js" fn ffi_submission_ledger_unknown_resolution_kind(
  resolution : SubmissionLedgerResolution,
) -> String = "unknownResolutionKind"

///|
#module("@yielded/agent/submission-ledger")
extern "js" fn ffi_submission_ledger_unknown_resolution_matches_result(
  resolution : SubmissionLedgerResolution,
  result : ToolCallSettled,
) -> Bool = "unknownResolutionMatchesResult"

///|
#module("@yielded/agent/submission-ledger")
extern "js" fn ffi_submission_ledger_worker_terminal_from_record(
  submission : SubmissionSnapshot,
  record : RecordEnvelope,
) -> @ffi.Js = "workerTerminalFromRecord"

///|
extern "js" fn ffi_opts_subscription_store_policy(
  replay_horizon_millis : @ffi.Js,
  completed_retention_millis : @ffi.Js,
  max_tombstones : @ffi.Js,
) -> @ffi.Js =
  #| (replayHorizonMillis, completedRetentionMillis, maxTombstones) => {
  #|   const _o = {};
  #|   if (replayHorizonMillis !== undefined) _o["replayHorizonMillis"] = replayHorizonMillis;
  #|   if (completedRetentionMillis !== undefined) _o["completedRetentionMillis"] = completedRetentionMillis;
  #|   if (maxTombstones !== undefined) _o["maxTombstones"] = maxTombstones;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_subscription_store_compact(
  self_ : SubscriptionStore,
  now_millis : Double,
  policy : @ffi.Js,
  limit : Double,
) -> @ffi.Js =
  #| (self_, nowMillis, policy, limit) => self_.compact(nowMillis, policy, limit)

///|
fn _gen_try_decode_union_13a2fe88(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SubscriptionError" => {
      let _e : Error = SubscriptionError::from_raw(_raw)
      Some(_e)
    }
    "SubscriptionFailpointError" => {
      let _e : Error = SubscriptionFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_subscription_store_cursors(
  events : @ffi.Js,
  deliveries : @ffi.Js,
  recovery : @ffi.Js,
) -> @ffi.Js =
  #| (events, deliveries, recovery) => {
  #|   const _o = {};
  #|   if (events !== undefined) _o["events"] = events;
  #|   if (deliveries !== undefined) _o["deliveries"] = deliveries;
  #|   if (recovery !== undefined) _o["recovery"] = recovery;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_subscription_store_advance_scan_cursors(
  self_ : SubscriptionStore,
  cursors : @ffi.Js,
) -> @ffi.Js =
  #| (self_, cursors) => self_.advanceScanCursors(cursors)

///|
extern "js" fn ffi_svc_subscription_store_register(
  self_ : SubscriptionStore,
  record : SubscriptionStoreRecord,
  limits : SubscriptionStoreLimits,
) -> @ffi.Js =
  #| (self_, record, limits) => self_.register(record, limits)

///|
extern "js" fn ffi_opts_subscription_store_key(
  partition : @ffi.Js,
  owner_id : @ffi.Js,
  subscription_id : @ffi.Js,
) -> @ffi.Js =
  #| (partition, ownerId, subscriptionId) => {
  #|   const _o = {};
  #|   if (partition !== undefined) _o["partition"] = partition;
  #|   if (ownerId !== undefined) _o["ownerId"] = ownerId;
  #|   if (subscriptionId !== undefined) _o["subscriptionId"] = subscriptionId;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_subscription_store_get(
  self_ : SubscriptionStore,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.get(key)

///|
extern "js" fn ffi_svc_subscription_store_list(
  self_ : SubscriptionStore,
  owner_id : String,
  after : Double,
  limit : Double,
) -> @ffi.Js =
  #| (self_, ownerId, after, limit) => self_.list(ownerId, after, limit)

///|
extern "js" fn ffi_svc_subscription_store_change(
  self_ : SubscriptionStore,
  key : @ffi.Js,
  expected_revision : Double,
  change : SubscriptionStoreChange,
  limits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, expectedRevision, change, limits) => self_.change(key, expectedRevision, change, limits)

///|
extern "js" fn ffi_svc_subscription_store_cancel(
  self_ : SubscriptionStore,
  key : @ffi.Js,
  expected_revision : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, expectedRevision) => self_.cancel(key, expectedRevision)

///|
extern "js" fn ffi_svc_subscription_store_accept(
  self_ : SubscriptionStore,
  event : SubscriptionStoreEvent,
  limits : SubscriptionStoreLimits,
) -> @ffi.Js =
  #| (self_, event, limits) => self_.accept(event, limits)

///|
extern "js" fn ffi_svc_subscription_store_event(
  self_ : SubscriptionStore,
  event_id : String,
) -> @ffi.Js =
  #| (self_, eventId) => self_.event(eventId)

///|
extern "js" fn ffi_svc_subscription_store_pending_events(
  self_ : SubscriptionStore,
  now_millis : Double,
  after : String,
  limit : Double,
) -> @ffi.Js =
  #| (self_, nowMillis, after, limit) => self_.pendingEvents(nowMillis, after, limit)

///|
extern "js" fn ffi_svc_subscription_store_candidates(
  self_ : SubscriptionStore,
  event : SubscriptionStoreEvent,
  limit : Double,
) -> @ffi.Js =
  #| (self_, event, limit) => self_.candidates(event, limit)

///|
extern "js" fn ffi_svc_subscription_store_select(
  self_ : SubscriptionStore,
  event : SubscriptionStoreEvent,
  deliveries : @ffi.Js,
  cursor : Double,
  complete : Bool,
  now_millis : Double,
  limits : SubscriptionStoreLimits,
) -> @ffi.Js =
  #| (self_, event, deliveries, cursor, complete, nowMillis, limits) => self_.select(event, deliveries, cursor, complete, nowMillis, limits)

///|
extern "js" fn ffi_svc_subscription_store_catch_up(
  self_ : SubscriptionStore,
  event : SubscriptionStoreEvent,
  delivery : SubscriptionStoreDelivery,
  now_millis : Double,
  limits : SubscriptionStoreLimits,
) -> @ffi.Js =
  #| (self_, event, delivery, nowMillis, limits) => self_.catchUp(event, delivery, nowMillis, limits)

///|
extern "js" fn ffi_svc_subscription_store_defer_event(
  self_ : SubscriptionStore,
  event_id : String,
  next_attempt_at_millis : Double,
  code : @ffi.Js,
) -> @ffi.Js =
  #| (self_, eventId, nextAttemptAtMillis, code) => self_.deferEvent(eventId, nextAttemptAtMillis, code)

///|
extern "js" fn ffi_opts_subscription_store_key_2(
  subscription : @ffi.Js,
  event_id : @ffi.Js,
) -> @ffi.Js =
  #| (subscription, eventId) => {
  #|   const _o = {};
  #|   if (subscription !== undefined) _o["subscription"] = subscription;
  #|   if (eventId !== undefined) _o["eventId"] = eventId;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_subscription_store_delivery(
  self_ : SubscriptionStore,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.delivery(key)

///|
extern "js" fn ffi_svc_subscription_store_pending_deliveries(
  self_ : SubscriptionStore,
  now_millis : Double,
  after : String,
  limit : Double,
) -> @ffi.Js =
  #| (self_, nowMillis, after, limit) => self_.pendingDeliveries(nowMillis, after, limit)

///|
extern "js" fn ffi_svc_subscription_store_list_deliveries(
  self_ : SubscriptionStore,
  key : @ffi.Js,
  after : String,
  limit : Double,
) -> @ffi.Js =
  #| (self_, key, after, limit) => self_.listDeliveries(key, after, limit)

///|
extern "js" fn ffi_svc_subscription_store_change_delivery(
  self_ : SubscriptionStore,
  key : @ffi.Js,
  delivery_id : String,
  change : SubscriptionStoreChange,
  limits : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, deliveryId, change, limits) => self_.changeDelivery(key, deliveryId, change, limits)

///|
extern "js" fn ffi_svc_subscription_store_recovering(
  self_ : SubscriptionStore,
  now_millis : Double,
  after : Double,
  limit : Double,
) -> @ffi.Js =
  #| (self_, nowMillis, after, limit) => self_.recovering(nowMillis, after, limit)

///|
extern "js" fn ffi_opts_subscription_store_recovery(
  attempts : @ffi.Js,
  next_attempt_at_millis : @ffi.Js,
  last_failure : @ffi.Js,
) -> @ffi.Js =
  #| (attempts, nextAttemptAtMillis, lastFailure) => {
  #|   const _o = {};
  #|   if (attempts !== undefined) _o["attempts"] = attempts;
  #|   if (nextAttemptAtMillis !== undefined) _o["nextAttemptAtMillis"] = nextAttemptAtMillis;
  #|   if (lastFailure !== undefined) _o["lastFailure"] = lastFailure;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_subscription_store_defer_recovery(
  self_ : SubscriptionStore,
  key : @ffi.Js,
  expected_revision : Double,
  recovery : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, expectedRevision, recovery) => self_.deferRecovery(key, expectedRevision, recovery)

///|
extern "js" fn ffi_opts_subscription_authorizer_scope(
  partition : @ffi.Js,
  owner_id : @ffi.Js,
  principal : @ffi.Js,
) -> @ffi.Js =
  #| (partition, ownerId, principal) => {
  #|   const _o = {};
  #|   if (partition !== undefined) _o["partition"] = partition;
  #|   if (ownerId !== undefined) _o["ownerId"] = ownerId;
  #|   if (principal !== undefined) _o["principal"] = principal;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_subscription_authorizer_manage(
  self_ : SubscriptionAuthorizer,
  operation : String,
  scope : @ffi.Js,
  configuration : @ffi.Js,
) -> @ffi.Js =
  #| (self_, operation, scope, configuration) => self_.manage(operation, scope, configuration)

///|
extern "js" fn ffi_opts_subscription_authorizer_partition(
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
extern "js" fn ffi_opts_subscription_authorizer_source(
  name : @ffi.Js,
  version : @ffi.Js,
) -> @ffi.Js =
  #| (name, version) => {
  #|   const _o = {};
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (version !== undefined) _o["version"] = version;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_subscription_authorizer_intake(
  self_ : SubscriptionAuthorizer,
  partition : @ffi.Js,
  source : @ffi.Js,
  principal : String,
) -> @ffi.Js =
  #| (self_, partition, source, principal) => self_.intake(partition, source, principal)

///|
extern "js" fn ffi_svc_subscription_authorizer_reconcile(
  self_ : SubscriptionAuthorizer,
  subscription : SubscriptionAuthorizerSubscription,
) -> @ffi.Js =
  #| (self_, subscription) => self_.reconcile(subscription)

///|
extern "js" fn ffi_svc_subscription_authorizer_prepare(
  self_ : SubscriptionAuthorizer,
  subscription : SubscriptionAuthorizerSubscription,
  event : SubscriptionAuthorizerEvent,
) -> @ffi.Js =
  #| (self_, subscription, event) => self_.prepare(subscription, event)

///|
#module("@yielded/agent/subscription")
extern "js" fn ffi_subscription_key_string(key : @ffi.Js) -> String = "subscriptionKeyString"

///|
#module("@yielded/agent/subscription")
extern "js" fn ffi_subscription_delivery_key_string(key : @ffi.Js) -> String = "subscriptionDeliveryKeyString"

///|
#module("@yielded/agent/subscription-input")
extern "js" fn ffi_subscription_input_resolve_subscription_input(
  bindings : @ffi.Js,
  configuration : SubscriptionInputConfiguration,
) -> @ffi.Js = "resolveSubscriptionInput"

///|
#module("@yielded/agent/subscription-input")
extern "js" fn ffi_subscription_input_make_subscription_input_binding(
  options : SubscriptionInputOptionsHandle,
) -> @ffi.Js = "makeSubscriptionInputBinding"

///|
#module("@yielded/agent/subscription-transition")
extern "js" fn ffi_subscription_transition_same_source_partition(
  left : @ffi.Js,
  right : SubscriptionTransitionRight,
) -> Bool = "sameSourcePartition"

///|
#module("@yielded/agent/subscription-transition")
extern "js" fn ffi_subscription_transition_same_accepted_event_identity(
  left : SubscriptionTransitionLeft,
  right : SubscriptionTransitionRight,
) -> Bool = "sameAcceptedEventIdentity"

///|
#module("@yielded/agent/subscription-transition")
extern "js" fn ffi_subscription_transition_subscription_matches_event(
  subscription : SubscriptionTransitionSubscription,
  event : SubscriptionTransitionEvent,
) -> Bool = "subscriptionMatchesEvent"

///|
#module("@yielded/agent/subscription-transition")
extern "js" fn ffi_subscription_transition_subscription_uses_capacity(
  subscription : SubscriptionTransitionSubscription,
  now_millis : Double,
) -> Bool = "subscriptionUsesCapacity"

///|
#module("@yielded/agent/subscription-transition")
extern "js" fn ffi_subscription_transition_subscription_delivery_uses_capacity(
  delivery : SubscriptionTransitionDelivery,
) -> Bool = "subscriptionDeliveryUsesCapacity"

///|
#module("@yielded/agent/subscription-transition")
extern "js" fn ffi_subscription_transition_subscription_can_select(
  subscription : SubscriptionTransitionSubscription,
  event : SubscriptionTransitionEvent,
  now_millis : Double,
  bypass_cutoff : Bool,
) -> Bool = "subscriptionCanSelect"

///|
#module("@yielded/agent/subscription-transition")
extern "js" fn ffi_subscription_transition_subscription_delivery_can_select(
  delivery : SubscriptionTransitionDelivery,
  subscription : SubscriptionTransitionSubscription,
  event : SubscriptionTransitionEvent,
) -> Bool = "subscriptionDeliveryCanSelect"

///|
#module("@yielded/agent/subscription-transition")
extern "js" fn ffi_subscription_transition_same_subscription_delivery(
  left : SubscriptionTransitionLeft,
  right : SubscriptionTransitionRight,
) -> Bool = "sameSubscriptionDelivery"

///|
#module("@yielded/agent/subscription-transition")
extern "js" fn ffi_subscription_transition_apply_subscription_delivery_change(
  existing : SubscriptionTransitionExisting,
  subscription : SubscriptionTransitionSubscription,
  delivery_id : String,
  change : SubscriptionTransitionChange,
) -> @ffi.Js = "applySubscriptionDeliveryChange"

///|
#module("@yielded/agent/subscription-transition")
extern "js" fn ffi_subscription_transition_apply_subscription_change(
  existing : SubscriptionTransitionExisting,
  expected_revision : Double,
  change : SubscriptionTransitionChange,
) -> @ffi.Js = "applySubscriptionChange"

///|
#module("@yielded/agent/subscription-transition")
extern "js" fn ffi_subscription_transition_validate_event_retention(
  event : SubscriptionTransitionEvent,
  limits : SubscriptionTransitionLimits,
  now_millis : Double,
) -> @ffi.Js = "validateEventRetention"

///|
extern "js" fn ffi_svc_subscriptions_recover_subscription(
  self_ : Subscriptions,
  scope : @ffi.Js,
  key : SubscriptionsKey,
  expected_revision : Double,
) -> @ffi.Js =
  #| (self_, scope, key, expectedRevision) => self_.recoverSubscription(scope, key, expectedRevision)

///|
extern "js" fn ffi_svc_subscriptions_get_subscription(
  self_ : Subscriptions,
  scope : @ffi.Js,
  key : SubscriptionsKey,
) -> @ffi.Js =
  #| (self_, scope, key) => self_.getSubscription(scope, key)

///|
extern "js" fn ffi_svc_subscriptions_subscribe(
  self_ : Subscriptions,
  scope : @ffi.Js,
  options : SubscribeOptions,
) -> @ffi.Js =
  #| (self_, scope, options) => self_.subscribe(scope, options)

///|
fn _gen_try_decode_union_07adc691(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SubscriptionSourceError" => {
      let _e : Error = SubscriptionSourceError::from_raw(_raw)
      Some(_e)
    }
    "SubscriptionError" => {
      let _e : Error = SubscriptionError::from_raw(_raw)
      Some(_e)
    }
    "SubscriptionFailpointError" => {
      let _e : Error = SubscriptionFailpointError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_subscriptions_update_subscription(
  self_ : Subscriptions,
  scope : @ffi.Js,
  key : SubscriptionsKey,
  expected_revision : Double,
  options : SubscriptionsOptionsHandle,
) -> @ffi.Js =
  #| (self_, scope, key, expectedRevision, options) => self_.updateSubscription(scope, key, expectedRevision, options)

///|
extern "js" fn ffi_svc_subscriptions_pause_subscription(
  self_ : Subscriptions,
  scope : @ffi.Js,
  key : SubscriptionsKey,
  expected_revision : Double,
) -> @ffi.Js =
  #| (self_, scope, key, expectedRevision) => self_.pauseSubscription(scope, key, expectedRevision)

///|
extern "js" fn ffi_svc_subscriptions_resume_subscription(
  self_ : Subscriptions,
  scope : @ffi.Js,
  key : SubscriptionsKey,
  expected_revision : Double,
) -> @ffi.Js =
  #| (self_, scope, key, expectedRevision) => self_.resumeSubscription(scope, key, expectedRevision)

///|
extern "js" fn ffi_svc_subscriptions_list_subscriptions(
  self_ : Subscriptions,
  scope : @ffi.Js,
  after : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, scope, after, limit) => self_.listSubscriptions(scope, after, limit)

///|
extern "js" fn ffi_svc_subscriptions_recover_delivery(
  self_ : Subscriptions,
  scope : @ffi.Js,
  key : @ffi.Js,
  expected_generation : Double,
) -> @ffi.Js =
  #| (self_, scope, key, expectedGeneration) => self_.recoverDelivery(scope, key, expectedGeneration)

///|
extern "js" fn ffi_svc_subscriptions_cancel_subscription(
  self_ : Subscriptions,
  scope : @ffi.Js,
  key : SubscriptionsKey,
  expected_revision : @ffi.Js,
) -> @ffi.Js =
  #| (self_, scope, key, expectedRevision) => self_.cancelSubscription(scope, key, expectedRevision)

///|
extern "js" fn ffi_svc_subscriptions_list_deliveries(
  self_ : Subscriptions,
  scope : @ffi.Js,
  key : SubscriptionsKey,
  after : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (self_, scope, key, after, limit) => self_.listDeliveries(scope, key, after, limit)

///|
extern "js" fn ffi_svc_subscription_intake_accept(
  self_ : SubscriptionIntake,
  principal : String,
  source : @ffi.Js,
  payload : @ffi.Js,
) -> @ffi.Js =
  #| (self_, principal, source, payload) => self_.accept(principal, source, payload)

///|
extern "js" fn ffi_svc_subscription_intake_status(
  self_ : SubscriptionIntake,
  principal : String,
  source : @ffi.Js,
  event_id : String,
) -> @ffi.Js =
  #| (self_, principal, source, eventId) => self_.status(principal, source, eventId)

///|
extern "js" fn ffi_svc_subscription_driver_process_delivery(
  self_ : SubscriptionDriver,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key) => self_.processDelivery(key)

///|
extern "js" fn ffi_svc_durable_runtime_failpoint_test_control_set_handler(
  self_ : DurableRuntimeFailpointTestControl,
  handler : DurableRuntimeFailpointHandler,
) -> @ffi.Js =
  #| (self_, handler) => self_.setHandler(handler)

///|
#module("@yielded/agent/testing/message-delivery-store-conformance")
extern "js" fn ffi_message_delivery_store_conformance_make_message_delivery_fixture(
  message_id : @ffi.Js,
  owner : @ffi.Js,
  text : @ffi.Js,
) -> @ffi.Js = "makeMessageDeliveryFixture"

///|
fn _gen_try_decode_union_f5ac9a4e(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "DigestError" => {
      let _e : Error = DigestError::from_raw(_raw)
      Some(_e)
    }
    "MessageDeliveryError" => {
      let _e : Error = MessageDeliveryError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent/testing/message-delivery-store-conformance")
extern "js" fn ffi_message_delivery_store_conformance_make_worker_update_delivery_fixture(
  id : String,
) -> @ffi.Js = "makeWorkerUpdateDeliveryFixture"

///|
extern "js" fn ffi_opts_thread_store_conformance_request(
  thread_id : @ffi.Js,
) -> @ffi.Js =
  #| (threadId) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/testing/thread-store-conformance")
extern "js" fn ffi_thread_store_conformance_read_test_thread(
  store : ThreadStoreConformanceStore,
  request : @ffi.Js,
) -> @ffi.Js = "readTestThread"

///|
extern "js" fn ffi_svc_store_create(
  self_ : Store,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.create(threadId)

///|
fn _gen_try_decode_union_45c5fb73(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadLimitExceeded" => {
      let _e : Error = ThreadLimitExceeded::from_raw(_raw)
      Some(_e)
    }
    "ThreadOwnershipError" => {
      let _e : Error = ThreadOwnershipError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_store_append(
  self_ : Store,
  thread_id : String,
  message : ThreadAppend,
) -> @ffi.Js =
  #| (self_, threadId, message) => self_.append(threadId, message)

///|
fn _gen_try_decode_union_c5d274b2(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadEncodingError" => {
      let _e : Error = ThreadEncodingError::from_raw(_raw)
      Some(_e)
    }
    "ThreadLimitExceeded" => {
      let _e : Error = ThreadLimitExceeded::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotFound" => {
      let _e : Error = ThreadNotFound::from_raw(_raw)
      Some(_e)
    }
    "ThreadOwnershipError" => {
      let _e : Error = ThreadOwnershipError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_store_record_history(
  self_ : Store,
  thread_id : String,
  run_id : String,
  history : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, runId, history) => self_.recordHistory(threadId, runId, history)

///|
fn _gen_try_decode_union_657dd41c(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadNotFound" => {
      let _e : Error = ThreadNotFound::from_raw(_raw)
      Some(_e)
    }
    "ThreadLimitExceeded" => {
      let _e : Error = ThreadLimitExceeded::from_raw(_raw)
      Some(_e)
    }
    "ThreadHistoryDiverged" => {
      let _e : Error = ThreadHistoryDiverged::from_raw(_raw)
      Some(_e)
    }
    "ThreadEncodingError" => {
      let _e : Error = ThreadEncodingError::from_raw(_raw)
      Some(_e)
    }
    "ThreadOwnershipError" => {
      let _e : Error = ThreadOwnershipError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_store_snapshot(
  self_ : Store,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.snapshot(threadId)

///|
extern "js" fn ffi_svc_store_export_(
  self_ : Store,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.export(threadId)

///|
extern "js" fn ffi_thread_layer_memory() -> @ffi.Js =
  #| () => import("@yielded/agent/thread").then((m) => m.layerMemory)

///|
#module("@yielded/agent/thread")
extern "js" fn ffi_thread_to_prompt(snapshot : Thread) -> @ffi.Js = "toPrompt"

///|
extern "js" fn ffi_opts_thread_context_history_options(
  max_records : @ffi.Js,
  timeout_millis : @ffi.Js,
) -> @ffi.Js =
  #| (maxRecords, timeoutMillis) => {
  #|   const _o = {};
  #|   if (maxRecords !== undefined) _o["maxRecords"] = maxRecords;
  #|   if (timeoutMillis !== undefined) _o["timeoutMillis"] = timeoutMillis;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/thread-context-history")
extern "js" fn ffi_thread_context_history_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("@yielded/agent/thread-context-history-projection")
extern "js" fn ffi_thread_context_history_projection_project(
  envelope : CanonicalRecordEnvelope,
) -> @ffi.Js = "project"

///|
#module("@yielded/agent/thread-context-history-projection")
extern "js" fn ffi_thread_context_history_projection_normalize_text(
  text : String,
) -> String = "normalizeText"

///|
#module("@yielded/agent/thread-context-history-projection")
extern "js" fn ffi_thread_context_history_projection_normalize_query(
  query : String,
) -> @ffi.Js = "normalizeQuery"

///|
#module("@yielded/agent/thread-context-history-projection")
extern "js" fn ffi_thread_context_history_projection_match_text(
  text : String,
  normalized_query : String,
) -> @ffi.Js = "matchText"

///|
#module("@yielded/agent/thread-context-history-projection")
extern "js" fn ffi_thread_context_history_projection_window_id_for(
  evidence : ContextHistoryEvidence,
  boundaries : @ffi.Js,
) -> String = "windowIdFor"

///|
extern "js" fn ffi_opts_thread_history_request(
  thread_id : @ffi.Js,
  run_id : @ffi.Js,
) -> @ffi.Js =
  #| (threadId, runId) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (runId !== undefined) _o["runId"] = runId;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_thread_history_open_(
  self_ : ThreadHistory,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.open(request)

///|
extern "js" fn ffi_svc_thread_history_load(
  self_ : ThreadHistory,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.load(threadId)

///|
extern "js" fn ffi_thread_history_layer() -> @ffi.Js =
  #| () => import("@yielded/agent/thread-history").then((m) => m.layer)

///|
extern "js" fn ffi_svc_thread_delivery_import_reader_admission(
  self_ : ThreadDeliveryImportReader,
  thread_id : String,
  submission_id : String,
) -> @ffi.Js =
  #| (self_, threadId, submissionId) => self_.admission(threadId, submissionId)

///|
extern "js" fn ffi_svc_thread_delivery_import_reader_record(
  self_ : ThreadDeliveryImportReader,
  thread_id : String,
  record_id : String,
) -> @ffi.Js =
  #| (self_, threadId, recordId) => self_.record(threadId, recordId)

///|
extern "js" fn ffi_svc_thread_import_import_(
  self_ : ThreadImport,
  pages : @ffi.Js,
) -> @ffi.Js =
  #| (self_, pages) => self_.import(pages)

///|
fn _gen_try_decode_union_4ebe3a3e(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadImportRejected" => {
      let _e : Error = ThreadImportRejected::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_thread_import_reader_read(
  self_ : ThreadImportReader,
  request : ThreadImportReaderRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.read(request)

///|
extern "js" fn ffi_svc_thread_import_reader_delivery(
  self_ : ThreadImportReader,
  message_id : String,
) -> @ffi.Js =
  #| (self_, messageId) => self_.delivery(messageId)

///|
extern "js" fn ffi_svc_thread_import_reader_record(
  self_ : ThreadImportReader,
  id : String,
) -> @ffi.Js =
  #| (self_, id) => self_.record(id)

///|
extern "js" fn ffi_svc_thread_import_reader_admission(
  self_ : ThreadImportReader,
  id : String,
) -> @ffi.Js =
  #| (self_, id) => self_.admission(id)

///|
extern "js" fn ffi_svc_thread_import_reader_run_owner(
  self_ : ThreadImportReader,
  id : String,
) -> @ffi.Js =
  #| (self_, id) => self_.runOwner(id)

///|
extern "js" fn ffi_svc_thread_import_reader_run_records(
  self_ : ThreadImportReader,
  id : String,
) -> @ffi.Js =
  #| (self_, id) => self_.runRecords(id)

///|
extern "js" fn ffi_svc_thread_import_reader_execution(
  self_ : ThreadImportReader,
  id : String,
) -> @ffi.Js =
  #| (self_, id) => self_.execution(id)

///|
extern "js" fn ffi_svc_thread_import_reader_commands(
  self_ : ThreadImportReader,
  id : String,
) -> @ffi.Js =
  #| (self_, id) => self_.commands(id)

///|
extern "js" fn ffi_svc_thread_import_reader_has_agent(
  self_ : ThreadImportReader,
  id : String,
) -> @ffi.Js =
  #| (self_, id) => self_.hasAgent(id)

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_capture_import_source(
  pages : @ffi.Js,
  use_ : ThreadImportUse,
) -> @ffi.Js = "captureImportSource"

///|
fn _gen_try_decode_union_829d04a4(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadImportRejected" => {
      let _e : Error = ThreadImportRejected::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_thread_import_state(
  sequence : @ffi.Js,
  ended : @ffi.Js,
  cursor : @ffi.Js,
  counts : @ffi.Js,
) -> @ffi.Js =
  #| (sequence, ended, cursor, counts) => {
  #|   const _o = {};
  #|   if (sequence !== undefined) _o["sequence"] = sequence;
  #|   if (ended !== undefined) _o["ended"] = ended;
  #|   if (cursor !== undefined) _o["cursor"] = cursor;
  #|   if (counts !== undefined) _o["counts"] = counts;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_finish_thread_import(
  state : @ffi.Js,
) -> @ffi.Js = "finishThreadImport"

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_invalid_thread_archive(
  message : String,
  thread_id : @ffi.Js,
) -> @ffi.Js = "invalidThreadArchive"

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_make_thread_import_progress() -> ThreadImportProgress = "makeThreadImportProgress"

///|
extern "js" fn ffi_opts_thread_import_options(
  verification : @ffi.Js,
) -> @ffi.Js =
  #| (verification) => {
  #|   const _o = {};
  #|   if (verification !== undefined) _o["verification"] = verification;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_prepare_import_page(
  state : @ffi.Js,
  input : ThreadImportInput,
  options : @ffi.Js,
) -> @ffi.Js = "prepareImportPage"

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_rebuild_closed_submission(
  admission : ThreadAdmission,
) -> @ffi.Js = "rebuildClosedSubmission"

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_rebuild_imported_submission(
  admission : ThreadAdmission,
) -> @ffi.Js = "rebuildImportedSubmission"

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_reencode_thread(source : @ffi.Js) -> @ffi.Js = "reencodeThread"

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_validate_closed_run(
  thread_id : String,
  run_id : String,
) -> @ffi.Js = "validateClosedRun"

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_validate_imported_execution(
  thread_id : String,
  checkpoint : ExecutionCheckpoint,
  tail_sequence : Double,
) -> @ffi.Js = "validateImportedExecution"

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_validate_imported_run_execution(
  thread_id : String,
  run_id : String,
  tail_sequence : Double,
) -> @ffi.Js = "validateImportedRunExecution"

///|
extern "js" fn ffi_opts_thread_import_admission(
  submission_id : @ffi.Js,
  queue_sequence : @ffi.Js,
  thread_id : @ffi.Js,
) -> @ffi.Js =
  #| (submissionId, queueSequence, threadId) => {
  #|   const _o = {};
  #|   if (submissionId !== undefined) _o["submissionId"] = submissionId;
  #|   if (queueSequence !== undefined) _o["queueSequence"] = queueSequence;
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_verify_imported_input_order(
  admission : @ffi.Js,
) -> @ffi.Js = "verifyImportedInputOrder"

///|
#module("@yielded/agent/thread-import")
extern "js" fn ffi_thread_import_verify_imported_references(
  entry : CanonicalRecordEnvelope,
) -> @ffi.Js = "verifyImportedReferences"

///|
#module("@yielded/agent/thread-invariants")
extern "js" fn ffi_thread_invariants_verify_thread_invariants(
  input : ThreadInvariantInput,
) -> @ffi.Js = "verifyThreadInvariants"

///|
fn _gen_try_decode_union_8cd10d78(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_thread_projection_maintenance_apply_committed(
  self_ : ThreadProjectionMaintenance,
  request : AppendRequest,
  result : AppendResult,
) -> @ffi.Js =
  #| (self_, request, result) => self_.applyCommitted(request, result)

///|
extern "js" fn ffi_svc_thread_reader_read_execution(
  self_ : ThreadReader,
  request : ExecutionRead,
) -> @ffi.Js =
  #| (self_, request) => self_.readExecution(request)

///|
extern "js" fn ffi_svc_thread_reader_read(
  self_ : ThreadReader,
  request : ThreadReaderRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.read(request)

///|
fn _gen_try_decode_union_860e07ae_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(
      @Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_860e07ae),
    )
  }
}

///|
extern "js" fn ffi_opts_thread_reader_request(
  thread_id : @ffi.Js,
  after_sequence : @ffi.Js,
  limit : @ffi.Js,
  through_sequence : @ffi.Js,
) -> @ffi.Js =
  #| (threadId, afterSequence, limit, throughSequence) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (afterSequence !== undefined) _o["afterSequence"] = afterSequence;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   if (throughSequence !== undefined) _o["throughSequence"] = throughSequence;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_thread_reader_read_prompt(
  self_ : ThreadReader,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.readPrompt(request)

///|
extern "js" fn ffi_svc_thread_reader_observe(
  self_ : ThreadReader,
  request : ThreadObservation,
) -> @ffi.Js =
  #| (self_, request) => self_.observe(request)

///|
extern "js" fn ffi_svc_thread_reader_export_(
  self_ : ThreadReader,
  request : ThreadExportRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.export(request)

///|
fn _gen_try_decode_union_3dd15bd5(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadExportRejected" => {
      let _e : Error = ThreadExportRejected::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_thread_reader_inspect_tail(
  self_ : ThreadReader,
  request : ThreadTailRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.inspectTail(request)

///|
extern "js" fn ffi_svc_thread_reader_read_identity(
  self_ : ThreadReader,
  request : ThreadIdentityRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.readIdentity(request)

///|
extern "js" fn ffi_opts_thread_reader_request_2(
  thread_id : @ffi.Js,
  record_id : @ffi.Js,
) -> @ffi.Js =
  #| (threadId, recordId) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (recordId !== undefined) _o["recordId"] = recordId;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/thread-reader")
extern "js" fn ffi_thread_reader_get_record(request : @ffi.Js) -> @ffi.Js = "getRecord"

///|
#module("@yielded/agent/thread-reader")
extern "js" fn ffi_thread_reader_get_run_input(request : @ffi.Js) -> @ffi.Js = "getRunInput"

///|
extern "js" fn ffi_opts_thread_reader_request_3(
  thread_id : @ffi.Js,
  source_submission_id : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (threadId, sourceSubmissionId, limit) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (sourceSubmissionId !== undefined) _o["sourceSubmissionId"] = sourceSubmissionId;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/thread-reader")
extern "js" fn ffi_thread_reader_read_worker_state(
  request : @ffi.Js,
) -> @ffi.Js = "readWorkerState"

///|
extern "js" fn ffi_svc_thread_export_source_export_(
  self_ : ThreadExportSource,
  request : ThreadExportRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.export(request)

///|
extern "js" fn ffi_svc_thread_store_materialize(
  self_ : ThreadStore,
  request : ThreadMaterialization,
) -> @ffi.Js =
  #| (self_, request) => self_.materialize(request)

///|
extern "js" fn ffi_svc_thread_store_append(
  self_ : ThreadStore,
  request : AppendRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.append(request)

///|
extern "js" fn ffi_svc_thread_store_read_execution(
  self_ : ThreadStore,
  request : ExecutionRead,
) -> @ffi.Js =
  #| (self_, request) => self_.readExecution(request)

///|
extern "js" fn ffi_svc_thread_store_read(
  self_ : ThreadStore,
  request : ThreadStoreRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.read(request)

///|
extern "js" fn ffi_svc_thread_store_read_prompt(
  self_ : ThreadStore,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.readPrompt(request)

///|
extern "js" fn ffi_svc_thread_store_observe(
  self_ : ThreadStore,
  request : ThreadObservation,
) -> @ffi.Js =
  #| (self_, request) => self_.observe(request)

///|
extern "js" fn ffi_svc_thread_store_export_(
  self_ : ThreadStore,
  request : ThreadExportRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.export(request)

///|
extern "js" fn ffi_svc_thread_store_inspect_tail(
  self_ : ThreadStore,
  request : ThreadTailRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.inspectTail(request)

///|
extern "js" fn ffi_svc_thread_store_read_identity(
  self_ : ThreadStore,
  request : ThreadIdentityRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.readIdentity(request)

///|
#module("@yielded/agent/thread-store")
extern "js" fn ffi_thread_store_canonical_batch_fits_transfer(
  thread_id : String,
  batch : ThreadStoreBatch,
  batch_bytes : Double,
  max_offset_bytes : Double,
) -> Bool = "canonicalBatchFitsTransfer"

///|
#module("@yielded/agent/thread-store")
extern "js" fn ffi_thread_store_get_record(request : @ffi.Js) -> @ffi.Js = "getRecord"

///|
#module("@yielded/agent/thread-store")
extern "js" fn ffi_thread_store_get_run_input(request : @ffi.Js) -> @ffi.Js = "getRunInput"

///|
#module("@yielded/agent/thread-store")
extern "js" fn ffi_thread_store_make_transfer_fact_check(
  schema : @ffi.Js,
) -> ThreadStoreMakeTransferFactCheckOut = "makeTransferFactCheck"

///|
#module("@yielded/agent/thread-store")
extern "js" fn ffi_thread_store_read_worker_state(request : @ffi.Js) -> @ffi.Js = "readWorkerState"

///|
#module("@yielded/agent/thread-store")
extern "js" fn ffi_thread_store_stream_export(
  request : ThreadExportRequest,
) -> @ffi.Js = "streamExport"

///|
fn _gen_try_decode_union_3dd15bd5_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(
      @Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_3dd15bd5),
    )
  }
}

///|
#module("@yielded/agent/thread-store")
extern "js" fn ffi_thread_store_transfer_page_fits(
  thread_id : String,
  fact_bytes : @ffi.Js,
) -> Bool = "transferPageFits"

///|
extern "js" fn ffi_svc_thread_exporter_reader_snapshot(
  self_ : ThreadExporterReader,
  thread_id : String,
  captured : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, captured) => self_.snapshot(threadId, captured)

///|
extern "js" fn ffi_svc_thread_exporter_reader_batch(
  self_ : ThreadExporterReader,
  thread_id : String,
  from_sequence : Double,
) -> @ffi.Js =
  #| (self_, threadId, fromSequence) => self_.batch(threadId, fromSequence)

///|
extern "js" fn ffi_svc_thread_exporter_reader_facts(
  self_ : ThreadExporterReader,
  thread_id : String,
  section : String,
  after : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, section, after) => self_.facts(threadId, section, after)

///|
extern "js" fn ffi_opts_thread_transfer_self_(
  thread_id : @ffi.Js,
  format : @ffi.Js,
  tail_sequence : @ffi.Js,
  snapshot : @ffi.Js,
  worker_seal : @ffi.Js,
) -> @ffi.Js =
  #| (threadId, format, tailSequence, snapshot, workerSeal) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (format !== undefined) _o["format"] = format;
  #|   if (tailSequence !== undefined) _o["tailSequence"] = tailSequence;
  #|   if (snapshot !== undefined) _o["snapshot"] = snapshot;
  #|   if (workerSeal !== undefined) _o["workerSeal"] = workerSeal;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/thread-transfer")
extern "js" fn ffi_thread_transfer_same_transfer_manifest(
  self_ : @ffi.Js,
  that : ThreadTransferThat,
) -> Bool = "sameTransferManifest"

///|
#module("@yielded/agent/thread-transfer")
extern "js" fn ffi_thread_transfer_check_export_source(
  thread_id : String,
) -> @ffi.Js = "checkExportSource"

///|
#module("@yielded/agent/thread-transfer")
extern "js" fn ffi_thread_transfer_transfer_dependencies(
  records : @ffi.Js,
) -> @ffi.Js = "transferDependencies"

///|
#module("@yielded/agent/thread-transfer")
extern "js" fn ffi_thread_transfer_check_transfer_page_bytes(
  page : ThreadExport,
) -> @ffi.Js = "checkTransferPageBytes"

///|
#module("@yielded/agent/thread-transfer")
extern "js" fn ffi_thread_transfer_export_thread_page(
  input : ThreadExportRequest,
) -> @ffi.Js = "exportThreadPage"

///|
extern "js" fn ffi_svc_thread_work_discovery_threads(
  self_ : ThreadWorkDiscovery,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.threads(request)

///|
extern "js" fn ffi_svc_thread_work_discovery_page(
  self_ : ThreadWorkDiscovery,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.page(request)

///|
extern "js" fn ffi_svc_thread_work_discovery_rebuild(
  self_ : ThreadWorkDiscovery,
  request : @ffi.Js,
) -> @ffi.Js =
  #| (self_, request) => self_.rebuild(request)

///|
#module("@yielded/agent/thread-work")
extern "js" fn ffi_thread_work_admission_work(
  row : SubmissionWorkItem,
) -> ThreadWorkAdmissionWorkOut = "admissionWork"

///|
extern "js" fn ffi_opts_thread_work_next(
  id : @ffi.Js,
  owner : @ffi.Js,
  state_reference : @ffi.Js,
  state : @ffi.Js,
  wait : @ffi.Js,
  not_before_millis : @ffi.Js,
  receipt_id : @ffi.Js,
  queue_sequence : @ffi.Js,
  partition : @ffi.Js,
  created_sequence : @ffi.Js,
  updated_sequence : @ffi.Js,
  origin_record_id : @ffi.Js,
) -> @ffi.Js =
  #| (id, owner, stateReference, state, wait, notBeforeMillis, receiptId, queueSequence, partition, createdSequence, updatedSequence, originRecordId) => {
  #|   const _o = {};
  #|   if (id !== undefined) _o["id"] = id;
  #|   if (owner !== undefined) _o["owner"] = owner;
  #|   if (stateReference !== undefined) _o["stateReference"] = stateReference;
  #|   if (state !== undefined) _o["state"] = state;
  #|   if (wait !== undefined) _o["wait"] = wait;
  #|   if (notBeforeMillis !== undefined) _o["notBeforeMillis"] = notBeforeMillis;
  #|   if (receiptId !== undefined) _o["receiptId"] = receiptId;
  #|   if (queueSequence !== undefined) _o["queueSequence"] = queueSequence;
  #|   if (partition !== undefined) _o["partition"] = partition;
  #|   if (createdSequence !== undefined) _o["createdSequence"] = createdSequence;
  #|   if (updatedSequence !== undefined) _o["updatedSequence"] = updatedSequence;
  #|   if (originRecordId !== undefined) _o["originRecordId"] = originRecordId;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/thread-work")
extern "js" fn ffi_thread_work_advance_work_entry(
  previous : @ffi.Js,
  next : @ffi.Js,
) -> ThreadWorkAdvanceWorkEntryOut = "advanceWorkEntry"

///|
#module("@yielded/agent/thread-work")
extern "js" fn ffi_thread_work_decode_work_cursor(request : @ffi.Js) -> @ffi.Js = "decodeWorkCursor"

///|
#module("@yielded/agent/thread-work")
extern "js" fn ffi_thread_work_delivery_predecessor(
  thread_id : String,
  through_sequence : Double,
) -> @ffi.Js = "deliveryPredecessor"

///|
extern "js" fn ffi_opts_thread_work_options(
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
#module("@yielded/agent/thread-work")
extern "js" fn ffi_thread_work_encode_work_cursor(
  input : ThreadWorkInput,
  options : @ffi.Js,
) -> String = "encodeWorkCursor"

///|
extern "js" fn ffi_opts_thread_work_owner(
  tag : @ffi.Js,
  run_id : @ffi.Js,
  tool_call_id : @ffi.Js,
) -> @ffi.Js =
  #| (_tag, runId, toolCallId) => {
  #|   const _o = {};
  #|   if (_tag !== undefined) _o["_tag"] = _tag;
  #|   if (runId !== undefined) _o["runId"] = runId;
  #|   if (toolCallId !== undefined) _o["toolCallId"] = toolCallId;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/thread-work")
extern "js" fn ffi_thread_work_operation_evidence(
  thread_id : String,
  owner : @ffi.Js,
  origin_record_id : String,
  through_sequence : Double,
  declaration : ModelResponseRecorded,
) -> @ffi.Js = "operationEvidence"

///|
extern "js" fn ffi_opts_thread_work_entry(
  id : @ffi.Js,
  owner : @ffi.Js,
  state_reference : @ffi.Js,
  state : @ffi.Js,
  wait : @ffi.Js,
  not_before_millis : @ffi.Js,
  receipt_id : @ffi.Js,
  queue_sequence : @ffi.Js,
  origin_record_id : @ffi.Js,
  partition : @ffi.Js,
) -> @ffi.Js =
  #| (id, owner, stateReference, state, wait, notBeforeMillis, receiptId, queueSequence, originRecordId, partition) => {
  #|   const _o = {};
  #|   if (id !== undefined) _o["id"] = id;
  #|   if (owner !== undefined) _o["owner"] = owner;
  #|   if (stateReference !== undefined) _o["stateReference"] = stateReference;
  #|   if (state !== undefined) _o["state"] = state;
  #|   if (wait !== undefined) _o["wait"] = wait;
  #|   if (notBeforeMillis !== undefined) _o["notBeforeMillis"] = notBeforeMillis;
  #|   if (receiptId !== undefined) _o["receiptId"] = receiptId;
  #|   if (queueSequence !== undefined) _o["queueSequence"] = queueSequence;
  #|   if (originRecordId !== undefined) _o["originRecordId"] = originRecordId;
  #|   if (partition !== undefined) _o["partition"] = partition;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/thread-work")
extern "js" fn ffi_thread_work_resolve_work_evidence(
  thread_id : String,
  entry : @ffi.Js,
) -> @ffi.Js = "resolveWorkEvidence"

///|
#module("@yielded/agent/thread-work")
extern "js" fn ffi_thread_work_validate_work_page(
  page : ThreadWorkPage,
  limit : Double,
) -> @ffi.Js = "validateWorkPage"

///|
#module("@yielded/agent/thread-work")
extern "js" fn ffi_thread_work_work_index_changes(
  envelope : CanonicalRecordEnvelope,
  reporting : String,
) -> @ffi.Js = "workIndexChanges"

///|
extern "js" fn ffi_opts_tool_broker_options(
  concurrency : @ffi.Js,
  max_result_bytes : @ffi.Js,
  redact_result : @ffi.Js,
) -> @ffi.Js =
  #| (concurrency, maxResultBytes, redactResult) => {
  #|   const _o = {};
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (maxResultBytes !== undefined) _o["maxResultBytes"] = maxResultBytes;
  #|   if (redactResult !== undefined) _o["redactResult"] = redactResult;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_tool_broker_open_pass(
  self_ : ToolBroker,
  toolkit : WithHandler,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, toolkit, options) => self_.openPass(toolkit, options)

///|
fn _gen_try_decode_union_88d5bf96(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ToolBrokerConfigurationError" => {
      let _e : Error = ToolBrokerConfigurationError::from_raw(_raw)
      Some(_e)
    }
    "ToolBrokerUnavailableError" => {
      let _e : Error = ToolBrokerUnavailableError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_tool_discovery_options(
  description : @ffi.Js,
  max_results : @ffi.Js,
  max_result_bytes : @ffi.Js,
  namespace_descriptions : @ffi.Js,
) -> @ffi.Js =
  #| (description, maxResults, maxResultBytes, namespaceDescriptions) => {
  #|   const _o = {};
  #|   if (description !== undefined) _o["description"] = description;
  #|   if (maxResults !== undefined) _o["maxResults"] = maxResults;
  #|   if (maxResultBytes !== undefined) _o["maxResultBytes"] = maxResultBytes;
  #|   if (namespaceDescriptions !== undefined) _o["namespaceDescriptions"] = namespaceDescriptions;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/tool-discovery")
extern "js" fn ffi_tool_discovery_make(
  options : @ffi.Js,
) -> ToolDiscoveryMakeOut = "make"

///|
extern "js" fn ffi_svc_tool_reconciler_reconcile(
  self_ : ToolReconciler,
  evidence : DeclaredToolCallEvidence,
) -> @ffi.Js =
  #| (self_, evidence) => self_.reconcile(evidence)

///|
extern "js" fn ffi_opts_tool_result_retention(
  full_result_id : @ffi.Js,
  full_result_error : @ffi.Js,
) -> @ffi.Js =
  #| (fullResultId, fullResultError) => {
  #|   const _o = {};
  #|   if (fullResultId !== undefined) _o["fullResultId"] = fullResultId;
  #|   if (fullResultError !== undefined) _o["fullResultError"] = fullResultError;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent/tool-result")
extern "js" fn ffi_tool_result_apply_tool_result_bounds(
  encoded_json : String,
  bounds : ToolResultBounds,
  retention : @ffi.Js,
) -> String = "applyToolResultBounds"

///|
#module("@yielded/agent/tool-result")
extern "js" fn ffi_tool_result_unserializable_tool_result(
  cause : @ffi.Js,
) -> ToolResultUnserializableToolResultOut = "unserializableToolResult"

///|
extern "js" fn ffi_tool_results_layer() -> @ffi.Js =
  #| () => import("@yielded/agent/tool-results").then((m) => m.layer)

///|
#module("@yielded/agent/usage")
extern "js" fn ffi_usage_empty_run_totals() -> RunTotals = "emptyRunTotals"

///|
#module("@yielded/agent/usage")
extern "js" fn ffi_usage_run_totals_from_summary(
  summary : RunUsageSummary,
) -> RunTotals = "runTotalsFromSummary"

///|
#module("@yielded/agent/usage")
extern "js" fn ffi_usage_sum_run_totals(contributions : @ffi.Js) -> @ffi.Js = "sumRunTotals"

///|
#module("@yielded/agent/usage")
extern "js" fn ffi_usage_summarize_model_usage(
  calls : @ffi.Js,
  seed : @ffi.Js,
) -> @ffi.Js = "summarizeModelUsage"

///|
#module("@yielded/agent/usage")
extern "js" fn ffi_usage_unknown_run_totals() -> RunTotals = "unknownRunTotals"

///|
extern "js" fn ffi_svc_wake_scheduler_notify(
  self_ : WakeScheduler,
  thread_id : String,
  kind : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, kind) => self_.notify(threadId, kind)

///|
extern "js" fn ffi_svc_wake_scheduler_subscribe(
  self_ : WakeScheduler,
  thread_id : String,
  kind : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, kind) => self_.subscribe(threadId, kind)

///|
extern "js" fn ffi_opts_web_search_options(tool : @ffi.Js) -> @ffi.Js =
  #| (tool) => {
  #|   const _o = {};
  #|   if (tool !== undefined) _o["tool"] = tool;
  #|   return _o;
  #| }

///|
#module("@yielded/agent/web-search")
extern "js" fn ffi_web_search_native_(options : @ffi.Js) -> @ffi.Js = "native"

///|
#module("@yielded/agent/worker")
extern "js" fn ffi_worker_report(success : Success) -> Union = "WorkerReport"

///|
#module("@yielded/agent/worker-admission")
extern "js" fn ffi_worker_admission_admit_worker(
  request : WorkerAdmissionRequest,
) -> @ffi.Js = "admitWorker"

///|
fn _gen_try_decode_union_624cffe0(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "AdmissionConflict" => {
      let _e : Error = AdmissionConflict::from_raw(_raw)
      Some(_e)
    }
    "AdmissionPolicyError" => {
      let _e : Error = AdmissionPolicyError::from_raw(_raw)
      Some(_e)
    }
    "AppendConflict" => {
      let _e : Error = AppendConflict::from_raw(_raw)
      Some(_e)
    }
    "DurableRuntimeFailpointError" => {
      let _e : Error = DurableRuntimeFailpointError::from_raw(_raw)
      Some(_e)
    }
    "LedgerError" => {
      let _e : Error = LedgerError::from_raw(_raw)
      Some(_e)
    }
    "OwnershipLost" => {
      let _e : Error = OwnershipLost::from_raw(_raw)
      Some(_e)
    }
    "ThreadNotMaterialized" => {
      let _e : Error = ThreadNotMaterialized::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_make_replay_versions(tools : @ffi.Js) -> @ffi.Js =
  #| (tools) => {
  #|   const _o = {};
  #|   if (tools !== undefined) _o["tools"] = tools;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_run_journal_context(
  run_id : @ffi.Js,
  prompt : @ffi.Js,
  prior_history_length : @ffi.Js,
  history_from : @ffi.Js,
  boundaries : @ffi.Js,
  context_window_id : @ffi.Js,
  record_id : @ffi.Js,
) -> @ffi.Js =
  #| (runId, prompt, priorHistoryLength, historyFrom, boundaries, contextWindowId, recordId) => {
  #|   const _o = {};
  #|   if (runId !== undefined) _o["runId"] = runId;
  #|   if (prompt !== undefined) _o["prompt"] = prompt;
  #|   if (priorHistoryLength !== undefined) _o["priorHistoryLength"] = priorHistoryLength;
  #|   if (historyFrom !== undefined) _o["historyFrom"] = historyFrom;
  #|   if (boundaries !== undefined) _o["boundaries"] = boundaries;
  #|   if (contextWindowId !== undefined) _o["contextWindowId"] = contextWindowId;
  #|   if (recordId !== undefined) _o["recordId"] = recordId;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_subscription_input_configuration(
  source : @ffi.Js,
  agent_id : @ffi.Js,
  definitions : @ffi.Js,
) -> @ffi.Js =
  #| (source, agentId, definitions) => {
  #|   const _o = {};
  #|   if (source !== undefined) _o["source"] = source;
  #|   if (agentId !== undefined) _o["agentId"] = agentId;
  #|   if (definitions !== undefined) _o["definitions"] = definitions;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_subscription_transition_limits(
  retention : @ffi.Js,
  max_registrations : @ffi.Js,
  max_registrations_per_owner : @ffi.Js,
  max_events : @ffi.Js,
  max_deliveries : @ffi.Js,
  max_deliveries_per_owner : @ffi.Js,
  max_payload_bytes : @ffi.Js,
  max_context_bytes : @ffi.Js,
  max_lifetime_millis : @ffi.Js,
  batch_size : @ffi.Js,
  concurrency : @ffi.Js,
  retry_millis : @ffi.Js,
  max_automatic_attempts : @ffi.Js,
  operation_timeout_millis : @ffi.Js,
) -> @ffi.Js =
  #| (retention, maxRegistrations, maxRegistrationsPerOwner, maxEvents, maxDeliveries, maxDeliveriesPerOwner, maxPayloadBytes, maxContextBytes, maxLifetimeMillis, batchSize, concurrency, retryMillis, maxAutomaticAttempts, operationTimeoutMillis) => {
  #|   const _o = {};
  #|   if (retention !== undefined) _o["retention"] = retention;
  #|   if (maxRegistrations !== undefined) _o["maxRegistrations"] = maxRegistrations;
  #|   if (maxRegistrationsPerOwner !== undefined) _o["maxRegistrationsPerOwner"] = maxRegistrationsPerOwner;
  #|   if (maxEvents !== undefined) _o["maxEvents"] = maxEvents;
  #|   if (maxDeliveries !== undefined) _o["maxDeliveries"] = maxDeliveries;
  #|   if (maxDeliveriesPerOwner !== undefined) _o["maxDeliveriesPerOwner"] = maxDeliveriesPerOwner;
  #|   if (maxPayloadBytes !== undefined) _o["maxPayloadBytes"] = maxPayloadBytes;
  #|   if (maxContextBytes !== undefined) _o["maxContextBytes"] = maxContextBytes;
  #|   if (maxLifetimeMillis !== undefined) _o["maxLifetimeMillis"] = maxLifetimeMillis;
  #|   if (batchSize !== undefined) _o["batchSize"] = batchSize;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (retryMillis !== undefined) _o["retryMillis"] = retryMillis;
  #|   if (maxAutomaticAttempts !== undefined) _o["maxAutomaticAttempts"] = maxAutomaticAttempts;
  #|   if (operationTimeoutMillis !== undefined) _o["operationTimeoutMillis"] = operationTimeoutMillis;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_thread_invariant_input(
  thread_id : @ffi.Js,
  pages : @ffi.Js,
  submissions : @ffi.Js,
  runs : @ffi.Js,
  executions : @ffi.Js,
  require_all_settled : @ffi.Js,
) -> @ffi.Js =
  #| (threadId, pages, submissions, runs, executions, requireAllSettled) => {
  #|   const _o = {};
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   if (pages !== undefined) _o["pages"] = pages;
  #|   if (submissions !== undefined) _o["submissions"] = submissions;
  #|   if (runs !== undefined) _o["runs"] = runs;
  #|   if (executions !== undefined) _o["executions"] = executions;
  #|   if (requireAllSettled !== undefined) _o["requireAllSettled"] = requireAllSettled;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_thread_store_batch(
  batch_id : @ffi.Js,
  records : @ffi.Js,
) -> @ffi.Js =
  #| (batchId, records) => {
  #|   const _o = {};
  #|   if (batchId !== undefined) _o["batchId"] = batchId;
  #|   if (records !== undefined) _o["records"] = records;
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
extern "js" fn ffi_get_activity_pass_result_key(
  self_ : ActivityPassResult,
) -> ActivityProcessorKey =
  #| (self_) => self_.key

///|
extern "js" fn ffi_get_activity_pass_result_captured_tail(
  self_ : ActivityPassResult,
) -> Double =
  #| (self_) => self_.capturedTail

///|
extern "js" fn ffi_get_activity_pass_result_through_sequence(
  self_ : ActivityPassResult,
) -> Double =
  #| (self_) => self_.throughSequence

///|
extern "js" fn ffi_get_activity_pass_result_processed(
  self_ : ActivityPassResult,
) -> Double =
  #| (self_) => self_.processed

///|
extern "js" fn ffi_get_activity_pass_result_pending_records(
  self_ : ActivityPassResult,
) -> Double =
  #| (self_) => self_.pendingRecords

///|
extern "js" fn ffi_get_activity_pass_result_started_at(
  self_ : ActivityPassResult,
) -> Double =
  #| (self_) => self_.startedAt

///|
extern "js" fn ffi_get_activity_pass_result_finished_at(
  self_ : ActivityPassResult,
) -> Double =
  #| (self_) => self_.finishedAt

///|
extern "js" fn ffi_get_admission_result_submission_id(
  self_ : AdmissionResult,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_admission_result_receipt_id(
  self_ : AdmissionResult,
) -> String =
  #| (self_) => self_.receiptId

///|
extern "js" fn ffi_get_admission_result_queue_sequence(
  self_ : AdmissionResult,
) -> Double =
  #| (self_) => self_.queueSequence

///|
extern "js" fn ffi_get_admission_result_state(
  self_ : AdmissionResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_admission_result_replayed(
  self_ : AdmissionResult,
) -> @ffi.Js =
  #| (self_) => self_.replayed

///|
extern "js" fn ffi_get_agent_registration_compile_binding_contracts_result_digests(
  self_ : AgentRegistrationCompileBindingContractsResult,
) -> DefinitionDigests =
  #| (self_) => self_.digests

///|
extern "js" fn ffi_get_agent_runtime_run_unknown_result_finish_reason(
  self_ : AgentRuntimeRunUnknownResult,
) -> String =
  #| (self_) => self_.finishReason

///|
extern "js" fn ffi_get_agent_runtime_run_unknown_result_exhausted(
  self_ : AgentRuntimeRunUnknownResult,
) -> @ffi.Js =
  #| (self_) => self_.exhausted

///|
extern "js" fn ffi_get_agent_runtime_run_unknown_result_run_disposition(
  self_ : AgentRuntimeRunUnknownResult,
) -> @ffi.Js =
  #| (self_) => self_.runDisposition

///|
extern "js" fn ffi_get_agent_runtime_run_unknown_result_thread_id(
  self_ : AgentRuntimeRunUnknownResult,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_agent_runtime_run_unknown_result_run_id(
  self_ : AgentRuntimeRunUnknownResult,
) -> String =
  #| (self_) => self_.runId

///|
extern "js" fn ffi_get_agent_runtime_run_unknown_result_turns(
  self_ : AgentRuntimeRunUnknownResult,
) -> Double =
  #| (self_) => self_.turns

///|
extern "js" fn ffi_get_agent_runtime_run_unknown_result_usage(
  self_ : AgentRuntimeRunUnknownResult,
) -> @ffi.Js =
  #| (self_) => self_.usage

///|
extern "js" fn ffi_get_agent_runtime_run_unknown_result_delegated_usage(
  self_ : AgentRuntimeRunUnknownResult,
) -> @ffi.Js =
  #| (self_) => self_.delegatedUsage

///|
extern "js" fn ffi_get_append_result_first_sequence(
  self_ : AppendResult,
) -> Double =
  #| (self_) => self_.firstSequence

///|
extern "js" fn ffi_get_append_result_last_sequence(
  self_ : AppendResult,
) -> Double =
  #| (self_) => self_.lastSequence

///|
extern "js" fn ffi_get_append_result_replayed(self_ : AppendResult) -> @ffi.Js =
  #| (self_) => self_.replayed

///|
extern "js" fn ffi_get_approval_decision_intent_submission_id(
  self_ : ApprovalDecisionIntent,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_approval_decision_intent_tool_call_id(
  self_ : ApprovalDecisionIntent,
) -> String =
  #| (self_) => self_.toolCallId

///|
extern "js" fn ffi_get_approval_decision_intent_decision(
  self_ : ApprovalDecisionIntent,
) -> String =
  #| (self_) => self_.decision

///|
extern "js" fn ffi_get_approval_decision_intent_resolver(
  self_ : ApprovalDecisionIntent,
) -> String =
  #| (self_) => self_.resolver

///|
extern "js" fn ffi_get_approval_decision_intent_reason(
  self_ : ApprovalDecisionIntent,
) -> String =
  #| (self_) => self_.reason

///|
extern "js" fn ffi_get_approval_decision_intent_decided_at(
  self_ : ApprovalDecisionIntent,
) -> @ffi.Js =
  #| (self_) => self_.decidedAt

///|
extern "js" fn ffi_get_approval_decision_intent_canonical_record_id(
  self_ : ApprovalDecisionIntent,
) -> @ffi.Js =
  #| (self_) => self_.canonicalRecordId

///|
extern "js" fn ffi_get_browser_cdp_frames_result_item_frame_id(
  self_ : BrowserCdpFramesResultItem,
) -> String =
  #| (self_) => self_.frameId

///|
extern "js" fn ffi_get_browser_cdp_frames_result_item_parent_frame_id(
  self_ : BrowserCdpFramesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.parentFrameId

///|
extern "js" fn ffi_get_browser_cdp_frames_result_item_url(
  self_ : BrowserCdpFramesResultItem,
) -> String =
  #| (self_) => self_.url

///|
extern "js" fn ffi_get_canonical_batch_batch_id(
  self_ : CanonicalBatch,
) -> String =
  #| (self_) => self_.batchId

///|
extern "js" fn ffi_get_canonical_batch_producer_id(
  self_ : CanonicalBatch,
) -> String =
  #| (self_) => self_.producerId

///|
extern "js" fn ffi_get_canonical_batch_records(
  self_ : CanonicalBatch,
) -> @ffi.Js =
  #| (self_) => self_.records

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
extern "js" fn ffi_get_canonical_record_envelope_record(
  self_ : CanonicalRecordEnvelope,
) -> RecordEnvelope =
  #| (self_) => self_.record

///|
extern "js" fn ffi_get_child_budget_reservation_snapshot_reservation_id(
  self_ : ChildBudgetReservationSnapshot,
) -> String =
  #| (self_) => self_.reservationId

///|
extern "js" fn ffi_get_child_budget_reservation_snapshot_parent_submission_id(
  self_ : ChildBudgetReservationSnapshot,
) -> String =
  #| (self_) => self_.parentSubmissionId

///|
extern "js" fn ffi_get_child_budget_reservation_snapshot_parent_tool_call_id(
  self_ : ChildBudgetReservationSnapshot,
) -> String =
  #| (self_) => self_.parentToolCallId

///|
extern "js" fn ffi_get_child_budget_reservation_snapshot_child_submission_id(
  self_ : ChildBudgetReservationSnapshot,
) -> @ffi.Js =
  #| (self_) => self_.childSubmissionId

///|
extern "js" fn ffi_get_child_budget_reservation_snapshot_status(
  self_ : ChildBudgetReservationSnapshot,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_child_budget_reservation_snapshot_allocation(
  self_ : ChildBudgetReservationSnapshot,
) -> @ffi.Js =
  #| (self_) => self_.allocation

///|
extern "js" fn ffi_get_child_budget_reservation_snapshot_allocation_digest(
  self_ : ChildBudgetReservationSnapshot,
) -> String =
  #| (self_) => self_.allocationDigest

///|
extern "js" fn ffi_get_child_budget_reservation_snapshot_accounting(
  self_ : ChildBudgetReservationSnapshot,
) -> @ffi.Js =
  #| (self_) => self_.accounting

///|
extern "js" fn ffi_get_child_budget_reservation_snapshot_reserved_at(
  self_ : ChildBudgetReservationSnapshot,
) -> @ffi.Js =
  #| (self_) => self_.reservedAt

///|
extern "js" fn ffi_get_child_budget_reservation_snapshot_release_began_at(
  self_ : ChildBudgetReservationSnapshot,
) -> @ffi.Js =
  #| (self_) => self_.releaseBeganAt

///|
extern "js" fn ffi_get_child_budget_reservation_snapshot_released_at(
  self_ : ChildBudgetReservationSnapshot,
) -> @ffi.Js =
  #| (self_) => self_.releasedAt

///|
extern "js" fn ffi_get_claim_submission_id(self_ : Claim) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_claim_attempt_id(self_ : Claim) -> String =
  #| (self_) => self_.attemptId

///|
extern "js" fn ffi_get_claim_input_payload(self_ : Claim) -> @ffi.Js =
  #| (self_) => self_.inputPayload

///|
extern "js" fn ffi_get_code_execution_result_value(
  self_ : CodeExecutionResult,
) -> @ffi.Js =
  #| (self_) => self_.value

///|
extern "js" fn ffi_get_code_execution_result_logs(
  self_ : CodeExecutionResult,
) -> @ffi.Js =
  #| (self_) => self_.logs

///|
extern "js" fn ffi_get_context_history_hit_record_id(
  self_ : ContextHistoryHit,
) -> String =
  #| (self_) => self_.recordId

///|
extern "js" fn ffi_get_context_history_hit_window_id(
  self_ : ContextHistoryHit,
) -> String =
  #| (self_) => self_.windowId

///|
extern "js" fn ffi_get_context_history_hit_text(
  self_ : ContextHistoryHit,
) -> String =
  #| (self_) => self_.text

///|
extern "js" fn ffi_get_context_history_page_record_id(
  self_ : ContextHistoryPage,
) -> String =
  #| (self_) => self_.recordId

///|
extern "js" fn ffi_get_context_history_page_window_id(
  self_ : ContextHistoryPage,
) -> String =
  #| (self_) => self_.windowId

///|
extern "js" fn ffi_get_context_history_page_text(
  self_ : ContextHistoryPage,
) -> String =
  #| (self_) => self_.text

///|
extern "js" fn ffi_get_context_history_page_next_offset(
  self_ : ContextHistoryPage,
) -> @ffi.Js =
  #| (self_) => self_.nextOffset

///|
extern "js" fn ffi_get_context_history_projection_evidence(
  self_ : ContextHistoryProjection,
) -> @ffi.Js =
  #| (self_) => self_.evidence

///|
extern "js" fn ffi_get_context_history_projection_boundary(
  self_ : ContextHistoryProjection,
) -> @ffi.Js =
  #| (self_) => self_.boundary

///|
extern "js" fn ffi_get_definition_digests_agent(
  self_ : DefinitionDigests,
) -> String =
  #| (self_) => self_.agent

///|
extern "js" fn ffi_get_definition_digests_model(
  self_ : DefinitionDigests,
) -> String =
  #| (self_) => self_.model

///|
extern "js" fn ffi_get_definition_digests_tools(
  self_ : DefinitionDigests,
) -> String =
  #| (self_) => self_.tools

///|
extern "js" fn ffi_get_durable_agent_runtime_discover_work_result_cursor(
  self_ : DurableAgentRuntimeDiscoverWorkResult,
) -> @ffi.Js =
  #| (self_) => self_.cursor

///|
extern "js" fn ffi_get_durable_agent_runtime_discover_work_threads_result_thread_ids(
  self_ : DurableAgentRuntimeDiscoverWorkThreadsResult,
) -> @ffi.Js =
  #| (self_) => self_.threadIds

///|
extern "js" fn ffi_get_durable_agent_runtime_discover_work_threads_result_after_thread_id(
  self_ : DurableAgentRuntimeDiscoverWorkThreadsResult,
) -> @ffi.Js =
  #| (self_) => self_.afterThreadId

///|
extern "js" fn ffi_get_durable_agent_runtime_rebuild_work_index_result_thread_id(
  self_ : DurableAgentRuntimeRebuildWorkIndexResult,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_durable_agent_runtime_rebuild_work_index_result_state(
  self_ : DurableAgentRuntimeRebuildWorkIndexResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_durable_agent_runtime_rebuild_work_index_result_through_sequence(
  self_ : DurableAgentRuntimeRebuildWorkIndexResult,
) -> Double =
  #| (self_) => self_.throughSequence

///|
extern "js" fn ffi_get_durable_agent_runtime_rebuild_work_index_result_tail_sequence(
  self_ : DurableAgentRuntimeRebuildWorkIndexResult,
) -> Double =
  #| (self_) => self_.tailSequence

///|
extern "js" fn ffi_get_durable_agent_runtime_rebuild_work_index_result_processed_records(
  self_ : DurableAgentRuntimeRebuildWorkIndexResult,
) -> Double =
  #| (self_) => self_.processedRecords

///|
extern "js" fn ffi_get_durable_agent_runtime_rebuild_work_index_result_processed_bytes(
  self_ : DurableAgentRuntimeRebuildWorkIndexResult,
) -> Double =
  #| (self_) => self_.processedBytes

///|
extern "js" fn ffi_get_execution_checkpoint_progress(
  self_ : ExecutionCheckpoint,
) -> RunContinuation =
  #| (self_) => self_.progress

///|
extern "js" fn ffi_get_execution_checkpoint_operational(
  self_ : ExecutionCheckpoint,
) -> @ffi.Js =
  #| (self_) => self_.operational

///|
extern "js" fn ffi_get_execution_checkpoint_canonical_records(
  self_ : ExecutionCheckpoint,
) -> Double =
  #| (self_) => self_.canonicalRecords

///|
extern "js" fn ffi_get_execution_checkpoint_original_sequence(
  self_ : ExecutionCheckpoint,
) -> Double =
  #| (self_) => self_.originalSequence

///|
extern "js" fn ffi_get_execution_checkpoint_through_sequence(
  self_ : ExecutionCheckpoint,
) -> Double =
  #| (self_) => self_.throughSequence

///|
extern "js" fn ffi_get_execution_checkpoint_batch_id(
  self_ : ExecutionCheckpoint,
) -> String =
  #| (self_) => self_.batchId

///|
extern "js" fn ffi_get_exported_record_record_id(
  self_ : ExportedRecord,
) -> String =
  #| (self_) => self_.recordId

///|
extern "js" fn ffi_get_exported_record_family(self_ : ExportedRecord) -> String =
  #| (self_) => self_.family

///|
extern "js" fn ffi_get_exported_record_created_at(
  self_ : ExportedRecord,
) -> @ffi.Js =
  #| (self_) => self_.createdAt

///|
extern "js" fn ffi_get_exported_record_deployment_id(
  self_ : ExportedRecord,
) -> String =
  #| (self_) => self_.deploymentId

///|
extern "js" fn ffi_get_exported_record_wire(self_ : ExportedRecord) -> @ffi.Js =
  #| (self_) => self_.wire

///|
extern "js" fn ffi_get_failure_diagnostic_capture_context_out_agent_id(
  self_ : FailureDiagnosticCaptureContextOut,
) -> @ffi.Js =
  #| (self_) => self_.agentId

///|
extern "js" fn ffi_get_failure_diagnostic_capture_context_out_thread_id(
  self_ : FailureDiagnosticCaptureContextOut,
) -> @ffi.Js =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_failure_diagnostic_capture_context_out_run_id(
  self_ : FailureDiagnosticCaptureContextOut,
) -> @ffi.Js =
  #| (self_) => self_.runId

///|
extern "js" fn ffi_get_failure_diagnostic_capture_context_out_submission_id(
  self_ : FailureDiagnosticCaptureContextOut,
) -> @ffi.Js =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_failure_diagnostic_capture_context_out_attempt_id(
  self_ : FailureDiagnosticCaptureContextOut,
) -> @ffi.Js =
  #| (self_) => self_.attemptId

///|
extern "js" fn ffi_get_failure_diagnostic_capture_context_out_turn_id(
  self_ : FailureDiagnosticCaptureContextOut,
) -> @ffi.Js =
  #| (self_) => self_.turnId

///|
extern "js" fn ffi_get_failure_diagnostic_capture_context_out_tool_call_id(
  self_ : FailureDiagnosticCaptureContextOut,
) -> @ffi.Js =
  #| (self_) => self_.toolCallId

///|
extern "js" fn ffi_get_failure_diagnostic_capture_context_out_tool_name(
  self_ : FailureDiagnosticCaptureContextOut,
) -> @ffi.Js =
  #| (self_) => self_.toolName

///|
extern "js" fn ffi_get_failure_diagnostic_capture_context_out_call_id(
  self_ : FailureDiagnosticCaptureContextOut,
) -> @ffi.Js =
  #| (self_) => self_.callId

///|
extern "js" fn ffi_get_failure_diagnostic_capture_context_out_check(
  self_ : FailureDiagnosticCaptureContextOut,
) -> @ffi.Js =
  #| (self_) => self_.check

///|
extern "js" fn ffi_get_failure_diagnostic_capture_context_out_operation(
  self_ : FailureDiagnosticCaptureContextOut,
) -> @ffi.Js =
  #| (self_) => self_.operation

///|
extern "js" fn ffi_get_integrity_report_thread_id(
  self_ : IntegrityReport,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_integrity_report_tail_sequence(
  self_ : IntegrityReport,
) -> Double =
  #| (self_) => self_.tailSequence

///|
extern "js" fn ffi_get_integrity_report_record_count(
  self_ : IntegrityReport,
) -> Double =
  #| (self_) => self_.recordCount

///|
extern "js" fn ffi_get_integrity_report_submission_count(
  self_ : IntegrityReport,
) -> Double =
  #| (self_) => self_.submissionCount

///|
extern "js" fn ffi_get_integrity_report_ok(self_ : IntegrityReport) -> @ffi.Js =
  #| (self_) => self_.ok

///|
extern "js" fn ffi_get_joining_claim_submission_id(
  self_ : JoiningClaim,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_joining_claim_queue_sequence(
  self_ : JoiningClaim,
) -> Double =
  #| (self_) => self_.queueSequence

///|
extern "js" fn ffi_get_joining_claim_input_payload(
  self_ : JoiningClaim,
) -> @ffi.Js =
  #| (self_) => self_.inputPayload

///|
extern "js" fn ffi_get_memory_index_search_scanned_chunks(
  self_ : MemoryIndexSearch,
) -> Double =
  #| (self_) => self_.scannedChunks

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_envelope_digest(
  self_ : MessageDeliveryDriverProcessResult,
) -> String =
  #| (self_) => self_.envelopeDigest

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_predecessor(
  self_ : MessageDeliveryDriverProcessResult,
) -> @ffi.Js =
  #| (self_) => self_.predecessor

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_created_at_millis(
  self_ : MessageDeliveryDriverProcessResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_initial_deadline_at_millis(
  self_ : MessageDeliveryDriverProcessResult,
) -> Double =
  #| (self_) => self_.initialDeadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_deadline_at_millis(
  self_ : MessageDeliveryDriverProcessResult,
) -> Double =
  #| (self_) => self_.deadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_version(
  self_ : MessageDeliveryDriverProcessResult,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_status(
  self_ : MessageDeliveryDriverProcessResult,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_receipt(
  self_ : MessageDeliveryDriverProcessResult,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_settlement(
  self_ : MessageDeliveryDriverProcessResult,
) -> @ffi.Js =
  #| (self_) => self_.settlement

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_refusal(
  self_ : MessageDeliveryDriverProcessResult,
) -> @ffi.Js =
  #| (self_) => self_.refusal

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_park_reason(
  self_ : MessageDeliveryDriverProcessResult,
) -> @ffi.Js =
  #| (self_) => self_.parkReason

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_lease_until_millis(
  self_ : MessageDeliveryDriverProcessResult,
) -> @ffi.Js =
  #| (self_) => self_.leaseUntilMillis

///|
extern "js" fn ffi_get_message_delivery_driver_process_result_last_failure_diagnostic(
  self_ : MessageDeliveryDriverProcessResult,
) -> @ffi.Js =
  #| (self_) => self_.lastFailureDiagnostic

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_envelope_digest(
  self_ : MessageDeliveryDriverRetryResult,
) -> String =
  #| (self_) => self_.envelopeDigest

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_predecessor(
  self_ : MessageDeliveryDriverRetryResult,
) -> @ffi.Js =
  #| (self_) => self_.predecessor

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_created_at_millis(
  self_ : MessageDeliveryDriverRetryResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_initial_deadline_at_millis(
  self_ : MessageDeliveryDriverRetryResult,
) -> Double =
  #| (self_) => self_.initialDeadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_deadline_at_millis(
  self_ : MessageDeliveryDriverRetryResult,
) -> Double =
  #| (self_) => self_.deadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_version(
  self_ : MessageDeliveryDriverRetryResult,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_status(
  self_ : MessageDeliveryDriverRetryResult,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_receipt(
  self_ : MessageDeliveryDriverRetryResult,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_settlement(
  self_ : MessageDeliveryDriverRetryResult,
) -> @ffi.Js =
  #| (self_) => self_.settlement

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_refusal(
  self_ : MessageDeliveryDriverRetryResult,
) -> @ffi.Js =
  #| (self_) => self_.refusal

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_park_reason(
  self_ : MessageDeliveryDriverRetryResult,
) -> @ffi.Js =
  #| (self_) => self_.parkReason

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_lease_until_millis(
  self_ : MessageDeliveryDriverRetryResult,
) -> @ffi.Js =
  #| (self_) => self_.leaseUntilMillis

///|
extern "js" fn ffi_get_message_delivery_driver_retry_result_last_failure_diagnostic(
  self_ : MessageDeliveryDriverRetryResult,
) -> @ffi.Js =
  #| (self_) => self_.lastFailureDiagnostic

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_envelope_digest(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> String =
  #| (self_) => self_.envelopeDigest

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_predecessor(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> @ffi.Js =
  #| (self_) => self_.predecessor

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_created_at_millis(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_initial_deadline_at_millis(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> Double =
  #| (self_) => self_.initialDeadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_deadline_at_millis(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> Double =
  #| (self_) => self_.deadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_version(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_status(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_receipt(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_settlement(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> @ffi.Js =
  #| (self_) => self_.settlement

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_refusal(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> @ffi.Js =
  #| (self_) => self_.refusal

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_park_reason(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> @ffi.Js =
  #| (self_) => self_.parkReason

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_lease_until_millis(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> @ffi.Js =
  #| (self_) => self_.leaseUntilMillis

///|
extern "js" fn ffi_get_message_delivery_driver_run_due_result_item_last_failure_diagnostic(
  self_ : MessageDeliveryDriverRunDueResultItem,
) -> @ffi.Js =
  #| (self_) => self_.lastFailureDiagnostic

///|
extern "js" fn ffi_get_message_delivery_message_delivery_capacity_out_pending(
  self_ : MessageDeliveryMessageDeliveryCapacityOut,
) -> Double =
  #| (self_) => self_.pending

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_envelope_digest(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> String =
  #| (self_) => self_.envelopeDigest

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_predecessor(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.predecessor

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_created_at_millis(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_initial_deadline_at_millis(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> Double =
  #| (self_) => self_.initialDeadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_deadline_at_millis(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> Double =
  #| (self_) => self_.deadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_version(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_status(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_receipt(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_settlement(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.settlement

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_refusal(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.refusal

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_park_reason(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.parkReason

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_lease_until_millis(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.leaseUntilMillis

///|
extern "js" fn ffi_get_message_delivery_prepare_canonical_message_deliveries_result_item_last_failure_diagnostic(
  self_ : MessageDeliveryPrepareCanonicalMessageDeliveriesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.lastFailureDiagnostic

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_envelope_digest(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> String =
  #| (self_) => self_.envelopeDigest

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_predecessor(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.predecessor

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_created_at_millis(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_initial_deadline_at_millis(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> Double =
  #| (self_) => self_.initialDeadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_deadline_at_millis(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> Double =
  #| (self_) => self_.deadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_version(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_status(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_receipt(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_settlement(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.settlement

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_refusal(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.refusal

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_park_reason(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.parkReason

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_lease_until_millis(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.leaseUntilMillis

///|
extern "js" fn ffi_get_message_delivery_prepare_message_delivery_result_last_failure_diagnostic(
  self_ : MessageDeliveryPrepareMessageDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.lastFailureDiagnostic

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_envelope_digest(
  self_ : MessageDeliveryReadPendingResultItem,
) -> String =
  #| (self_) => self_.envelopeDigest

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_predecessor(
  self_ : MessageDeliveryReadPendingResultItem,
) -> @ffi.Js =
  #| (self_) => self_.predecessor

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_created_at_millis(
  self_ : MessageDeliveryReadPendingResultItem,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_initial_deadline_at_millis(
  self_ : MessageDeliveryReadPendingResultItem,
) -> Double =
  #| (self_) => self_.initialDeadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_deadline_at_millis(
  self_ : MessageDeliveryReadPendingResultItem,
) -> Double =
  #| (self_) => self_.deadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_version(
  self_ : MessageDeliveryReadPendingResultItem,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_status(
  self_ : MessageDeliveryReadPendingResultItem,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_receipt(
  self_ : MessageDeliveryReadPendingResultItem,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_settlement(
  self_ : MessageDeliveryReadPendingResultItem,
) -> @ffi.Js =
  #| (self_) => self_.settlement

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_refusal(
  self_ : MessageDeliveryReadPendingResultItem,
) -> @ffi.Js =
  #| (self_) => self_.refusal

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_park_reason(
  self_ : MessageDeliveryReadPendingResultItem,
) -> @ffi.Js =
  #| (self_) => self_.parkReason

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_lease_until_millis(
  self_ : MessageDeliveryReadPendingResultItem,
) -> @ffi.Js =
  #| (self_) => self_.leaseUntilMillis

///|
extern "js" fn ffi_get_message_delivery_read_pending_result_item_last_failure_diagnostic(
  self_ : MessageDeliveryReadPendingResultItem,
) -> @ffi.Js =
  #| (self_) => self_.lastFailureDiagnostic

///|
extern "js" fn ffi_get_message_delivery_store_change_result_envelope_digest(
  self_ : MessageDeliveryStoreChangeResult,
) -> String =
  #| (self_) => self_.envelopeDigest

///|
extern "js" fn ffi_get_message_delivery_store_change_result_predecessor(
  self_ : MessageDeliveryStoreChangeResult,
) -> @ffi.Js =
  #| (self_) => self_.predecessor

///|
extern "js" fn ffi_get_message_delivery_store_change_result_created_at_millis(
  self_ : MessageDeliveryStoreChangeResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_message_delivery_store_change_result_initial_deadline_at_millis(
  self_ : MessageDeliveryStoreChangeResult,
) -> Double =
  #| (self_) => self_.initialDeadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_store_change_result_deadline_at_millis(
  self_ : MessageDeliveryStoreChangeResult,
) -> Double =
  #| (self_) => self_.deadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_store_change_result_version(
  self_ : MessageDeliveryStoreChangeResult,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_message_delivery_store_change_result_status(
  self_ : MessageDeliveryStoreChangeResult,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_message_delivery_store_change_result_receipt(
  self_ : MessageDeliveryStoreChangeResult,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_message_delivery_store_change_result_settlement(
  self_ : MessageDeliveryStoreChangeResult,
) -> @ffi.Js =
  #| (self_) => self_.settlement

///|
extern "js" fn ffi_get_message_delivery_store_change_result_refusal(
  self_ : MessageDeliveryStoreChangeResult,
) -> @ffi.Js =
  #| (self_) => self_.refusal

///|
extern "js" fn ffi_get_message_delivery_store_change_result_park_reason(
  self_ : MessageDeliveryStoreChangeResult,
) -> @ffi.Js =
  #| (self_) => self_.parkReason

///|
extern "js" fn ffi_get_message_delivery_store_change_result_lease_until_millis(
  self_ : MessageDeliveryStoreChangeResult,
) -> @ffi.Js =
  #| (self_) => self_.leaseUntilMillis

///|
extern "js" fn ffi_get_message_delivery_store_change_result_last_failure_diagnostic(
  self_ : MessageDeliveryStoreChangeResult,
) -> @ffi.Js =
  #| (self_) => self_.lastFailureDiagnostic

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_envelope_digest(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> String =
  #| (self_) => self_.envelopeDigest

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_predecessor(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.predecessor

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_created_at_millis(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_initial_deadline_at_millis(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> Double =
  #| (self_) => self_.initialDeadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_deadline_at_millis(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> Double =
  #| (self_) => self_.deadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_version(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_status(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_receipt(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_settlement(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.settlement

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_refusal(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.refusal

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_park_reason(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.parkReason

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_lease_until_millis(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.leaseUntilMillis

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_message_delivery_fixture_result_last_failure_diagnostic(
  self_ : MessageDeliveryStoreConformanceMakeMessageDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.lastFailureDiagnostic

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_envelope_digest(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> String =
  #| (self_) => self_.envelopeDigest

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_predecessor(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.predecessor

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_created_at_millis(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_initial_deadline_at_millis(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> Double =
  #| (self_) => self_.initialDeadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_deadline_at_millis(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> Double =
  #| (self_) => self_.deadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_version(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_status(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_receipt(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_settlement(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.settlement

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_refusal(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.refusal

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_park_reason(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.parkReason

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_lease_until_millis(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.leaseUntilMillis

///|
extern "js" fn ffi_get_message_delivery_store_conformance_make_worker_update_delivery_fixture_result_last_failure_diagnostic(
  self_ : MessageDeliveryStoreConformanceMakeWorkerUpdateDeliveryFixtureResult,
) -> @ffi.Js =
  #| (self_) => self_.lastFailureDiagnostic

///|
extern "js" fn ffi_get_message_delivery_store_due_result_item_owner_thread_id(
  self_ : MessageDeliveryStoreDueResultItem,
) -> String =
  #| (self_) => self_.ownerThreadId

///|
extern "js" fn ffi_get_message_delivery_store_due_result_item_message_id(
  self_ : MessageDeliveryStoreDueResultItem,
) -> String =
  #| (self_) => self_.messageId

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_envelope_digest(
  self_ : MessageDeliveryStoreInsertResult,
) -> String =
  #| (self_) => self_.envelopeDigest

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_predecessor(
  self_ : MessageDeliveryStoreInsertResult,
) -> @ffi.Js =
  #| (self_) => self_.predecessor

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_created_at_millis(
  self_ : MessageDeliveryStoreInsertResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_initial_deadline_at_millis(
  self_ : MessageDeliveryStoreInsertResult,
) -> Double =
  #| (self_) => self_.initialDeadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_deadline_at_millis(
  self_ : MessageDeliveryStoreInsertResult,
) -> Double =
  #| (self_) => self_.deadlineAtMillis

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_version(
  self_ : MessageDeliveryStoreInsertResult,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_status(
  self_ : MessageDeliveryStoreInsertResult,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_receipt(
  self_ : MessageDeliveryStoreInsertResult,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_settlement(
  self_ : MessageDeliveryStoreInsertResult,
) -> @ffi.Js =
  #| (self_) => self_.settlement

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_refusal(
  self_ : MessageDeliveryStoreInsertResult,
) -> @ffi.Js =
  #| (self_) => self_.refusal

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_park_reason(
  self_ : MessageDeliveryStoreInsertResult,
) -> @ffi.Js =
  #| (self_) => self_.parkReason

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_lease_until_millis(
  self_ : MessageDeliveryStoreInsertResult,
) -> @ffi.Js =
  #| (self_) => self_.leaseUntilMillis

///|
extern "js" fn ffi_get_message_delivery_store_insert_result_last_failure_diagnostic(
  self_ : MessageDeliveryStoreInsertResult,
) -> @ffi.Js =
  #| (self_) => self_.lastFailureDiagnostic

///|
extern "js" fn ffi_get_message_delivery_store_list_result_next(
  self_ : MessageDeliveryStoreListResult,
) -> @ffi.Js =
  #| (self_) => self_.next

///|
extern "js" fn ffi_get_messaging_host_inbox_result_next(
  self_ : MessagingHostInboxResult,
) -> @ffi.Js =
  #| (self_) => self_.next

///|
extern "js" fn ffi_get_messaging_inbox_result_next(
  self_ : MessagingInboxResult,
) -> @ffi.Js =
  #| (self_) => self_.next

///|
extern "js" fn ffi_get_obligation_report_thresholds(
  self_ : ObligationReport,
) -> ObligationThresholds =
  #| (self_) => self_.thresholds

///|
extern "js" fn ffi_get_obligation_report_generated_at(
  self_ : ObligationReport,
) -> @ffi.Js =
  #| (self_) => self_.generatedAt

///|
extern "js" fn ffi_get_page_screenshot_result_media_type(
  self_ : PageScreenshotResult,
) -> String =
  #| (self_) => self_.mediaType

///|
extern "js" fn ffi_get_page_screenshot_result_bytes(
  self_ : PageScreenshotResult,
) -> Bytes =
  #| (self_) => self_.bytes

///|
extern "js" fn ffi_get_progress_append_record_record_id(
  self_ : ProgressAppendRecord,
) -> String =
  #| (self_) => self_.recordId

///|
extern "js" fn ffi_get_progress_append_record_run_ids(
  self_ : ProgressAppendRecord,
) -> @ffi.Js =
  #| (self_) => self_.runIds

///|
extern "js" fn ffi_get_progress_append_record_record_bytes(
  self_ : ProgressAppendRecord,
) -> Double =
  #| (self_) => self_.recordBytes

///|
extern "js" fn ffi_get_progress_append_record_terminal_usage_bytes(
  self_ : ProgressAppendRecord,
) -> Double =
  #| (self_) => self_.terminalUsageBytes

///|
extern "js" fn ffi_get_progress_append_record_pre_continuation(
  self_ : ProgressAppendRecord,
) -> @ffi.Js =
  #| (self_) => self_.preContinuation

///|
extern "js" fn ffi_get_progress_append_record_terminal(
  self_ : ProgressAppendRecord,
) -> @ffi.Js =
  #| (self_) => self_.terminal

///|
extern "js" fn ffi_get_progress_append_record_continuation(
  self_ : ProgressAppendRecord,
) -> @ffi.Js =
  #| (self_) => self_.continuation

///|
extern "js" fn ffi_get_rebuilt_submission_admission(
  self_ : RebuiltSubmission,
) -> ThreadAdmission =
  #| (self_) => self_.admission

///|
extern "js" fn ffi_get_rebuilt_submission_state(
  self_ : RebuiltSubmission,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_rebuilt_submission_joined_host_submission_id(
  self_ : RebuiltSubmission,
) -> @ffi.Js =
  #| (self_) => self_.joinedHostSubmissionId

///|
extern "js" fn ffi_get_rebuilt_submission_settlement(
  self_ : RebuiltSubmission,
) -> @ffi.Js =
  #| (self_) => self_.settlement

///|
extern "js" fn ffi_get_rebuilt_submission_unknown_tool_call_ids(
  self_ : RebuiltSubmission,
) -> @ffi.Js =
  #| (self_) => self_.unknownToolCallIds

///|
extern "js" fn ffi_get_rebuilt_submission_abort(
  self_ : RebuiltSubmission,
) -> @ffi.Js =
  #| (self_) => self_.abort

///|
extern "js" fn ffi_get_rebuilt_submission_approvals(
  self_ : RebuiltSubmission,
) -> @ffi.Js =
  #| (self_) => self_.approvals

///|
extern "js" fn ffi_get_rebuilt_submission_resolutions(
  self_ : RebuiltSubmission,
) -> @ffi.Js =
  #| (self_) => self_.resolutions

///|
extern "js" fn ffi_get_recalled_memory_text(self_ : RecalledMemory) -> String =
  #| (self_) => self_.text

///|
extern "js" fn ffi_get_recalled_memory_bytes(self_ : RecalledMemory) -> Double =
  #| (self_) => self_.bytes

///|
extern "js" fn ffi_get_recalled_memory_estimated_tokens(
  self_ : RecalledMemory,
) -> Double =
  #| (self_) => self_.estimatedTokens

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
extern "js" fn ffi_get_record_envelope_record_id(
  self_ : RecordEnvelope,
) -> String =
  #| (self_) => self_.recordId

///|
extern "js" fn ffi_get_record_envelope_family(self_ : RecordEnvelope) -> String =
  #| (self_) => self_.family

///|
extern "js" fn ffi_get_record_envelope_created_at(
  self_ : RecordEnvelope,
) -> @ffi.Js =
  #| (self_) => self_.createdAt

///|
extern "js" fn ffi_get_record_envelope_deployment_id(
  self_ : RecordEnvelope,
) -> String =
  #| (self_) => self_.deploymentId

///|
extern "js" fn ffi_get_recovery_explanation_decision_meaning(
  self_ : RecoveryExplanation,
) -> String =
  #| (self_) => self_.decisionMeaning

///|
extern "js" fn ffi_get_recovery_explanation_disposition(
  self_ : RecoveryExplanation,
) -> String =
  #| (self_) => self_.disposition

///|
extern "js" fn ffi_get_recovery_explanation_explained_at(
  self_ : RecoveryExplanation,
) -> @ffi.Js =
  #| (self_) => self_.explainedAt

///|
extern "js" fn ffi_get_recovery_report_submission_id(
  self_ : RecoveryReport,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_recovery_report_thread_id(
  self_ : RecoveryReport,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_recovery_report_disposition(
  self_ : RecoveryReport,
) -> String =
  #| (self_) => self_.disposition

///|
extern "js" fn ffi_get_recovery_snapshot_submission(
  self_ : RecoverySnapshot,
) -> SubmissionSnapshot =
  #| (self_) => self_.submission

///|
extern "js" fn ffi_get_recovery_snapshot_has_owner(
  self_ : RecoverySnapshot,
) -> @ffi.Js =
  #| (self_) => self_.hasOwner

///|
extern "js" fn ffi_get_recovery_snapshot_abort_intent(
  self_ : RecoverySnapshot,
) -> @ffi.Js =
  #| (self_) => self_.abortIntent

///|
extern "js" fn ffi_get_recovery_snapshot_host_submission_id(
  self_ : RecoverySnapshot,
) -> @ffi.Js =
  #| (self_) => self_.hostSubmissionId

///|
extern "js" fn ffi_get_recovery_snapshot_approval_decisions(
  self_ : RecoverySnapshot,
) -> @ffi.Js =
  #| (self_) => self_.approvalDecisions

///|
extern "js" fn ffi_get_recovery_snapshot_unknown_resolutions(
  self_ : RecoverySnapshot,
) -> @ffi.Js =
  #| (self_) => self_.unknownResolutions

///|
extern "js" fn ffi_get_recovery_snapshot_child_reservations(
  self_ : RecoverySnapshot,
) -> @ffi.Js =
  #| (self_) => self_.childReservations

///|
extern "js" fn ffi_get_recovery_sweep_result_reports(
  self_ : RecoverySweepResult,
) -> @ffi.Js =
  #| (self_) => self_.reports

///|
extern "js" fn ffi_get_recovery_sweep_result_blocked(
  self_ : RecoverySweepResult,
) -> @ffi.Js =
  #| (self_) => self_.blocked

///|
extern "js" fn ffi_get_recovery_sweep_result_work_reports(
  self_ : RecoverySweepResult,
) -> @ffi.Js =
  #| (self_) => self_.workReports

///|
extern "js" fn ffi_get_recovery_sweep_result_cursor(
  self_ : RecoverySweepResult,
) -> @ffi.Js =
  #| (self_) => self_.cursor

///|
extern "js" fn ffi_get_reserved_child_budget_reservation(
  self_ : ReservedChildBudget,
) -> ChildBudgetReservationSnapshot =
  #| (self_) => self_.reservation

///|
extern "js" fn ffi_get_reserved_child_budget_replayed(
  self_ : ReservedChildBudget,
) -> @ffi.Js =
  #| (self_) => self_.replayed

///|
extern "js" fn ffi_get_run_continuation_reference_result_record_id(
  self_ : RunContinuationReferenceResult,
) -> String =
  #| (self_) => self_.recordId

///|
extern "js" fn ffi_get_run_journal_projection_prompt(
  self_ : RunJournalProjection,
) -> @ffi.Js =
  #| (self_) => self_.prompt

///|
extern "js" fn ffi_get_run_journal_projection_history_before(
  self_ : RunJournalProjection,
) -> @ffi.Js =
  #| (self_) => self_.historyBefore

///|
extern "js" fn ffi_get_run_journal_projection_history_from(
  self_ : RunJournalProjection,
) -> Double =
  #| (self_) => self_.historyFrom

///|
extern "js" fn ffi_get_run_journal_projection_committed_turns(
  self_ : RunJournalProjection,
) -> Double =
  #| (self_) => self_.committedTurns

///|
extern "js" fn ffi_get_run_journal_projection_context_window_id(
  self_ : RunJournalProjection,
) -> @ffi.Js =
  #| (self_) => self_.contextWindowId

///|
extern "js" fn ffi_get_run_journal_projection_protected_context(
  self_ : RunJournalProjection,
) -> @ffi.Js =
  #| (self_) => self_.protectedContext

///|
extern "js" fn ffi_get_run_journal_projection_pending_context_tool_call_id(
  self_ : RunJournalProjection,
) -> @ffi.Js =
  #| (self_) => self_.pendingContextToolCallId

///|
extern "js" fn ffi_get_run_totals_model_calls(self_ : RunTotals) -> Double =
  #| (self_) => self_.modelCalls

///|
extern "js" fn ffi_get_run_totals_input_tokens(self_ : RunTotals) -> Double =
  #| (self_) => self_.inputTokens

///|
extern "js" fn ffi_get_run_totals_output_tokens(self_ : RunTotals) -> Double =
  #| (self_) => self_.outputTokens

///|
extern "js" fn ffi_get_run_totals_web_search_calls(
  self_ : RunTotals,
) -> @ffi.Js =
  #| (self_) => self_.webSearchCalls

///|
extern "js" fn ffi_get_run_totals_cost_microusd(self_ : RunTotals) -> Double =
  #| (self_) => self_.costMicrousd

///|
extern "js" fn ffi_get_run_totals_usage_status(self_ : RunTotals) -> @ffi.Js =
  #| (self_) => self_.usageStatus

///|
extern "js" fn ffi_get_run_totals_pricing_status(self_ : RunTotals) -> @ffi.Js =
  #| (self_) => self_.pricingStatus

///|
extern "js" fn ffi_get_run_totals_unobserved_model_calls(
  self_ : RunTotals,
) -> @ffi.Js =
  #| (self_) => self_.unobservedModelCalls

///|
extern "js" fn ffi_get_run_usage_summary_model_calls(
  self_ : RunUsageSummary,
) -> Double =
  #| (self_) => self_.modelCalls

///|
extern "js" fn ffi_get_run_usage_summary_web_search_calls(
  self_ : RunUsageSummary,
) -> @ffi.Js =
  #| (self_) => self_.webSearchCalls

///|
extern "js" fn ffi_get_run_usage_summary_cost_microusd(
  self_ : RunUsageSummary,
) -> Double =
  #| (self_) => self_.costMicrousd

///|
extern "js" fn ffi_get_run_usage_summary_usage_status(
  self_ : RunUsageSummary,
) -> @ffi.Js =
  #| (self_) => self_.usageStatus

///|
extern "js" fn ffi_get_run_usage_summary_pricing_status(
  self_ : RunUsageSummary,
) -> @ffi.Js =
  #| (self_) => self_.pricingStatus

///|
extern "js" fn ffi_get_run_usage_summary_unobserved_model_calls(
  self_ : RunUsageSummary,
) -> @ffi.Js =
  #| (self_) => self_.unobservedModelCalls

///|
extern "js" fn ffi_get_schedule_authorizer_prepare_result_policy_id(
  self_ : ScheduleAuthorizerPrepareResult,
) -> String =
  #| (self_) => self_.policyId

///|
extern "js" fn ffi_get_schedule_authorizer_prepare_result_decision_id(
  self_ : ScheduleAuthorizerPrepareResult,
) -> String =
  #| (self_) => self_.decisionId

///|
extern "js" fn ffi_get_schedule_driver_process_result_schedule_id(
  self_ : ScheduleDriverProcessResult,
) -> String =
  #| (self_) => self_.scheduleId

///|
extern "js" fn ffi_get_schedule_driver_process_result_creation_fingerprint(
  self_ : ScheduleDriverProcessResult,
) -> String =
  #| (self_) => self_.creationFingerprint

///|
extern "js" fn ffi_get_schedule_driver_process_result_created_by(
  self_ : ScheduleDriverProcessResult,
) -> String =
  #| (self_) => self_.createdBy

///|
extern "js" fn ffi_get_schedule_driver_process_result_created_at_millis(
  self_ : ScheduleDriverProcessResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_schedule_driver_process_result_updated_at_millis(
  self_ : ScheduleDriverProcessResult,
) -> Double =
  #| (self_) => self_.updatedAtMillis

///|
extern "js" fn ffi_get_schedule_driver_process_result_configuration_revision(
  self_ : ScheduleDriverProcessResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_schedule_driver_process_result_version(
  self_ : ScheduleDriverProcessResult,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_schedule_driver_process_result_state(
  self_ : ScheduleDriverProcessResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_schedule_driver_process_result_next_at_millis(
  self_ : ScheduleDriverProcessResult,
) -> @ffi.Js =
  #| (self_) => self_.nextAtMillis

///|
extern "js" fn ffi_get_schedule_driver_run_due_result_processed(
  self_ : ScheduleDriverRunDueResult,
) -> Double =
  #| (self_) => self_.processed

///|
extern "js" fn ffi_get_schedule_driver_run_due_result_failed(
  self_ : ScheduleDriverRunDueResult,
) -> Double =
  #| (self_) => self_.failed

///|
extern "js" fn ffi_get_schedule_store_change_result_schedule_id(
  self_ : ScheduleStoreChangeResult,
) -> String =
  #| (self_) => self_.scheduleId

///|
extern "js" fn ffi_get_schedule_store_change_result_creation_fingerprint(
  self_ : ScheduleStoreChangeResult,
) -> String =
  #| (self_) => self_.creationFingerprint

///|
extern "js" fn ffi_get_schedule_store_change_result_created_by(
  self_ : ScheduleStoreChangeResult,
) -> String =
  #| (self_) => self_.createdBy

///|
extern "js" fn ffi_get_schedule_store_change_result_created_at_millis(
  self_ : ScheduleStoreChangeResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_schedule_store_change_result_updated_at_millis(
  self_ : ScheduleStoreChangeResult,
) -> Double =
  #| (self_) => self_.updatedAtMillis

///|
extern "js" fn ffi_get_schedule_store_change_result_configuration_revision(
  self_ : ScheduleStoreChangeResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_schedule_store_change_result_version(
  self_ : ScheduleStoreChangeResult,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_schedule_store_change_result_state(
  self_ : ScheduleStoreChangeResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_schedule_store_change_result_next_at_millis(
  self_ : ScheduleStoreChangeResult,
) -> @ffi.Js =
  #| (self_) => self_.nextAtMillis

///|
extern "js" fn ffi_get_schedule_store_due_result_item_schedule_id(
  self_ : ScheduleStoreDueResultItem,
) -> String =
  #| (self_) => self_.scheduleId

///|
extern "js" fn ffi_get_schedule_store_due_result_item_deadline_at_millis(
  self_ : ScheduleStoreDueResultItem,
) -> Double =
  #| (self_) => self_.deadlineAtMillis

///|
extern "js" fn ffi_get_schedule_store_insert_result_schedule_id(
  self_ : ScheduleStoreInsertResult,
) -> String =
  #| (self_) => self_.scheduleId

///|
extern "js" fn ffi_get_schedule_store_insert_result_creation_fingerprint(
  self_ : ScheduleStoreInsertResult,
) -> String =
  #| (self_) => self_.creationFingerprint

///|
extern "js" fn ffi_get_schedule_store_insert_result_created_by(
  self_ : ScheduleStoreInsertResult,
) -> String =
  #| (self_) => self_.createdBy

///|
extern "js" fn ffi_get_schedule_store_insert_result_created_at_millis(
  self_ : ScheduleStoreInsertResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_schedule_store_insert_result_updated_at_millis(
  self_ : ScheduleStoreInsertResult,
) -> Double =
  #| (self_) => self_.updatedAtMillis

///|
extern "js" fn ffi_get_schedule_store_insert_result_configuration_revision(
  self_ : ScheduleStoreInsertResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_schedule_store_insert_result_version(
  self_ : ScheduleStoreInsertResult,
) -> Double =
  #| (self_) => self_.version

///|
extern "js" fn ffi_get_schedule_store_insert_result_state(
  self_ : ScheduleStoreInsertResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_schedule_store_insert_result_next_at_millis(
  self_ : ScheduleStoreInsertResult,
) -> @ffi.Js =
  #| (self_) => self_.nextAtMillis

///|
extern "js" fn ffi_get_schedule_store_list_result_next(
  self_ : ScheduleStoreListResult,
) -> @ffi.Js =
  #| (self_) => self_.next

///|
extern "js" fn ffi_get_schedule_transition_schedule_key_of_out_schedule_id(
  self_ : ScheduleTransitionScheduleKeyOfOut,
) -> String =
  #| (self_) => self_.scheduleId

///|
extern "js" fn ffi_get_scheduling_cancel_result_schedule_id(
  self_ : SchedulingCancelResult,
) -> String =
  #| (self_) => self_.scheduleId

///|
extern "js" fn ffi_get_scheduling_cancel_result_created_at_millis(
  self_ : SchedulingCancelResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_scheduling_cancel_result_updated_at_millis(
  self_ : SchedulingCancelResult,
) -> Double =
  #| (self_) => self_.updatedAtMillis

///|
extern "js" fn ffi_get_scheduling_cancel_result_configuration_revision(
  self_ : SchedulingCancelResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_scheduling_cancel_result_state(
  self_ : SchedulingCancelResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_scheduling_cancel_result_next_at_millis(
  self_ : SchedulingCancelResult,
) -> @ffi.Js =
  #| (self_) => self_.nextAtMillis

///|
extern "js" fn ffi_get_scheduling_cancel_result_observed_at_millis(
  self_ : SchedulingCancelResult,
) -> Double =
  #| (self_) => self_.observedAtMillis

///|
extern "js" fn ffi_get_scheduling_cancel_result_pending_age_millis(
  self_ : SchedulingCancelResult,
) -> @ffi.Js =
  #| (self_) => self_.pendingAgeMillis

///|
extern "js" fn ffi_get_scheduling_cancel_result_lateness_millis(
  self_ : SchedulingCancelResult,
) -> Double =
  #| (self_) => self_.latenessMillis

///|
extern "js" fn ffi_get_scheduling_create_result_schedule_id(
  self_ : SchedulingCreateResult,
) -> String =
  #| (self_) => self_.scheduleId

///|
extern "js" fn ffi_get_scheduling_create_result_created_at_millis(
  self_ : SchedulingCreateResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_scheduling_create_result_updated_at_millis(
  self_ : SchedulingCreateResult,
) -> Double =
  #| (self_) => self_.updatedAtMillis

///|
extern "js" fn ffi_get_scheduling_create_result_configuration_revision(
  self_ : SchedulingCreateResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_scheduling_create_result_state(
  self_ : SchedulingCreateResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_scheduling_create_result_next_at_millis(
  self_ : SchedulingCreateResult,
) -> @ffi.Js =
  #| (self_) => self_.nextAtMillis

///|
extern "js" fn ffi_get_scheduling_create_result_observed_at_millis(
  self_ : SchedulingCreateResult,
) -> Double =
  #| (self_) => self_.observedAtMillis

///|
extern "js" fn ffi_get_scheduling_create_result_pending_age_millis(
  self_ : SchedulingCreateResult,
) -> @ffi.Js =
  #| (self_) => self_.pendingAgeMillis

///|
extern "js" fn ffi_get_scheduling_create_result_lateness_millis(
  self_ : SchedulingCreateResult,
) -> Double =
  #| (self_) => self_.latenessMillis

///|
extern "js" fn ffi_get_scheduling_get_result_schedule_id(
  self_ : SchedulingGetResult,
) -> String =
  #| (self_) => self_.scheduleId

///|
extern "js" fn ffi_get_scheduling_get_result_created_at_millis(
  self_ : SchedulingGetResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_scheduling_get_result_updated_at_millis(
  self_ : SchedulingGetResult,
) -> Double =
  #| (self_) => self_.updatedAtMillis

///|
extern "js" fn ffi_get_scheduling_get_result_configuration_revision(
  self_ : SchedulingGetResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_scheduling_get_result_state(
  self_ : SchedulingGetResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_scheduling_get_result_next_at_millis(
  self_ : SchedulingGetResult,
) -> @ffi.Js =
  #| (self_) => self_.nextAtMillis

///|
extern "js" fn ffi_get_scheduling_get_result_observed_at_millis(
  self_ : SchedulingGetResult,
) -> Double =
  #| (self_) => self_.observedAtMillis

///|
extern "js" fn ffi_get_scheduling_get_result_pending_age_millis(
  self_ : SchedulingGetResult,
) -> @ffi.Js =
  #| (self_) => self_.pendingAgeMillis

///|
extern "js" fn ffi_get_scheduling_get_result_lateness_millis(
  self_ : SchedulingGetResult,
) -> Double =
  #| (self_) => self_.latenessMillis

///|
extern "js" fn ffi_get_scheduling_list_result_next(
  self_ : SchedulingListResult,
) -> @ffi.Js =
  #| (self_) => self_.next

///|
extern "js" fn ffi_get_scheduling_pause_result_schedule_id(
  self_ : SchedulingPauseResult,
) -> String =
  #| (self_) => self_.scheduleId

///|
extern "js" fn ffi_get_scheduling_pause_result_created_at_millis(
  self_ : SchedulingPauseResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_scheduling_pause_result_updated_at_millis(
  self_ : SchedulingPauseResult,
) -> Double =
  #| (self_) => self_.updatedAtMillis

///|
extern "js" fn ffi_get_scheduling_pause_result_configuration_revision(
  self_ : SchedulingPauseResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_scheduling_pause_result_state(
  self_ : SchedulingPauseResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_scheduling_pause_result_next_at_millis(
  self_ : SchedulingPauseResult,
) -> @ffi.Js =
  #| (self_) => self_.nextAtMillis

///|
extern "js" fn ffi_get_scheduling_pause_result_observed_at_millis(
  self_ : SchedulingPauseResult,
) -> Double =
  #| (self_) => self_.observedAtMillis

///|
extern "js" fn ffi_get_scheduling_pause_result_pending_age_millis(
  self_ : SchedulingPauseResult,
) -> @ffi.Js =
  #| (self_) => self_.pendingAgeMillis

///|
extern "js" fn ffi_get_scheduling_pause_result_lateness_millis(
  self_ : SchedulingPauseResult,
) -> Double =
  #| (self_) => self_.latenessMillis

///|
extern "js" fn ffi_get_scheduling_recover_result_schedule_id(
  self_ : SchedulingRecoverResult,
) -> String =
  #| (self_) => self_.scheduleId

///|
extern "js" fn ffi_get_scheduling_recover_result_created_at_millis(
  self_ : SchedulingRecoverResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_scheduling_recover_result_updated_at_millis(
  self_ : SchedulingRecoverResult,
) -> Double =
  #| (self_) => self_.updatedAtMillis

///|
extern "js" fn ffi_get_scheduling_recover_result_configuration_revision(
  self_ : SchedulingRecoverResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_scheduling_recover_result_state(
  self_ : SchedulingRecoverResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_scheduling_recover_result_next_at_millis(
  self_ : SchedulingRecoverResult,
) -> @ffi.Js =
  #| (self_) => self_.nextAtMillis

///|
extern "js" fn ffi_get_scheduling_recover_result_observed_at_millis(
  self_ : SchedulingRecoverResult,
) -> Double =
  #| (self_) => self_.observedAtMillis

///|
extern "js" fn ffi_get_scheduling_recover_result_pending_age_millis(
  self_ : SchedulingRecoverResult,
) -> @ffi.Js =
  #| (self_) => self_.pendingAgeMillis

///|
extern "js" fn ffi_get_scheduling_recover_result_lateness_millis(
  self_ : SchedulingRecoverResult,
) -> Double =
  #| (self_) => self_.latenessMillis

///|
extern "js" fn ffi_get_scheduling_resume_result_schedule_id(
  self_ : SchedulingResumeResult,
) -> String =
  #| (self_) => self_.scheduleId

///|
extern "js" fn ffi_get_scheduling_resume_result_created_at_millis(
  self_ : SchedulingResumeResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_scheduling_resume_result_updated_at_millis(
  self_ : SchedulingResumeResult,
) -> Double =
  #| (self_) => self_.updatedAtMillis

///|
extern "js" fn ffi_get_scheduling_resume_result_configuration_revision(
  self_ : SchedulingResumeResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_scheduling_resume_result_state(
  self_ : SchedulingResumeResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_scheduling_resume_result_next_at_millis(
  self_ : SchedulingResumeResult,
) -> @ffi.Js =
  #| (self_) => self_.nextAtMillis

///|
extern "js" fn ffi_get_scheduling_resume_result_observed_at_millis(
  self_ : SchedulingResumeResult,
) -> Double =
  #| (self_) => self_.observedAtMillis

///|
extern "js" fn ffi_get_scheduling_resume_result_pending_age_millis(
  self_ : SchedulingResumeResult,
) -> @ffi.Js =
  #| (self_) => self_.pendingAgeMillis

///|
extern "js" fn ffi_get_scheduling_resume_result_lateness_millis(
  self_ : SchedulingResumeResult,
) -> Double =
  #| (self_) => self_.latenessMillis

///|
extern "js" fn ffi_get_scheduling_update_result_schedule_id(
  self_ : SchedulingUpdateResult,
) -> String =
  #| (self_) => self_.scheduleId

///|
extern "js" fn ffi_get_scheduling_update_result_created_at_millis(
  self_ : SchedulingUpdateResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_scheduling_update_result_updated_at_millis(
  self_ : SchedulingUpdateResult,
) -> Double =
  #| (self_) => self_.updatedAtMillis

///|
extern "js" fn ffi_get_scheduling_update_result_configuration_revision(
  self_ : SchedulingUpdateResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_scheduling_update_result_state(
  self_ : SchedulingUpdateResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_scheduling_update_result_next_at_millis(
  self_ : SchedulingUpdateResult,
) -> @ffi.Js =
  #| (self_) => self_.nextAtMillis

///|
extern "js" fn ffi_get_scheduling_update_result_observed_at_millis(
  self_ : SchedulingUpdateResult,
) -> Double =
  #| (self_) => self_.observedAtMillis

///|
extern "js" fn ffi_get_scheduling_update_result_pending_age_millis(
  self_ : SchedulingUpdateResult,
) -> @ffi.Js =
  #| (self_) => self_.pendingAgeMillis

///|
extern "js" fn ffi_get_scheduling_update_result_lateness_millis(
  self_ : SchedulingUpdateResult,
) -> Double =
  #| (self_) => self_.latenessMillis

///|
extern "js" fn ffi_get_semantic_candidate_result_scanned_chunks(
  self_ : SemanticCandidateResult,
) -> Double =
  #| (self_) => self_.scannedChunks

///|
extern "js" fn ffi_get_semantic_candidate_result_stale_excluded(
  self_ : SemanticCandidateResult,
) -> Double =
  #| (self_) => self_.staleExcluded

///|
extern "js" fn ffi_get_semantic_candidate_result_unauthorized_excluded(
  self_ : SemanticCandidateResult,
) -> Double =
  #| (self_) => self_.unauthorizedExcluded

///|
extern "js" fn ffi_get_semantic_index_result_status(
  self_ : SemanticIndexResult,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_semantic_index_result_embedded_chunks(
  self_ : SemanticIndexResult,
) -> Double =
  #| (self_) => self_.embeddedChunks

///|
extern "js" fn ffi_get_semantic_index_result_embedded_bytes(
  self_ : SemanticIndexResult,
) -> Double =
  #| (self_) => self_.embeddedBytes

///|
extern "js" fn ffi_get_semantic_index_result_input_tokens(
  self_ : SemanticIndexResult,
) -> @ffi.Js =
  #| (self_) => self_.inputTokens

///|
extern "js" fn ffi_get_semantic_index_result_started_at(
  self_ : SemanticIndexResult,
) -> Double =
  #| (self_) => self_.startedAt

///|
extern "js" fn ffi_get_semantic_index_result_finished_at(
  self_ : SemanticIndexResult,
) -> Double =
  #| (self_) => self_.finishedAt

///|
extern "js" fn ffi_get_semantic_index_result_key(
  self_ : SemanticIndexResult,
) -> MemoryKey =
  #| (self_) => self_.key

///|
extern "js" fn ffi_get_semantic_query_result_scanned_chunks(
  self_ : SemanticQueryResult,
) -> Double =
  #| (self_) => self_.scannedChunks

///|
extern "js" fn ffi_get_semantic_query_result_stale_excluded(
  self_ : SemanticQueryResult,
) -> Double =
  #| (self_) => self_.staleExcluded

///|
extern "js" fn ffi_get_semantic_query_result_unauthorized_excluded(
  self_ : SemanticQueryResult,
) -> Double =
  #| (self_) => self_.unauthorizedExcluded

///|
extern "js" fn ffi_get_semantic_query_result_query_bytes(
  self_ : SemanticQueryResult,
) -> Double =
  #| (self_) => self_.queryBytes

///|
extern "js" fn ffi_get_semantic_query_result_input_tokens(
  self_ : SemanticQueryResult,
) -> @ffi.Js =
  #| (self_) => self_.inputTokens

///|
extern "js" fn ffi_get_semantic_query_result_started_at(
  self_ : SemanticQueryResult,
) -> Double =
  #| (self_) => self_.startedAt

///|
extern "js" fn ffi_get_semantic_query_result_finished_at(
  self_ : SemanticQueryResult,
) -> Double =
  #| (self_) => self_.finishedAt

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
extern "js" fn ffi_get_settlement_run_disposition(
  self_ : Settlement,
) -> @ffi.Js =
  #| (self_) => self_.runDisposition

///|
extern "js" fn ffi_get_settlement_usage_summary(self_ : Settlement) -> @ffi.Js =
  #| (self_) => self_.usageSummary

///|
extern "js" fn ffi_get_settlement_settled_at(self_ : Settlement) -> @ffi.Js =
  #| (self_) => self_.settledAt

///|
extern "js" fn ffi_get_settlement_publication_result_record(
  self_ : SettlementPublicationResult,
) -> RecordEnvelope =
  #| (self_) => self_.record

///|
extern "js" fn ffi_get_settlement_publication_result_tail_sequence(
  self_ : SettlementPublicationResult,
) -> Double =
  #| (self_) => self_.tailSequence

///|
extern "js" fn ffi_get_settlement_publication_result_replayed(
  self_ : SettlementPublicationResult,
) -> @ffi.Js =
  #| (self_) => self_.replayed

///|
extern "js" fn ffi_get_settlement_publisher_validate_publication_result_record(
  self_ : SettlementPublisherValidatePublicationResult,
) -> RecordEnvelope =
  #| (self_) => self_.record

///|
extern "js" fn ffi_get_settlement_publisher_validate_publication_result_settlement(
  self_ : SettlementPublisherValidatePublicationResult,
) -> SubmissionSettledRecord =
  #| (self_) => self_.settlement

///|
extern "js" fn ffi_get_subagent_delegation_caps_max_total_child_invocations(
  self_ : SubagentDelegationCaps,
) -> @ffi.Js =
  #| (self_) => self_.maxTotalChildInvocations

///|
extern "js" fn ffi_get_subagent_delegation_caps_max_concurrent_children(
  self_ : SubagentDelegationCaps,
) -> @ffi.Js =
  #| (self_) => self_.maxConcurrentChildren

///|
extern "js" fn ffi_get_subagent_delegation_caps_max_turns(
  self_ : SubagentDelegationCaps,
) -> @ffi.Js =
  #| (self_) => self_.maxTurns

///|
extern "js" fn ffi_get_subagent_delegation_caps_max_tool_calls(
  self_ : SubagentDelegationCaps,
) -> @ffi.Js =
  #| (self_) => self_.maxToolCalls

///|
extern "js" fn ffi_get_subagent_delegation_caps_max_duration_millis(
  self_ : SubagentDelegationCaps,
) -> @ffi.Js =
  #| (self_) => self_.maxDurationMillis

///|
extern "js" fn ffi_get_subagent_delegation_caps_max_input_tokens(
  self_ : SubagentDelegationCaps,
) -> @ffi.Js =
  #| (self_) => self_.maxInputTokens

///|
extern "js" fn ffi_get_subagent_delegation_caps_max_output_tokens(
  self_ : SubagentDelegationCaps,
) -> @ffi.Js =
  #| (self_) => self_.maxOutputTokens

///|
extern "js" fn ffi_get_subagent_delegation_caps_max_cost_microusd(
  self_ : SubagentDelegationCaps,
) -> @ffi.Js =
  #| (self_) => self_.maxCostMicrousd

///|
extern "js" fn ffi_get_subagent_delegation_caps_max_result_bytes(
  self_ : SubagentDelegationCaps,
) -> @ffi.Js =
  #| (self_) => self_.maxResultBytes

///|
extern "js" fn ffi_get_subagent_grant_allowed_tool_names(
  self_ : SubagentGrant,
) -> @ffi.Js =
  #| (self_) => self_.allowedToolNames

///|
extern "js" fn ffi_get_subagent_grant_max_depth(
  self_ : SubagentGrant,
) -> Double =
  #| (self_) => self_.maxDepth

///|
extern "js" fn ffi_get_subagent_grant_child_lifetimes(
  self_ : SubagentGrant,
) -> @ffi.Js =
  #| (self_) => self_.childLifetimes

///|
extern "js" fn ffi_get_subagent_host_list_result_next(
  self_ : SubagentHostListResult,
) -> @ffi.Js =
  #| (self_) => self_.next

///|
extern "js" fn ffi_get_subagent_host_observe_elem_sequence(
  self_ : SubagentHostObserveElem,
) -> Double =
  #| (self_) => self_.sequence

///|
extern "js" fn ffi_get_subagent_host_observe_elem_record_id(
  self_ : SubagentHostObserveElem,
) -> String =
  #| (self_) => self_.recordId

///|
extern "js" fn ffi_get_subagent_host_observe_elem_record(
  self_ : SubagentHostObserveElem,
) -> @ffi.Js =
  #| (self_) => self_.record

///|
extern "js" fn ffi_get_subagent_host_stop_result_idempotency_key(
  self_ : SubagentHostStopResult,
) -> String =
  #| (self_) => self_.idempotencyKey

///|
extern "js" fn ffi_get_subagent_host_summary_result_latest_receipt(
  self_ : SubagentHostSummaryResult,
) -> @ffi.Js =
  #| (self_) => self_.latestReceipt

///|
extern "js" fn ffi_get_subagent_host_summary_result_state(
  self_ : SubagentHostSummaryResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subagent_inspect_result_latest_receipt(
  self_ : SubagentInspectResult,
) -> @ffi.Js =
  #| (self_) => self_.latestReceipt

///|
extern "js" fn ffi_get_subagent_inspect_result_state(
  self_ : SubagentInspectResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subagent_list_result_next(
  self_ : SubagentListResult,
) -> @ffi.Js =
  #| (self_) => self_.next

///|
extern "js" fn ffi_get_subagent_observe_elem_sequence(
  self_ : SubagentObserveElem,
) -> Double =
  #| (self_) => self_.sequence

///|
extern "js" fn ffi_get_subagent_observe_elem_record_id(
  self_ : SubagentObserveElem,
) -> String =
  #| (self_) => self_.recordId

///|
extern "js" fn ffi_get_subagent_observe_elem_record(
  self_ : SubagentObserveElem,
) -> @ffi.Js =
  #| (self_) => self_.record

///|
extern "js" fn ffi_get_subagent_parent_budget_view_parent_run_id(
  self_ : SubagentParentBudgetView,
) -> String =
  #| (self_) => self_.parentRunId

///|
extern "js" fn ffi_get_subagent_parent_budget_view_caps(
  self_ : SubagentParentBudgetView,
) -> SubagentDelegationCaps =
  #| (self_) => self_.caps

///|
extern "js" fn ffi_get_subagent_parent_budget_view_total_child_invocations(
  self_ : SubagentParentBudgetView,
) -> Double =
  #| (self_) => self_.totalChildInvocations

///|
extern "js" fn ffi_get_subagent_parent_budget_view_cumulative_overrun(
  self_ : SubagentParentBudgetView,
) -> SubagentReservationAmounts =
  #| (self_) => self_.cumulativeOverrun

///|
extern "js" fn ffi_get_subagent_parent_budget_view_reservations(
  self_ : SubagentParentBudgetView,
) -> @ffi.Js =
  #| (self_) => self_.reservations

///|
extern "js" fn ffi_get_subagent_reservation_amounts_turns(
  self_ : SubagentReservationAmounts,
) -> Double =
  #| (self_) => self_.turns

///|
extern "js" fn ffi_get_subagent_reservation_amounts_tool_calls(
  self_ : SubagentReservationAmounts,
) -> Double =
  #| (self_) => self_.toolCalls

///|
extern "js" fn ffi_get_subagent_reservation_amounts_duration_millis(
  self_ : SubagentReservationAmounts,
) -> Double =
  #| (self_) => self_.durationMillis

///|
extern "js" fn ffi_get_subagent_reservation_amounts_input_tokens(
  self_ : SubagentReservationAmounts,
) -> Double =
  #| (self_) => self_.inputTokens

///|
extern "js" fn ffi_get_subagent_reservation_amounts_output_tokens(
  self_ : SubagentReservationAmounts,
) -> Double =
  #| (self_) => self_.outputTokens

///|
extern "js" fn ffi_get_subagent_reservation_amounts_cost_microusd(
  self_ : SubagentReservationAmounts,
) -> Double =
  #| (self_) => self_.costMicrousd

///|
extern "js" fn ffi_get_subagent_reservation_amounts_result_bytes(
  self_ : SubagentReservationAmounts,
) -> Double =
  #| (self_) => self_.resultBytes

///|
extern "js" fn ffi_get_subagent_reservation_view_reservation_id(
  self_ : SubagentReservationView,
) -> String =
  #| (self_) => self_.reservationId

///|
extern "js" fn ffi_get_subagent_reservation_view_parent_run_id(
  self_ : SubagentReservationView,
) -> String =
  #| (self_) => self_.parentRunId

///|
extern "js" fn ffi_get_subagent_reservation_view_parent_tool_call_id(
  self_ : SubagentReservationView,
) -> String =
  #| (self_) => self_.parentToolCallId

///|
extern "js" fn ffi_get_subagent_reservation_view_status(
  self_ : SubagentReservationView,
) -> String =
  #| (self_) => self_.status

///|
extern "js" fn ffi_get_subagent_reservation_view_allocated(
  self_ : SubagentReservationView,
) -> SubagentReservationAmounts =
  #| (self_) => self_.allocated

///|
extern "js" fn ffi_get_subagent_reservation_view_observed_consumed(
  self_ : SubagentReservationView,
) -> SubagentObservedUsage =
  #| (self_) => self_.observedConsumed

///|
extern "js" fn ffi_get_subagent_reservation_view_covered_consumed(
  self_ : SubagentReservationView,
) -> SubagentReservationAmounts =
  #| (self_) => self_.coveredConsumed

///|
extern "js" fn ffi_get_subagent_reservation_view_released(
  self_ : SubagentReservationView,
) -> SubagentReservationAmounts =
  #| (self_) => self_.released

///|
extern "js" fn ffi_get_subagent_reservation_view_overrun(
  self_ : SubagentReservationView,
) -> SubagentReservationAmounts =
  #| (self_) => self_.overrun

///|
extern "js" fn ffi_get_subagent_stop_result_idempotency_key(
  self_ : SubagentStopResult,
) -> String =
  #| (self_) => self_.idempotencyKey

///|
extern "js" fn ffi_get_subscription_authorizer_prepare_result_policy_id(
  self_ : SubscriptionAuthorizerPrepareResult,
) -> String =
  #| (self_) => self_.policyId

///|
extern "js" fn ffi_get_subscription_authorizer_prepare_result_decision_id(
  self_ : SubscriptionAuthorizerPrepareResult,
) -> String =
  #| (self_) => self_.decisionId

///|
extern "js" fn ffi_get_subscription_intake_accept_result_event_id(
  self_ : SubscriptionIntakeAcceptResult,
) -> String =
  #| (self_) => self_.eventId

///|
extern "js" fn ffi_get_subscription_intake_accept_result_accepted_at_millis(
  self_ : SubscriptionIntakeAcceptResult,
) -> Double =
  #| (self_) => self_.acceptedAtMillis

///|
extern "js" fn ffi_get_subscription_intake_status_result_event_id(
  self_ : SubscriptionIntakeStatusResult,
) -> String =
  #| (self_) => self_.eventId

///|
extern "js" fn ffi_get_subscription_intake_status_result_accepted_at_millis(
  self_ : SubscriptionIntakeStatusResult,
) -> Double =
  #| (self_) => self_.acceptedAtMillis

///|
extern "js" fn ffi_get_subscription_intake_status_result_routing_complete(
  self_ : SubscriptionIntakeStatusResult,
) -> @ffi.Js =
  #| (self_) => self_.routingComplete

///|
extern "js" fn ffi_get_subscription_intake_status_result_routing_failure(
  self_ : SubscriptionIntakeStatusResult,
) -> @ffi.Js =
  #| (self_) => self_.routingFailure

///|
extern "js" fn ffi_get_subscription_intake_status_result_next_attempt_at_millis(
  self_ : SubscriptionIntakeStatusResult,
) -> Double =
  #| (self_) => self_.nextAttemptAtMillis

///|
extern "js" fn ffi_get_subscriptions_cancel_subscription_result_mode(
  self_ : SubscriptionsCancelSubscriptionResult,
) -> String =
  #| (self_) => self_.mode

///|
extern "js" fn ffi_get_subscriptions_cancel_subscription_result_state(
  self_ : SubscriptionsCancelSubscriptionResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscriptions_cancel_subscription_result_configuration_revision(
  self_ : SubscriptionsCancelSubscriptionResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscriptions_cancel_subscription_result_configuration_fingerprint(
  self_ : SubscriptionsCancelSubscriptionResult,
) -> String =
  #| (self_) => self_.configurationFingerprint

///|
extern "js" fn ffi_get_subscriptions_cancel_subscription_result_admission_group(
  self_ : SubscriptionsCancelSubscriptionResult,
) -> @ffi.Js =
  #| (self_) => self_.admissionGroup

///|
extern "js" fn ffi_get_subscriptions_cancel_subscription_result_created_at_millis(
  self_ : SubscriptionsCancelSubscriptionResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_subscriptions_cancel_subscription_result_expires_at_millis(
  self_ : SubscriptionsCancelSubscriptionResult,
) -> @ffi.Js =
  #| (self_) => self_.expiresAtMillis

///|
extern "js" fn ffi_get_subscriptions_get_subscription_result_mode(
  self_ : SubscriptionsGetSubscriptionResult,
) -> String =
  #| (self_) => self_.mode

///|
extern "js" fn ffi_get_subscriptions_get_subscription_result_state(
  self_ : SubscriptionsGetSubscriptionResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscriptions_get_subscription_result_configuration_revision(
  self_ : SubscriptionsGetSubscriptionResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscriptions_get_subscription_result_configuration_fingerprint(
  self_ : SubscriptionsGetSubscriptionResult,
) -> String =
  #| (self_) => self_.configurationFingerprint

///|
extern "js" fn ffi_get_subscriptions_get_subscription_result_admission_group(
  self_ : SubscriptionsGetSubscriptionResult,
) -> @ffi.Js =
  #| (self_) => self_.admissionGroup

///|
extern "js" fn ffi_get_subscriptions_get_subscription_result_created_at_millis(
  self_ : SubscriptionsGetSubscriptionResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_subscriptions_get_subscription_result_expires_at_millis(
  self_ : SubscriptionsGetSubscriptionResult,
) -> @ffi.Js =
  #| (self_) => self_.expiresAtMillis

///|
extern "js" fn ffi_get_subscriptions_list_deliveries_result_next(
  self_ : SubscriptionsListDeliveriesResult,
) -> @ffi.Js =
  #| (self_) => self_.next

///|
extern "js" fn ffi_get_subscriptions_list_subscriptions_result_next(
  self_ : SubscriptionsListSubscriptionsResult,
) -> @ffi.Js =
  #| (self_) => self_.next

///|
extern "js" fn ffi_get_subscriptions_pause_subscription_result_mode(
  self_ : SubscriptionsPauseSubscriptionResult,
) -> String =
  #| (self_) => self_.mode

///|
extern "js" fn ffi_get_subscriptions_pause_subscription_result_state(
  self_ : SubscriptionsPauseSubscriptionResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscriptions_pause_subscription_result_configuration_revision(
  self_ : SubscriptionsPauseSubscriptionResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscriptions_pause_subscription_result_configuration_fingerprint(
  self_ : SubscriptionsPauseSubscriptionResult,
) -> String =
  #| (self_) => self_.configurationFingerprint

///|
extern "js" fn ffi_get_subscriptions_pause_subscription_result_admission_group(
  self_ : SubscriptionsPauseSubscriptionResult,
) -> @ffi.Js =
  #| (self_) => self_.admissionGroup

///|
extern "js" fn ffi_get_subscriptions_pause_subscription_result_created_at_millis(
  self_ : SubscriptionsPauseSubscriptionResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_subscriptions_pause_subscription_result_expires_at_millis(
  self_ : SubscriptionsPauseSubscriptionResult,
) -> @ffi.Js =
  #| (self_) => self_.expiresAtMillis

///|
extern "js" fn ffi_get_subscriptions_recover_delivery_result_state(
  self_ : SubscriptionsRecoverDeliveryResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscriptions_recover_delivery_result_configuration_revision(
  self_ : SubscriptionsRecoverDeliveryResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscriptions_recover_delivery_result_observe_settlement(
  self_ : SubscriptionsRecoverDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.observeSettlement

///|
extern "js" fn ffi_get_subscriptions_recover_delivery_result_settled_at_millis(
  self_ : SubscriptionsRecoverDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.settledAtMillis

///|
extern "js" fn ffi_get_subscriptions_recover_delivery_result_receipt(
  self_ : SubscriptionsRecoverDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_subscriptions_recover_subscription_result_mode(
  self_ : SubscriptionsRecoverSubscriptionResult,
) -> String =
  #| (self_) => self_.mode

///|
extern "js" fn ffi_get_subscriptions_recover_subscription_result_state(
  self_ : SubscriptionsRecoverSubscriptionResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscriptions_recover_subscription_result_configuration_revision(
  self_ : SubscriptionsRecoverSubscriptionResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscriptions_recover_subscription_result_configuration_fingerprint(
  self_ : SubscriptionsRecoverSubscriptionResult,
) -> String =
  #| (self_) => self_.configurationFingerprint

///|
extern "js" fn ffi_get_subscriptions_recover_subscription_result_admission_group(
  self_ : SubscriptionsRecoverSubscriptionResult,
) -> @ffi.Js =
  #| (self_) => self_.admissionGroup

///|
extern "js" fn ffi_get_subscriptions_recover_subscription_result_created_at_millis(
  self_ : SubscriptionsRecoverSubscriptionResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_subscriptions_recover_subscription_result_expires_at_millis(
  self_ : SubscriptionsRecoverSubscriptionResult,
) -> @ffi.Js =
  #| (self_) => self_.expiresAtMillis

///|
extern "js" fn ffi_get_subscriptions_resume_subscription_result_mode(
  self_ : SubscriptionsResumeSubscriptionResult,
) -> String =
  #| (self_) => self_.mode

///|
extern "js" fn ffi_get_subscriptions_resume_subscription_result_state(
  self_ : SubscriptionsResumeSubscriptionResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscriptions_resume_subscription_result_configuration_revision(
  self_ : SubscriptionsResumeSubscriptionResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscriptions_resume_subscription_result_configuration_fingerprint(
  self_ : SubscriptionsResumeSubscriptionResult,
) -> String =
  #| (self_) => self_.configurationFingerprint

///|
extern "js" fn ffi_get_subscriptions_resume_subscription_result_admission_group(
  self_ : SubscriptionsResumeSubscriptionResult,
) -> @ffi.Js =
  #| (self_) => self_.admissionGroup

///|
extern "js" fn ffi_get_subscriptions_resume_subscription_result_created_at_millis(
  self_ : SubscriptionsResumeSubscriptionResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_subscriptions_resume_subscription_result_expires_at_millis(
  self_ : SubscriptionsResumeSubscriptionResult,
) -> @ffi.Js =
  #| (self_) => self_.expiresAtMillis

///|
extern "js" fn ffi_get_subscriptions_subscribe_result_mode(
  self_ : SubscriptionsSubscribeResult,
) -> String =
  #| (self_) => self_.mode

///|
extern "js" fn ffi_get_subscriptions_subscribe_result_state(
  self_ : SubscriptionsSubscribeResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscriptions_subscribe_result_configuration_revision(
  self_ : SubscriptionsSubscribeResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscriptions_subscribe_result_configuration_fingerprint(
  self_ : SubscriptionsSubscribeResult,
) -> String =
  #| (self_) => self_.configurationFingerprint

///|
extern "js" fn ffi_get_subscriptions_subscribe_result_admission_group(
  self_ : SubscriptionsSubscribeResult,
) -> @ffi.Js =
  #| (self_) => self_.admissionGroup

///|
extern "js" fn ffi_get_subscriptions_subscribe_result_created_at_millis(
  self_ : SubscriptionsSubscribeResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_subscriptions_subscribe_result_expires_at_millis(
  self_ : SubscriptionsSubscribeResult,
) -> @ffi.Js =
  #| (self_) => self_.expiresAtMillis

///|
extern "js" fn ffi_get_subscription_store_accept_result_event_id(
  self_ : SubscriptionStoreAcceptResult,
) -> String =
  #| (self_) => self_.eventId

///|
extern "js" fn ffi_get_subscription_store_accept_result_matching_key(
  self_ : SubscriptionStoreAcceptResult,
) -> String =
  #| (self_) => self_.matchingKey

///|
extern "js" fn ffi_get_subscription_store_accept_result_payload(
  self_ : SubscriptionStoreAcceptResult,
) -> @ffi.Js =
  #| (self_) => self_.payload

///|
extern "js" fn ffi_get_subscription_store_accept_result_payload_digest(
  self_ : SubscriptionStoreAcceptResult,
) -> String =
  #| (self_) => self_.payloadDigest

///|
extern "js" fn ffi_get_subscription_store_accept_result_accepted_at_millis(
  self_ : SubscriptionStoreAcceptResult,
) -> Double =
  #| (self_) => self_.acceptedAtMillis

///|
extern "js" fn ffi_get_subscription_store_accept_result_occurred_at_millis(
  self_ : SubscriptionStoreAcceptResult,
) -> @ffi.Js =
  #| (self_) => self_.occurredAtMillis

///|
extern "js" fn ffi_get_subscription_store_accept_result_tombstone(
  self_ : SubscriptionStoreAcceptResult,
) -> @ffi.Js =
  #| (self_) => self_.tombstone

///|
extern "js" fn ffi_get_subscription_store_accept_result_cutoff(
  self_ : SubscriptionStoreAcceptResult,
) -> Double =
  #| (self_) => self_.cutoff

///|
extern "js" fn ffi_get_subscription_store_accept_result_cursor(
  self_ : SubscriptionStoreAcceptResult,
) -> Double =
  #| (self_) => self_.cursor

///|
extern "js" fn ffi_get_subscription_store_accept_result_routing_complete(
  self_ : SubscriptionStoreAcceptResult,
) -> @ffi.Js =
  #| (self_) => self_.routingComplete

///|
extern "js" fn ffi_get_subscription_store_accept_result_routing_failure(
  self_ : SubscriptionStoreAcceptResult,
) -> @ffi.Js =
  #| (self_) => self_.routingFailure

///|
extern "js" fn ffi_get_subscription_store_accept_result_next_attempt_at_millis(
  self_ : SubscriptionStoreAcceptResult,
) -> Double =
  #| (self_) => self_.nextAttemptAtMillis

///|
extern "js" fn ffi_get_subscription_store_cancel_result_creation_fingerprint(
  self_ : SubscriptionStoreCancelResult,
) -> String =
  #| (self_) => self_.creationFingerprint

///|
extern "js" fn ffi_get_subscription_store_cancel_result_configuration_revision(
  self_ : SubscriptionStoreCancelResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscription_store_cancel_result_configuration_fingerprint(
  self_ : SubscriptionStoreCancelResult,
) -> String =
  #| (self_) => self_.configurationFingerprint

///|
extern "js" fn ffi_get_subscription_store_cancel_result_created_by(
  self_ : SubscriptionStoreCancelResult,
) -> String =
  #| (self_) => self_.createdBy

///|
extern "js" fn ffi_get_subscription_store_cancel_result_created_at_millis(
  self_ : SubscriptionStoreCancelResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_subscription_store_cancel_result_ordinal(
  self_ : SubscriptionStoreCancelResult,
) -> Double =
  #| (self_) => self_.ordinal

///|
extern "js" fn ffi_get_subscription_store_cancel_result_state(
  self_ : SubscriptionStoreCancelResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscription_store_candidates_result_item_creation_fingerprint(
  self_ : SubscriptionStoreCandidatesResultItem,
) -> String =
  #| (self_) => self_.creationFingerprint

///|
extern "js" fn ffi_get_subscription_store_candidates_result_item_configuration_revision(
  self_ : SubscriptionStoreCandidatesResultItem,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscription_store_candidates_result_item_configuration_fingerprint(
  self_ : SubscriptionStoreCandidatesResultItem,
) -> String =
  #| (self_) => self_.configurationFingerprint

///|
extern "js" fn ffi_get_subscription_store_candidates_result_item_created_by(
  self_ : SubscriptionStoreCandidatesResultItem,
) -> String =
  #| (self_) => self_.createdBy

///|
extern "js" fn ffi_get_subscription_store_candidates_result_item_created_at_millis(
  self_ : SubscriptionStoreCandidatesResultItem,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_subscription_store_candidates_result_item_ordinal(
  self_ : SubscriptionStoreCandidatesResultItem,
) -> Double =
  #| (self_) => self_.ordinal

///|
extern "js" fn ffi_get_subscription_store_candidates_result_item_state(
  self_ : SubscriptionStoreCandidatesResultItem,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_delivery_id(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> String =
  #| (self_) => self_.deliveryId

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_subscription_fingerprint(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> String =
  #| (self_) => self_.subscriptionFingerprint

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_configuration_revision(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_event_digest(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> String =
  #| (self_) => self_.eventDigest

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_thread_id(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_admission_key(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> String =
  #| (self_) => self_.admissionKey

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_selected_at_millis(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> Double =
  #| (self_) => self_.selectedAtMillis

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_observe_settlement(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.observeSettlement

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_settled_at_millis(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.settledAtMillis

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_completed_at_millis(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.completedAtMillis

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_state(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_envelope_digest(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.envelopeDigest

///|
extern "js" fn ffi_get_subscription_store_change_delivery_result_receipt(
  self_ : SubscriptionStoreChangeDeliveryResult,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_subscription_store_change_result_creation_fingerprint(
  self_ : SubscriptionStoreChangeResult,
) -> String =
  #| (self_) => self_.creationFingerprint

///|
extern "js" fn ffi_get_subscription_store_change_result_configuration_revision(
  self_ : SubscriptionStoreChangeResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscription_store_change_result_configuration_fingerprint(
  self_ : SubscriptionStoreChangeResult,
) -> String =
  #| (self_) => self_.configurationFingerprint

///|
extern "js" fn ffi_get_subscription_store_change_result_created_by(
  self_ : SubscriptionStoreChangeResult,
) -> String =
  #| (self_) => self_.createdBy

///|
extern "js" fn ffi_get_subscription_store_change_result_created_at_millis(
  self_ : SubscriptionStoreChangeResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_subscription_store_change_result_ordinal(
  self_ : SubscriptionStoreChangeResult,
) -> Double =
  #| (self_) => self_.ordinal

///|
extern "js" fn ffi_get_subscription_store_change_result_state(
  self_ : SubscriptionStoreChangeResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_delivery_id(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> String =
  #| (self_) => self_.deliveryId

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_subscription_fingerprint(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> String =
  #| (self_) => self_.subscriptionFingerprint

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_configuration_revision(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_event_digest(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> String =
  #| (self_) => self_.eventDigest

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_thread_id(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_admission_key(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> String =
  #| (self_) => self_.admissionKey

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_selected_at_millis(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> Double =
  #| (self_) => self_.selectedAtMillis

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_observe_settlement(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.observeSettlement

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_settled_at_millis(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.settledAtMillis

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_completed_at_millis(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.completedAtMillis

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_state(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_envelope_digest(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.envelopeDigest

///|
extern "js" fn ffi_get_subscription_store_list_deliveries_result_item_receipt(
  self_ : SubscriptionStoreListDeliveriesResultItem,
) -> @ffi.Js =
  #| (self_) => self_.receipt

///|
extern "js" fn ffi_get_subscription_store_list_result_item_creation_fingerprint(
  self_ : SubscriptionStoreListResultItem,
) -> String =
  #| (self_) => self_.creationFingerprint

///|
extern "js" fn ffi_get_subscription_store_list_result_item_configuration_revision(
  self_ : SubscriptionStoreListResultItem,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscription_store_list_result_item_configuration_fingerprint(
  self_ : SubscriptionStoreListResultItem,
) -> String =
  #| (self_) => self_.configurationFingerprint

///|
extern "js" fn ffi_get_subscription_store_list_result_item_created_by(
  self_ : SubscriptionStoreListResultItem,
) -> String =
  #| (self_) => self_.createdBy

///|
extern "js" fn ffi_get_subscription_store_list_result_item_created_at_millis(
  self_ : SubscriptionStoreListResultItem,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_subscription_store_list_result_item_ordinal(
  self_ : SubscriptionStoreListResultItem,
) -> Double =
  #| (self_) => self_.ordinal

///|
extern "js" fn ffi_get_subscription_store_list_result_item_state(
  self_ : SubscriptionStoreListResultItem,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscription_store_pending_deliveries_result_item_event_id(
  self_ : SubscriptionStorePendingDeliveriesResultItem,
) -> String =
  #| (self_) => self_.eventId

///|
extern "js" fn ffi_get_subscription_store_recovering_result_item_ordinal(
  self_ : SubscriptionStoreRecoveringResultItem,
) -> Double =
  #| (self_) => self_.ordinal

///|
extern "js" fn ffi_get_subscription_store_register_result_creation_fingerprint(
  self_ : SubscriptionStoreRegisterResult,
) -> String =
  #| (self_) => self_.creationFingerprint

///|
extern "js" fn ffi_get_subscription_store_register_result_configuration_revision(
  self_ : SubscriptionStoreRegisterResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscription_store_register_result_configuration_fingerprint(
  self_ : SubscriptionStoreRegisterResult,
) -> String =
  #| (self_) => self_.configurationFingerprint

///|
extern "js" fn ffi_get_subscription_store_register_result_created_by(
  self_ : SubscriptionStoreRegisterResult,
) -> String =
  #| (self_) => self_.createdBy

///|
extern "js" fn ffi_get_subscription_store_register_result_created_at_millis(
  self_ : SubscriptionStoreRegisterResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_subscription_store_register_result_ordinal(
  self_ : SubscriptionStoreRegisterResult,
) -> Double =
  #| (self_) => self_.ordinal

///|
extern "js" fn ffi_get_subscription_store_register_result_state(
  self_ : SubscriptionStoreRegisterResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscriptions_update_subscription_result_mode(
  self_ : SubscriptionsUpdateSubscriptionResult,
) -> String =
  #| (self_) => self_.mode

///|
extern "js" fn ffi_get_subscriptions_update_subscription_result_state(
  self_ : SubscriptionsUpdateSubscriptionResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_subscriptions_update_subscription_result_configuration_revision(
  self_ : SubscriptionsUpdateSubscriptionResult,
) -> Double =
  #| (self_) => self_.configurationRevision

///|
extern "js" fn ffi_get_subscriptions_update_subscription_result_configuration_fingerprint(
  self_ : SubscriptionsUpdateSubscriptionResult,
) -> String =
  #| (self_) => self_.configurationFingerprint

///|
extern "js" fn ffi_get_subscriptions_update_subscription_result_admission_group(
  self_ : SubscriptionsUpdateSubscriptionResult,
) -> @ffi.Js =
  #| (self_) => self_.admissionGroup

///|
extern "js" fn ffi_get_subscriptions_update_subscription_result_created_at_millis(
  self_ : SubscriptionsUpdateSubscriptionResult,
) -> Double =
  #| (self_) => self_.createdAtMillis

///|
extern "js" fn ffi_get_subscriptions_update_subscription_result_expires_at_millis(
  self_ : SubscriptionsUpdateSubscriptionResult,
) -> @ffi.Js =
  #| (self_) => self_.expiresAtMillis

///|
extern "js" fn ffi_get_thread_thread_id(self_ : Thread) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_thread_next_sequence(self_ : Thread) -> Double =
  #| (self_) => self_.nextSequence

///|
extern "js" fn ffi_get_thread_content_bytes(self_ : Thread) -> Double =
  #| (self_) => self_.contentBytes

///|
extern "js" fn ffi_get_thread_exporter_reader_facts_result_after(
  self_ : ThreadExporterReaderFactsResult,
) -> String =
  #| (self_) => self_.after

///|
extern "js" fn ffi_get_thread_identity_thread_id(
  self_ : ThreadIdentity,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_thread_identity_tail_sequence(
  self_ : ThreadIdentity,
) -> Double =
  #| (self_) => self_.tailSequence

///|
extern "js" fn ffi_get_thread_identity_has_admissions(
  self_ : ThreadIdentity,
) -> @ffi.Js =
  #| (self_) => self_.hasAdmissions

///|
extern "js" fn ffi_get_thread_identity_records(
  self_ : ThreadIdentity,
) -> @ffi.Js =
  #| (self_) => self_.records

///|
extern "js" fn ffi_get_thread_import_prepare_import_page_result_records(
  self_ : ThreadImportPrepareImportPageResult,
) -> @ffi.Js =
  #| (self_) => self_.records

///|
extern "js" fn ffi_get_thread_import_progress_sequence(
  self_ : ThreadImportProgress,
) -> Double =
  #| (self_) => self_.sequence

///|
extern "js" fn ffi_get_thread_import_progress_ended(
  self_ : ThreadImportProgress,
) -> @ffi.Js =
  #| (self_) => self_.ended

///|
extern "js" fn ffi_get_thread_import_progress_cursor(
  self_ : ThreadImportProgress,
) -> @ffi.Js =
  #| (self_) => self_.cursor

///|
extern "js" fn ffi_get_thread_import_result_thread_id(
  self_ : ThreadImportResult,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_thread_import_result_format(
  self_ : ThreadImportResult,
) -> String =
  #| (self_) => self_.format

///|
extern "js" fn ffi_get_thread_import_result_tail_sequence(
  self_ : ThreadImportResult,
) -> Double =
  #| (self_) => self_.tailSequence

///|
extern "js" fn ffi_get_thread_import_result_record_count(
  self_ : ThreadImportResult,
) -> Double =
  #| (self_) => self_.recordCount

///|
extern "js" fn ffi_get_thread_import_result_submission_count(
  self_ : ThreadImportResult,
) -> Double =
  #| (self_) => self_.submissionCount

///|
extern "js" fn ffi_get_thread_reader_read_prompt_elem_thread_id(
  self_ : ThreadReaderReadPromptElem,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_thread_reader_read_prompt_elem_sequence(
  self_ : ThreadReaderReadPromptElem,
) -> Double =
  #| (self_) => self_.sequence

///|
extern "js" fn ffi_get_thread_reader_read_worker_state_result_thread_id(
  self_ : ThreadReaderReadWorkerStateResult,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_thread_reader_read_worker_state_result_tail_sequence(
  self_ : ThreadReaderReadWorkerStateResult,
) -> Double =
  #| (self_) => self_.tailSequence

///|
extern "js" fn ffi_get_thread_reader_read_worker_state_result_records(
  self_ : ThreadReaderReadWorkerStateResult,
) -> @ffi.Js =
  #| (self_) => self_.records

///|
extern "js" fn ffi_get_thread_store_conformance_read_test_thread_result_thread_id(
  self_ : ThreadStoreConformanceReadTestThreadResult,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_thread_store_conformance_read_test_thread_result_tail_sequence(
  self_ : ThreadStoreConformanceReadTestThreadResult,
) -> Double =
  #| (self_) => self_.tailSequence

///|
extern "js" fn ffi_get_thread_store_conformance_read_test_thread_result_records(
  self_ : ThreadStoreConformanceReadTestThreadResult,
) -> @ffi.Js =
  #| (self_) => self_.records

///|
extern "js" fn ffi_get_thread_store_read_prompt_elem_thread_id(
  self_ : ThreadStoreReadPromptElem,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_thread_store_read_prompt_elem_sequence(
  self_ : ThreadStoreReadPromptElem,
) -> Double =
  #| (self_) => self_.sequence

///|
extern "js" fn ffi_get_thread_store_read_worker_state_result_thread_id(
  self_ : ThreadStoreReadWorkerStateResult,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_thread_store_read_worker_state_result_tail_sequence(
  self_ : ThreadStoreReadWorkerStateResult,
) -> Double =
  #| (self_) => self_.tailSequence

///|
extern "js" fn ffi_get_thread_store_read_worker_state_result_records(
  self_ : ThreadStoreReadWorkerStateResult,
) -> @ffi.Js =
  #| (self_) => self_.records

///|
extern "js" fn ffi_get_thread_tail_thread_id(self_ : ThreadTail) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_thread_tail_tail_sequence(self_ : ThreadTail) -> Double =
  #| (self_) => self_.tailSequence

///|
extern "js" fn ffi_get_thread_work_admission_work_out_id(
  self_ : ThreadWorkAdmissionWorkOut,
) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_thread_work_admission_work_out_state(
  self_ : ThreadWorkAdmissionWorkOut,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_thread_work_admission_work_out_wait(
  self_ : ThreadWorkAdmissionWorkOut,
) -> @ffi.Js =
  #| (self_) => self_.wait

///|
extern "js" fn ffi_get_thread_work_admission_work_out_not_before_millis(
  self_ : ThreadWorkAdmissionWorkOut,
) -> @ffi.Js =
  #| (self_) => self_.notBeforeMillis

///|
extern "js" fn ffi_get_thread_work_admission_work_out_receipt_id(
  self_ : ThreadWorkAdmissionWorkOut,
) -> @ffi.Js =
  #| (self_) => self_.receiptId

///|
extern "js" fn ffi_get_thread_work_admission_work_out_queue_sequence(
  self_ : ThreadWorkAdmissionWorkOut,
) -> @ffi.Js =
  #| (self_) => self_.queueSequence

///|
extern "js" fn ffi_get_thread_work_admission_work_out_origin_record_id(
  self_ : ThreadWorkAdmissionWorkOut,
) -> @ffi.Js =
  #| (self_) => self_.originRecordId

///|
extern "js" fn ffi_get_thread_work_admission_work_out_partition(
  self_ : ThreadWorkAdmissionWorkOut,
) -> @ffi.Js =
  #| (self_) => self_.partition

///|
extern "js" fn ffi_get_thread_work_advance_work_entry_out_id(
  self_ : ThreadWorkAdvanceWorkEntryOut,
) -> String =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_thread_work_advance_work_entry_out_state(
  self_ : ThreadWorkAdvanceWorkEntryOut,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_thread_work_advance_work_entry_out_wait(
  self_ : ThreadWorkAdvanceWorkEntryOut,
) -> @ffi.Js =
  #| (self_) => self_.wait

///|
extern "js" fn ffi_get_thread_work_advance_work_entry_out_not_before_millis(
  self_ : ThreadWorkAdvanceWorkEntryOut,
) -> @ffi.Js =
  #| (self_) => self_.notBeforeMillis

///|
extern "js" fn ffi_get_thread_work_advance_work_entry_out_receipt_id(
  self_ : ThreadWorkAdvanceWorkEntryOut,
) -> @ffi.Js =
  #| (self_) => self_.receiptId

///|
extern "js" fn ffi_get_thread_work_advance_work_entry_out_queue_sequence(
  self_ : ThreadWorkAdvanceWorkEntryOut,
) -> @ffi.Js =
  #| (self_) => self_.queueSequence

///|
extern "js" fn ffi_get_thread_work_advance_work_entry_out_partition(
  self_ : ThreadWorkAdvanceWorkEntryOut,
) -> @ffi.Js =
  #| (self_) => self_.partition

///|
extern "js" fn ffi_get_thread_work_advance_work_entry_out_created_sequence(
  self_ : ThreadWorkAdvanceWorkEntryOut,
) -> Double =
  #| (self_) => self_.createdSequence

///|
extern "js" fn ffi_get_thread_work_advance_work_entry_out_updated_sequence(
  self_ : ThreadWorkAdvanceWorkEntryOut,
) -> Double =
  #| (self_) => self_.updatedSequence

///|
extern "js" fn ffi_get_thread_work_advance_work_entry_out_origin_record_id(
  self_ : ThreadWorkAdvanceWorkEntryOut,
) -> String =
  #| (self_) => self_.originRecordId

///|
extern "js" fn ffi_get_thread_work_decode_work_cursor_result_thread_digest(
  self_ : ThreadWorkDecodeWorkCursorResult,
) -> String =
  #| (self_) => self_.threadDigest

///|
extern "js" fn ffi_get_thread_work_decode_work_cursor_result_source(
  self_ : ThreadWorkDecodeWorkCursorResult,
) -> String =
  #| (self_) => self_.source

///|
extern "js" fn ffi_get_thread_work_decode_work_cursor_result_after(
  self_ : ThreadWorkDecodeWorkCursorResult,
) -> @ffi.Js =
  #| (self_) => self_.after

///|
extern "js" fn ffi_get_thread_work_discovery_page_result_cursor(
  self_ : ThreadWorkDiscoveryPageResult,
) -> @ffi.Js =
  #| (self_) => self_.cursor

///|
extern "js" fn ffi_get_thread_work_discovery_rebuild_result_thread_id(
  self_ : ThreadWorkDiscoveryRebuildResult,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_thread_work_discovery_rebuild_result_state(
  self_ : ThreadWorkDiscoveryRebuildResult,
) -> String =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_thread_work_discovery_rebuild_result_through_sequence(
  self_ : ThreadWorkDiscoveryRebuildResult,
) -> Double =
  #| (self_) => self_.throughSequence

///|
extern "js" fn ffi_get_thread_work_discovery_rebuild_result_tail_sequence(
  self_ : ThreadWorkDiscoveryRebuildResult,
) -> Double =
  #| (self_) => self_.tailSequence

///|
extern "js" fn ffi_get_thread_work_discovery_rebuild_result_processed_records(
  self_ : ThreadWorkDiscoveryRebuildResult,
) -> Double =
  #| (self_) => self_.processedRecords

///|
extern "js" fn ffi_get_thread_work_discovery_rebuild_result_processed_bytes(
  self_ : ThreadWorkDiscoveryRebuildResult,
) -> Double =
  #| (self_) => self_.processedBytes

///|
extern "js" fn ffi_get_thread_work_discovery_threads_result_thread_ids(
  self_ : ThreadWorkDiscoveryThreadsResult,
) -> @ffi.Js =
  #| (self_) => self_.threadIds

///|
extern "js" fn ffi_get_thread_work_discovery_threads_result_after_thread_id(
  self_ : ThreadWorkDiscoveryThreadsResult,
) -> @ffi.Js =
  #| (self_) => self_.afterThreadId

///|
extern "js" fn ffi_get_thread_work_validate_work_page_result_cursor(
  self_ : ThreadWorkValidateWorkPageResult,
) -> @ffi.Js =
  #| (self_) => self_.cursor

///|
extern "js" fn ffi_get_tool_result_unserializable_tool_result_out_reason(
  self_ : ToolResultUnserializableToolResultOut,
) -> String =
  #| (self_) => self_.reason

///|
extern "js" fn ffi_get_transfer_manifest_format(
  self_ : TransferManifest,
) -> String =
  #| (self_) => self_.format

///|
extern "js" fn ffi_get_transfer_manifest_thread_id(
  self_ : TransferManifest,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_transfer_manifest_tail_sequence(
  self_ : TransferManifest,
) -> Double =
  #| (self_) => self_.tailSequence

///|
extern "js" fn ffi_get_unknown_resolution_intent_submission_id(
  self_ : UnknownResolutionIntent,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_unknown_resolution_intent_tool_call_id(
  self_ : UnknownResolutionIntent,
) -> String =
  #| (self_) => self_.toolCallId

///|
extern "js" fn ffi_get_unknown_resolution_intent_author(
  self_ : UnknownResolutionIntent,
) -> String =
  #| (self_) => self_.author

///|
extern "js" fn ffi_get_unknown_resolution_intent_reason(
  self_ : UnknownResolutionIntent,
) -> String =
  #| (self_) => self_.reason

///|
extern "js" fn ffi_get_unknown_resolution_intent_resolved_at(
  self_ : UnknownResolutionIntent,
) -> @ffi.Js =
  #| (self_) => self_.resolvedAt

///|
extern "js" fn ffi_get_unknown_resolution_intent_canonical_record_id(
  self_ : UnknownResolutionIntent,
) -> @ffi.Js =
  #| (self_) => self_.canonicalRecordId

///|
extern "js" fn ffi_get_update_agent_id(self_ : Update) -> String =
  #| (self_) => self_.agentId

///|
extern "js" fn ffi_get_update_thread_id(self_ : Update) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_update_run_id(self_ : Update) -> String =
  #| (self_) => self_.runId

///|
extern "js" fn ffi_get_update_update_id(self_ : Update) -> String =
  #| (self_) => self_.updateId

///|
extern "js" fn ffi_get_update_sequence(self_ : Update) -> Double =
  #| (self_) => self_.sequence

///|
extern "js" fn ffi_get_update_value(self_ : Update) -> @ffi.Js =
  #| (self_) => self_.value

///|
extern "js" fn ffi_get_work_recovery_report_thread_id(
  self_ : WorkRecoveryReport,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_work_recovery_report_work_id(
  self_ : WorkRecoveryReport,
) -> String =
  #| (self_) => self_.workId

///|
extern "js" fn ffi_get_work_recovery_report_disposition(
  self_ : WorkRecoveryReport,
) -> String =
  #| (self_) => self_.disposition

///|
extern "js" fn ffi_get_work_recovery_report_submission(
  self_ : WorkRecoveryReport,
) -> @ffi.Js =
  #| (self_) => self_.submission

///|
extern "js" fn ffi_get_work_recovery_report_retry_at_millis(
  self_ : WorkRecoveryReport,
) -> @ffi.Js =
  #| (self_) => self_.retryAtMillis
