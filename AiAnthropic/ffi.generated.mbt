// Generated FFI declarations by scripts/gen-effect.mjs for AiAnthropic. Do not edit.

///|
extern "js" fn ffi_svc_anthropic_client_stream_request(
  self_ : AnthropicClient,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (self_, schema) => self_.streamRequest(schema)

///|
extern "js" fn ffi_opts_anthropic_client_options(
  payload : @ffi.Js,
  params : @ffi.Js,
) -> @ffi.Js =
  #| (payload, params) => {
  #|   const _o = {};
  #|   if (payload !== undefined) _o["payload"] = payload;
  #|   if (params !== undefined) _o["params"] = params;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_anthropic_client_create_message(
  self_ : AnthropicClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createMessage(options)

///|
extern "js" fn ffi_svc_anthropic_client_create_message_stream(
  self_ : AnthropicClient,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, options) => self_.createMessageStream(options)

///|
fn _gen_decode_err_ai_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(@Ai.AiError::from_raw(e.cast()))
  }
}

///|
extern "js" fn ffi_opts_anthropic_client_options_2(
  api_key : @ffi.Js,
  api_url : @ffi.Js,
  api_version : @ffi.Js,
  transform_client : @ffi.Js,
) -> @ffi.Js =
  #| (apiKey, apiUrl, apiVersion, transformClient) => {
  #|   const _o = {};
  #|   if (apiKey !== undefined) _o["apiKey"] = apiKey;
  #|   if (apiUrl !== undefined) _o["apiUrl"] = apiUrl;
  #|   if (apiVersion !== undefined) _o["apiVersion"] = apiVersion;
  #|   if (transformClient !== undefined) _o["transformClient"] = transformClient;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-anthropic/AnthropicClient")
