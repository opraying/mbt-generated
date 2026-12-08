///|
/// Interface definition for a callback to be invoked when the view hierarchy's window focus state changes.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnWindowFocusChangeListener>
/// java: android.view.ViewTreeObserver$OnWindowFocusChangeListener
pub struct ViewTreeObserver_OnWindowFocusChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnWindowFocusChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnWindowFocusChangeListener with fn from_jobject(
  obj,
) {
  ViewTreeObserver_OnWindowFocusChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnWindowFocusChangeListener with fn static_class_name() {
  Some(b"android/view/ViewTreeObserver$OnWindowFocusChangeListener")
}

///|
pub impl Eq for ViewTreeObserver_OnWindowFocusChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeObserver_OnWindowFocusChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeObserver_OnWindowFocusChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeObserver_OnWindowFocusChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeObserver_OnWindowFocusChangeListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ViewTreeObserver_OnWindowFocusChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewTreeObserver_OnWindowFocusChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewTreeObserver_OnWindowFocusChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewTreeObserver_OnWindowFocusChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeObserver_OnWindowFocusChangeListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsViewTreeObserver_OnWindowFocusChangeListener {
  fn as_view_tree_observer_on_window_focus_change_listener(Self) -> ViewTreeObserver_OnWindowFocusChangeListener
}

///|
pub impl IsViewTreeObserver_OnWindowFocusChangeListener for ViewTreeObserver_OnWindowFocusChangeListener with fn as_view_tree_observer_on_window_focus_change_listener(
  self,
) {
  self
}

///|
pub extend ViewTreeObserver_OnWindowFocusChangeListener with IsViewTreeObserver_OnWindowFocusChangeListener::{
  as_view_tree_observer_on_window_focus_change_listener,
}

///|
pub impl @JavaLang.IsObject for ViewTreeObserver_OnWindowFocusChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeObserver_OnWindowFocusChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_tree_observer_on_window_focus_change_listener__on_window_focus_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver$OnWindowFocusChangeListener", b"onWindowFocusChanged",
  b"(Z)V", false,
)

///|
/// Callback method to be invoked when the window focus changes in the view tree.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnWindowFocusChangeListener#onWindowFocusChanged(boolean)>
pub fn ViewTreeObserver_OnWindowFocusChangeListener::on_window_focus_changed(
  self : ViewTreeObserver_OnWindowFocusChangeListener,
  has_focus : Bool,
) -> Unit {
  m_view_tree_observer_on_window_focus_change_listener__on_window_focus_changed.invoke_void_bool(
    self.0,
    has_focus,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeObserver_OnWindowFocusChangeListener::cast(
  obj : T,
) -> ViewTreeObserver_OnWindowFocusChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ViewTreeObserver$OnWindowFocusChangeListener.onWindowFocusChanged`.
pub fn ViewTreeObserver_OnWindowFocusChangeListener::implement(
  on_window_focus_changed : (Bool) -> Unit raise?,
) -> ViewTreeObserver_OnWindowFocusChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ViewTreeObserver$OnWindowFocusChangeListener"],
    (__sig, __args) => {
      if __sig == "onWindowFocusChanged(Z)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        on_window_focus_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  ViewTreeObserver_OnWindowFocusChangeListener::from_jobject(__proxy)
}
