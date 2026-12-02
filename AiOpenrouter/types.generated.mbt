// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for AiOpenrouter. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `AiOpenrouter`.
#external
pub type GeneratedOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `AiOpenrouter`.
#external
pub type OpenRouterClientError

///|
/// Read the `request` field of `OpenRouterClientError`.
///
/// - **Upstream**: `@effect/ai-openrouter/Generated.OpenRouterClientError.request`
/// - **TS Signature**: `request: HttpClientRequest`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openrouter/Generated#OpenRouterClientError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openrouter/src/Generated.ts#L60643
pub fn OpenRouterClientError::request(
  self : OpenRouterClientError,
) -> @Http.HttpClientRequest {
  ffi_get_open_router_client_error_request(self).cast()
}

///|
/// Read the `response` field of `OpenRouterClientError`.
///
/// - **Upstream**: `@effect/ai-openrouter/Generated.OpenRouterClientError.response`
/// - **TS Signature**: `response: HttpClientResponse`
/// - **API Docs**: https://effect.website/docs/v4/api/ai-openrouter/Generated#OpenRouterClientError
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/ai/openrouter/src/Generated.ts#L60644
pub fn OpenRouterClientError::response(
  self : OpenRouterClientError,
) -> @Http.HttpClientResponse {
  ffi_get_open_router_client_error_response(self).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenrouter`.
#external
pub type OpenRouterLanguageModelConfig

///|
/// Construct a `OpenRouterLanguageModelConfig` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenRouterLanguageModelConfig::from_json(
  json : Json,
) -> OpenRouterLanguageModelConfig {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenrouter`.
#external
pub type OpenRouterLanguageModelOverrides

///|
/// Construct a `OpenRouterLanguageModelOverrides` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenRouterLanguageModelOverrides::from_json(
  json : Json,
) -> OpenRouterLanguageModelOverrides {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `AiOpenrouter`.
#external
pub type OpenRouterWorkloadIdentityMakeResult

///|
/// - **Extension**: Generated opaque handle for `AiOpenrouter`.
#external
pub type Service