extern "js" fn ffi_anthropic_client_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-anthropic/AnthropicClient")
extern "js" fn ffi_anthropic_client_layer_2(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("@effect/ai-anthropic/AnthropicClient")
extern "js" fn ffi_anthropic_client_layer_config_2(
  options : @ffi.Js,
) -> @ffi.Js = "layerConfig"

///|
#module("@effect/ai-anthropic/AnthropicConfig")
extern "js" fn ffi_anthropic_config_with_client_transform(
  self_ : @ffi.Js,
  transform : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "withClientTransform"

///|
extern "js" fn ffi_opts_anthropic_language_model_config(
  cache_control : @ffi.Js,
  compaction : @ffi.Js,
  context_management : @ffi.Js,
  diagnostics : @ffi.Js,
  inference_geo : @ffi.Js,
  max_tokens : @ffi.Js,
  metadata : @ffi.Js,
  output_format : @ffi.Js,
  service_tier : @ffi.Js,
  speed : @ffi.Js,
  stop_sequences : @ffi.Js,
  temperature : @ffi.Js,
  thinking : @ffi.Js,
  top_k : @ffi.Js,
  top_p : @ffi.Js,
  output_config : @ffi.Js,
  disable_parallel_tool_calls : @ffi.Js,
  structured_outputs : @ffi.Js,
  mid_conversation_system_messages : @ffi.Js,
  strict_json_schema : @ffi.Js,
) -> @ffi.Js =
  #| (cache_control, compaction, context_management, diagnostics, inference_geo, max_tokens, metadata, output_format, service_tier, speed, stop_sequences, temperature, thinking, top_k, top_p, output_config, disableParallelToolCalls, structuredOutputs, midConversationSystemMessages, strictJsonSchema) => {
  #|   const _o = {};
  #|   if (cache_control !== undefined) _o["cache_control"] = cache_control;
  #|   if (compaction !== undefined) _o["compaction"] = compaction;
  #|   if (context_management !== undefined) _o["context_management"] = context_management;
  #|   if (diagnostics !== undefined) _o["diagnostics"] = diagnostics;
  #|   if (inference_geo !== undefined) _o["inference_geo"] = inference_geo;
  #|   if (max_tokens !== undefined) _o["max_tokens"] = max_tokens;
  #|   if (metadata !== undefined) _o["metadata"] = metadata;
  #|   if (output_format !== undefined) _o["output_format"] = output_format;
  #|   if (service_tier !== undefined) _o["service_tier"] = service_tier;
  #|   if (speed !== undefined) _o["speed"] = speed;
  #|   if (stop_sequences !== undefined) _o["stop_sequences"] = stop_sequences;
  #|   if (temperature !== undefined) _o["temperature"] = temperature;
  #|   if (thinking !== undefined) _o["thinking"] = thinking;
  #|   if (top_k !== undefined) _o["top_k"] = top_k;
  #|   if (top_p !== undefined) _o["top_p"] = top_p;
  #|   if (output_config !== undefined) _o["output_config"] = output_config;
  #|   if (disableParallelToolCalls !== undefined) _o["disableParallelToolCalls"] = disableParallelToolCalls;
  #|   if (structuredOutputs !== undefined) _o["structuredOutputs"] = structuredOutputs;
  #|   if (midConversationSystemMessages !== undefined) _o["midConversationSystemMessages"] = midConversationSystemMessages;
  #|   if (strictJsonSchema !== undefined) _o["strictJsonSchema"] = strictJsonSchema;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-anthropic/AnthropicLanguageModel")
extern "js" fn ffi_anthropic_language_model_model_2(
  model : String,
  config : @ffi.Js,
) -> @ffi.Js = "model"

///|
extern "js" fn ffi_opts_anthropic_language_model_args_0(
  model : @ffi.Js,
  config : @ffi.Js,
) -> @ffi.Js =
  #| (model, config) => {
  #|   const _o = {};
  #|   if (model !== undefined) _o["model"] = model;
  #|   if (config !== undefined) _o["config"] = config;
  #|   return _o;
  #| }

///|
#module("@effect/ai-anthropic/AnthropicLanguageModel")
extern "js" fn ffi_anthropic_language_model_make_2(args_0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-anthropic/AnthropicLanguageModel")
extern "js" fn ffi_anthropic_language_model_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("@effect/ai-anthropic/AnthropicLanguageModel")
extern "js" fn ffi_anthropic_language_model_with_config_override(
  self_ : @ffi.Js,
  overrides : AnthropicLanguageModelOverrides,
) -> @ffi.Js = "withConfigOverride"

///|
extern "js" fn ffi_opts_anthropic_telemetry_options(
  provider : @ffi.Js,
  operation : @ffi.Js,
  output : @ffi.Js,
  request : @ffi.Js,
  response : @ffi.Js,
  usage : @ffi.Js,
  anthropic : @ffi.Js,
) -> @ffi.Js =
  #| (provider, operation, output, request, response, usage, anthropic) => {
  #|   const _o = {};
  #|   if (provider !== undefined) _o["provider"] = provider;
  #|   if (operation !== undefined) _o["operation"] = operation;
  #|   if (output !== undefined) _o["output"] = output;
  #|   if (request !== undefined) _o["request"] = request;
  #|   if (response !== undefined) _o["response"] = response;
  #|   if (usage !== undefined) _o["usage"] = usage;
  #|   if (anthropic !== undefined) _o["anthropic"] = anthropic;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-anthropic/AnthropicTelemetry")
extern "js" fn ffi_anthropic_telemetry_add_gen_ai_annotations(
  span : @ffi.Js,
  options : @ffi.Js,
) -> Unit = "addGenAIAnnotations"

///|
extern "js" fn ffi_opts_anthropic_tool_args(failure_mode : @ffi.Js) -> @ffi.Js =
  #| (failureMode) => {
  #|   const _o = {};
  #|   if (failureMode !== undefined) _o["failureMode"] = failureMode;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_bash_20241022(
  args : @ffi.Js,
) -> ProviderDefined = "Bash_20241022"

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_bash_20250124(
  args : @ffi.Js,
) -> ProviderDefined = "Bash_20250124"

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_code_execution_20250522(
  args : @ffi.Js,
) -> ProviderDefined = "CodeExecution_20250522"

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_code_execution_20250825(
  args : @ffi.Js,
) -> ProviderDefined = "CodeExecution_20250825"

///|
extern "js" fn ffi_opts_anthropic_tool_args_2(
  failure_mode : @ffi.Js,
  display_width_px : @ffi.Js,
  display_height_px : @ffi.Js,
  display_number : @ffi.Js,
) -> @ffi.Js =
  #| (failureMode, displayWidthPx, displayHeightPx, displayNumber) => {
  #|   const _o = {};
  #|   if (failureMode !== undefined) _o["failureMode"] = failureMode;
  #|   if (displayWidthPx !== undefined) _o["displayWidthPx"] = displayWidthPx;
  #|   if (displayHeightPx !== undefined) _o["displayHeightPx"] = displayHeightPx;
  #|   if (displayNumber !== undefined) _o["displayNumber"] = displayNumber;
  #|   return _o;
  #| }

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_computer_use_20241022(
  args : @ffi.Js,
) -> ProviderDefined = "ComputerUse_20241022"

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_computer_use_20250124(
  args : @ffi.Js,
) -> ProviderDefined = "ComputerUse_20250124"

///|
extern "js" fn ffi_opts_anthropic_tool_args_3(
  failure_mode : @ffi.Js,
  display_width_px : @ffi.Js,
  display_height_px : @ffi.Js,
  display_number : @ffi.Js,
  enable_zoom : @ffi.Js,
) -> @ffi.Js =
  #| (failureMode, displayWidthPx, displayHeightPx, displayNumber, enableZoom) => {
  #|   const _o = {};
  #|   if (failureMode !== undefined) _o["failureMode"] = failureMode;
  #|   if (displayWidthPx !== undefined) _o["displayWidthPx"] = displayWidthPx;
  #|   if (displayHeightPx !== undefined) _o["displayHeightPx"] = displayHeightPx;
  #|   if (displayNumber !== undefined) _o["displayNumber"] = displayNumber;
  #|   if (enableZoom !== undefined) _o["enableZoom"] = enableZoom;
  #|   return _o;
  #| }

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_computer_use_20251124(
  args : @ffi.Js,
) -> ProviderDefined = "ComputerUse_20251124"

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_memory_20250818(
  args : @ffi.Js,
) -> ProviderDefined = "Memory_20250818"

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_text_editor_20241022(
  args : @ffi.Js,
) -> ProviderDefined = "TextEditor_20241022"

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_text_editor_20250124(
  args : @ffi.Js,
) -> ProviderDefined = "TextEditor_20250124"

///|
extern "js" fn ffi_opts_anthropic_tool_args_4(
  failure_mode : @ffi.Js,
  max_characters : @ffi.Js,
) -> @ffi.Js =
  #| (failureMode, max_characters) => {
  #|   const _o = {};
  #|   if (failureMode !== undefined) _o["failureMode"] = failureMode;
  #|   if (max_characters !== undefined) _o["max_characters"] = max_characters;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_text_editor_20250429(
  args : @ffi.Js,
) -> ProviderDefined = "TextEditor_20250429"

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_text_editor_20250728(
  args : @ffi.Js,
) -> ProviderDefined = "TextEditor_20250728"

///|
extern "js" fn ffi_opts_anthropic_tool_args_5(
  max_uses : @ffi.Js,
  allowed_domains : @ffi.Js,
  blocked_domains : @ffi.Js,
  user_location : @ffi.Js,
) -> @ffi.Js =
  #| (maxUses, allowedDomains, blockedDomains, userLocation) => {
  #|   const _o = {};
  #|   if (maxUses !== undefined) _o["maxUses"] = maxUses;
  #|   if (allowedDomains !== undefined) _o["allowedDomains"] = allowedDomains;
  #|   if (blockedDomains !== undefined) _o["blockedDomains"] = blockedDomains;
  #|   if (userLocation !== undefined) _o["userLocation"] = userLocation;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_web_search_20250305(
  args : @ffi.Js,
) -> ProviderDefined = "WebSearch_20250305"

