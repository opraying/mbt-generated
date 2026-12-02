// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for AiAnthropic. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicClientCreateMessageResult

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicClientError

///|
/// Read the `request` field of `AnthropicClientError`.
///
/// - **Upstream**: `@effect/ai-anthropic/Generated.AnthropicClientError.request`
/// - **TS Signature**: `request: HttpClientRequest`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-anthropic/Generated#AnthropicClientError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/anthropic/src/Generated.ts#L22861
pub fn AnthropicClientError::request(
  self : AnthropicClientError,
) -> @Http.HttpClientRequest {
  ffi_get_anthropic_client_error_request(self).cast()
}

///|
/// Read the `response` field of `AnthropicClientError`.
///
/// - **Upstream**: `@effect/ai-anthropic/Generated.AnthropicClientError.response`
/// - **TS Signature**: `response: HttpClientResponse`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-anthropic/Generated#AnthropicClientError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/anthropic/src/Generated.ts#L22862
pub fn AnthropicClientError::response(
  self : AnthropicClientError,
) -> @Http.HttpClientResponse {
  ffi_get_anthropic_client_error_response(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicClientStreamRequestOut

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicLanguageModelOverrides

///|
/// Construct a `AnthropicLanguageModelOverrides` option/configuration handle.
///
/// - **Allowed `service_tier`**: `"auto"` | `"standard_only"`
/// - **Allowed `speed`**: `"fast"` | `"standard"`
///
/// - **Extension**: Generated typed constructor for opaque handle `AnthropicLanguageModelOverrides`.
pub fn AnthropicLanguageModelOverrides::make(
  model? : String,
  cache_control? : Json,
  compaction? : Json,
  context_management? : Json,
  diagnostics? : Json,
  inference_geo? : String,
  max_tokens? : Double,
  metadata? : Json,
  output_format? : Json,
  service_tier? : String,
  speed? : String,
  stop_sequences? : ArrayView[String],
  temperature? : Double,
  thinking? : Json,
  top_k? : Double,
  top_p? : Double,
  output_config? : Json,
  disable_parallel_tool_calls? : Bool,
  structured_outputs? : Bool,
  mid_conversation_system_messages? : Bool,
  strict_json_schema? : Bool,
) -> AnthropicLanguageModelOverrides {
  ffi_make_anthropic_language_model_overrides(
    match model {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match cache_control {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match compaction {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match context_management {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match diagnostics {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match inference_geo {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match max_tokens {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match metadata {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match output_format {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match service_tier {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match speed {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match stop_sequences {
      Some(_ov) => @ffi.js(FixedArray::from_array(_ov))
      None => @ffi.ffi_undefined()
    },
    match temperature {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match thinking {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match top_k {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match top_p {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match output_config {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match disable_parallel_tool_calls {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match structured_outputs {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match mid_conversation_system_messages {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match strict_json_schema {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `AnthropicLanguageModelOverrides` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn AnthropicLanguageModelOverrides::from_json(
  json : Json,
) -> AnthropicLanguageModelOverrides {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type AnthropicWorkloadIdentityMakeResult

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type GeneratedOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type MessageStreamEvent

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type ProviderDefined

///|
/// - **Extension**: Generated opaque handle for `AiAnthropic`.
#external
pub type Service
