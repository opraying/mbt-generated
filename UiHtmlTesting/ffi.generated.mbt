// Generated FFI declarations by scripts/gen-ui.mjs for UiHtmlTesting. Do not edit.

///|
extern "js" fn ffi_opts_html_locator_options(
  name : @ffi.Js,
  checked : @ffi.Js,
  expanded : @ffi.Js,
  level : @ffi.Js,
  hidden : @ffi.Js,
) -> @ffi.Js =
  #| (name, checked, expanded, level, hidden) => {
  #|   const _o = {};
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (checked !== undefined) _o["checked"] = checked;
  #|   if (expanded !== undefined) _o["expanded"] = expanded;
  #|   if (level !== undefined) _o["level"] = level;
  #|   if (hidden !== undefined) _o["hidden"] = hidden;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_query_all_by_role(
  root : Node,
  role : String,
  options : @ffi.Js,
) -> @ffi.Js = "queryAllByRole"

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_get_by_role(
  root : Node,
  role : String,
  options : @ffi.Js,
) -> @ffi.Js = "getByRole"

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_role_of(root : Node, node : Node) -> @ffi.Js = "roleOf"

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_name_of(root : Node, node : Node) -> String = "nameOf"

///|
extern "js" fn ffi_opts_html_locator_options_2(exact : @ffi.Js) -> @ffi.Js =
  #| (exact) => {
  #|   const _o = {};
  #|   if (exact !== undefined) _o["exact"] = exact;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_label(
  text : String,
  options : @ffi.Js,
) -> Locator = "label"

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_placeholder(text : String) -> Locator = "placeholder"

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_dialog_state(node : @ffi.Js) -> String = "dialogState"

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_value(node : @ffi.Js) -> @ffi.Js = "value"

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_checked(node : @ffi.Js) -> @ffi.Js = "checked"

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_popover_state(node : @ffi.Js) -> String = "popoverState"

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_click(element : Element) -> Unit = "click"

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_type_(
  element : Element,
  value : String,
) -> Unit = "type"

///|
extern "js" fn ffi_opts_html_locator_modifiers(
  shift : @ffi.Js,
  ctrl : @ffi.Js,
  alt : @ffi.Js,
  meta : @ffi.Js,
) -> @ffi.Js =
  #| (shift, ctrl, alt, meta) => {
  #|   const _o = {};
  #|   if (shift !== undefined) _o["shift"] = shift;
  #|   if (ctrl !== undefined) _o["ctrl"] = ctrl;
  #|   if (alt !== undefined) _o["alt"] = alt;
  #|   if (meta !== undefined) _o["meta"] = meta;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_keydown(
  element : Element,
  key : String,
  modifiers : @ffi.Js,
) -> Unit = "keydown"

///|
#module("effect/ui/html/testing/HtmlLocator")
extern "js" fn ffi_html_locator_submit(element : Element) -> Unit = "submit"

///|
#module("effect/ui/html/testing/HtmlPlay")
extern "js" fn ffi_html_play_make(
  component : Members,
  props : PropsInput,
) -> @ffi.Js = "make"