///|
extern "js" fn ffi_opts_anthropic_tool_args_6(
  max_uses : @ffi.Js,
  allowed_domains : @ffi.Js,
  blocked_domains : @ffi.Js,
  citations : @ffi.Js,
  max_content_tokens : @ffi.Js,
) -> @ffi.Js =
  #| (maxUses, allowedDomains, blockedDomains, citations, maxContentTokens) => {
  #|   const _o = {};
  #|   if (maxUses !== undefined) _o["maxUses"] = maxUses;
  #|   if (allowedDomains !== undefined) _o["allowedDomains"] = allowedDomains;
  #|   if (blockedDomains !== undefined) _o["blockedDomains"] = blockedDomains;
  #|   if (citations !== undefined) _o["citations"] = citations;
  #|   if (maxContentTokens !== undefined) _o["maxContentTokens"] = maxContentTokens;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_web_fetch_20250910(
  args : @ffi.Js,
) -> ProviderDefined = "WebFetch_20250910"

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_tool_search_regex_20251119(
  args : @ffi.Js,
) -> ProviderDefined = "ToolSearchRegex_20251119"

///|
#module("@effect/ai-anthropic/AnthropicTool")
extern "js" fn ffi_anthropic_tool_tool_search_bm25_20251119(
  args : @ffi.Js,
) -> ProviderDefined = "ToolSearchBM25_20251119"

