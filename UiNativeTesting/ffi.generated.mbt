// Generated FFI declarations by scripts/gen-ui.mjs for UiNativeTesting. Do not edit.

///|
extern "js" fn ffi_svc_test_device_press_back(self_ : TestDevice) -> @ffi.Js =
  #| (self_) => self_.pressBack()

///|
extern "js" fn ffi_svc_test_device_set_color_scheme(
  self_ : TestDevice,
  color_scheme : String,
) -> @ffi.Js =
  #| (self_, colorScheme) => self_.setColorScheme(colorScheme)

///|
extern "js" fn ffi_svc_test_device_set_app_state(
  self_ : TestDevice,
  state : String,
) -> @ffi.Js =
  #| (self_, state) => self_.setAppState(state)

///|
extern "js" fn ffi_svc_test_device_memory_warning(
  self_ : TestDevice,
) -> @ffi.Js =
  #| (self_) => self_.memoryWarning()

///|
extern "js" fn ffi_svc_test_device_show_keyboard(
  self_ : TestDevice,
  height : Double,
) -> @ffi.Js =
  #| (self_, height) => self_.showKeyboard(height)

///|
extern "js" fn ffi_svc_test_device_hide_keyboard(self_ : TestDevice) -> @ffi.Js =
  #| (self_) => self_.hideKeyboard()

///|
extern "js" fn ffi_opts_test_device_window(
  width : @ffi.Js,
  height : @ffi.Js,
  scale : @ffi.Js,
) -> @ffi.Js =
  #| (width, height, scale) => {
  #|   const _o = {};
  #|   if (width !== undefined) _o["width"] = width;
  #|   if (height !== undefined) _o["height"] = height;
  #|   if (scale !== undefined) _o["scale"] = scale;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_test_device_resize(
  self_ : TestDevice,
  window : @ffi.Js,
  screen : @ffi.Js,
) -> @ffi.Js =
  #| (self_, window, screen) => self_.resize(window, screen)

///|
extern "js" fn ffi_svc_test_device_set_font_scale(
  self_ : TestDevice,
  font_scale : Double,
) -> @ffi.Js =
  #| (self_, fontScale) => self_.setFontScale(fontScale)

///|
extern "js" fn ffi_svc_test_device_receive_url(
  self_ : TestDevice,
  url : String,
) -> @ffi.Js =
  #| (self_, url) => self_.receiveURL(url)

///|
extern "js" fn ffi_svc_test_device_set_initial_url(
  self_ : TestDevice,
  url : @ffi.Js,
) -> @ffi.Js =
  #| (self_, url) => self_.setInitialURL(url)

///|
extern "js" fn ffi_svc_test_device_set_openable(
  self_ : TestDevice,
  can_open : (@ffi.Js) -> Bool,
) -> @ffi.Js =
  #| (self_, canOpen) => self_.setOpenable(canOpen)

///|
extern "js" fn ffi_svc_test_device_set_fetch(
  self_ : TestDevice,
  fetch : TestDeviceFetch,
) -> @ffi.Js =
  #| (self_, fetch) => self_.setFetch(fetch)

///|
extern "js" fn ffi_svc_test_device_answer_alert(
  self_ : TestDevice,
  button : TestDeviceButton,
) -> @ffi.Js =
  #| (self_, button) => self_.answerAlert(button)

///|
extern "js" fn ffi_svc_test_device_dismiss_alert(self_ : TestDevice) -> @ffi.Js =
  #| (self_) => self_.dismissAlert()

///|
extern "js" fn ffi_svc_test_device_answer_prompt(
  self_ : TestDevice,
  button : TestDeviceButton,
  text : String,
  login : @ffi.Js,
) -> @ffi.Js =
  #| (self_, button, text, login) => self_.answerPrompt(button, text, login)

///|
extern "js" fn ffi_svc_test_device_answer_share(
  self_ : TestDevice,
  activity_type : @ffi.Js,
) -> @ffi.Js =
  #| (self_, activityType) => self_.answerShare(activityType)

///|
extern "js" fn ffi_svc_test_device_dismiss_share(self_ : TestDevice) -> @ffi.Js =
  #| (self_) => self_.dismissShare()

///|
extern "js" fn ffi_svc_test_device_set_permission(
  self_ : TestDevice,
  permission : String,
  status : String,
) -> @ffi.Js =
  #| (self_, permission, status) => self_.setPermission(permission, status)

///|
extern "js" fn ffi_svc_test_device_set_accessibility(
  self_ : TestDevice,
  setting : String,
  enabled : Bool,
) -> @ffi.Js =
  #| (self_, setting, enabled) => self_.setAccessibility(setting, enabled)

///|
extern "js" fn ffi_svc_test_device_set_measure(
  self_ : TestDevice,
  measure : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (self_, measure) => self_.setMeasure(measure)

///|
extern "js" fn ffi_svc_test_device_log(self_ : TestDevice) -> @ffi.Js =
  #| (self_) => self_.log()

///|
#module("@effect/ui-native/testing/TestDevice")
extern "js" fn ffi_test_device_make(platform : String) -> TestDeviceMakeOut = "make"

///|
#module("@effect/ui-native/testing/TestDevice")
extern "js" fn ffi_layer(platform : String) -> @ffi.Js = "layer"
