// Generated FFI declarations by scripts/gen-effect.mjs for GraphQL. Do not edit.

///|
#module("effect/graphql/GraphQL")
extern "js" fn ffi_is_operation(u : @ffi.Js) -> Bool = "isOperation"

///|
#module("effect/graphql/GraphQL")
extern "js" fn ffi_other_typename() -> GraphQLOtherTypenameOut = "otherTypename"

///|
#module("effect/graphql/GraphQL")
extern "js" fn ffi_enum_literals(literals : Literals) -> Refine = "enumLiterals"

///|
#module("effect/graphql/GraphQLClientError")
extern "js" fn ffi_client_error_is_fatal_close_code(code : Int32) -> Bool = "isFatalCloseCode"

///|
#module("effect/graphql/GraphQLGroup")
extern "js" fn ffi_group_is_graph_ql_group(u : @ffi.Js) -> Bool = "isGraphQLGroup"

///|
#module("effect/graphql/GraphQLMiddleware")
extern "js" fn ffi_middleware_service() -> GraphQLMiddlewareServiceOut = "Service"

///|
#module("effect/graphql/GraphQLMiddleware")
extern "js" fn ffi_middleware_map_request(
  f : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> Implementation = "mapRequest"

///|
extern "js" fn ffi_opts_graph_ql_protocol_options(
  url : @ffi.Js,
  query_method : @ffi.Js,
  subscriptions : @ffi.Js,
) -> @ffi.Js =
  #| (url, queryMethod, subscriptions) => {
  #|   const _o = {};
  #|   if (url !== undefined) _o["url"] = url;
  #|   if (queryMethod !== undefined) _o["queryMethod"] = queryMethod;
  #|   if (subscriptions !== undefined) _o["subscriptions"] = subscriptions;
  #|   return _o;
  #| }

///|
#module("effect/graphql/GraphQLProtocol")
extern "js" fn ffi_protocol_make_http(options : @ffi.Js) -> @ffi.Js = "makeHttp"

///|
extern "js" fn ffi_opts_graph_ql_protocol_options_2(
  url : @ffi.Js,
  headers : @ffi.Js,
  connection_ack_timeout : @ffi.Js,
  idle_timeout : @ffi.Js,
) -> @ffi.Js =
  #| (url, headers, connectionAckTimeout, idleTimeout) => {
  #|   const _o = {};
  #|   if (url !== undefined) _o["url"] = url;
  #|   if (headers !== undefined) _o["headers"] = headers;
  #|   if (connectionAckTimeout !== undefined) _o["connectionAckTimeout"] = connectionAckTimeout;
  #|   if (idleTimeout !== undefined) _o["idleTimeout"] = idleTimeout;
  #|   return _o;
  #| }

///|
#module("effect/graphql/GraphQLProtocol")
extern "js" fn ffi_protocol_make_web_socket(options : @ffi.Js) -> @ffi.Js = "makeWebSocket"
