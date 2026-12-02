// Generated FFI declarations by scripts/gen-effect.mjs for Mcp. Do not edit.

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_is_mcp_client(value : @ffi.Js) -> Bool = "isMcpClient"

///|
extern "js" fn ffi_opts_mcp_client_options(
  name : @ffi.Js,
  version : @ffi.Js,
  title : @ffi.Js,
  description : @ffi.Js,
  website_url : @ffi.Js,
  timeout : @ffi.Js,
  discovery_limits : @ffi.Js,
  extensions : @ffi.Js,
) -> @ffi.Js =
  #| (name, version, title, description, websiteUrl, timeout, discoveryLimits, extensions) => {
  #|   const _o = {};
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (version !== undefined) _o["version"] = version;
  #|   if (title !== undefined) _o["title"] = title;
  #|   if (description !== undefined) _o["description"] = description;
  #|   if (websiteUrl !== undefined) _o["websiteUrl"] = websiteUrl;
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (discoveryLimits !== undefined) _o["discoveryLimits"] = discoveryLimits;
  #|   if (extensions !== undefined) _o["extensions"] = extensions;
  #|   return _o;
  #| }

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_mcp_client_make(options : @ffi.Js) -> @ffi.Js = "make"

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_toolkit(
  client : McpClient,
  prefix : @ffi.Js,
) -> @ffi.Js = "toolkit"

///|
extern "js" fn ffi_svc_transport_request(
  self_ : Transport,
  message : TransportMessage,
  tool : @ffi.Js,
) -> @ffi.Js =
  #| (self_, message, tool) => self_.request(message, tool)

///|
extern "js" fn ffi_opts_transport_message(
  jsonrpc : @ffi.Js,
  method_ : @ffi.Js,
  params : @ffi.Js,
  id : @ffi.Js,
) -> @ffi.Js =
  #| (jsonrpc, opt_method, params, id) => {
  #|   const _o = {};
  #|   if (jsonrpc !== undefined) _o["jsonrpc"] = jsonrpc;
  #|   if (opt_method !== undefined) _o["method"] = opt_method;
  #|   if (params !== undefined) _o["params"] = params;
  #|   if (id !== undefined) _o["id"] = id;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_transport_notify(
  self_ : Transport,
  message : @ffi.Js,
) -> @ffi.Js =
  #| (self_, message) => self_.notify(message)

///|
extern "js" fn ffi_svc_transport_is_callable(
  self_ : Transport,
  tool : Tool,
) -> @ffi.Js =
  #| (self_, tool) => self_.isCallable(tool)

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_stdio(options : McpClientOptionsHandle) -> @ffi.Js = "stdio"

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_layer_stdio(
  options : McpClientOptionsHandle,
) -> @ffi.Js = "layerStdio"

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_http(options : McpClientOptionsHandle) -> @ffi.Js = "http"

///|
#module("effect/ai/McpClient")
extern "js" fn ffi_client_layer_http(
  options : McpClientOptionsHandle,
) -> @ffi.Js = "layerHttp"

///|
extern "js" fn ffi_opts_mcp_server_options(global : @ffi.Js) -> @ffi.Js =
  #| (global) => {
  #|   const _o = {};
  #|   if (global !== undefined) _o["global"] = global;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_middleware(
  middleware : @ffi.Js,
  options : @ffi.Js,
) -> Made = "middleware"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_visibility(
  check : @ffi.Js,
  options : @ffi.Js,
) -> Made = "visibility"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_run(options : McpServerOptionsHandle) -> @ffi.Js = "run"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_layer(options : McpServerOptionsHandle) -> @ffi.Js = "layer"

///|
fn _gen_try_decode_union_39cf6ea0(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "IllegalArgumentError" => {
      let _e : Error = @Effect.IllegalArgumentError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_layer_stdio(
  options : McpServerOptionsHandle,
) -> @ffi.Js = "layerStdio"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_layer_http(
  options : McpServerOptionsHandle,
) -> @ffi.Js = "layerHttp"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_layer_http_request_scoped(
  options : McpServerOptionsHandle,
) -> @ffi.Js = "layerHttpRequestScoped"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_register_toolkit(
  toolkit : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "registerToolkit"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_register_tool_source(
  options : ToolSourceOptions,
) -> @ffi.Js = "registerToolSource"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_tool_source(options : ToolSourceOptions) -> @ffi.Js = "toolSource"

///|
extern "js" fn ffi_opts_mcp_server_options_2(
  uri : @ffi.Js,
  name : @ffi.Js,
  description : @ffi.Js,
  mime_type : @ffi.Js,
  audience : @ffi.Js,
  priority : @ffi.Js,
  content : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js =
  #| (uri, name, description, mimeType, audience, priority, content, annotations) => {
  #|   const _o = {};
  #|   if (uri !== undefined) _o["uri"] = uri;
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (description !== undefined) _o["description"] = description;
  #|   if (mimeType !== undefined) _o["mimeType"] = mimeType;
  #|   if (audience !== undefined) _o["audience"] = audience;
  #|   if (priority !== undefined) _o["priority"] = priority;
  #|   if (content !== undefined) _o["content"] = content;
  #|   if (annotations !== undefined) _o["annotations"] = annotations;
  #|   return _o;
  #| }

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_register_resource(options : @ffi.Js) -> @ffi.Js = "registerResource"

///|
extern "js" fn ffi_opts_mcp_server_options_3(
  uri : @ffi.Js,
  annotations : @ffi.Js,
) -> @ffi.Js =
  #| (uri, annotations) => {
  #|   const _o = {};
  #|   if (uri !== undefined) _o["uri"] = uri;
  #|   if (annotations !== undefined) _o["annotations"] = annotations;
  #|   return _o;
  #| }

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_register_skill(
  skill : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "registerSkill"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_skill(skill : @ffi.Js, options : @ffi.Js) -> @ffi.Js = "skill"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_register_prompt(
  options : McpServerOptionsHandle,
) -> @ffi.Js = "registerPrompt"

///|
extern "js" fn ffi_opts_mcp_server_options_4(
  message : @ffi.Js,
  schema : @ffi.Js,
) -> @ffi.Js =
  #| (message, schema) => {
  #|   const _o = {};
  #|   if (message !== undefined) _o["message"] = message;
  #|   if (schema !== undefined) _o["schema"] = schema;
  #|   return _o;
  #| }

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_elicit(options : @ffi.Js) -> @ffi.Js = "elicit"

///|
#module("effect/ai/McpServer")
extern "js" fn ffi_server_decode_name_header(value : String) -> @ffi.Js = "decodeNameHeader"

///|
#module("effect/ai/McpTest")
extern "js" fn ffi_test_make_client(
  registrations : @ffi.Js,
  options : McpTestOptionsHandle,
) -> @ffi.Js = "makeClient"
