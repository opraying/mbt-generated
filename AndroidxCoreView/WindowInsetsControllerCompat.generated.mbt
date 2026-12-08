///|
/// Provide simple controls of windows that generate insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat>
/// java: androidx.core.view.WindowInsetsControllerCompat
pub struct WindowInsetsControllerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsControllerCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsControllerCompat with fn from_jobject(
  obj,
) {
  WindowInsetsControllerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsControllerCompat with fn static_class_name() {
  Some(b"androidx/core/view/WindowInsetsControllerCompat")
}

///|
pub impl Eq for WindowInsetsControllerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsControllerCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsControllerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsControllerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsControllerCompat with Eq::{equal, not_equal}

///|
pub extend WindowInsetsControllerCompat with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsControllerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsControllerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsetsControllerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsControllerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsControllerCompat {
  fn as_window_insets_controller_compat(Self) -> WindowInsetsControllerCompat
}

///|
pub impl IsWindowInsetsControllerCompat for WindowInsetsControllerCompat with fn as_window_insets_controller_compat(
  self,
) {
  self
}

///|
pub extend WindowInsetsControllerCompat with IsWindowInsetsControllerCompat::{
  as_window_insets_controller_compat,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsControllerCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsControllerCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#BEHAVIOR_DEFAULT>
pub const WindowInsetsControllerCompat_BEHAVIOR_DEFAULT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#BEHAVIOR_SHOW_BARS_BY_SWIPE>
pub const WindowInsetsControllerCompat_BEHAVIOR_SHOW_BARS_BY_SWIPE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#BEHAVIOR_SHOW_BARS_BY_TOUCH>
pub const WindowInsetsControllerCompat_BEHAVIOR_SHOW_BARS_BY_TOUCH : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE>
pub const WindowInsetsControllerCompat_BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE : Int32 = 2

///|
let m_window_insets_controller_compat__add_on_controllable_insets_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"addOnControllableInsetsChangedListener",
  b"(Landroidx/core/view/WindowInsetsControllerCompat$OnControllableInsetsChangedListener;)V",
  false,
)

///|
/// Adds a `WindowInsetsController.OnControllableInsetsChangedListener` to the window insets controller.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#addOnControllableInsetsChangedListener(androidx.core.view.WindowInsetsControllerCompat.OnControllableInsetsChangedListener)>
pub fn[T : IsWindowInsetsControllerCompat_OnControllableInsetsChangedListener] WindowInsetsControllerCompat::add_on_controllable_insets_changed_listener(
  self : WindowInsetsControllerCompat,
  listener : T,
) -> Unit {
  m_window_insets_controller_compat__add_on_controllable_insets_changed_listener.invoke_void_obj(
    self.0,
    listener
    .as_window_insets_controller_compat_on_controllable_insets_changed_listener()
    .as_jobject(),
  )
}

///|
let m_window_insets_controller_compat__control_window_insets_animation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"controlWindowInsetsAnimation",
  b"(IJLandroid/view/animation/Interpolator;Landroid/os/CancellationSignal;Landroidx/core/view/WindowInsetsAnimationControlListenerCompat;)V",
  false,
)

///|
/// Lets the application control window inset animations in a frame-by-frame manner by modifying the position of the windows in the system causing insets directly using `WindowInsetsAnimationControllerCompat#setInsetsAndAlph`
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#controlWindowInsetsAnimation(int,%20long,%20android.view.animation.Interpolator,%20android.os.CancellationSignal,%20androidx.core.view.WindowInsetsAnimationControlListenerCompat)>
pub fn[
  T2 : @AndroidViewAnimation.IsInterpolator,
  T3 : @AndroidOs.IsCancellationSignal,
  T4 : IsWindowInsetsAnimationControlListenerCompat,
] WindowInsetsControllerCompat::control_window_insets_animation(
  self : WindowInsetsControllerCompat,
  types : Int32,
  duration_millis : Int64,
  interpolator : T2?,
  cancellation_signal : T3?,
  listener : T4,
) -> Unit {
  let args = m_window_insets_controller_compat__control_window_insets_animation.borrow_args(
    5,
  )
  args.set_i32(0, types)
  args.set_i64(1, duration_millis)
  let held2 = match interpolator {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_interpolator().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let held4 = listener
    .as_window_insets_animation_control_listener_compat()
    .as_jobject()
  args.set_obj(4, held4)
  m_window_insets_controller_compat__control_window_insets_animation.invoke_void(
    self.0,
    args,
  )
  m_window_insets_controller_compat__control_window_insets_animation.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_window_insets_controller_compat__hide : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"hide", b"(I)V", false,
)

///|
/// Makes a set of windows causing insets disappear.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#hide(int)>
pub fn WindowInsetsControllerCompat::hide(
  self : WindowInsetsControllerCompat,
  types : Int32,
) -> Unit {
  m_window_insets_controller_compat__hide.invoke_void_i32(self.0, types)
}

///|
let m_window_insets_controller_compat__is_appearance_light_navigation_bars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"isAppearanceLightNavigationBars",
  b"()Z", false,
)

///|
/// Checks if the foreground of the navigation bar is set to light.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#isAppearanceLightNavigationBars()>
pub fn WindowInsetsControllerCompat::is_appearance_light_navigation_bars(
  self : WindowInsetsControllerCompat,
) -> Bool {
  let value = m_window_insets_controller_compat__is_appearance_light_navigation_bars.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_window_insets_controller_compat__is_appearance_light_status_bars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"isAppearanceLightStatusBars",
  b"()Z", false,
)