///|
extern "js" fn ffi_opts_anthropic_workload_identity_options(
  identity_token : @ffi.Js,
  federation_rule_id : @ffi.Js,
  organization_id : @ffi.Js,
  service_account_id : @ffi.Js,
  workspace_id : @ffi.Js,
  api_url : @ffi.Js,
) -> @ffi.Js =
  #| (identityToken, federationRuleId, organizationId, serviceAccountId, workspaceId, apiUrl) => {
  #|   const _o = {};
  #|   if (identityToken !== undefined) _o["identityToken"] = identityToken;
  #|   if (federationRuleId !== undefined) _o["federationRuleId"] = federationRuleId;
  #|   if (organizationId !== undefined) _o["organizationId"] = organizationId;
  #|   if (serviceAccountId !== undefined) _o["serviceAccountId"] = serviceAccountId;
  #|   if (workspaceId !== undefined) _o["workspaceId"] = workspaceId;
  #|   if (apiUrl !== undefined) _o["apiUrl"] = apiUrl;
  #|   return _o;
  #| }

///|
#module("@effect/ai-anthropic/AnthropicWorkloadIdentity")
extern "js" fn ffi_anthropic_workload_identity_make(
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-anthropic/AnthropicWorkloadIdentity")
extern "js" fn ffi_anthropic_workload_identity_layer(
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
#module("@effect/ai-anthropic/Generated")
extern "js" fn ffi_generated_make(
  http_client : @ffi.Js,
  options : @ffi.Js,
) -> AnthropicClient = "make"

///|
#module("@effect/ai-anthropic/Generated")
extern "js" fn ffi_generated_anthropic_client_error(
  tag : String,
  cause : @ffi.Js,
  response : @ffi.Js,
) -> AnthropicClientError = "AnthropicClientError"

///|
extern "js" fn ffi_make_anthropic_language_model_overrides(
  model : @ffi.Js,
  cache_control : @ffi.Js,
  compaction : @ffi.Js,
  context_management : @ffi.Js,
  diagnostics : @ffi.Js,
  inference_geo : @ffi.Js,
  max_tokens : @ffi.Js,
  metadata : @ffi.Js,
  output_format : @ffi.Js,
  service_tier : @ffi.Js,
  speed : @ffi.Js,
  stop_sequences : @ffi.Js,
  temperature : @ffi.Js,
  thinking : @ffi.Js,
  top_k : @ffi.Js,
  top_p : @ffi.Js,
  output_config : @ffi.Js,
  disable_parallel_tool_calls : @ffi.Js,
  structured_outputs : @ffi.Js,
  mid_conversation_system_messages : @ffi.Js,
  strict_json_schema : @ffi.Js,
) -> @ffi.Js =
  #| (model, cache_control, compaction, context_management, diagnostics, inference_geo, max_tokens, metadata, output_format, service_tier, speed, stop_sequences, temperature, thinking, top_k, top_p, output_config, disableParallelToolCalls, structuredOutputs, midConversationSystemMessages, strictJsonSchema) => {
  #|   const _o = {};
  #|   if (model !== undefined) _o["model"] = model;
  #|   if (cache_control !== undefined) _o["cache_control"] = cache_control;
  #|   if (compaction !== undefined) _o["compaction"] = compaction;
  #|   if (context_management !== undefined) _o["context_management"] = context_management;
  #|   if (diagnostics !== undefined) _o["diagnostics"] = diagnostics;
  #|   if (inference_geo !== undefined) _o["inference_geo"] = inference_geo;
  #|   if (max_tokens !== undefined) _o["max_tokens"] = max_tokens;
  #|   if (metadata !== undefined) _o["metadata"] = metadata;
  #|   if (output_format !== undefined) _o["output_format"] = output_format;
  #|   if (service_tier !== undefined) _o["service_tier"] = service_tier;
  #|   if (speed !== undefined) _o["speed"] = speed;
  #|   if (stop_sequences !== undefined) _o["stop_sequences"] = stop_sequences;
  #|   if (temperature !== undefined) _o["temperature"] = temperature;
  #|   if (thinking !== undefined) _o["thinking"] = thinking;
  #|   if (top_k !== undefined) _o["top_k"] = top_k;
  #|   if (top_p !== undefined) _o["top_p"] = top_p;
  #|   if (output_config !== undefined) _o["output_config"] = output_config;
  #|   if (disableParallelToolCalls !== undefined) _o["disableParallelToolCalls"] = disableParallelToolCalls;
  #|   if (structuredOutputs !== undefined) _o["structuredOutputs"] = structuredOutputs;
  #|   if (midConversationSystemMessages !== undefined) _o["midConversationSystemMessages"] = midConversationSystemMessages;
  #|   if (strictJsonSchema !== undefined) _o["strictJsonSchema"] = strictJsonSchema;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_get_anthropic_client_error_request(
  self_ : AnthropicClientError,
) -> @ffi.Js =
  #| (self_) => self_.request

///|
extern "js" fn ffi_get_anthropic_client_error_response(
  self_ : AnthropicClientError,
) -> @ffi.Js =
  #| (self_) => self_.response
