// Generated auxiliary types and named string-union enums by scripts/gen-effect.mjs for HttpApi. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type AnyService

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type ApiKey

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type AST

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Constraint

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type GroupByEndpoint

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HandlerWithIdentifier

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiBuilderHandlerResult

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiBuilderRequest

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiClientOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiEndpoint

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiEndpointMakeOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiMiddlewareTransform

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsFormUrlEncodedOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsJsonOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsMultipartOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsMultipartStreamOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsNoContentOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsProblemOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaAsUint8ArrayOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaEncodeToWithHeadersOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaError

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaGetEncodeToWithHeadersPartsOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSchemaTransformation

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpApiSwaggerOptions

///|
/// Construct a `HttpApiSwaggerOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn HttpApiSwaggerOptions::from_json(json : Json) -> HttpApiSwaggerOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpRouterHandler

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpRouterMiddleware

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type HttpRouterMiddlewareOut

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Key

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Method

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Only

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type OpenApiOptions

///|
/// Construct a `OpenApiOptions` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `OpenApiOptions`.
pub fn OpenApiOptions::make(
  identifier? : String,
  title? : String,
  version? : String,
  description? : String,
  summary? : String,
  deprecated? : Bool,
  external_docs? : Json,
  format? : String,
  override_? : Map[String, Json],
  exclude? : Bool,
) -> OpenApiOptions {
  ffi_make_open_api_options(
    match identifier {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match title {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match version {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match description {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match summary {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match deprecated {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match external_docs {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match format {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match override_ {
      Some(_ov) =>
        @ffi.ffi_map_to_record(_ov, fn(_mv0) { @ffi.ffi_json_to_js(_mv0) })
      None => @ffi.ffi_undefined()
    },
    match exclude {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `OpenApiOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn OpenApiOptions::from_json(json : Json) -> OpenApiOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type ResponseEncoding

///|
/// Read the `_tag` field of `ResponseEncoding`.
///
/// - **Extension**: Generated data-record field getter for `effect/http-api/HttpApiSchema.getResponseEncodingSchema` (`_tag: "FormUrlEncoded" | "Json" | "Text" | "Uint8Array"`).
pub fn ResponseEncoding::tag(self : ResponseEncoding) -> String {
  ffi_get_response_encoding_tag(self)
}

///|
/// Read the `contentType` field of `ResponseEncoding`.
///
/// - **Extension**: Generated data-record field getter for `effect/http-api/HttpApiSchema.getResponseEncodingSchema` (`contentType: string`).
pub fn ResponseEncoding::content_type(self : ResponseEncoding) -> String {
  ffi_get_response_encoding_content_type(self)
}

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Route

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Security

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Service

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Simplify

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type StreamNdjson

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type StreamSse

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type StreamUint8Array

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type SuccessType

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Type

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type UnionToIntersection

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type Upgrade

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type UrlBuilder

///|
/// - **Extension**: Generated opaque handle for `HttpApi`.
#external
pub type WithHeaders
