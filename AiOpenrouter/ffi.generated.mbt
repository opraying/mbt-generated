// Generated FFI declarations by scripts/gen-effect.mjs for AiOpenrouter. Do not edit.

///|
#module("@effect/ai-openrouter/Generated")
extern "js" fn ffi_generated_make(
  http_client : @ffi.Js,
  options : @ffi.Js,
) -> OpenRouterClient = "make"

///|
#module("@effect/ai-openrouter/Generated")
extern "js" fn ffi_generated_open_router_client_error(
  tag : String,
  cause : @ffi.Js,
  response : @ffi.Js,
) -> OpenRouterClientError = "OpenRouterClientError"

///|
extern "js" fn ffi_opts_open_router_client_options(
  api_key : @ffi.Js,
  api_url : @ffi.Js,
  site_referrer : @ffi.Js,
  site_title : @ffi.Js,
  transform_client : @ffi.Js,
) -> @ffi.Js =
  #| (apiKey, apiUrl, siteReferrer, siteTitle, transformClient) => {
  #|   const _o = {};
  #|   if (apiKey !== undefined) _o["apiKey"] = apiKey;
  #|   if (apiUrl !== undefined) _o["apiUrl"] = apiUrl;
  #|   if (siteReferrer !== undefined) _o["siteReferrer"] = siteReferrer;
  #|   if (siteTitle !== undefined) _o["siteTitle"] = siteTitle;
  #|   if (transformClient !== undefined) _o["transformClient"] = transformClient;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openrouter/OpenRouterClient")
extern "js" fn ffi_open_router_client_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-openrouter/OpenRouterClient")
extern "js" fn ffi_open_router_client_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("@effect/ai-openrouter/OpenRouterClient")
extern "js" fn ffi_open_router_client_layer_config(
  options : @ffi.Js,
) -> @ffi.Js = "layerConfig"

///|
#module("@effect/ai-openrouter/OpenRouterConfig")
extern "js" fn ffi_open_router_config_with_client_transform(
  self_ : @ffi.Js,
  transform : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "withClientTransform"

///|
extern "js" fn ffi_opts_open_router_decision_model_config(
  provider : @ffi.Js,
  session_id : @ffi.Js,
  user : @ffi.Js,
  trace : @ffi.Js,
) -> @ffi.Js =
  #| (provider, session_id, user, trace) => {
  #|   const _o = {};
  #|   if (provider !== undefined) _o["provider"] = provider;
  #|   if (session_id !== undefined) _o["session_id"] = session_id;
  #|   if (user !== undefined) _o["user"] = user;
  #|   if (trace !== undefined) _o["trace"] = trace;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openrouter/OpenRouterDecisionModel")
extern "js" fn ffi_open_router_decision_model_model(
  model : String,
  config : @ffi.Js,
) -> @ffi.Js = "model"

///|
extern "js" fn ffi_opts_open_router_decision_model_options(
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
#module("@effect/ai-openrouter/OpenRouterDecisionModel")
extern "js" fn ffi_open_router_decision_model_make(
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-openrouter/OpenRouterDecisionModel")
extern "js" fn ffi_open_router_decision_model_layer(
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
#module("@effect/ai-openrouter/OpenRouterLanguageModel")
extern "js" fn ffi_open_router_language_model_model(
  model : String,
  config : @ffi.Js,
) -> @ffi.Js = "model"

///|
#module("@effect/ai-openrouter/OpenRouterLanguageModel")
extern "js" fn ffi_open_router_language_model_make(args_0 : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-openrouter/OpenRouterLanguageModel")
extern "js" fn ffi_open_router_language_model_layer(
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
#module("@effect/ai-openrouter/OpenRouterLanguageModel")
extern "js" fn ffi_open_router_language_model_with_config_override(
  self_ : @ffi.Js,
  overrides : OpenRouterLanguageModelOverrides,
) -> @ffi.Js = "withConfigOverride"

///|
extern "js" fn ffi_opts_open_router_transcription_model_config(
  diarize : @ffi.Js,
  keyterms : @ffi.Js,
  language : @ffi.Js,
  provider : @ffi.Js,
  response_format : @ffi.Js,
  session_id : @ffi.Js,
  temperature : @ffi.Js,
  timestamp_granularities : @ffi.Js,
  trace : @ffi.Js,
  user : @ffi.Js,
) -> @ffi.Js =
  #| (diarize, keyterms, language, provider, response_format, session_id, temperature, timestamp_granularities, trace, user) => {
  #|   const _o = {};
  #|   if (diarize !== undefined) _o["diarize"] = diarize;
  #|   if (keyterms !== undefined) _o["keyterms"] = keyterms;
  #|   if (language !== undefined) _o["language"] = language;
  #|   if (provider !== undefined) _o["provider"] = provider;
  #|   if (response_format !== undefined) _o["response_format"] = response_format;
  #|   if (session_id !== undefined) _o["session_id"] = session_id;
  #|   if (temperature !== undefined) _o["temperature"] = temperature;
  #|   if (timestamp_granularities !== undefined) _o["timestamp_granularities"] = timestamp_granularities;
  #|   if (trace !== undefined) _o["trace"] = trace;
  #|   if (user !== undefined) _o["user"] = user;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-openrouter/OpenRouterTranscriptionModel")
extern "js" fn ffi_open_router_transcription_model_model(
  model : String,
  config : @ffi.Js,
) -> @ffi.Js = "model"

///|
#module("@effect/ai-openrouter/OpenRouterTranscriptionModel")
extern "js" fn ffi_open_router_transcription_model_make(
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-openrouter/OpenRouterTranscriptionModel")
extern "js" fn ffi_open_router_transcription_model_layer(
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
#module("@effect/ai-openrouter/OpenRouterTranscriptionModel")
extern "js" fn ffi_open_router_transcription_model_with_config_override(
  self_ : @ffi.Js,
  overrides : @ffi.Js,
) -> @ffi.Js = "withConfigOverride"

///|
extern "js" fn ffi_opts_open_router_workload_identity_options(
  identity_token : @ffi.Js,
  federation_policy_id : @ffi.Js,
  api_url : @ffi.Js,
) -> @ffi.Js =
  #| (identityToken, federationPolicyId, apiUrl) => {
  #|   const _o = {};
  #|   if (identityToken !== undefined) _o["identityToken"] = identityToken;
  #|   if (federationPolicyId !== undefined) _o["federationPolicyId"] = federationPolicyId;
  #|   if (apiUrl !== undefined) _o["apiUrl"] = apiUrl;
  #|   return _o;
  #| }

///|
#module("@effect/ai-openrouter/OpenRouterWorkloadIdentity")
extern "js" fn ffi_open_router_workload_identity_make(
  options : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-openrouter/OpenRouterWorkloadIdentity")
extern "js" fn ffi_open_router_workload_identity_layer(
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_get_open_router_client_error_request(
  self_ : OpenRouterClientError,
) -> @ffi.Js =
  #| (self_) => self_.request

///|
extern "js" fn ffi_get_open_router_client_error_response(
  self_ : OpenRouterClientError,
) -> @ffi.Js =
  #| (self_) => self_.response