///|
fn _gen_try_decode_union_d5185a1d(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SettleError" => {
      let _e : Error = @UiTesting.SettleError::from_raw(_raw)
      Some(_e)
    }
    "RootCrashed" => {
      let _e : Error = @UiTesting.RootCrashed::from_raw(_raw)
      Some(_e)
    }
    "ChildFailed" => {
      let _e : Error = @UiTesting.ChildFailed::from_raw(_raw)
      Some(_e)
    }
    "ProblemsError" => {
      let _e : Error = @UiTesting.ProblemsError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("effect/ui/html/testing/HtmlPlay")
extern "js" fn ffi_html_play_from_case(c : Case) -> @ffi.Js = "fromCase"

///|
extern "js" fn ffi_opts_ssr_options(
  budget : @ffi.Js,
  static_ : @ffi.Js,
  query : @ffi.Js,
  log_size : @ffi.Js,
  frames : @ffi.Js,
) -> @ffi.Js =
  #| (budget, opt_static, query, logSize, frames) => {
  #|   const _o = {};
  #|   if (budget !== undefined) _o["budget"] = budget;
  #|   if (opt_static !== undefined) _o["static"] = opt_static;
  #|   if (query !== undefined) _o["query"] = query;
  #|   if (logSize !== undefined) _o["logSize"] = logSize;
  #|   if (frames !== undefined) _o["frames"] = frames;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/testing/Ssr")
extern "js" fn ffi_ssr(
  component : Members,
  props : PropsInput,
  options : @ffi.Js,
) -> @ffi.Js = "ssr"

///|
extern "js" fn ffi_svc_test_animation_frames_fire(
  self_ : TestAnimationFrames,
  delta : @ffi.Js,
) -> @ffi.Js =
  #| (self_, delta) => self_.fire(delta)

///|
#module("effect/ui/html/testing/TestAnimationFrames")
extern "js" fn ffi_test_animation_frames_make() -> TestAnimationFramesMakeOut = "make"

///|
extern "js" fn ffi_test_animation_frames_layer() -> @ffi.Js =
  #| () => import("effect/ui/html/testing/TestAnimationFrames").then((m) => m.layer)

///|
#module("effect/ui/html/testing/TestAnimationFrames")
extern "js" fn ffi_test_animation_frames_fire(delta : @ffi.Js) -> @ffi.Js = "fire"

///|
extern "js" fn ffi_svc_test_files_pending(self_ : TestFiles) -> @ffi.Js =
  #| (self_) => self_.pending()

///|
extern "js" fn ffi_opts_test_files_picked(
  opened : @ffi.Js,
  files : @ffi.Js,
) -> @ffi.Js =
  #| (opened, files) => {
  #|   const _o = {};
  #|   if (opened !== undefined) _o["opened"] = opened;
  #|   if (files !== undefined) _o["files"] = files;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_test_files_settle(
  self_ : TestFiles,
  picked : @ffi.Js,
) -> @ffi.Js =
  #| (self_, picked) => self_.settle(picked)

///|
extern "js" fn ffi_svc_test_files_downloads(self_ : TestFiles) -> @ffi.Js =
  #| (self_) => self_.downloads()

///|
#module("effect/ui/html/testing/TestFiles")
extern "js" fn ffi_test_files_make() -> TestFilesMakeOut = "make"

///|
extern "js" fn ffi_test_files_layer() -> @ffi.Js =
  #| () => import("effect/ui/html/testing/TestFiles").then((m) => m.layer)

///|
#module("effect/ui/html/testing/TestFiles")
extern "js" fn ffi_test_files_choose(files : @ffi.Js) -> @ffi.Js = "choose"

///|
extern "js" fn ffi_svc_test_global_events_fire(
  self_ : TestGlobalEvents,
  target : @ffi.Js,
  event : @ffi.Js,
  payload : @ffi.Js,
) -> @ffi.Js =
  #| (self_, target, event, payload) => self_.fire(target, event, payload)

///|
extern "js" fn ffi_opts_test_global_events_payload(
  default_prevented : @ffi.Js,
  time_stamp : @ffi.Js,
  modal : @ffi.Js,
  detail : @ffi.Js,
) -> @ffi.Js =
  #| (defaultPrevented, timeStamp, modal, detail) => {
  #|   const _o = {};
  #|   if (defaultPrevented !== undefined) _o["defaultPrevented"] = defaultPrevented;
  #|   if (timeStamp !== undefined) _o["timeStamp"] = timeStamp;
  #|   if (modal !== undefined) _o["modal"] = modal;
  #|   if (detail !== undefined) _o["detail"] = detail;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_test_global_events_fire_custom_event(
  self_ : TestGlobalEvents,
  event : String,
  payload : @ffi.Js,
) -> @ffi.Js =
  #| (self_, event, payload) => self_.fireCustomEvent(event, payload)

///|
#module("effect/ui/html/testing/TestGlobalEvents")
extern "js" fn ffi_test_global_events_make() -> TestGlobalEventsMakeOut = "make"

///|
extern "js" fn ffi_test_global_events_layer() -> @ffi.Js =
  #| () => import("effect/ui/html/testing/TestGlobalEvents").then((m) => m.layer)

///|
#module("effect/ui/html/testing/TestGlobalEvents")
extern "js" fn ffi_test_global_events_fire(
  target : @ffi.Js,
  event : @ffi.Js,
  payload : @ffi.Js,
) -> @ffi.Js = "fire"

