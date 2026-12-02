// Generated FFI declarations by scripts/gen-effect.mjs for AiBedrock. Do not edit.

///|
extern "js" fn ffi_svc_amazon_bedrock_client_converse(
  self_ : AmazonBedrockClient,
  request : AmazonBedrockClientRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.converse(request)

///|
extern "js" fn ffi_svc_amazon_bedrock_client_converse_stream(
  self_ : AmazonBedrockClient,
  request : AmazonBedrockClientRequest,
) -> @ffi.Js =
  #| (self_, request) => self_.converseStream(request)

///|
fn _gen_decode_err_ai_error(e : @ffi.Js) -> @ffi.Js {
  if @ffi.ffi_is_mbt_error(e) {
    e
  } else {
    @ffi.js(@Ai.AiError::from_raw(e.cast()))
  }
}

///|
extern "js" fn ffi_opts_amazon_bedrock_client_options(
  region : @ffi.Js,
  api_url : @ffi.Js,
  access_key_id : @ffi.Js,
  secret_access_key : @ffi.Js,
  session_token : @ffi.Js,
  api_key : @ffi.Js,
  transform_client : @ffi.Js,
) -> @ffi.Js =
  #| (region, apiUrl, accessKeyId, secretAccessKey, sessionToken, apiKey, transformClient) => {
  #|   const _o = {};
  #|   if (region !== undefined) _o["region"] = region;
  #|   if (apiUrl !== undefined) _o["apiUrl"] = apiUrl;
  #|   if (accessKeyId !== undefined) _o["accessKeyId"] = accessKeyId;
  #|   if (secretAccessKey !== undefined) _o["secretAccessKey"] = secretAccessKey;
  #|   if (sessionToken !== undefined) _o["sessionToken"] = sessionToken;
  #|   if (apiKey !== undefined) _o["apiKey"] = apiKey;
  #|   if (transformClient !== undefined) _o["transformClient"] = transformClient;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-amazon-bedrock/AmazonBedrockClient")
extern "js" fn ffi_amazon_bedrock_client_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("@effect/ai-amazon-bedrock/AmazonBedrockClient")
extern "js" fn ffi_amazon_bedrock_client_layer_2(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("@effect/ai-amazon-bedrock/AmazonBedrockClient")
extern "js" fn ffi_amazon_bedrock_client_layer_config_2(
  options : @ffi.Js,
) -> @ffi.Js = "layerConfig"

///|
#module("@effect/ai-amazon-bedrock/AmazonBedrockConfig")
extern "js" fn ffi_amazon_bedrock_config_with_client_transform(
  self_ : @ffi.Js,
  transform : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "withClientTransform"

///|
extern "js" fn ffi_opts_amazon_bedrock_language_model_config(
  inference_config : @ffi.Js,
  additional_model_request_fields : @ffi.Js,
  guardrail_config : @ffi.Js,
  output_config : @ffi.Js,
  structured_outputs : @ffi.Js,
) -> @ffi.Js =
  #| (inferenceConfig, additionalModelRequestFields, guardrailConfig, outputConfig, structuredOutputs) => {
  #|   const _o = {};
  #|   if (inferenceConfig !== undefined) _o["inferenceConfig"] = inferenceConfig;
  #|   if (additionalModelRequestFields !== undefined) _o["additionalModelRequestFields"] = additionalModelRequestFields;
  #|   if (guardrailConfig !== undefined) _o["guardrailConfig"] = guardrailConfig;
  #|   if (outputConfig !== undefined) _o["outputConfig"] = outputConfig;
  #|   if (structuredOutputs !== undefined) _o["structuredOutputs"] = structuredOutputs;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel")
extern "js" fn ffi_amazon_bedrock_language_model_model_2(
  model : String,
  config : @ffi.Js,
) -> @ffi.Js = "model"

///|
extern "js" fn ffi_opts_amazon_bedrock_language_model_args_0(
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
#module("@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel")
extern "js" fn ffi_amazon_bedrock_language_model_make_2(
  args_0 : @ffi.Js,
) -> @ffi.Js = "make"

///|
#module("@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel")
extern "js" fn ffi_amazon_bedrock_language_model_layer(
  options : @ffi.Js,
) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_amazon_bedrock_language_model_overrides(
  model_id : @ffi.Js,
  inference_config : @ffi.Js,
  additional_model_request_fields : @ffi.Js,
  guardrail_config : @ffi.Js,
  output_config : @ffi.Js,
  structured_outputs : @ffi.Js,
) -> @ffi.Js =
  #| (modelId, inferenceConfig, additionalModelRequestFields, guardrailConfig, outputConfig, structuredOutputs) => {
  #|   const _o = {};
  #|   if (modelId !== undefined) _o["modelId"] = modelId;
  #|   if (inferenceConfig !== undefined) _o["inferenceConfig"] = inferenceConfig;
  #|   if (additionalModelRequestFields !== undefined) _o["additionalModelRequestFields"] = additionalModelRequestFields;
  #|   if (guardrailConfig !== undefined) _o["guardrailConfig"] = guardrailConfig;
  #|   if (outputConfig !== undefined) _o["outputConfig"] = outputConfig;
  #|   if (structuredOutputs !== undefined) _o["structuredOutputs"] = structuredOutputs;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ai-amazon-bedrock/AmazonBedrockLanguageModel")
extern "js" fn ffi_amazon_bedrock_language_model_with_config_override(
  self_ : @ffi.Js,
  overrides : @ffi.Js,
) -> @ffi.Js = "withConfigOverride"

///|
extern "js" fn ffi_get_amazon_bedrock_client_converse_result_stop_reason(
  self_ : AmazonBedrockClientConverseResult,
) -> String =
  #| (self_) => self_.stopReason
