///|
/// Interface to control windows that generate insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController>
/// java: android.view.WindowInsetsController
pub struct WindowInsetsController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsController with fn from_jobject(
  obj,
) {
  WindowInsetsController(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsController with fn static_class_name() {
  Some(b"android/view/WindowInsetsController")
}

///|
pub impl Eq for WindowInsetsController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsController with Eq::{equal, not_equal}

///|
pub extend WindowInsetsController with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsController with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsetsController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsController with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsController {
  fn as_window_insets_controller(Self) -> WindowInsetsController
}

///|
pub impl IsWindowInsetsController for WindowInsetsController with fn as_window_insets_controller(
  self,
) {
  self
}

///|
pub extend WindowInsetsController with IsWindowInsetsController::{
  as_window_insets_controller,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsController with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsController with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#APPEARANCE_LIGHT_CAPTION_BARS>
pub const WindowInsetsController_APPEARANCE_LIGHT_CAPTION_BARS : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#APPEARANCE_LIGHT_NAVIGATION_BARS>
pub const WindowInsetsController_APPEARANCE_LIGHT_NAVIGATION_BARS : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#APPEARANCE_LIGHT_STATUS_BARS>
pub const WindowInsetsController_APPEARANCE_LIGHT_STATUS_BARS : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#APPEARANCE_TRANSPARENT_CAPTION_BAR_BACKGROUND>
pub const WindowInsetsController_APPEARANCE_TRANSPARENT_CAPTION_BAR_BACKGROUND : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#BEHAVIOR_DEFAULT>
pub const WindowInsetsController_BEHAVIOR_DEFAULT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#BEHAVIOR_SHOW_BARS_BY_SWIPE>
pub const WindowInsetsController_BEHAVIOR_SHOW_BARS_BY_SWIPE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#BEHAVIOR_SHOW_BARS_BY_TOUCH>
pub const WindowInsetsController_BEHAVIOR_SHOW_BARS_BY_TOUCH : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE>
pub const WindowInsetsController_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE : Int32 = 2

///|
let m_window_insets_controller__add_on_controllable_insets_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsController", b"addOnControllableInsetsChangedListener",
  b"(Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;)V",
  false,
)

///|
/// Adds a `OnControllableInsetsChangedListener` to the window insets controller.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#addOnControllableInsetsChangedListener(android.view.WindowInsetsController.OnControllableInsetsChangedListener)>
pub fn[T : IsWindowInsetsController_OnControllableInsetsChangedListener] WindowInsetsController::add_on_controllable_insets_changed_listener(
  self : WindowInsetsController,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_controller__add_on_controllable_insets_changed_listener.invoke_void_obj(
    self.0,
    listener
    .as_window_insets_controller_on_controllable_insets_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn WindowInsetsController::add_on_controllable_insets_changed_listener_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_controller__control_window_insets_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsController", b"controlWindowInsetsAnimation", b"(IJLandroid/view/animation/Interpolator;Landroid/os/CancellationSignal;Landroid/view/WindowInsetsAnimationControlListener;)V",
  false,
)

///|
/// Lets the application control window inset animations in a frame-by-frame manner by modifying the position of the windows in the system causing insets directly.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#controlWindowInsetsAnimation(int,%20long,%20android.view.animation.Interpolator,%20android.os.CancellationSignal,%20android.view.WindowInsetsAnimationControlListener)>
pub fn[
  T3 : @AndroidOs.IsCancellationSignal,
  T4 : IsWindowInsetsAnimationControlListener,
] WindowInsetsController::control_window_insets_animation(
  self : WindowInsetsController,
  types : Int32,
  duration_millis : Int64,
  interpolator : @JniRuntime.JObject?,
  cancellation_signal : T3?,
  listener : T4,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_window_insets_controller__control_window_insets_animation.borrow_args(
    5,
  )
  args.set_i32(0, types)
  args.set_i64(1, duration_millis)
  let held2 = match interpolator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = listener
    .as_window_insets_animation_control_listener()
    .as_jobject()
  args.set_obj(4, held4)
  m_window_insets_controller__control_window_insets_animation.invoke_void(
    self.0,
    args,
  )
  m_window_insets_controller__control_window_insets_animation.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
pub fn WindowInsetsController::control_window_insets_animation_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_controller__hide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsController", b"hide", b"(I)V", false,
)

///|
/// Makes a set of windows causing insets disappear.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#hide(int)>
pub fn WindowInsetsController::hide(
  self : WindowInsetsController,
  types : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_controller__hide.invoke_void_i32(self.0, types)
}

///|
pub fn WindowInsetsController::hide_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_controller__remove_on_controllable_insets_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsController", b"removeOnControllableInsetsChangedListener",
  b"(Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;)V",
  false,
)

///|
/// Removes a `OnControllableInsetsChangedListener` from the window insets controller.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#removeOnControllableInsetsChangedListener(android.view.WindowInsetsController.OnControllableInsetsChangedListener)>
pub fn[T : IsWindowInsetsController_OnControllableInsetsChangedListener] WindowInsetsController::remove_on_controllable_insets_changed_listener(
  self : WindowInsetsController,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_controller__remove_on_controllable_insets_changed_listener.invoke_void_obj(
    self.0,
    listener
    .as_window_insets_controller_on_controllable_insets_changed_listener()
    .as_jobject(),
  )
}

///|
pub fn WindowInsetsController::remove_on_controllable_insets_changed_listener_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_controller__set_system_bars_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsController", b"setSystemBarsAppearance", b"(II)V", false,
)

///|
/// Controls the appearance of system bars.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#setSystemBarsAppearance(int,%20int)>
pub fn WindowInsetsController::set_system_bars_appearance(
  self : WindowInsetsController,
  appearance : Int32,
  mask : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_controller__set_system_bars_appearance.invoke_void_i32_i32(
    self.0,
    appearance,
    mask,
  )
}

///|
pub fn WindowInsetsController::set_system_bars_appearance_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_controller__set_system_bars_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsController", b"setSystemBarsBehavior", b"(I)V", false,
)

///|
/// Controls the behavior of system bars.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#setSystemBarsBehavior(int)>
pub fn WindowInsetsController::set_system_bars_behavior(
  self : WindowInsetsController,
  behavior : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_controller__set_system_bars_behavior.invoke_void_i32(
    self.0,
    behavior,
  )
}

///|
pub fn WindowInsetsController::set_system_bars_behavior_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_controller__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsController", b"show", b"(I)V", false,
)

///|
/// Makes a set of windows that cause insets appear on screen.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#show(int)>
pub fn WindowInsetsController::show(
  self : WindowInsetsController,
  types : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_controller__show.invoke_void_i32(self.0, types)
}

///|
pub fn WindowInsetsController::show_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_controller__system_bars_appearance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsController", b"getSystemBarsAppearance", b"()I", false,
)

///|
/// Retrieves the requested appearance of system bars.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#getSystemBarsAppearance()>
pub fn WindowInsetsController::system_bars_appearance(
  self : WindowInsetsController,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_controller__system_bars_appearance.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn WindowInsetsController::system_bars_appearance_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_controller__system_bars_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsController", b"getSystemBarsBehavior", b"()I", false,
)

///|
/// Retrieves the requested behavior of system bars.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController#getSystemBarsBehavior()>
pub fn WindowInsetsController::system_bars_behavior(
  self : WindowInsetsController,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_controller__system_bars_behavior.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn WindowInsetsController::system_bars_behavior_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsController::cast(
  obj : T,
) -> WindowInsetsController? {
  @JniRuntime.cast(obj.as_jobject())
}
