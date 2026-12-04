// Generated FFI declarations by scripts/gen-effect.mjs for HttpApi. Do not edit.

///|
#module("effect/http-api/HttpApi")
extern "js" fn ffi_is_http_api(u : @ffi.Js) -> Bool = "isHttpApi"

///|
#module("effect/http-api/HttpApi")
extern "js" fn ffi_http_api_reflect(
  self_ : HttpApi,
  options : HttpApiOptionsHandle,
) -> Unit = "reflect"

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_builder_handler(
  api : HttpApi,
  group_identifier : String,
  endpoint_identifier : String,
  f : HandlerWithIdentifier,
) -> @ffi.Js = "handler"

///|
fn _gen_try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_security_security_decode(self_ : Security) -> @ffi.Js = "securityDecode"

///|
extern "js" fn ffi_opts_http_api_builder_options(
  domain : @ffi.Js,
  expires : @ffi.Js,
  max_age : @ffi.Js,
  path : @ffi.Js,
  priority : @ffi.Js,
  http_only : @ffi.Js,
  secure : @ffi.Js,
  partitioned : @ffi.Js,
  same_site : @ffi.Js,
  host_only : @ffi.Js,
) -> @ffi.Js =
  #| (domain, expires, maxAge, path, priority, httpOnly, secure, partitioned, sameSite, hostOnly) => {
  #|   const _o = {};
  #|   if (domain !== undefined) _o["domain"] = domain;
  #|   if (expires !== undefined) _o["expires"] = expires;
  #|   if (maxAge !== undefined) _o["maxAge"] = maxAge;
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (priority !== undefined) _o["priority"] = priority;
  #|   if (httpOnly !== undefined) _o["httpOnly"] = httpOnly;
  #|   if (secure !== undefined) _o["secure"] = secure;
  #|   if (partitioned !== undefined) _o["partitioned"] = partitioned;
  #|   if (sameSite !== undefined) _o["sameSite"] = sameSite;
  #|   if (hostOnly !== undefined) _o["hostOnly"] = hostOnly;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiBuilder")