///|
#module("effect/ui/html/testing/TestGlobalEvents")
extern "js" fn ffi_test_global_events_fire_custom_event(
  event : String,
  payload : @ffi.Js,
) -> @ffi.Js = "fireCustomEvent"

///|
extern "js" fn ffi_svc_test_html_host_active_element(
  self_ : TestHtmlHost,
) -> @ffi.Js =
  #| (self_) => self_.activeElement()

///|
#module("effect/ui/html/testing/TestHtmlHost")
extern "js" fn ffi_test_html_host_make(
  overrides : @ffi.Js,
) -> TestHtmlHostMakeOut = "make"

///|
#module("effect/ui/html/testing/TestHtmlHost")
extern "js" fn ffi_test_html_host_layer(overrides : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_test_images_source(
  src : @ffi.Js,
  src_set : @ffi.Js,
  sizes : @ffi.Js,
  cross_origin : @ffi.Js,
  referrer_policy : @ffi.Js,
) -> @ffi.Js =
  #| (src, srcSet, sizes, crossOrigin, referrerPolicy) => {
  #|   const _o = {};
  #|   if (src !== undefined) _o["src"] = src;
  #|   if (srcSet !== undefined) _o["srcSet"] = srcSet;
  #|   if (sizes !== undefined) _o["sizes"] = sizes;
  #|   if (crossOrigin !== undefined) _o["crossOrigin"] = crossOrigin;
  #|   if (referrerPolicy !== undefined) _o["referrerPolicy"] = referrerPolicy;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_test_images_settle(
  self_ : TestImages,
  source : @ffi.Js,
  status : String,
) -> @ffi.Js =
  #| (self_, source, status) => self_.settle(source, status)

///|
#module("effect/ui/html/testing/TestImages")
extern "js" fn ffi_test_images_make() -> TestImagesMakeOut = "make"

///|
extern "js" fn ffi_test_images_layer() -> @ffi.Js =
  #| () => import("effect/ui/html/testing/TestImages").then((m) => m.layer)

///|
#module("effect/ui/html/testing/TestImages")
extern "js" fn ffi_test_images_load(source : @ffi.Js) -> @ffi.Js = "load"

///|
#module("effect/ui/html/testing/TestImages")
extern "js" fn ffi_test_images_fail(source : @ffi.Js) -> @ffi.Js = "fail"

///|
extern "js" fn ffi_svc_test_media_queries_set(
  self_ : TestMediaQueries,
  query : String,
  matches : Bool,
) -> @ffi.Js =
  #| (self_, query, matches) => self_.set(query, matches)

///|
#module("effect/ui/html/testing/TestMediaQueries")
extern "js" fn ffi_test_media_queries_make() -> TestMediaQueriesMakeOut = "make"

///|
extern "js" fn ffi_test_media_queries_layer() -> @ffi.Js =
  #| () => import("effect/ui/html/testing/TestMediaQueries").then((m) => m.layer)

///|
#module("effect/ui/html/testing/TestMediaQueries")
extern "js" fn ffi_test_media_queries_set(
  query : String,
  matches : Bool,
) -> @ffi.Js = "set"

///|
extern "js" fn ffi_get_pick_options_accept(self_ : PickOptions) -> @ffi.Js =
  #| (self_) => self_.accept

///|
extern "js" fn ffi_get_pick_options_multiple(self_ : PickOptions) -> @ffi.Js =
  #| (self_) => self_.multiple

///|
extern "js" fn ffi_get_pick_options_capture(self_ : PickOptions) -> @ffi.Js =
  #| (self_) => self_.capture

///|
extern "js" fn ffi_get_ssr_html(self_ : Ssr) -> String =
  #| (self_) => self_.html

///|
extern "js" fn ffi_get_ssr_document(self_ : Ssr) -> @ffi.Js =
  #| (self_) => self_.document

///|
extern "js" fn ffi_get_ssr_container(self_ : Ssr) -> Element =
  #| (self_) => self_.container

///|
extern "js" fn ffi_get_ssr_adopted(self_ : Ssr) -> @ffi.Js =
  #| (self_) => self_.adopted