///|
/// Checks if the foreground of the status bar is set to light.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#isAppearanceLightStatusBars()>
pub fn WindowInsetsControllerCompat::is_appearance_light_status_bars(
  self : WindowInsetsControllerCompat,
) -> Bool {
  let value = m_window_insets_controller_compat__is_appearance_light_status_bars.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_window_insets_controller_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"<init>", b"(Landroid/view/Window;Landroid/view/View;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#WindowInsetsControllerCompat(android.view.Window,%20android.view.View)>
pub fn[T0 : @AndroidView.IsWindow, T1 : @AndroidView.IsView] WindowInsetsControllerCompat::new(
  window : T0,
  view : T1,
) -> WindowInsetsControllerCompat {
  let args = m_window_insets_controller_compat__new.borrow_args(2)
  let held0 = window.as_window().as_jobject()
  args.set_obj(0, held0)
  let held1 = view.as_view().as_jobject()
  args.set_obj(1, held1)
  let made = m_window_insets_controller_compat__new.invoke_new(args)
  m_window_insets_controller_compat__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WindowInsetsControllerCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowInsetsControllerCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_window_insets_controller_compat__remove_on_controllable_insets_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"removeOnControllableInsetsChangedListener",
  b"(Landroidx/core/view/WindowInsetsControllerCompat$OnControllableInsetsChangedListener;)V",
  false,
)

///|
/// Removes a `WindowInsetsController.OnControllableInsetsChangedListener` from the window insets controller.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#removeOnControllableInsetsChangedListener(androidx.core.view.WindowInsetsControllerCompat.OnControllableInsetsChangedListener)>
pub fn[T : IsWindowInsetsControllerCompat_OnControllableInsetsChangedListener] WindowInsetsControllerCompat::remove_on_controllable_insets_changed_listener(
  self : WindowInsetsControllerCompat,
  listener : T,
) -> Unit {
  m_window_insets_controller_compat__remove_on_controllable_insets_changed_listener.invoke_void_obj(
    self.0,
    listener
    .as_window_insets_controller_compat_on_controllable_insets_changed_listener()
    .as_jobject(),
  )
}

///|
let m_window_insets_controller_compat__set_appearance_light_navigation_bars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"setAppearanceLightNavigationBars",
  b"(Z)V", false,
)

///|
/// If true, changes the foreground color of the navigation bars to light so that the items on the bar can be read clearly.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#setAppearanceLightNavigationBars(boolean)>
pub fn WindowInsetsControllerCompat::set_appearance_light_navigation_bars(
  self : WindowInsetsControllerCompat,
  is_light : Bool,
) -> Unit {
  m_window_insets_controller_compat__set_appearance_light_navigation_bars.invoke_void_bool(
    self.0,
    is_light,
  )
}

///|
let m_window_insets_controller_compat__set_appearance_light_status_bars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"setAppearanceLightStatusBars",
  b"(Z)V", false,
)

///|
/// If true, changes the foreground color of the status bars to light so that the items on the bar can be read clearly.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#setAppearanceLightStatusBars(boolean)>
pub fn WindowInsetsControllerCompat::set_appearance_light_status_bars(
  self : WindowInsetsControllerCompat,
  is_light : Bool,
) -> Unit {
  m_window_insets_controller_compat__set_appearance_light_status_bars.invoke_void_bool(
    self.0,
    is_light,
  )
}

///|
let m_window_insets_controller_compat__set_system_bars_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"setSystemBarsBehavior", b"(I)V",
  false,
)

///|
/// Controls the behavior of system bars.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#setSystemBarsBehavior(int)>
pub fn WindowInsetsControllerCompat::set_system_bars_behavior(
  self : WindowInsetsControllerCompat,
  behavior : Int32,
) -> Unit {
  m_window_insets_controller_compat__set_system_bars_behavior.invoke_void_i32(
    self.0,
    behavior,
  )
}

///|
let m_window_insets_controller_compat__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"show", b"(I)V", false,
)

///|
/// Makes a set of windows that cause insets appear on screen.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#show(int)>
pub fn WindowInsetsControllerCompat::show(
  self : WindowInsetsControllerCompat,
  types : Int32,
) -> Unit {
  m_window_insets_controller_compat__show.invoke_void_i32(self.0, types)
}

///|
let m_window_insets_controller_compat__system_bars_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"getSystemBarsBehavior", b"()I",
  false,
)

///|
/// Retrieves the requested behavior of system bars.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#getSystemBarsBehavior()>
pub fn WindowInsetsControllerCompat::system_bars_behavior(
  self : WindowInsetsControllerCompat,
) -> Int32 {
  let value = m_window_insets_controller_compat__system_bars_behavior.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_window_insets_controller_compat__to_window_insets_controller_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat", b"toWindowInsetsControllerCompat",
  b"(Landroid/view/WindowInsetsController;)Landroidx/core/view/WindowInsetsControllerCompat;",
  true,
)

///|
/// Wrap a `WindowInsetsController` into a `WindowInsetsControllerCompat` for compatibility purpose.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat#toWindowInsetsControllerCompat(android.view.WindowInsetsController)>
pub fn[T : @AndroidView.IsWindowInsetsController] WindowInsetsControllerCompat::to_window_insets_controller_compat(
  insets_controller : T,
) -> WindowInsetsControllerCompat {
  let value = m_window_insets_controller_compat__to_window_insets_controller_compat.invoke_static_obj_obj(
    insets_controller.as_window_insets_controller().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WindowInsetsControllerCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WindowInsetsControllerCompat::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsControllerCompat::cast(
  obj : T,
) -> WindowInsetsControllerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
