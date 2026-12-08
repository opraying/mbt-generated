///|
/// Interface definition for a callback to be invoked when the view hierarchy's window visibility changes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnWindowVisibilityChangeListener>
/// java: android.view.ViewTreeObserver$OnWindowVisibilityChangeListener
pub struct ViewTreeObserver_OnWindowVisibilityChangeListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnWindowVisibilityChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnWindowVisibilityChangeListener with fn from_jobject(
  obj,
) {
  ViewTreeObserver_OnWindowVisibilityChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnWindowVisibilityChangeListener with fn static_class_name() {
  Some(b"android/view/ViewTreeObserver$OnWindowVisibilityChangeListener")
}

///|
pub impl Eq for ViewTreeObserver_OnWindowVisibilityChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeObserver_OnWindowVisibilityChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeObserver_OnWindowVisibilityChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeObserver_OnWindowVisibilityChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeObserver_OnWindowVisibilityChangeListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ViewTreeObserver_OnWindowVisibilityChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewTreeObserver_OnWindowVisibilityChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewTreeObserver_OnWindowVisibilityChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewTreeObserver_OnWindowVisibilityChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeObserver_OnWindowVisibilityChangeListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsViewTreeObserver_OnWindowVisibilityChangeListener {
  fn as_view_tree_observer_on_window_visibility_change_listener(Self) -> ViewTreeObserver_OnWindowVisibilityChangeListener
}

///|
pub impl IsViewTreeObserver_OnWindowVisibilityChangeListener for ViewTreeObserver_OnWindowVisibilityChangeListener with fn as_view_tree_observer_on_window_visibility_change_listener(
  self,
) {
  self
}

///|
pub extend ViewTreeObserver_OnWindowVisibilityChangeListener with IsViewTreeObserver_OnWindowVisibilityChangeListener::{
  as_view_tree_observer_on_window_visibility_change_listener,
}

///|
pub impl @JavaLang.IsObject for ViewTreeObserver_OnWindowVisibilityChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeObserver_OnWindowVisibilityChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_tree_observer_on_window_visibility_change_listener__on_window_visibility_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver$OnWindowVisibilityChangeListener", b"onWindowVisibilityChanged",
  b"(I)V", false,
)

///|
/// Callback method to be invoked when the window visibility changes in the view tree.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnWindowVisibilityChangeListener#onWindowVisibilityChanged(int)>
pub fn ViewTreeObserver_OnWindowVisibilityChangeListener::on_window_visibility_changed(
  self : ViewTreeObserver_OnWindowVisibilityChangeListener,
  visibility : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_view_tree_observer_on_window_visibility_change_listener__on_window_visibility_changed.invoke_void_i32(
    self.0,
    visibility,
  )
}

///|
pub fn ViewTreeObserver_OnWindowVisibilityChangeListener::on_window_visibility_changed_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeObserver_OnWindowVisibilityChangeListener::cast(
  obj : T,
) -> ViewTreeObserver_OnWindowVisibilityChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ViewTreeObserver$OnWindowVisibilityChangeListener.onWindowVisibilityChanged`.
pub fn ViewTreeObserver_OnWindowVisibilityChangeListener::implement(
  on_window_visibility_changed : (Int32) -> Unit raise?,
) -> ViewTreeObserver_OnWindowVisibilityChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ViewTreeObserver$OnWindowVisibilityChangeListener"],
    (__sig, __args) => {
      if __sig == "onWindowVisibilityChanged(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_window_visibility_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  ViewTreeObserver_OnWindowVisibilityChangeListener::from_jobject(__proxy)
}
