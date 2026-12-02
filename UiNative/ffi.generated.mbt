// Generated FFI declarations by scripts/gen-ui.mjs for UiNative. Do not edit.

///|
extern "js" fn ffi_svc_host_focus(self_ : Host, node : NativeNode) -> @ffi.Js =
  #| (self_, node) => self_.focus(node)

///|
extern "js" fn ffi_svc_host_blur(self_ : Host, node : NativeNode) -> @ffi.Js =
  #| (self_, node) => self_.blur(node)

///|
extern "js" fn ffi_svc_host_command(
  self_ : Host,
  node : NativeNode,
  name : String,
  args : @ffi.Js,
) -> @ffi.Js =
  #| (self_, node, name, args) => self_.command(node, name, args)

///|
extern "js" fn ffi_svc_host_scroll_to(
  self_ : Host,
  node : NativeNode,
  x : Double,
  y : Double,
  animated : @ffi.Js,
) -> @ffi.Js =
  #| (self_, node, x, y, animated) => self_.scrollTo(node, x, y, animated)

///|
extern "js" fn ffi_svc_host_scroll_to_end(
  self_ : Host,
  node : NativeNode,
  animated : @ffi.Js,
) -> @ffi.Js =
  #| (self_, node, animated) => self_.scrollToEnd(node, animated)

///|
extern "js" fn ffi_svc_host_measure(self_ : Host, node : NativeNode) -> @ffi.Js =
  #| (self_, node) => self_.measure(node)

///|
extern "js" fn ffi_svc_host_accessibility_event(
  self_ : Host,
  node : NativeNode,
  type_ : String,
) -> @ffi.Js =
  #| (self_, node, arg_type) => self_.accessibilityEvent(node, arg_type)

///|
#module("@effect/ui-native/Native")
extern "js" fn ffi_native_define_view(
  make : () -> @ffi.Js,
  kind : ViewKind,
) -> @ffi.Js = "defineView"

///|
#module("@effect/ui-native/Native")
extern "js" fn ffi_native_ref_(name : String) -> @ffi.Js = "ref"

///|
extern "js" fn ffi_svc_surface_on_props(
  self_ : Surface,
  listener : SurfaceListener,
) -> @ffi.Js =
  #| (self_, listener) => self_.onProps(listener)

///|
extern "js" fn ffi_opts_native_app_options(
  query : @ffi.Js,
  on_commit : @ffi.Js,
) -> @ffi.Js =
  #| (query, onCommit) => {
  #|   const _o = {};
  #|   if (query !== undefined) _o["query"] = query;
  #|   if (onCommit !== undefined) _o["onCommit"] = onCommit;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_native_app_mount_effect_run(
  component : @ffi.Js,
  props : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (component, props, options) => import("@effect/ui-native/NativeApp").then((m) => m.mountEffect(component, props, options))

///|
extern "js" fn ffi_native_app_mount_load(
  component : @ffi.Js,
  props : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (component, props, options) => import("@effect/ui-native/NativeApp").then((m) => m.mount(component, props, options))

///|
extern "js" fn ffi_native_app_register_run(app : @ffi.Js) -> @ffi.Js =
  #| (app) => import("@effect/ui-native/NativeApp").then((m) => m.register(app))

///|
#module("@effect/ui-native/NativeHost")
extern "js" fn ffi_native_host_make(
  options : NativeHostOptionsHandle,
) -> NativeHostMakeOut = "make"

///|
extern "js" fn ffi_native_http_client_layer() -> @ffi.Js =
  #| () => import("@effect/ui-native/NativeHttpClient").then((m) => m.layer)

///|
#module("@effect/ui-native/NativeRouter")
extern "js" fn ffi_native_router_path_of(
  prefixes : NonNullable,
  url : String,
) -> @ffi.Js = "pathOf"

///|
#module("@effect/ui-native/NativeRouter")
extern "js" fn ffi_native_router_layer(
  options : NativeRouterOptionsHandle,
) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_get_native_host_make_out_host(
  self_ : NativeHostMakeOut,
) -> Host =
  #| (self_) => self_.host

///|
extern "js" fn ffi_get_native_host_make_out_root(
  self_ : NativeHostMakeOut,
) -> NativeNode =
  #| (self_) => self_.root