extern "js" fn ffi_builder_security_set_cookie(
  self_ : ApiKey,
  value : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "securitySetCookie"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_is_upgraded(u : @ffi.Js) -> Bool = "isUpgraded"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_make_with(
  api : HttpApi,
  options : HttpApiClientOptionsHandle,
) -> @ffi.Js = "makeWith"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_group(
  api : HttpApi,
  options : HttpApiClientOptionsHandle,
) -> @ffi.Js = "group"

///|
extern "js" fn ffi_opts_http_api_client_options(
  transform_client : @ffi.Js,
  base_url : @ffi.Js,
) -> @ffi.Js =
  #| (transformClient, baseUrl) => {
  #|   const _o = {};
  #|   if (transformClient !== undefined) _o["transformClient"] = transformClient;
  #|   if (baseUrl !== undefined) _o["baseUrl"] = baseUrl;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_from_group(
  self_ : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "fromGroup"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_endpoint(
  api : HttpApi,
  options : HttpApiClientOptionsHandle,
) -> @ffi.Js = "endpoint"

///|
extern "js" fn ffi_opts_http_api_client_options_2(
  group : @ffi.Js,
  endpoint : @ffi.Js,
) -> @ffi.Js =
  #| (group, endpoint) => {
  #|   const _o = {};
  #|   if (group !== undefined) _o["group"] = group;
  #|   if (endpoint !== undefined) _o["endpoint"] = endpoint;
  #|   return _o;
  #| }

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_decode_response(
  api : HttpApi,
  options : @ffi.Js,
) -> @ffi.Js = "decodeResponse"

///|
fn _gen_try_decode_union_479fff17(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "HttpClientError"
    | "TransportError"
    | "StatusCodeError"
    | "DecodeError"
    | "EncodeError"
    | "InvalidUrlError"
    | "EmptyBodyError" => {
      let _e : Error = @Http.HttpClientError::from_raw(_raw)
      Some(_e)
    }
    "SchemaError" => {
      let _e : Error = @Schema.SchemaError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
extern "js" fn ffi_opts_http_api_client_options_3(
  base_url : @ffi.Js,
) -> @ffi.Js =
  #| (baseUrl) => {
  #|   const _o = {};
  #|   if (baseUrl !== undefined) _o["baseUrl"] = baseUrl;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_url_builder(
  api : @ffi.Js,
  options : @ffi.Js,
) -> UrlBuilder = "urlBuilder"

///|
#module("effect/http-api/HttpApiClient")
extern "js" fn ffi_client_security_encode(
  self_ : @ffi.Js,
  security : @ffi.Js,
  credential : UnionToIntersection,
) -> @ffi.Js = "securityEncode"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_is_http_api_endpoint(u : @ffi.Js) -> Bool = "isHttpApiEndpoint"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_make(method_ : @ffi.Js) -> HttpApiEndpointMakeOut = "make"

///|
extern "js" fn ffi_opts_http_api_endpoint_options(
  query : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (query, headers) => {
  #|   const _o = {};
  #|   if (query !== undefined) _o["query"] = query;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_head(
  identifier : String,
  path : @ffi.Js,
  options : @ffi.Js,
) -> HttpApiEndpoint = "head"

///|
#module("effect/http-api/HttpApiEndpoint")
extern "js" fn ffi_endpoint_options(
  identifier : String,
  path : @ffi.Js,
  options : @ffi.Js,
) -> HttpApiEndpoint = "options"

///|
#module("effect/http-api/HttpApiGroup")
extern "js" fn ffi_group_is_http_api_group(u : @ffi.Js) -> Bool = "isHttpApiGroup"

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_is_security(u : AnyService) -> Bool = "isSecurity"

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_layer_schema_error_transform(
  service : Service,
  transform : HttpApiMiddlewareTransform,
) -> @ffi.Js = "layerSchemaErrorTransform"

///|
extern "js" fn ffi_opts_http_api_middleware_options(
  include_details : @ffi.Js,
) -> @ffi.Js =
  #| (includeDetails) => {
  #|   const _o = {};
  #|   if (includeDetails !== undefined) _o["includeDetails"] = includeDetails;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiMiddleware")
extern "js" fn ffi_middleware_layer_problem_details(
  options : @ffi.Js,
) -> @ffi.Js = "layerProblemDetails"

///|
extern "js" fn ffi_opts_http_api_scalar_options(scalar : @ffi.Js) -> @ffi.Js =
  #| (scalar) => {
  #|   const _o = {};
  #|   if (scalar !== undefined) _o["scalar"] = scalar;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiScalar")
extern "js" fn ffi_scalar_layer(api : HttpApi, options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_http_api_scalar_options_2(
  scalar : @ffi.Js,
  version : @ffi.Js,
) -> @ffi.Js =
  #| (scalar, version) => {
  #|   const _o = {};
  #|   if (scalar !== undefined) _o["scalar"] = scalar;
  #|   if (version !== undefined) _o["version"] = version;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiScalar")
extern "js" fn ffi_scalar_layer_cdn(
  api : HttpApi,
  options : @ffi.Js,
) -> @ffi.Js = "layerCdn"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_no_content(
  options : HttpApiSchemaOptionsHandle,
) -> HttpApiSchemaAsNoContentOut = "asNoContent"

///|
extern "js" fn ffi_opts_http_api_schema_options(
  type_ : @ffi.Js,
  title : @ffi.Js,
) -> @ffi.Js =
  #| (opt_type, title) => {
  #|   const _o = {};
  #|   if (opt_type !== undefined) _o["type"] = opt_type;
  #|   if (title !== undefined) _o["title"] = title;
  #|   return _o;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_problem(
  options : @ffi.Js,
) -> HttpApiSchemaAsProblemOut = "asProblem"

///|
extern "js" fn ffi_opts_http_api_schema_options_2(
  content_type : @ffi.Js,
  events : @ffi.Js,
  error : @ffi.Js,
  keep_alive : @ffi.Js,
) -> @ffi.Js =
  #| (contentType, events, error, keepAlive) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   if (events !== undefined) _o["events"] = events;
  #|   if (error !== undefined) _o["error"] = error;
  #|   if (keepAlive !== undefined) _o["keepAlive"] = keepAlive;
  #|   return _o;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_stream_sse(options : @ffi.Js) -> StreamSse = "StreamSse"

///|
extern "js" fn ffi_opts_http_api_schema_options_3(
  content_type : @ffi.Js,
  max_bytes : @ffi.Js,
) -> @ffi.Js =
  #| (contentType, maxBytes) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   if (maxBytes !== undefined) _o["maxBytes"] = maxBytes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_stream_uint8_array(
  options : @ffi.Js,
) -> StreamUint8Array = "StreamUint8Array"

///|
extern "js" fn ffi_opts_http_api_schema_options_4(
  schema : @ffi.Js,
  content_type : @ffi.Js,
  max_bytes : @ffi.Js,
  max_element_bytes : @ffi.Js,
) -> @ffi.Js =
  #| (schema, contentType, maxBytes, maxElementBytes) => {
  #|   const _o = {};
  #|   if (schema !== undefined) _o["schema"] = schema;
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   if (maxBytes !== undefined) _o["maxBytes"] = maxBytes;
  #|   if (maxElementBytes !== undefined) _o["maxElementBytes"] = maxElementBytes;
  #|   return _o;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_stream_ndjson(options : @ffi.Js) -> StreamNdjson = "StreamNdjson"

///|
extern "js" fn ffi_opts_http_api_schema_options_5(
  protocol : @ffi.Js,
) -> @ffi.Js =
  #| (protocol) => {
  #|   const _o = {};
  #|   if (protocol !== undefined) _o["protocol"] = protocol;
  #|   return _o;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_upgrade(options : @ffi.Js) -> Upgrade = "Upgrade"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_with_headers(
  schema : @ffi.Js,
  headers : @ffi.Js,
) -> WithHeaders = "WithHeaders"

///|
extern "js" fn ffi_opts_http_api_schema_options_6(
  body : @ffi.Js,
  headers : @ffi.Js,
) -> @ffi.Js =
  #| (body, headers) => {
  #|   const _o = {};
  #|   if (body !== undefined) _o["body"] = body;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   return _o;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_with_headers_value(options : @ffi.Js) -> WithHeaders = "withHeaders"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_is_with_headers(u : @ffi.Js) -> Bool = "isWithHeaders"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_encode_to_with_headers(
  options : @ffi.Js,
  transformation : HttpApiSchemaTransformation,
) -> HttpApiSchemaEncodeToWithHeadersOut = "encodeToWithHeaders"

