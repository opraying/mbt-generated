// Generated FFI declarations by scripts/gen-ui.mjs for UiOpenTui. Do not edit.

///|
extern "js" fn ffi_svc_host_focus(self_ : Host, node : Renderable) -> @ffi.Js =
  #| (self_, node) => self_.focus(node)

///|
extern "js" fn ffi_svc_host_blur(self_ : Host, node : Renderable) -> @ffi.Js =
  #| (self_, node) => self_.blur(node)

///|
extern "js" fn ffi_svc_host_scroll_to(
  self_ : Host,
  node : ScrollBoxRenderable,
  position : ScrollPosition,
) -> @ffi.Js =
  #| (self_, node, position) => self_.scrollTo(node, position)

///|
extern "js" fn ffi_svc_host_scroll_by(
  self_ : Host,
  node : ScrollBoxRenderable,
  delta : ScrollPosition,
) -> @ffi.Js =
  #| (self_, node, delta) => self_.scrollBy(node, delta)

///|
extern "js" fn ffi_svc_host_measure(self_ : Host, node : Renderable) -> @ffi.Js =
  #| (self_, node) => self_.measure(node)

///|
extern "js" fn ffi_svc_host_quit(self_ : Host) -> @ffi.Js =
  #| (self_) => self_.quit()

///|
extern "js" fn ffi_svc_host_clipboard_service(self_ : Host) -> @ffi.Js =
  #| (self_) => self_.clipboardService()

///|
#module("@effect/ui-opentui/OpenTui")
extern "js" fn ffi_open_tui_ref_(name : String, tag : @ffi.Js) -> @ffi.Js = "ref"

///|
#module("@effect/ui-opentui/OpenTuiCommand")
extern "js" fn ffi_open_tui_command_focus(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> Issued = "focus"

///|
#module("@effect/ui-opentui/OpenTuiCommand")
extern "js" fn ffi_open_tui_command_blur(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> Issued = "blur"

///|
#module("@effect/ui-opentui/OpenTuiCommand")
extern "js" fn ffi_open_tui_command_scroll_to(
  ref_ : @ffi.Js,
  position : ScrollPosition,
  f : (@ffi.Js) -> @ffi.Js,
) -> Issued = "scrollTo"

///|
#module("@effect/ui-opentui/OpenTuiCommand")
extern "js" fn ffi_open_tui_command_scroll_by(
  ref_ : @ffi.Js,
  delta : ScrollPosition,
  f : (@ffi.Js) -> @ffi.Js,
) -> Issued = "scrollBy"

///|
#module("@effect/ui-opentui/OpenTuiCommand")
extern "js" fn ffi_open_tui_command_measure(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> Issued = "measure"

///|
extern "js" fn ffi_opts_open_tui_host_options(
  on_title : @ffi.Js,
  clipboard : @ffi.Js,
) -> @ffi.Js =
  #| (onTitle, clipboard) => {
  #|   const _o = {};
  #|   if (onTitle !== undefined) _o["onTitle"] = onTitle;
  #|   if (clipboard !== undefined) _o["clipboard"] = clipboard;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_open_tui_host_make_host_run(
  renderer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (renderer, options) => import("@effect/ui-opentui/OpenTuiHost").then((m) => m.makeHost(renderer, options))

///|
extern "js" fn ffi_open_tui_host_layer_from_renderer_load(
  renderer : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (renderer, options) => import("@effect/ui-opentui/OpenTuiHost").then((m) => m.layerFromRenderer(renderer, options))

///|
extern "js" fn ffi_open_tui_host_layer_load(config : @ffi.Js) -> @ffi.Js =
  #| (config) => import("@effect/ui-opentui/OpenTuiHost").then((m) => m.layer(config))

///|
extern "js" fn ffi_opts_open_tui_host_options_2(
  query : @ffi.Js,
  head : @ffi.Js,
  renderer : @ffi.Js,
) -> @ffi.Js =
  #| (query, head, renderer) => {
  #|   const _o = {};
  #|   if (query !== undefined) _o["query"] = query;
  #|   if (head !== undefined) _o["head"] = head;
  #|   if (renderer !== undefined) _o["renderer"] = renderer;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_open_tui_host_mount_effect_run(
  component : @ffi.Js,
  props : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (component, props, options) => import("@effect/ui-opentui/OpenTuiHost").then((m) => m.mountEffect(component, props, options))

///|
extern "js" fn ffi_open_tui_host_mount_load(
  component : @ffi.Js,
  props : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (component, props, options) => import("@effect/ui-opentui/OpenTuiHost").then((m) => m.mount(component, props, options))

///|
extern "js" fn ffi_open_tui_host_run_run(
  component : @ffi.Js,
  props : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (component, props, options) => import("@effect/ui-opentui/OpenTuiHost").then((m) => m.run(component, props, options))

///|
#module("@effect/ui-opentui/OpenTuiKeyboard")
extern "js" fn ffi_open_tui_keyboard_shortcuts(table : @ffi.Js) -> @ffi.Js = "shortcuts"

///|
#module("@effect/ui-opentui/OpenTuiSubscription")
extern "js" fn ffi_open_tui_subscription_on_key_press(
  handler : Handler,
  options : @ffi.Js,
) -> @ffi.Js = "onKeyPress"

///|
#module("@effect/ui-opentui/OpenTuiSubscription")
extern "js" fn ffi_open_tui_subscription_on_key_release(
  handler : Handler,
  options : @ffi.Js,
) -> @ffi.Js = "onKeyRelease"

///|
#module("@effect/ui-opentui/OpenTuiSubscription")
extern "js" fn ffi_open_tui_subscription_on_paste(
  handler : Handler,
  options : @ffi.Js,
) -> @ffi.Js = "onPaste"

///|
#module("@effect/ui-opentui/OpenTuiSubscription")
extern "js" fn ffi_open_tui_subscription_on_resize(
  handler : Handler,
) -> @ffi.Js = "onResize"

///|
#module("@effect/ui-opentui/OpenTuiSubscription")
extern "js" fn ffi_open_tui_subscription_shortcuts(
  table : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "shortcuts"

///|
extern "js" fn ffi_get_rect_x(self_ : Rect) -> Double =
  #| (self_) => self_.x

///|
extern "js" fn ffi_get_rect_y(self_ : Rect) -> Double =
  #| (self_) => self_.y

///|
extern "js" fn ffi_get_rect_width(self_ : Rect) -> Double =
  #| (self_) => self_.width

///|
extern "js" fn ffi_get_rect_height(self_ : Rect) -> Double =
  #| (self_) => self_.height
