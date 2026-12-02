// Generated FFI declarations by scripts/gen-ui.mjs for UiDevTools. Do not edit.

///|
extern "js" fn ffi_opts_dev_tools_options(
  position : @ffi.Js,
  size : @ffi.Js,
  server : @ffi.Js,
  fields : @ffi.Js,
) -> @ffi.Js =
  #| (position, size, server, fields) => {
  #|   const _o = {};
  #|   if (position !== undefined) _o["position"] = position;
  #|   if (size !== undefined) _o["size"] = size;
  #|   if (server !== undefined) _o["server"] = server;
  #|   if (fields !== undefined) _o["fields"] = fields;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ui-devtools/DevTools")
extern "js" fn ffi_dev_tools_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("@effect/ui-devtools/Inspector")
extern "js" fn ffi_inspector_diff(before : @ffi.Js, after : @ffi.Js) -> @ffi.Js = "diff"

///|
extern "js" fn ffi_opts_inspector_options(size : @ffi.Js) -> @ffi.Js =
  #| (size) => {
  #|   const _o = {};
  #|   if (size !== undefined) _o["size"] = size;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ui-devtools/Inspector")
extern "js" fn ffi_inspector_make(options : @ffi.Js) -> Inspector = "make"

///|
extern "js" fn ffi_opts_dev_tools_server_options(
  port : @ffi.Js,
  size : @ffi.Js,
  dispatch : @ffi.Js,
  keep : @ffi.Js,
  fields : @ffi.Js,
) -> @ffi.Js =
  #| (port, size, dispatch, keep, fields) => {
  #|   const _o = {};
  #|   if (port !== undefined) _o["port"] = port;
  #|   if (size !== undefined) _o["size"] = size;
  #|   if (dispatch !== undefined) _o["dispatch"] = dispatch;
  #|   if (keep !== undefined) _o["keep"] = keep;
  #|   if (fields !== undefined) _o["fields"] = fields;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_dev_tools_server_layer_load(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/ui-devtools/node/DevToolsServer").then((m) => m.layer(options))

///|
extern "js" fn ffi_opts_dev_tools_server_options_2(port : @ffi.Js) -> @ffi.Js =
  #| (port) => {
  #|   const _o = {};
  #|   if (port !== undefined) _o["port"] = port;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_dev_tools_server_url_run(options : @ffi.Js) -> @ffi.Js =
  #| (options) => import("@effect/ui-devtools/node/DevToolsServer").then((m) => m.url(options))

///|
extern "js" fn ffi_get_change_kind(self_ : Change) -> String =
  #| (self_) => self_.kind

///|
extern "js" fn ffi_get_change_before(self_ : Change) -> @ffi.Js =
  #| (self_) => self_.before

///|
extern "js" fn ffi_get_change_after(self_ : Change) -> @ffi.Js =
  #| (self_) => self_.after