///|
extern "js" fn ffi_opts_http_api_schema_options_7(
  max_parts : @ffi.Js,
  max_field_size : @ffi.Js,
  max_file_size : @ffi.Js,
  max_total_size : @ffi.Js,
  field_mime_types : @ffi.Js,
) -> @ffi.Js =
  #| (maxParts, maxFieldSize, maxFileSize, maxTotalSize, fieldMimeTypes) => {
  #|   const _o = {};
  #|   if (maxParts !== undefined) _o["maxParts"] = maxParts;
  #|   if (maxFieldSize !== undefined) _o["maxFieldSize"] = maxFieldSize;
  #|   if (maxFileSize !== undefined) _o["maxFileSize"] = maxFileSize;
  #|   if (maxTotalSize !== undefined) _o["maxTotalSize"] = maxTotalSize;
  #|   if (fieldMimeTypes !== undefined) _o["fieldMimeTypes"] = fieldMimeTypes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_multipart(
  options : @ffi.Js,
) -> HttpApiSchemaAsMultipartOut = "asMultipart"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_multipart_stream(
  options : @ffi.Js,
) -> HttpApiSchemaAsMultipartStreamOut = "asMultipartStream"

///|
extern "js" fn ffi_opts_http_api_schema_options_8(
  content_type : @ffi.Js,
) -> @ffi.Js =
  #| (contentType) => {
  #|   const _o = {};
  #|   if (contentType !== undefined) _o["contentType"] = contentType;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_json(options : @ffi.Js) -> HttpApiSchemaAsJsonOut = "asJson"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_form_url_encoded(
  options : @ffi.Js,
) -> HttpApiSchemaAsFormUrlEncodedOut = "asFormUrlEncoded"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_as_uint8_array(
  options : @ffi.Js,
) -> HttpApiSchemaAsUint8ArrayOut = "asUint8Array"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_is_no_content(ast : AST) -> Bool = "isNoContent"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_encode_to_with_headers_parts(
  schema : Constraint,
) -> @ffi.Js = "getEncodeToWithHeadersParts"

///|
#module("effect/http-api/HttpApiSchema")
extern "js" fn ffi_schema_get_response_encoding_schema(
  schema : Constraint,
) -> ResponseEncoding = "getResponseEncodingSchema"

