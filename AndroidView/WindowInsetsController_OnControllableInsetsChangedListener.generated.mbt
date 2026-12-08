///|
/// Listener to be notified when the set of controllable `WindowInsets.Type` controlled by a `WindowInsetsController` changes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController.OnControllableInsetsChangedListener>
/// java: android.view.WindowInsetsController$OnControllableInsetsChangedListener
pub struct WindowInsetsController_OnControllableInsetsChangedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsController_OnControllableInsetsChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsController_OnControllableInsetsChangedListener with fn from_jobject(
  obj,
) {
  WindowInsetsController_OnControllableInsetsChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsController_OnControllableInsetsChangedListener with fn static_class_name() {
  Some(
    b"android/view/WindowInsetsController$OnControllableInsetsChangedListener",
  )
}

///|
pub impl Eq for WindowInsetsController_OnControllableInsetsChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsController_OnControllableInsetsChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsController_OnControllableInsetsChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsController_OnControllableInsetsChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsController_OnControllableInsetsChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend WindowInsetsController_OnControllableInsetsChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WindowInsetsController_OnControllableInsetsChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WindowInsetsController_OnControllableInsetsChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WindowInsetsController_OnControllableInsetsChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsController_OnControllableInsetsChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWindowInsetsController_OnControllableInsetsChangedListener {
  fn as_window_insets_controller_on_controllable_insets_changed_listener(Self) -> WindowInsetsController_OnControllableInsetsChangedListener
}

///|
pub impl IsWindowInsetsController_OnControllableInsetsChangedListener for WindowInsetsController_OnControllableInsetsChangedListener with fn as_window_insets_controller_on_controllable_insets_changed_listener(
  self,
) {
  self
}

///|
pub extend WindowInsetsController_OnControllableInsetsChangedListener with IsWindowInsetsController_OnControllableInsetsChangedListener::{
  as_window_insets_controller_on_controllable_insets_changed_listener,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsController_OnControllableInsetsChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsController_OnControllableInsetsChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_window_insets_controller_on_controllable_insets_changed_listener__on_controllable_insets_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsetsController$OnControllableInsetsChangedListener", b"onControllableInsetsChanged",
  b"(Landroid/view/WindowInsetsController;I)V", false,
)

///|
/// Called when the set of controllable `WindowInsets.Type` changes.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsetsController.OnControllableInsetsChangedListener#onControllableInsetsChanged(android.view.WindowInsetsController,%20int)>
pub fn[T : IsWindowInsetsController] WindowInsetsController_OnControllableInsetsChangedListener::on_controllable_insets_changed(
  self : WindowInsetsController_OnControllableInsetsChangedListener,
  controller : T,
  type_mask : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_window_insets_controller_on_controllable_insets_changed_listener__on_controllable_insets_changed.invoke_void_obj_i32(
    self.0,
    controller.as_window_insets_controller().as_jobject(),
    type_mask,
  )
}

///|
pub fn WindowInsetsController_OnControllableInsetsChangedListener::on_controllable_insets_changed_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsController_OnControllableInsetsChangedListener::cast(
  obj : T,
) -> WindowInsetsController_OnControllableInsetsChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.WindowInsetsController$OnControllableInsetsChangedListener.onControllableInsetsChanged`.
pub fn WindowInsetsController_OnControllableInsetsChangedListener::implement(
  on_controllable_insets_changed : (WindowInsetsController, Int32) -> Unit raise?,
) -> WindowInsetsController_OnControllableInsetsChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/WindowInsetsController$OnControllableInsetsChangedListener"],
    (__sig, __args) => {
      if __sig ==
        "onControllableInsetsChanged(Landroid/view/WindowInsetsController;I)V" &&
        __args.length() >= 2 {
        let __a0 : WindowInsetsController = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            WindowInsetsController::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => WindowInsetsController::from_jobject(obj)
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        on_controllable_insets_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  WindowInsetsController_OnControllableInsetsChangedListener::from_jobject(
    __proxy,
  )
}
