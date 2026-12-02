// Generated FFI declarations by scripts/gen-agent.mjs for AgentPlatformCloudflare. Do not edit.

///|
extern "js" fn ffi_svc_thread_maintenance_alarm_defer_wakes(
  self_ : ThreadMaintenanceAlarm,
  body : @ffi.Js,
) -> @ffi.Js =
  #| (self_, body) => self_.deferWakes(body)

///|
fn _gen_try_decode_union_a9d7fbd6(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "InvalidScheduleConfigurationError" => {
      let _e : Error = InvalidScheduleConfigurationError::from_raw(_raw)
      Some(_e)
    }
    "StorageOperationError" => {
      let _e : Error = StorageOperationError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_thread_maintenance_alarm_input(
  id : @ffi.Js,
  tag : @ffi.Js,
) -> @ffi.Js =
  #| (id, tag) => {
  #|   const _o = {};
  #|   if (id !== undefined) _o["id"] = id;
  #|   if (tag !== undefined) _o["tag"] = tag;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_thread_maintenance_alarm_get_alarm_status(
  self_ : ThreadMaintenanceAlarm,
  input : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input) => self_.getAlarmStatus(input)

///|
fn _gen_try_decode_union_60f4c0bf(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "InvalidAlarmRefError" => {
      let _e : Error = InvalidAlarmRefError::from_raw(_raw)
      Some(_e)
    }
    "StorageOperationError" => {
      let _e : Error = StorageOperationError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_thread_maintenance_alarm_transaction(
  self_ : ThreadMaintenanceAlarm,
  closure : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, closure, options) => self_.transaction(closure, options)

///|
fn _gen_try_decode_union_cee4a3ef(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "StorageOperationError" => {
      let _e : Error = StorageOperationError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_thread_maintenance_alarm_input_2(
  id : @ffi.Js,
  tag : @ffi.Js,
  run_at : @ffi.Js,
  payload : @ffi.Js,
  repeat_every : @ffi.Js,
  progress : @ffi.Js,
) -> @ffi.Js =
  #| (id, tag, runAt, payload, repeatEvery, progress) => {
  #|   const _o = {};
  #|   if (id !== undefined) _o["id"] = id;
  #|   if (tag !== undefined) _o["tag"] = tag;
  #|   if (runAt !== undefined) _o["runAt"] = runAt;
  #|   if (payload !== undefined) _o["payload"] = payload;
  #|   if (repeatEvery !== undefined) _o["repeatEvery"] = repeatEvery;
  #|   if (progress !== undefined) _o["progress"] = progress;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_thread_maintenance_alarm_schedule_alarm(
  self_ : ThreadMaintenanceAlarm,
  input : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input) => self_.scheduleAlarm(input)

///|
fn _gen_try_decode_union_6df99231(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "InvalidAlarmPayloadError" => {
      let _e : Error = InvalidAlarmPayloadError::from_raw(_raw)
      Some(_e)
    }
    "InvalidAlarmRefError" => {
      let _e : Error = InvalidAlarmRefError::from_raw(_raw)
      Some(_e)
    }
    "InvalidRepeatEveryError" => {
      let _e : Error = InvalidRepeatEveryError::from_raw(_raw)
      Some(_e)
    }
    "InvalidScheduleConfigurationError" => {
      let _e : Error = InvalidScheduleConfigurationError::from_raw(_raw)
      Some(_e)
    }
    "StorageOperationError" => {
      let _e : Error = StorageOperationError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_thread_maintenance_alarm_schedule_alarm_earlier(
  self_ : ThreadMaintenanceAlarm,
  input : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input) => self_.scheduleAlarmEarlier(input)

///|
extern "js" fn ffi_svc_thread_maintenance_alarm_cancel_alarm(
  self_ : ThreadMaintenanceAlarm,
  input : @ffi.Js,
) -> @ffi.Js =
  #| (self_, input) => self_.cancelAlarm(input)

///|
extern "js" fn ffi_svc_durable_alarm_service_schedule_at(
  self_ : DurableAlarmService,
  epoch_millis : Double,
) -> @ffi.Js =
  #| (self_, epochMillis) => self_.scheduleAt(epochMillis)

///|
extern "js" fn ffi_svc_durable_alarm_service_ensure_scheduled_by(
  self_ : DurableAlarmService,
  epoch_millis : Double,
) -> @ffi.Js =
  #| (self_, epochMillis) => self_.ensureScheduledBy(epochMillis)

///|
extern "js" fn ffi_svc_durable_alarm_service_with_hints_deferred(
  self_ : DurableAlarmService,
  body : @ffi.Js,
) -> @ffi.Js =
  #| (self_, body) => self_.withHintsDeferred(body)

///|
extern "js" fn ffi_svc_thread_maintenance_failpoint_hit(
  self_ : ThreadMaintenanceFailpoint,
  location : String,
) -> @ffi.Js =
  #| (self_, location) => self_.hit(location)

///|
extern "js" fn ffi_svc_thread_publication_prepare_generation(
  self_ : ThreadPublication,
  generation : @ffi.Js,
) -> @ffi.Js =
  #| (self_, generation) => self_.prepareGeneration(generation)

///|
extern "js" fn ffi_svc_thread_recovery_events_publish(
  self_ : ThreadRecoveryEvents,
  event : ThreadRecoveryFaultEvent,
) -> @ffi.Js =
  #| (self_, event) => self_.publish(event)

///|
extern "js" fn ffi_svc_thread_mutation_gate_with_transaction(
  self_ : ThreadMutationGate,
  body : @ffi.Js,
) -> @ffi.Js =
  #| (self_, body) => self_.withTransaction(body)

///|
fn _gen_try_decode_union_965f2c2a(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SqlError" => {
      let _e : Error = @Sql.SqlError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_thread_mutation_gate_options(
  invalidates_recovery : @ffi.Js,
  lanes : @ffi.Js,
) -> @ffi.Js =
  #| (invalidatesRecovery, lanes) => {
  #|   const _o = {};
  #|   if (invalidatesRecovery !== undefined) _o["invalidatesRecovery"] = invalidatesRecovery;
  #|   if (lanes !== undefined) _o["lanes"] = lanes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_thread_mutation_gate_with_mutation(
  self_ : ThreadMutationGate,
  body : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, body, options) => self_.withMutation(body, options)

///|
fn _gen_try_decode_union_609fd092(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "DurableAlarmError" => {
      let _e : Error = DurableAlarmError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_thread_mutation_gate_schedule(
  self_ : ThreadMutationGate,
  id : String,
  due_at : Double,
  progress_cursor : @ffi.Js,
) -> @ffi.Js =
  #| (self_, id, dueAt, progressCursor) => self_.schedule(id, dueAt, progressCursor)

///|
extern "js" fn ffi_svc_thread_mutation_gate_record_progress(
  self_ : ThreadMutationGate,
  lanes : @ffi.Js,
) -> @ffi.Js =
  #| (self_, lanes) => self_.recordProgress(lanes)

///|
extern "js" fn ffi_svc_thread_mutation_gate_await_change(
  self_ : ThreadMutationGate,
  revision : Double,
) -> @ffi.Js =
  #| (self_, revision) => self_.awaitChange(revision)

///|
extern "js" fn ffi_svc_thread_mutation_gate_observe_change(
  self_ : ThreadMutationGate,
  revision : Double,
  notify : () -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, revision, notify) => self_.observeChange(revision, notify)

///|
extern "js" fn ffi_svc_thread_mutation_gate_with_snapshot(
  self_ : ThreadMutationGate,
  body : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, body) => self_.withSnapshot(body)

///|
extern "js" fn ffi_opts_thread_maintenance_admission(
  submission_id : @ffi.Js,
  thread_id : @ffi.Js,
) -> @ffi.Js =
  #| (submissionId, threadId) => {
  #|   const _o = {};
  #|   if (submissionId !== undefined) _o["submissionId"] = submissionId;
  #|   if (threadId !== undefined) _o["threadId"] = threadId;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_thread_maintenance_start(
  self_ : ThreadMaintenance,
  admission : @ffi.Js,
) -> @ffi.Js =
  #| (self_, admission) => self_.start(admission)

///|
extern "js" fn ffi_svc_thread_maintenance_with_mutation(
  self_ : ThreadMaintenance,
  body : @ffi.Js,
) -> @ffi.Js =
  #| (self_, body) => self_.withMutation(body)

///|
extern "js" fn ffi_svc_browser_credential_access_authorize(
  self_ : BrowserCredentialAccess,
  request : CredentialAccessRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.authorize(request)

///|
extern "js" fn ffi_svc_browser_credential_access_resolve(
  self_ : BrowserCredentialAccess,
  request : CredentialAccessRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.resolve(request)

///|
extern "js" fn ffi_opts_browser_rest_capture_options(
  account_id : @ffi.Js,
  api_token : @ffi.Js,
) -> @ffi.Js =
  #| (accountId, apiToken) => {
  #|   const _o = {};
  #|   if (accountId !== undefined) _o["accountId"] = accountId;
  #|   if (apiToken !== undefined) _o["apiToken"] = apiToken;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-platform-cloudflare/browser-rest-capture")
extern "js" fn ffi_browser_rest_capture_layer(options : @ffi.Js) -> @ffi.Js = "browserRestCaptureLayer"

///|
extern "js" fn ffi_svc_browser_sessions_create(
  self_ : BrowserSessions,
  options : BrowserSessionOptions,
  retain : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, options, retain) => self_.create(options, retain)

///|
fn _gen_try_decode_union_6653a733(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "BrowserSessionError" => {
      let _e : Error = BrowserSessionError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_browser_sessions_create_attached(
  self_ : BrowserSessions,
  options : BrowserSessionOptions,
  retain : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, options, retain) => self_.createAttached(options, retain)

///|
extern "js" fn ffi_svc_browser_sessions_attach(
  self_ : BrowserSessions,
  reference : BrowserSessionReference,
) -> @ffi.Js =
  #| (self_, reference) => self_.attach(reference)

///|
extern "js" fn ffi_svc_browser_sessions_keep_alive(
  self_ : BrowserSessions,
  session_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId) => self_.keepAlive(sessionId)

///|
extern "js" fn ffi_svc_browser_sessions_close(
  self_ : BrowserSessions,
  session_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId) => self_.close(sessionId)

///|
#module("@yielded/agent-platform-cloudflare/browser-use")
extern "js" fn ffi_browser_use_make(
  session : BrowserUseSession,
  options : BrowserUseOptionsHandle,
) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_cloudflare_ai_gateway_options(
  account_id : @ffi.Js,
  gateway_id : @ffi.Js,
  provider : @ffi.Js,
  api_token : @ffi.Js,
) -> @ffi.Js =
  #| (accountId, gatewayId, provider, apiToken) => {
  #|   const _o = {};
  #|   if (accountId !== undefined) _o["accountId"] = accountId;
  #|   if (gatewayId !== undefined) _o["gatewayId"] = gatewayId;
  #|   if (provider !== undefined) _o["provider"] = provider;
  #|   if (apiToken !== undefined) _o["apiToken"] = apiToken;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-ai-gateway")
extern "js" fn ffi_cloudflare_ai_gateway_provider(
  options : @ffi.Js,
) -> ClientOptions = "provider"

///|
extern "js" fn ffi_opts_cloudflare_ai_gateway_options_2(
  account_id : @ffi.Js,
  gateway_id : @ffi.Js,
  api_token : @ffi.Js,
  protocol : @ffi.Js,
) -> @ffi.Js =
  #| (accountId, gatewayId, apiToken, protocol) => {
  #|   const _o = {};
  #|   if (accountId !== undefined) _o["accountId"] = accountId;
  #|   if (gatewayId !== undefined) _o["gatewayId"] = gatewayId;
  #|   if (apiToken !== undefined) _o["apiToken"] = apiToken;
  #|   if (protocol !== undefined) _o["protocol"] = protocol;
  #|   return _o;
  #| }

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-ai-gateway")
extern "js" fn ffi_cloudflare_ai_gateway_rest(
  options : @ffi.Js,
) -> ClientOptions = "rest"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-ai-gateway")
extern "js" fn ffi_cloudflare_ai_gateway_provide(
  client_layer : (@ffi.Js) -> @ffi.Js,
  options : RouteOptions,
) -> CloudflareAiGatewayProvideOut = "provide"

///|
extern "js" fn ffi_svc_thread_object_namespace_get(
  self_ : ThreadObjectNamespace,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.get(threadId)

///|
extern "js" fn ffi_cloudflare_bindings_call_thread_object_run(
  thread_id : @ffi.Js,
  invoke : @ffi.Js,
  on_error : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (threadId, invoke, onError) => import("@yielded/agent-platform-cloudflare/cloudflare-bindings").then((m) => m.callThreadObject(threadId, invoke, onError))

///|
extern "js" fn ffi_cloudflare_bindings_thread_namespace_from_env_run(
  env : @ffi.Js,
  binding : @ffi.Js,
) -> @ffi.Js =
  #| (env, binding) => import("@yielded/agent-platform-cloudflare/cloudflare-bindings").then((m) => m.threadNamespaceFromEnv(env, binding))

///|
extern "js" fn ffi_opts_cloudflare_bindings_options(
  rpc_tracing : @ffi.Js,
) -> @ffi.Js =
  #| (rpcTracing) => {
  #|   const _o = {};
  #|   if (rpcTracing !== undefined) _o["rpcTracing"] = rpcTracing;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_cloudflare_bindings_thread_namespace_layer_load(
  env : @ffi.Js,
  binding : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (env, binding, options) => import("@yielded/agent-platform-cloudflare/cloudflare-bindings").then((m) => m.threadNamespaceLayer(env, binding, options))

///|
extern "js" fn ffi_svc_thread_object_placement_owns_thread(
  self_ : ThreadObjectPlacement,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.ownsThread(threadId)

///|
extern "js" fn ffi_svc_browser_quick_action_browser_binding_screenshot(
  self_ : BrowserQuickActionBrowserBinding,
  options : BrowserRunScreenshotOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.screenshot(options)

///|
extern "js" fn ffi_svc_browser_quick_action_browser_binding_content(
  self_ : BrowserQuickActionBrowserBinding,
  options : BrowserRunContentOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.content(options)

///|
extern "js" fn ffi_svc_browser_quick_action_browser_binding_markdown(
  self_ : BrowserQuickActionBrowserBinding,
  options : BrowserRunMarkdownOptions,
) -> @ffi.Js =
  #| (self_, options) => self_.markdown(options)

///|
extern "js" fn ffi_svc_browser_quick_action_browser_binding_links(
  self_ : BrowserQuickActionBrowserBinding,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.links(options)

///|
extern "js" fn ffi_svc_browser_quick_action_browser_binding_scrape(
  self_ : BrowserQuickActionBrowserBinding,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.scrape(options)

///|
extern "js" fn ffi_cloudflare_browser_browser_quick_action_capture_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-platform-cloudflare/cloudflare-browser").then((m) => m.browserQuickActionCaptureLayer)

///|
extern "js" fn ffi_cloudflare_browser_browser_quick_action_screenshot_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-platform-cloudflare/cloudflare-browser").then((m) => m.browserQuickActionScreenshotLayer)

///|
extern "js" fn ffi_cloudflare_code_mode_dispose_rpc_handle_run(
  handle : @ffi.Js,
) -> @ffi.Js =
  #| (handle) => import("@yielded/agent-platform-cloudflare/cloudflare-code-mode").then((m) => m.disposeRpcHandle(handle))

///|
extern "js" fn ffi_cloudflare_code_mode_dynamic_worker_code_executor_layer_load(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@yielded/agent-platform-cloudflare/cloudflare-code-mode").then((m) => m.dynamicWorkerCodeExecutorLayer(options))

///|
extern "js" fn ffi_opts_cloudflare_memory_namespace_(
  address : @ffi.Js,
) -> @ffi.Js =
  #| (address) => {
  #|   const _o = {};
  #|   if (address !== undefined) _o["address"] = address;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_cloudflare_memory_memory_object_name_run(
  namespace_ : @ffi.Js,
) -> @ffi.Js =
  #| (arg_namespace) => import("@yielded/agent-platform-cloudflare/cloudflare-memory").then((m) => m.memoryObjectName(arg_namespace))

///|
extern "js" fn ffi_opts_cloudflare_memory_access(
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
extern "js" fn ffi_cloudflare_memory_writer_layer_load(
  access : @ffi.Js,
  principal : @ffi.Js,
  limits : @ffi.Js,
) -> @ffi.Js =
  #| (access, principal, limits) => import("@yielded/agent-platform-cloudflare/cloudflare-memory").then((m) => m.cloudflareMemoryWriterLayer(access, principal, limits))

///|
extern "js" fn ffi_opts_cloudflare_scheduling_limits(
  max_schedules_per_owner : @ffi.Js,
  min_interval_millis : @ffi.Js,
  max_input_bytes : @ffi.Js,
  due_batch_size : @ffi.Js,
  admission_concurrency : @ffi.Js,
  retry_base_millis : @ffi.Js,
  retry_max_millis : @ffi.Js,
  admission_timeout_millis : @ffi.Js,
  recovery_poll_millis : @ffi.Js,
  max_automatic_attempts : @ffi.Js,
) -> @ffi.Js =
  #| (maxSchedulesPerOwner, minIntervalMillis, maxInputBytes, dueBatchSize, admissionConcurrency, retryBaseMillis, retryMaxMillis, admissionTimeoutMillis, recoveryPollMillis, maxAutomaticAttempts) => {
  #|   const _o = {};
  #|   if (maxSchedulesPerOwner !== undefined) _o["maxSchedulesPerOwner"] = maxSchedulesPerOwner;
  #|   if (minIntervalMillis !== undefined) _o["minIntervalMillis"] = minIntervalMillis;
  #|   if (maxInputBytes !== undefined) _o["maxInputBytes"] = maxInputBytes;
  #|   if (dueBatchSize !== undefined) _o["dueBatchSize"] = dueBatchSize;
  #|   if (admissionConcurrency !== undefined) _o["admissionConcurrency"] = admissionConcurrency;
  #|   if (retryBaseMillis !== undefined) _o["retryBaseMillis"] = retryBaseMillis;
  #|   if (retryMaxMillis !== undefined) _o["retryMaxMillis"] = retryMaxMillis;
  #|   if (admissionTimeoutMillis !== undefined) _o["admissionTimeoutMillis"] = admissionTimeoutMillis;
  #|   if (recoveryPollMillis !== undefined) _o["recoveryPollMillis"] = recoveryPollMillis;
  #|   if (maxAutomaticAttempts !== undefined) _o["maxAutomaticAttempts"] = maxAutomaticAttempts;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_cloudflare_scheduling_schedule_alarm_handler_run(
  limits : @ffi.Js,
) -> @ffi.Js =
  #| (limits) => import("@yielded/agent-platform-cloudflare/cloudflare-scheduling").then((m) => m.scheduleAlarmHandler(limits))

///|
fn _gen_try_decode_union_45e59cf5(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ScheduleAlarmProtocolError" => {
      let _e : Error = ScheduleAlarmProtocolError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleFailpointError" => {
      let _e : Error = @Agent.ScheduleFailpointError::from_raw(_raw)
      Some(_e)
    }
    "ScheduleStorageError" => {
      let _e : Error = @Agent.ScheduleStorageError::from_raw(_raw)
      Some(_e)
    }
    "TimeoutError" => {
      let _e : Error = @Effect.TimeoutError::from_raw(_raw)
      Some(_e)
    }
    "InvalidAlarmRegistrationError" => {
      let _e : Error = InvalidAlarmRegistrationError::from_raw(_raw)
      Some(_e)
    }
    "InvalidAlarmPayloadError" => {
      let _e : Error = InvalidAlarmPayloadError::from_raw(_raw)
      Some(_e)
    }
    "InvalidAlarmRefError" => {
      let _e : Error = InvalidAlarmRefError::from_raw(_raw)
      Some(_e)
    }
    "InvalidProcessDueAlarmsOptionsError" => {
      let _e : Error = InvalidProcessDueAlarmsOptionsError::from_raw(_raw)
      Some(_e)
    }
    "InvalidRepeatEveryError" => {
      let _e : Error = InvalidRepeatEveryError::from_raw(_raw)
      Some(_e)
    }
    "InvalidScheduleConfigurationError" => {
      let _e : Error = InvalidScheduleConfigurationError::from_raw(_raw)
      Some(_e)
    }
    "StorageOperationError" => {
      let _e : Error = StorageOperationError::from_raw(_raw)
      Some(_e)
    }
    "StoredAlarmDecodeError" => {
      let _e : Error = StoredAlarmDecodeError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_cloudflare_subscriptions_make_subscription_partition_alarm_handler_run(
  options : @ffi.Js,
) -> @ffi.Js =
  #| (options) => import("@yielded/agent-platform-cloudflare/cloudflare-subscriptions").then((m) => m.makeSubscriptionPartitionAlarmHandler(options))

///|
extern "js" fn ffi_opts_cloudflare_subscriptions_options(
  ancillary_alarms : @ffi.Js,
) -> @ffi.Js =
  #| (ancillaryAlarms) => {
  #|   const _o = {};
  #|   if (ancillaryAlarms !== undefined) _o["ancillaryAlarms"] = ancillaryAlarms;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_cloudflare_subscriptions_validate_cloudflare_subscription_limits_run(
  limits : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (limits, options) => import("@yielded/agent-platform-cloudflare/cloudflare-subscriptions").then((m) => m.validateCloudflareSubscriptionLimits(limits, options))

///|
extern "js" fn ffi_opts_cloudflare_subscriptions_partition(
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
extern "js" fn ffi_cloudflare_subscriptions_source_partition_name_run(
  partition : @ffi.Js,
) -> @ffi.Js =
  #| (partition) => import("@yielded/agent-platform-cloudflare/cloudflare-subscriptions").then((m) => m.sourcePartitionName(partition))

///|
extern "js" fn ffi_opts_cloudflare_thread_client_options(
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
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_decode_submit_request(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeSubmitRequest"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_encode_submit_request(
  input : CloudflareThreadClientInput,
  options : @ffi.Js,
) -> @ffi.Js = "encodeSubmitRequest"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_decode_receipt(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeReceipt"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_encode_receipt(
  input : Receipt,
  options : @ffi.Js,
) -> @ffi.Js = "encodeReceipt"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_decode_await_settlement_request(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeAwaitSettlementRequest"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_encode_await_settlement_request(
  input : AwaitSettlementRequest,
  options : @ffi.Js,
) -> @ffi.Js = "encodeAwaitSettlementRequest"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_decode_observe_page_request(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeObservePageRequest"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_encode_observe_page_request(
  input : ObservePageRequest,
  options : @ffi.Js,
) -> @ffi.Js = "encodeObservePageRequest"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_decode_await_progress_request(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeAwaitProgressRequest"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_encode_await_progress_request(
  input : AwaitProgressRequest,
  options : @ffi.Js,
) -> @ffi.Js = "encodeAwaitProgressRequest"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_decode_cancel_progress_request(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeCancelProgressRequest"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_encode_cancel_progress_request(
  input : CancelProgressRequest,
  options : @ffi.Js,
) -> @ffi.Js = "encodeCancelProgressRequest"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_decode_abort_command(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeAbortCommand"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_encode_abort_command(
  input : AbortCommand,
  options : @ffi.Js,
) -> @ffi.Js = "encodeAbortCommand"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_decode_approval_decision_command(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeApprovalDecisionCommand"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_encode_approval_decision_command(
  input : ApprovalDecisionCommand,
  options : @ffi.Js,
) -> @ffi.Js = "encodeApprovalDecisionCommand"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_decode_unknown_resolution_command(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeUnknownResolutionCommand"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_encode_unknown_resolution_command(
  input : UnknownResolutionCommand,
  options : @ffi.Js,
) -> @ffi.Js = "encodeUnknownResolutionCommand"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_encode_host_response(
  input : CloudflareThreadClientInput,
  options : @ffi.Js,
) -> @ffi.Js = "encodeHostResponse"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_decode_host_response(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeHostResponse"

///|
extern "js" fn ffi_svc_cloudflare_thread_client_submit(
  self_ : CloudflareThreadClient,
  agent : DurableSubmitAgent,
  input : CloudflareThreadClientInput,
  options : DurableSubmitOptions,
) -> @ffi.Js =
  #| (self_, agent, input, options) => self_.submit(agent, input, options)

///|
fn _gen_try_decode_union_b2f611ea(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadClientError" => {
      let _e : Error = ThreadClientError::from_raw(_raw)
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
    "AdmissionLimitExceeded" => {
      let _e : Error = AdmissionLimitExceeded::from_raw(_raw)
      Some(_e)
    }
    "DurableAlarmError" => {
      let _e : Error = DurableAlarmError::from_raw(_raw)
      Some(_e)
    }
    "HostProtocolError" => {
      let _e : Error = HostProtocolError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_cloudflare_thread_client_submission_status(
  self_ : CloudflareThreadClient,
  receipt : Receipt,
) -> @ffi.Js =
  #| (self_, receipt) => self_.submissionStatus(receipt)

///|
fn _gen_try_decode_union_37c436ea(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadClientError" => {
      let _e : Error = ThreadClientError::from_raw(_raw)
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
    "OperationDenied" => {
      let _e : Error = @Agent.OperationDenied::from_raw(_raw)
      Some(_e)
    }
    "HostProtocolError" => {
      let _e : Error = HostProtocolError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_cloudflare_thread_client_await_settlement(
  self_ : CloudflareThreadClient,
  receipt : Receipt,
) -> @ffi.Js =
  #| (self_, receipt) => self_.awaitSettlement(receipt)

///|
extern "js" fn ffi_svc_cloudflare_thread_client_await_settlement_record(
  self_ : CloudflareThreadClient,
  receipt : Receipt,
) -> @ffi.Js =
  #| (self_, receipt) => self_.awaitSettlementRecord(receipt)

///|
extern "js" fn ffi_svc_cloudflare_thread_client_await_progress(
  self_ : CloudflareThreadClient,
  thread_id : String,
  after_sequence : Double,
) -> @ffi.Js =
  #| (self_, threadId, afterSequence) => self_.awaitProgress(threadId, afterSequence)

///|
fn _gen_try_decode_union_896a9921(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadClientError" => {
      let _e : Error = ThreadClientError::from_raw(_raw)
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
    "OperationDenied" => {
      let _e : Error = @Agent.OperationDenied::from_raw(_raw)
      Some(_e)
    }
    "HostProtocolError" => {
      let _e : Error = HostProtocolError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_cloudflare_thread_client_watch_text(
  self_ : CloudflareThreadClient,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.watchText(threadId)

///|
fn _gen_try_decode_union_896a9921_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(
      @Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_896a9921),
    )
  }
}

///|
extern "js" fn ffi_svc_cloudflare_thread_client_watch_text_bytes(
  self_ : CloudflareThreadClient,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.watchTextBytes(threadId)

///|
extern "js" fn ffi_opts_cloudflare_thread_client_options_2(
  after_sequence : @ffi.Js,
  limit : @ffi.Js,
) -> @ffi.Js =
  #| (afterSequence, limit) => {
  #|   const _o = {};
  #|   if (afterSequence !== undefined) _o["afterSequence"] = afterSequence;
  #|   if (limit !== undefined) _o["limit"] = limit;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_cloudflare_thread_client_read_page(
  self_ : CloudflareThreadClient,
  thread_id : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, options) => self_.readPage(threadId, options)

///|
extern "js" fn ffi_svc_cloudflare_thread_client_read_all(
  self_ : CloudflareThreadClient,
  thread_id : String,
) -> @ffi.Js =
  #| (self_, threadId) => self_.readAll(threadId)

///|
extern "js" fn ffi_svc_cloudflare_thread_client_abort(
  self_ : CloudflareThreadClient,
  thread_id : String,
  command : AbortCommand,
) -> @ffi.Js =
  #| (self_, threadId, command) => self_.abort(threadId, command)

///|
fn _gen_try_decode_union_a7725ec9(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadClientError" => {
      let _e : Error = ThreadClientError::from_raw(_raw)
      Some(_e)
    }
    "OperationDenied" => {
      let _e : Error = @Agent.OperationDenied::from_raw(_raw)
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
    "JoinedToHost" => {
      let _e : Error = @Agent.JoinedToHost::from_raw(_raw)
      Some(_e)
    }
    "DurableRuntimeFailpointError" => {
      let _e : Error = @Agent.DurableRuntimeFailpointError::from_raw(_raw)
      Some(_e)
    }
    "DurableAlarmError" => {
      let _e : Error = DurableAlarmError::from_raw(_raw)
      Some(_e)
    }
    "HostProtocolError" => {
      let _e : Error = HostProtocolError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_cloudflare_thread_client_resolve_approval(
  self_ : CloudflareThreadClient,
  thread_id : String,
  command : ApprovalDecisionCommand,
) -> @ffi.Js =
  #| (self_, threadId, command) => self_.resolveApproval(threadId, command)

///|
fn _gen_try_decode_union_0edb3ef5(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadClientError" => {
      let _e : Error = ThreadClientError::from_raw(_raw)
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
    "ApprovalConflict" => {
      let _e : Error = @Agent.ApprovalConflict::from_raw(_raw)
      Some(_e)
    }
    "OperationDenied" => {
      let _e : Error = @Agent.OperationDenied::from_raw(_raw)
      Some(_e)
    }
    "DurableAlarmError" => {
      let _e : Error = DurableAlarmError::from_raw(_raw)
      Some(_e)
    }
    "HostProtocolError" => {
      let _e : Error = HostProtocolError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_cloudflare_thread_client_resolve_unknown(
  self_ : CloudflareThreadClient,
  thread_id : String,
  command : UnknownResolutionCommand,
) -> @ffi.Js =
  #| (self_, threadId, command) => self_.resolveUnknown(threadId, command)

///|
fn _gen_try_decode_union_1ee61ab2(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "ThreadClientError" => {
      let _e : Error = ThreadClientError::from_raw(_raw)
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
    "UnknownResolutionConflict" => {
      let _e : Error = @Agent.UnknownResolutionConflict::from_raw(_raw)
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
    "OperationDenied" => {
      let _e : Error = @Agent.OperationDenied::from_raw(_raw)
      Some(_e)
    }
    "DurableAlarmError" => {
      let _e : Error = DurableAlarmError::from_raw(_raw)
      Some(_e)
    }
    "HostProtocolError" => {
      let _e : Error = HostProtocolError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_bound_host_diagnostic(
  value : String,
) -> String = "boundHostDiagnostic"

///|
#module("@yielded/agent-platform-cloudflare/cloudflare-thread-client")
extern "js" fn ffi_cloudflare_thread_client_decode_live_text(
  thread_id : String,
  source : @ffi.Js,
) -> @ffi.Js = "decodeLiveText"

///|
fn _gen_try_decode_union_ee227e5c(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "HostProtocolError" => {
      let _e : Error = HostProtocolError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
fn _gen_try_decode_union_ee227e5c_js(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(
      @Effect.raw_error_or_upstream(e.cast(), _gen_try_decode_union_ee227e5c),
    )
  }
}

///|
extern "js" fn ffi_svc_browser_run_interactive_binding_acquire(
  self_ : BrowserRunInteractiveBinding,
  keep_alive_millis : Double,
) -> @ffi.Js =
  #| (self_, keepAliveMillis) => self_.acquire(keepAliveMillis)

///|
extern "js" fn ffi_svc_browser_run_interactive_binding_connect(
  self_ : BrowserRunInteractiveBinding,
  session_id : String,
  signal : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId, signal) => self_.connect(sessionId, signal)

///|
extern "js" fn ffi_svc_browser_run_interactive_binding_close_session(
  self_ : BrowserRunInteractiveBinding,
  session_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId) => self_.closeSession(sessionId)

///|
fn _gen_try_decode_union_14ad9724(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "InteractiveBrowserActionError" => {
      let _e : Error = @Agent.InteractiveBrowserActionError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserBusyError" => {
      let _e : Error = @Agent.InteractiveBrowserBusyError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserCapacityError" => {
      let _e : Error = @Agent.InteractiveBrowserCapacityError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserExpiredError" => {
      let _e : Error = @Agent.InteractiveBrowserExpiredError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserLimitError" => {
      let _e : Error = @Agent.InteractiveBrowserLimitError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserPolicyDeniedError" => {
      let _e : Error = @Agent.InteractiveBrowserPolicyDeniedError::from_raw(
        _raw,
      )
      Some(_e)
    }
    "InteractiveBrowserProtocolError" => {
      let _e : Error = @Agent.InteractiveBrowserProtocolError::from_raw(_raw)
      Some(_e)
    }
    "InteractiveBrowserUnsupportedError" => {
      let _e : Error = @Agent.InteractiveBrowserUnsupportedError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_svc_browser_run_interactive_host_acquire(
  self_ : BrowserRunInteractiveHost,
  policy : InteractiveBrowserPolicy,
) -> @ffi.Js =
  #| (self_, policy) => self_.acquire(policy)

///|
extern "js" fn ffi_svc_browser_run_interactive_host_open_(
  self_ : BrowserRunInteractiveHost,
  policy : InteractiveBrowserPolicy,
) -> @ffi.Js =
  #| (self_, policy) => self_.open(policy)

///|
extern "js" fn ffi_opts_browser_run_interactive_host_options(
  pending_input : @ffi.Js,
) -> @ffi.Js =
  #| (pendingInput) => {
  #|   const _o = {};
  #|   if (pendingInput !== undefined) _o["pendingInput"] = pendingInput;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_browser_run_interactive_host_resume_(
  self_ : BrowserRunInteractiveHost,
  checkpoint : BrowserRunInteractiveCheckpoint,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, checkpoint, options) => self_.resume(checkpoint, options)

///|
extern "js" fn ffi_svc_browser_run_interactive_host_close_session(
  self_ : BrowserRunInteractiveHost,
  session_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId) => self_.closeSession(sessionId)

///|
extern "js" fn ffi_svc_browser_run_session_lifecycle_close(
  self_ : BrowserRunSessionLifecycle,
  session_id : @ffi.Js,
) -> @ffi.Js =
  #| (self_, sessionId) => self_.close(sessionId)

///|
extern "js" fn ffi_interactive_browser_browser_run_interactive_host_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-platform-cloudflare/interactive-browser").then((m) => m.browserRunInteractiveHostLayer)

///|
extern "js" fn ffi_interactive_browser_browser_run_interactive_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-platform-cloudflare/interactive-browser").then((m) => m.browserRunInteractiveLayer)

///|
#module("@yielded/agent-platform-cloudflare/interactive-browser")
extern "js" fn ffi_interactive_browser_is_browser_run_undispatched_action_error(
  error : @ffi.Js,
) -> Bool = "isBrowserRunUndispatchedActionError"

///|
#module("@yielded/agent-platform-cloudflare/live-text")
extern "js" fn ffi_live_text_decode_live_text(
  thread_id : String,
  source : @ffi.Js,
) -> @ffi.Js = "decodeLiveText"

///|
#module("@yielded/agent-platform-cloudflare/r2-tool-result-storage")
extern "js" fn ffi_r2_tool_result_storage_layer(
  bucket : R2ToolResultBucket,
  thread_id : String,
) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_svc_thread_object_ports_handle(
  self_ : ThreadObjectPorts,
  request : ThreadObjectPortsRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.handle(request)

///|
extern "js" fn ffi_svc_thread_object_ports_lookup_submission(
  self_ : ThreadObjectPorts,
  submission_id : String,
) -> @ffi.Js =
  #| (self_, submissionId) => self_.lookupSubmission(submissionId)

///|
#module("@yielded/agent-platform-cloudflare/thread-object")
extern "js" fn ffi_thread_object_decode_admin_explain_request(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeAdminExplainRequest"

///|
#module("@yielded/agent-platform-cloudflare/thread-object")
extern "js" fn ffi_thread_object_decode_admin_response(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeAdminResponse"

///|
#module("@yielded/agent-platform-cloudflare/thread-object")
extern "js" fn ffi_thread_object_decode_admin_verify_request(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeAdminVerifyRequest"

///|
#module("@yielded/agent-platform-cloudflare/thread-object")
extern "js" fn ffi_thread_object_decode_obligation_thresholds(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeObligationThresholds"

///|
#module("@yielded/agent-platform-cloudflare/thread-object")
extern "js" fn ffi_thread_object_decode_retry_command(
  input : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "decodeRetryCommand"

///|
#module("@yielded/agent-platform-cloudflare/thread-object")
extern "js" fn ffi_thread_object_encode_admin_response(
  input : ThreadObjectInput,
  options : @ffi.Js,
) -> @ffi.Js = "encodeAdminResponse"

///|
#module("@yielded/agent-platform-cloudflare/thread-object")
extern "js" fn ffi_thread_object_handle_rpc(
  thread_id : String,
  operation : String,
  encoded : @ffi.Js,
) -> @ffi.Js = "handleRpc"

///|
#module("@yielded/agent-platform-cloudflare/thread-object")
extern "js" fn ffi_thread_object_layer(
  registrations : Entries,
  options : ThreadObjectOptionsHandle,
) -> @ffi.Js = "layer"

///|
fn _gen_try_decode_union_b5316c15(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "DigestError" => {
      let _e : Error = @Agent.DigestError::from_raw(_raw)
      Some(_e)
    }
    "DurableAlarmError" => {
      let _e : Error = DurableAlarmError::from_raw(_raw)
      Some(_e)
    }
    "MessageDeliveryError" => {
      let _e : Error = @Agent.MessageDeliveryError::from_raw(_raw)
      Some(_e)
    }
    "ThreadStoreError" => {
      let _e : Error = @Agent.ThreadStoreError::from_raw(_raw)
      Some(_e)
    }
    "DoStorageCompatibilityError" => {
      let _e : Error = @AgentStorageCloudflare.DoStorageCompatibilityError::from_raw(
        _raw,
      )
      Some(_e)
    }
    "DoStorageCorruptionError" => {
      let _e : Error = @AgentStorageCloudflare.DoStorageCorruptionError::from_raw(
        _raw,
      )
      Some(_e)
    }
    "DoStorageError" => {
      let _e : Error = @AgentStorageCloudflare.DoStorageError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("@yielded/agent-platform-cloudflare/thread-object")
extern "js" fn ffi_thread_object_layer_config(
  options : CloudflareDurableRuntimeOptions,
) -> @ffi.Js = "layerConfig"

///|
#module("@yielded/agent-platform-cloudflare/thread-object")
extern "js" fn ffi_thread_object_layer_host_config(
  options : CloudflareDurableRuntimeOptions,
  owns_thread : (@ffi.Js) -> Bool,
) -> @ffi.Js = "layerHostConfig"

///|
#module("@yielded/agent-platform-cloudflare/thread-object")
extern "js" fn ffi_thread_object_port_call(encoded : @ffi.Js) -> @ffi.Js = "portCall"

///|
#module("@yielded/agent-platform-cloudflare/thread-object")
extern "js" fn ffi_thread_object_submit(
  thread_id : String,
  request : SubmitRequest,
) -> @ffi.Js = "submit"

///|
fn _gen_try_decode_union_bd2abefb(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "AdmissionLimitExceeded" => {
      let _e : Error = AdmissionLimitExceeded::from_raw(_raw)
      Some(_e)
    }
    "DurableAlarmError" => {
      let _e : Error = DurableAlarmError::from_raw(_raw)
      Some(_e)
    }
    "HostProtocolError" => {
      let _e : Error = HostProtocolError::from_raw(_raw)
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
extern "js" fn ffi_wake_scheduler_cloudflare_wake_scheduler_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-platform-cloudflare/wake-scheduler").then((m) => m.cloudflareWakeSchedulerLayer)

///|
extern "js" fn ffi_make_cloudflare_durable_runtime_options(
  deployment_id : @ffi.Js,
  producer_prefix : @ffi.Js,
  recovery_window_millis : @ffi.Js,
  alarm_backoff_base : @ffi.Js,
  alarm_backoff_cap : @ffi.Js,
  settlement_poll_interval : @ffi.Js,
  abort_poll_interval : @ffi.Js,
  observation_poll_interval : @ffi.Js,
  projection_dispatch_timeout_millis : @ffi.Js,
  max_stored_value_bytes : @ffi.Js,
  verify_on_open : @ffi.Js,
  max_queue_depth_per_lane : @ffi.Js,
  max_input_bytes : @ffi.Js,
  max_database_bytes : @ffi.Js,
) -> @ffi.Js =
  #| (deploymentId, producerPrefix, recoveryWindowMillis, alarmBackoffBase, alarmBackoffCap, settlementPollInterval, abortPollInterval, observationPollInterval, projectionDispatchTimeoutMillis, maxStoredValueBytes, verifyOnOpen, maxQueueDepthPerLane, maxInputBytes, maxDatabaseBytes) => {
  #|   const _o = {};
  #|   if (deploymentId !== undefined) _o["deploymentId"] = deploymentId;
  #|   if (producerPrefix !== undefined) _o["producerPrefix"] = producerPrefix;
  #|   if (recoveryWindowMillis !== undefined) _o["recoveryWindowMillis"] = recoveryWindowMillis;
  #|   if (alarmBackoffBase !== undefined) _o["alarmBackoffBase"] = alarmBackoffBase;
  #|   if (alarmBackoffCap !== undefined) _o["alarmBackoffCap"] = alarmBackoffCap;
  #|   if (settlementPollInterval !== undefined) _o["settlementPollInterval"] = settlementPollInterval;
  #|   if (abortPollInterval !== undefined) _o["abortPollInterval"] = abortPollInterval;
  #|   if (observationPollInterval !== undefined) _o["observationPollInterval"] = observationPollInterval;
  #|   if (projectionDispatchTimeoutMillis !== undefined) _o["projectionDispatchTimeoutMillis"] = projectionDispatchTimeoutMillis;
  #|   if (maxStoredValueBytes !== undefined) _o["maxStoredValueBytes"] = maxStoredValueBytes;
  #|   if (verifyOnOpen !== undefined) _o["verifyOnOpen"] = verifyOnOpen;
  #|   if (maxQueueDepthPerLane !== undefined) _o["maxQueueDepthPerLane"] = maxQueueDepthPerLane;
  #|   if (maxInputBytes !== undefined) _o["maxInputBytes"] = maxInputBytes;
  #|   if (maxDatabaseBytes !== undefined) _o["maxDatabaseBytes"] = maxDatabaseBytes;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_cloudflare_subscriptions_limits(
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
extern "js" fn ffi_get_abort_command_submission_id(
  self_ : AbortCommand,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_abort_command_author(self_ : AbortCommand) -> String =
  #| (self_) => self_.author

///|
extern "js" fn ffi_get_abort_command_reason(self_ : AbortCommand) -> String =
  #| (self_) => self_.reason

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
extern "js" fn ffi_get_admin_explain_request_submission_id(
  self_ : AdminExplainRequest,
) -> @ffi.Js =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_approval_decision_command_submission_id(
  self_ : ApprovalDecisionCommand,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_approval_decision_command_tool_call_id(
  self_ : ApprovalDecisionCommand,
) -> String =
  #| (self_) => self_.toolCallId

///|
extern "js" fn ffi_get_approval_decision_command_decision(
  self_ : ApprovalDecisionCommand,
) -> String =
  #| (self_) => self_.decision

///|
extern "js" fn ffi_get_approval_decision_command_resolver(
  self_ : ApprovalDecisionCommand,
) -> String =
  #| (self_) => self_.resolver

///|
extern "js" fn ffi_get_approval_decision_command_reason(
  self_ : ApprovalDecisionCommand,
) -> String =
  #| (self_) => self_.reason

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
extern "js" fn ffi_get_await_progress_request_after_sequence(
  self_ : AwaitProgressRequest,
) -> Double =
  #| (self_) => self_.afterSequence

///|
extern "js" fn ffi_get_await_progress_request_waiter_id(
  self_ : AwaitProgressRequest,
) -> String =
  #| (self_) => self_.waiterId

///|
extern "js" fn ffi_get_await_settlement_request_receipt_id(
  self_ : AwaitSettlementRequest,
) -> String =
  #| (self_) => self_.receiptId

///|
extern "js" fn ffi_get_await_settlement_request_submission_id(
  self_ : AwaitSettlementRequest,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_await_settlement_request_thread_id(
  self_ : AwaitSettlementRequest,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_await_settlement_request_queue_sequence(
  self_ : AwaitSettlementRequest,
) -> Double =
  #| (self_) => self_.queueSequence

///|
extern "js" fn ffi_get_await_settlement_request_waiter_id(
  self_ : AwaitSettlementRequest,
) -> @ffi.Js =
  #| (self_) => self_.waiterId

///|
extern "js" fn ffi_get_browser_session_reference_session_id(
  self_ : BrowserSessionReference,
) -> @ffi.Js =
  #| (self_) => self_.sessionId

///|
extern "js" fn ffi_get_browser_session_reference_context_id(
  self_ : BrowserSessionReference,
) -> @ffi.Js =
  #| (self_) => self_.contextId

///|
extern "js" fn ffi_get_browser_session_reference_target_id(
  self_ : BrowserSessionReference,
) -> @ffi.Js =
  #| (self_) => self_.targetId

///|
extern "js" fn ffi_get_browser_session_reference_expires_at(
  self_ : BrowserSessionReference,
) -> Double =
  #| (self_) => self_.expiresAt

///|
extern "js" fn ffi_get_browser_session_reference_command_timeout_millis(
  self_ : BrowserSessionReference,
) -> Double =
  #| (self_) => self_.commandTimeoutMillis

///|
extern "js" fn ffi_get_cancel_progress_request_waiter_id(
  self_ : CancelProgressRequest,
) -> String =
  #| (self_) => self_.waiterId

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
extern "js" fn ffi_get_cloudflare_thread_client_encode_abort_command_result_submission_id(
  self_ : CloudflareThreadClientEncodeAbortCommandResult,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_abort_command_result_author(
  self_ : CloudflareThreadClientEncodeAbortCommandResult,
) -> String =
  #| (self_) => self_.author

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_abort_command_result_reason(
  self_ : CloudflareThreadClientEncodeAbortCommandResult,
) -> String =
  #| (self_) => self_.reason

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_approval_decision_command_result_submission_id(
  self_ : CloudflareThreadClientEncodeApprovalDecisionCommandResult,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_approval_decision_command_result_tool_call_id(
  self_ : CloudflareThreadClientEncodeApprovalDecisionCommandResult,
) -> String =
  #| (self_) => self_.toolCallId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_approval_decision_command_result_decision(
  self_ : CloudflareThreadClientEncodeApprovalDecisionCommandResult,
) -> String =
  #| (self_) => self_.decision

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_approval_decision_command_result_resolver(
  self_ : CloudflareThreadClientEncodeApprovalDecisionCommandResult,
) -> String =
  #| (self_) => self_.resolver

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_approval_decision_command_result_reason(
  self_ : CloudflareThreadClientEncodeApprovalDecisionCommandResult,
) -> String =
  #| (self_) => self_.reason

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_await_progress_request_result_after_sequence(
  self_ : CloudflareThreadClientEncodeAwaitProgressRequestResult,
) -> Double =
  #| (self_) => self_.afterSequence

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_await_progress_request_result_waiter_id(
  self_ : CloudflareThreadClientEncodeAwaitProgressRequestResult,
) -> String =
  #| (self_) => self_.waiterId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_await_settlement_request_result_receipt_id(
  self_ : CloudflareThreadClientEncodeAwaitSettlementRequestResult,
) -> String =
  #| (self_) => self_.receiptId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_await_settlement_request_result_submission_id(
  self_ : CloudflareThreadClientEncodeAwaitSettlementRequestResult,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_await_settlement_request_result_thread_id(
  self_ : CloudflareThreadClientEncodeAwaitSettlementRequestResult,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_await_settlement_request_result_queue_sequence(
  self_ : CloudflareThreadClientEncodeAwaitSettlementRequestResult,
) -> Double =
  #| (self_) => self_.queueSequence

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_await_settlement_request_result_waiter_id(
  self_ : CloudflareThreadClientEncodeAwaitSettlementRequestResult,
) -> @ffi.Js =
  #| (self_) => self_.waiterId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_cancel_progress_request_result_waiter_id(
  self_ : CloudflareThreadClientEncodeCancelProgressRequestResult,
) -> String =
  #| (self_) => self_.waiterId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_observe_page_request_result_after_sequence(
  self_ : CloudflareThreadClientEncodeObservePageRequestResult,
) -> @ffi.Js =
  #| (self_) => self_.afterSequence

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_observe_page_request_result_limit(
  self_ : CloudflareThreadClientEncodeObservePageRequestResult,
) -> Double =
  #| (self_) => self_.limit

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_receipt_result_receipt_id(
  self_ : CloudflareThreadClientEncodeReceiptResult,
) -> String =
  #| (self_) => self_.receiptId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_receipt_result_submission_id(
  self_ : CloudflareThreadClientEncodeReceiptResult,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_receipt_result_thread_id(
  self_ : CloudflareThreadClientEncodeReceiptResult,
) -> String =
  #| (self_) => self_.threadId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_receipt_result_queue_sequence(
  self_ : CloudflareThreadClientEncodeReceiptResult,
) -> Double =
  #| (self_) => self_.queueSequence

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_submit_request_result_agent_id(
  self_ : CloudflareThreadClientEncodeSubmitRequestResult,
) -> String =
  #| (self_) => self_.agentId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_submit_request_result_principal(
  self_ : CloudflareThreadClientEncodeSubmitRequestResult,
) -> String =
  #| (self_) => self_.principal

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_submit_request_result_idempotency_key(
  self_ : CloudflareThreadClientEncodeSubmitRequestResult,
) -> String =
  #| (self_) => self_.idempotencyKey

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_submit_request_result_admission_group(
  self_ : CloudflareThreadClientEncodeSubmitRequestResult,
) -> @ffi.Js =
  #| (self_) => self_.admissionGroup

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_unknown_resolution_command_result_submission_id(
  self_ : CloudflareThreadClientEncodeUnknownResolutionCommandResult,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_unknown_resolution_command_result_tool_call_id(
  self_ : CloudflareThreadClientEncodeUnknownResolutionCommandResult,
) -> String =
  #| (self_) => self_.toolCallId

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_unknown_resolution_command_result_author(
  self_ : CloudflareThreadClientEncodeUnknownResolutionCommandResult,
) -> String =
  #| (self_) => self_.author

///|
extern "js" fn ffi_get_cloudflare_thread_client_encode_unknown_resolution_command_result_reason(
  self_ : CloudflareThreadClientEncodeUnknownResolutionCommandResult,
) -> String =
  #| (self_) => self_.reason

///|
extern "js" fn ffi_get_obligation_thresholds_aging_seconds(
  self_ : ObligationThresholds,
) -> Double =
  #| (self_) => self_.agingSeconds

///|
extern "js" fn ffi_get_obligation_thresholds_overdue_seconds(
  self_ : ObligationThresholds,
) -> Double =
  #| (self_) => self_.overdueSeconds

///|
extern "js" fn ffi_get_observe_page_request_after_sequence(
  self_ : ObservePageRequest,
) -> @ffi.Js =
  #| (self_) => self_.afterSequence

///|
extern "js" fn ffi_get_observe_page_request_limit(
  self_ : ObservePageRequest,
) -> Double =
  #| (self_) => self_.limit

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
extern "js" fn ffi_get_retry_command_submission_id(
  self_ : RetryCommand,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_retry_command_author(self_ : RetryCommand) -> String =
  #| (self_) => self_.author

///|
extern "js" fn ffi_get_retry_command_reason(self_ : RetryCommand) -> String =
  #| (self_) => self_.reason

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

///|
extern "js" fn ffi_get_submit_request_agent_id(self_ : SubmitRequest) -> String =
  #| (self_) => self_.agentId

///|
extern "js" fn ffi_get_submit_request_principal(
  self_ : SubmitRequest,
) -> String =
  #| (self_) => self_.principal

///|
extern "js" fn ffi_get_submit_request_idempotency_key(
  self_ : SubmitRequest,
) -> String =
  #| (self_) => self_.idempotencyKey

///|
extern "js" fn ffi_get_submit_request_admission_group(
  self_ : SubmitRequest,
) -> @ffi.Js =
  #| (self_) => self_.admissionGroup

///|
extern "js" fn ffi_get_unknown_resolution_command_submission_id(
  self_ : UnknownResolutionCommand,
) -> String =
  #| (self_) => self_.submissionId

///|
extern "js" fn ffi_get_unknown_resolution_command_tool_call_id(
  self_ : UnknownResolutionCommand,
) -> String =
  #| (self_) => self_.toolCallId

///|
extern "js" fn ffi_get_unknown_resolution_command_author(
  self_ : UnknownResolutionCommand,
) -> String =
  #| (self_) => self_.author

///|
extern "js" fn ffi_get_unknown_resolution_command_reason(
  self_ : UnknownResolutionCommand,
) -> String =
  #| (self_) => self_.reason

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