///|
#module("effect/http-api/HttpApiSecurity")
extern "js" fn ffi_security_annotate_merge(
  self_ : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js = "annotateMerge"

///|
#module("effect/http-api/HttpApiSecurity")
extern "js" fn ffi_security_annotate(
  self_ : @ffi.Js,
  service : Key,
  value : @ffi.Js,
) -> @ffi.Js = "annotate"

///|
#module("effect/http-api/HttpApiSwagger")
extern "js" fn ffi_swagger_layer(api : HttpApi, options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/http-api/HttpApiTest")
extern "js" fn ffi_test_groups(
  api : HttpApi,
  group_identifiers : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "groups"

///|
#module("effect/http-api/OpenApi")
extern "js" fn ffi_open_api_annotations(options : OpenApiOptions) -> @ffi.Js = "annotations"

///|
extern "js" fn ffi_svc_http_router_prefixed(
  self_ : HttpRouter,
  prefix : String,
) -> @ffi.Js =
  #| (self_, prefix) => self_.prefixed(prefix)

///|
extern "js" fn ffi_opts_http_router_options(
  uninterruptible : @ffi.Js,
  redacted_params : @ffi.Js,
) -> @ffi.Js =
  #| (uninterruptible, redactedParams) => {
  #|   const _o = {};
  #|   if (uninterruptible !== undefined) _o["uninterruptible"] = uninterruptible;
  #|   if (redactedParams !== undefined) _o["redactedParams"] = redactedParams;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_http_router_add(
  self_ : HttpRouter,
  method_ : String,
  path : String,
  handler : HttpRouterHandler,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, arg_method, path, handler, options) => self_.add(arg_method, path, handler, options)

///|
extern "js" fn ffi_svc_http_router_add_all(
  self_ : HttpRouter,
  routes : @ffi.Js,
) -> @ffi.Js =
  #| (self_, routes) => self_.addAll(routes)

///|
extern "js" fn ffi_svc_http_router_add_global_middleware(
  self_ : HttpRouter,
  middleware : HttpRouterMiddleware,
) -> @ffi.Js =
  #| (self_, middleware) => self_.addGlobalMiddleware(middleware)

///|
extern "js" fn ffi_svc_http_router_as_http_effect(
  self_ : HttpRouter,
) -> @ffi.Js =
  #| (self_) => self_.asHttpEffect()

///|
extern "js" fn ffi_opts_http_router_options_2(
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
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_json(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaJson"

///|
fn _gen_try_decode_union_a0c506d4(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SchemaError" => {
      let _e : Error = @Schema.SchemaError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_no_body(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaNoBody"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_params(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaParams"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_schema_path_params(
  schema : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "schemaPathParams"

///|
extern "js" fn ffi_http_router_layer() -> @ffi.Js =
  #| () => import("effect/http/HttpRouter").then((m) => m.layer)

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_to_http_effect(app_layer : @ffi.Js) -> @ffi.Js = "toHttpEffect"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_route(
  method_ : String,
  path : String,
  handler : HttpRouterHandler,
  options : @ffi.Js,
) -> Route = "route"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_prefix_path(
  self_ : String,
  prefix : String,
) -> String = "prefixPath"

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_route_prefix_route(self_ : Route, prefix : String) -> Route = "prefixRoute"

///|
extern "js" fn ffi_opts_http_router_options_3(global : @ffi.Js) -> @ffi.Js =
  #| (global) => {
  #|   const _o = {};
  #|   if (global !== undefined) _o["global"] = global;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_middleware(
  middleware : @ffi.Js,
  options : @ffi.Js,
) -> HttpRouterMiddlewareOut = "middleware"

///|
extern "js" fn ffi_http_router_disable_logger() -> @ffi.Js =
  #| () => import("effect/http/HttpRouter").then((m) => m.disableLogger)

///|
#module("effect/http/HttpRouter")
extern "js" fn ffi_http_router_provide_request(layer : @ffi.Js) -> @ffi.Js = "provideRequest"

///|
extern "js" fn ffi_make_open_api_options(
  identifier : @ffi.Js,
  title : @ffi.Js,
  version : @ffi.Js,
  description : @ffi.Js,
  summary : @ffi.Js,
  deprecated : @ffi.Js,
  external_docs : @ffi.Js,
  format : @ffi.Js,
  override_ : @ffi.Js,
  exclude : @ffi.Js,
) -> @ffi.Js =
  #| (identifier, title, version, description, summary, deprecated, externalDocs, format, opt_override, exclude) => {
  #|   const _o = {};
  #|   if (identifier !== undefined) _o["identifier"] = identifier;
  #|   if (title !== undefined) _o["title"] = title;
  #|   if (version !== undefined) _o["version"] = version;
  #|   if (description !== undefined) _o["description"] = description;
  #|   if (summary !== undefined) _o["summary"] = summary;
  #|   if (deprecated !== undefined) _o["deprecated"] = deprecated;
  #|   if (externalDocs !== undefined) _o["externalDocs"] = externalDocs;
  #|   if (format !== undefined) _o["format"] = format;
  #|   if (opt_override !== undefined) _o["override"] = opt_override;
  #|   if (exclude !== undefined) _o["exclude"] = exclude;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_get_response_encoding_tag(
  self_ : ResponseEncoding,
) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_response_encoding_content_type(
  self_ : ResponseEncoding,
) -> String =
  #| (self_) => self_.contentType
