///|
/// Interface definition for a callback to be invoked when a hardware key event hasn't been handled by the view hierarchy.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View.OnUnhandledKeyEventListener>
/// java: android.view.View$OnUnhandledKeyEventListener
pub struct View_OnUnhandledKeyEventListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_OnUnhandledKeyEventListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_OnUnhandledKeyEventListener with fn from_jobject(
  obj,
) {
  View_OnUnhandledKeyEventListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_OnUnhandledKeyEventListener with fn static_class_name() {
  Some(b"android/view/View$OnUnhandledKeyEventListener")
}

///|
pub impl Eq for View_OnUnhandledKeyEventListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_OnUnhandledKeyEventListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_OnUnhandledKeyEventListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_OnUnhandledKeyEventListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_OnUnhandledKeyEventListener with Eq::{equal, not_equal}

///|
pub extend View_OnUnhandledKeyEventListener with Hash::{hash_combine, hash}

///|
pub extend View_OnUnhandledKeyEventListener with Show::{output, to_string}

///|
pub impl @debug.Debug for View_OnUnhandledKeyEventListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_OnUnhandledKeyEventListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_OnUnhandledKeyEventListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_OnUnhandledKeyEventListener {
  fn as_view_on_unhandled_key_event_listener(Self) -> View_OnUnhandledKeyEventListener
}

///|
pub impl IsView_OnUnhandledKeyEventListener for View_OnUnhandledKeyEventListener with fn as_view_on_unhandled_key_event_listener(
  self,
) {
  self
}

///|
pub extend View_OnUnhandledKeyEventListener with IsView_OnUnhandledKeyEventListener::{
  as_view_on_unhandled_key_event_listener,
}

///|
pub impl @JavaLang.IsObject for View_OnUnhandledKeyEventListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_OnUnhandledKeyEventListener with @JavaLang.IsObject::{as_object}

///|
let m_view_on_unhandled_key_event_listener__on_unhandled_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$OnUnhandledKeyEventListener", b"onUnhandledKeyEvent", b"(Landroid/view/View;Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Called when a hardware key is dispatched to a view after being unhandled during normal `KeyEvent` dispatch.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/View.OnUnhandledKeyEventListener#onUnhandledKeyEvent(android.view.View,%20android.view.KeyEvent)>
pub fn[T0 : IsView, T1 : IsKeyEvent] View_OnUnhandledKeyEventListener::on_unhandled_key_event(
  self : View_OnUnhandledKeyEventListener,
  v : T0,
  event : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_view_on_unhandled_key_event_listener__on_unhandled_key_event.borrow_args(
    2,
  )
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_on_unhandled_key_event_listener__on_unhandled_key_event.invoke_bool(
    self.0,
    args,
  )
  m_view_on_unhandled_key_event_listener__on_unhandled_key_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn View_OnUnhandledKeyEventListener::on_unhandled_key_event_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] View_OnUnhandledKeyEventListener::cast(
  obj : T,
) -> View_OnUnhandledKeyEventListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.View$OnUnhandledKeyEventListener.onUnhandledKeyEvent`.
pub fn View_OnUnhandledKeyEventListener::implement(
  on_unhandled_key_event : (View?, KeyEvent?) -> Bool raise?,
) -> View_OnUnhandledKeyEventListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/View$OnUnhandledKeyEventListener"],
    (__sig, __args) => {
      if __sig ==
        "onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z" &&
        __args.length() >= 2 {
        let __a0 : View? = match __args[0] {
          None => None
          Some(obj) => Some(View::from_jobject(obj))
        }
        let __a1 : KeyEvent? = match __args[1] {
          None => None
          Some(obj) => Some(KeyEvent::from_jobject(obj))
        }
        Some(@JniRuntime.box_bool(on_unhandled_key_event(__a0, __a1)))
      } else {
        None
      }
    },
  )
  View_OnUnhandledKeyEventListener::from_jobject(__proxy)
}
