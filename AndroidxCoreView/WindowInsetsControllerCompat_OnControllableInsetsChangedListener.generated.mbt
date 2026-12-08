///|
/// Listener to be notified when the set of controllable `WindowInsetsCompat.Type` controlled by a `WindowInsetsController` changes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat.OnControllableInsetsChangedListener>
/// java: androidx.core.view.WindowInsetsControllerCompat$OnControllableInsetsChangedListener
pub struct WindowInsetsControllerCompat_OnControllableInsetsChangedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsControllerCompat_OnControllableInsetsChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsControllerCompat_OnControllableInsetsChangedListener with fn from_jobject(
  obj,
) {
  WindowInsetsControllerCompat_OnControllableInsetsChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsControllerCompat_OnControllableInsetsChangedListener with fn static_class_name() {
  Some(
    b"androidx/core/view/WindowInsetsControllerCompat$OnControllableInsetsChangedListener",
  )
}

///|
pub impl Eq for WindowInsetsControllerCompat_OnControllableInsetsChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsControllerCompat_OnControllableInsetsChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsControllerCompat_OnControllableInsetsChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsControllerCompat_OnControllableInsetsChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsControllerCompat_OnControllableInsetsChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend WindowInsetsControllerCompat_OnControllableInsetsChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WindowInsetsControllerCompat_OnControllableInsetsChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WindowInsetsControllerCompat_OnControllableInsetsChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WindowInsetsControllerCompat_OnControllableInsetsChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsControllerCompat_OnControllableInsetsChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWindowInsetsControllerCompat_OnControllableInsetsChangedListener {
  fn as_window_insets_controller_compat_on_controllable_insets_changed_listener(
    Self,
  ) -> WindowInsetsControllerCompat_OnControllableInsetsChangedListener
}

///|
pub impl IsWindowInsetsControllerCompat_OnControllableInsetsChangedListener for WindowInsetsControllerCompat_OnControllableInsetsChangedListener with fn as_window_insets_controller_compat_on_controllable_insets_changed_listener(
  self,
) {
  self
}

///|
pub extend WindowInsetsControllerCompat_OnControllableInsetsChangedListener with IsWindowInsetsControllerCompat_OnControllableInsetsChangedListener::{
  as_window_insets_controller_compat_on_controllable_insets_changed_listener,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsControllerCompat_OnControllableInsetsChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsControllerCompat_OnControllableInsetsChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_window_insets_controller_compat_on_controllable_insets_changed_listener__on_controllable_insets_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsControllerCompat$OnControllableInsetsChangedListener",
  b"onControllableInsetsChanged", b"(Landroidx/core/view/WindowInsetsControllerCompat;I)V",
  false,
)

///|
/// Called when the set of controllable `WindowInsetsCompat.Type` changes.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsControllerCompat.OnControllableInsetsChangedListener#onControllableInsetsChanged(androidx.core.view.WindowInsetsControllerCompat,%20int)>
pub fn[T : IsWindowInsetsControllerCompat] WindowInsetsControllerCompat_OnControllableInsetsChangedListener::on_controllable_insets_changed(
  self : WindowInsetsControllerCompat_OnControllableInsetsChangedListener,
  controller : T,
  type_mask : Int32,
) -> Unit {
  m_window_insets_controller_compat_on_controllable_insets_changed_listener__on_controllable_insets_changed.invoke_void_obj_i32(
    self.0,
    controller.as_window_insets_controller_compat().as_jobject(),
    type_mask,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsControllerCompat_OnControllableInsetsChangedListener::cast(
  obj : T,
) -> WindowInsetsControllerCompat_OnControllableInsetsChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.WindowInsetsControllerCompat$OnControllableInsetsChangedListener.onControllableInsetsChanged`.
pub fn WindowInsetsControllerCompat_OnControllableInsetsChangedListener::implement(
  on_controllable_insets_changed : (WindowInsetsControllerCompat?, Int32) -> Unit raise?,
) -> WindowInsetsControllerCompat_OnControllableInsetsChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/core/view/WindowInsetsControllerCompat$OnControllableInsetsChangedListener",
    ],
    (__sig, __args) => {
      if __sig ==
        "onControllableInsetsChanged(Landroidx/core/view/WindowInsetsControllerCompat;I)V" &&
        __args.length() >= 2 {
        let __a0 : WindowInsetsControllerCompat? = match __args[0] {
          None => None
          Some(obj) => Some(WindowInsetsControllerCompat::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        on_controllable_insets_changed(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  WindowInsetsControllerCompat_OnControllableInsetsChangedListener::from_jobject(
    __proxy,
  )
}
