///|
/// Interface definition for a callback to be invoked when the view hierarchy is attached to and detached from its window.
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnWindowAttachListener>
/// java: android.view.ViewTreeObserver$OnWindowAttachListener
pub struct ViewTreeObserver_OnWindowAttachListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnWindowAttachListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnWindowAttachListener with fn from_jobject(
  obj,
) {
  ViewTreeObserver_OnWindowAttachListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewTreeObserver_OnWindowAttachListener with fn static_class_name() {
  Some(b"android/view/ViewTreeObserver$OnWindowAttachListener")
}

///|
pub impl Eq for ViewTreeObserver_OnWindowAttachListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewTreeObserver_OnWindowAttachListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewTreeObserver_OnWindowAttachListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewTreeObserver_OnWindowAttachListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewTreeObserver_OnWindowAttachListener with Eq::{equal, not_equal}

///|
pub extend ViewTreeObserver_OnWindowAttachListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewTreeObserver_OnWindowAttachListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewTreeObserver_OnWindowAttachListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewTreeObserver_OnWindowAttachListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewTreeObserver_OnWindowAttachListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewTreeObserver_OnWindowAttachListener {
  fn as_view_tree_observer_on_window_attach_listener(Self) -> ViewTreeObserver_OnWindowAttachListener
}

///|
pub impl IsViewTreeObserver_OnWindowAttachListener for ViewTreeObserver_OnWindowAttachListener with fn as_view_tree_observer_on_window_attach_listener(
  self,
) {
  self
}

///|
pub extend ViewTreeObserver_OnWindowAttachListener with IsViewTreeObserver_OnWindowAttachListener::{
  as_view_tree_observer_on_window_attach_listener,
}

///|
pub impl @JavaLang.IsObject for ViewTreeObserver_OnWindowAttachListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewTreeObserver_OnWindowAttachListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_tree_observer_on_window_attach_listener__on_window_attached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver$OnWindowAttachListener", b"onWindowAttached", b"()V",
  false,
)

///|
/// Callback method to be invoked when the view hierarchy is attached to a window
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnWindowAttachListener#onWindowAttached()>
pub fn ViewTreeObserver_OnWindowAttachListener::on_window_attached(
  self : ViewTreeObserver_OnWindowAttachListener,
) -> Unit {
  m_view_tree_observer_on_window_attach_listener__on_window_attached.invoke_void_0(
    self.0,
  )
}

///|
let m_view_tree_observer_on_window_attach_listener__on_window_detached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewTreeObserver$OnWindowAttachListener", b"onWindowDetached", b"()V",
  false,
)

///|
/// Callback method to be invoked when the view hierarchy is detached from a window
/// Docs: <https://developer.android.com/reference/android/view/ViewTreeObserver.OnWindowAttachListener#onWindowDetached()>
pub fn ViewTreeObserver_OnWindowAttachListener::on_window_detached(
  self : ViewTreeObserver_OnWindowAttachListener,
) -> Unit {
  m_view_tree_observer_on_window_attach_listener__on_window_detached.invoke_void_0(
    self.0,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewTreeObserver_OnWindowAttachListener::cast(
  obj : T,
) -> ViewTreeObserver_OnWindowAttachListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.ViewTreeObserver$OnWindowAttachListener`.
pub fn ViewTreeObserver_OnWindowAttachListener::implement(
  on_window_attached? : () -> Unit raise?,
  on_window_detached? : () -> Unit raise?,
) -> ViewTreeObserver_OnWindowAttachListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/ViewTreeObserver$OnWindowAttachListener"],
    (__sig, _args) => {
      if __sig == "onWindowAttached()V" {
        match on_window_attached {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "onWindowDetached()V" {
        match on_window_detached {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else {
        None
      }
    },
  )
  ViewTreeObserver_OnWindowAttachListener::from_jobject(__proxy)
}
