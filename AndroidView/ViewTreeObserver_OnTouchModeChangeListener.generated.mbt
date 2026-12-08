///|
/// Interface definition for a callback to be invoked when the touch mode changes.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnTouchModeChangeListener>
/// java: android.view.ViewTreeObserver$OnTouchModeChangeListener
pub struct ViewTreeObserver_OnTouchModeChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnTouchModeChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnTouchModeChangeListener with fn from_jobject(
  obj,
) {
  ViewTreeObserver_OnTouchModeChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnTouchModeChangeListener with fn static_class_name() {
  Some(b"android/view/ViewTreeObserver$OnTouchModeChangeListener")
}

///|
pub impl Eq for ViewTreeObserver_OnTouchModeChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeObserver_OnTouchModeChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeObserver_OnTouchModeChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeObserver_OnTouchModeChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeObserver_OnTouchModeChangeListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ViewTreeObserver_OnTouchModeChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewTreeObserver_OnTouchModeChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewTreeObserver_OnTouchModeChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewTreeObserver_OnTouchModeChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeObserver_OnTouchModeChangeListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsViewTreeObserver_OnTouchModeChangeListener {
  fn as_view_tree_observer_on_touch_mode_change_listener(Self) -> ViewTreeObserver_OnTouchModeChangeListener
}

///|
pub impl IsViewTreeObserver_OnTouchModeChangeListener for ViewTreeObserver_OnTouchModeChangeListener with fn as_view_tree_observer_on_touch_mode_change_listener(
  self,
) {
  self
}

///|
pub extend ViewTreeObserver_OnTouchModeChangeListener with IsViewTreeObserver_OnTouchModeChangeListener::{
  as_view_tree_observer_on_touch_mode_change_listener,
}

///|
pub impl @JavaLang.IsObject for ViewTreeObserver_OnTouchModeChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeObserver_OnTouchModeChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_tree_observer_on_touch_mode_change_listener__on_touch_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver$OnTouchModeChangeListener", b"onTouchModeChanged",
  b"(Z)V", false,
)

///|
/// Callback method to be invoked when the touch mode changes.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnTouchModeChangeListener#onTouchModeChanged(boolean)>
pub fn ViewTreeObserver_OnTouchModeChangeListener::on_touch_mode_changed(
  self : ViewTreeObserver_OnTouchModeChangeListener,
  is_in_touch_mode : Bool,
) -> Unit {
  m_view_tree_observer_on_touch_mode_change_listener__on_touch_mode_changed.invoke_void_bool(
    self.0,
    is_in_touch_mode,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeObserver_OnTouchModeChangeListener::cast(
  obj : T,
) -> ViewTreeObserver_OnTouchModeChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ViewTreeObserver$OnTouchModeChangeListener.onTouchModeChanged`.
pub fn ViewTreeObserver_OnTouchModeChangeListener::implement(
  on_touch_mode_changed : (Bool) -> Unit raise?,
) -> ViewTreeObserver_OnTouchModeChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ViewTreeObserver$OnTouchModeChangeListener"],
    (__sig, __args) => {
      if __sig == "onTouchModeChanged(Z)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        on_touch_mode_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  ViewTreeObserver_OnTouchModeChangeListener::from_jobject(__proxy)
}
