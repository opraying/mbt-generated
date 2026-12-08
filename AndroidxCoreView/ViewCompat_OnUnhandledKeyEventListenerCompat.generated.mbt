///|
/// Interface definition for a callback to be invoked when a hardware key event hasn't been handled by the view hierarchy.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat.OnUnhandledKeyEventListenerCompat>
/// java: androidx.core.view.ViewCompat$OnUnhandledKeyEventListenerCompat
pub struct ViewCompat_OnUnhandledKeyEventListenerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewCompat_OnUnhandledKeyEventListenerCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat_OnUnhandledKeyEventListenerCompat with fn from_jobject(
  obj,
) {
  ViewCompat_OnUnhandledKeyEventListenerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewCompat_OnUnhandledKeyEventListenerCompat with fn static_class_name() {
  Some(b"androidx/core/view/ViewCompat$OnUnhandledKeyEventListenerCompat")
}

///|
pub impl Eq for ViewCompat_OnUnhandledKeyEventListenerCompat with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ViewCompat_OnUnhandledKeyEventListenerCompat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewCompat_OnUnhandledKeyEventListenerCompat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewCompat_OnUnhandledKeyEventListenerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewCompat_OnUnhandledKeyEventListenerCompat with Eq::{
  equal,
  not_equal,
}

///|
pub extend ViewCompat_OnUnhandledKeyEventListenerCompat with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ViewCompat_OnUnhandledKeyEventListenerCompat with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ViewCompat_OnUnhandledKeyEventListenerCompat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ViewCompat_OnUnhandledKeyEventListenerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewCompat_OnUnhandledKeyEventListenerCompat with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsViewCompat_OnUnhandledKeyEventListenerCompat {
  fn as_view_compat_on_unhandled_key_event_listener_compat(Self) -> ViewCompat_OnUnhandledKeyEventListenerCompat
}

///|
pub impl IsViewCompat_OnUnhandledKeyEventListenerCompat for ViewCompat_OnUnhandledKeyEventListenerCompat with fn as_view_compat_on_unhandled_key_event_listener_compat(
  self,
) {
  self
}

///|
pub extend ViewCompat_OnUnhandledKeyEventListenerCompat with IsViewCompat_OnUnhandledKeyEventListenerCompat::{
  as_view_compat_on_unhandled_key_event_listener_compat,
}

///|
pub impl @JavaLang.IsObject for ViewCompat_OnUnhandledKeyEventListenerCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewCompat_OnUnhandledKeyEventListenerCompat with @JavaLang.IsObject::{
  as_object,
}

///|
let m_view_compat_on_unhandled_key_event_listener_compat__on_unhandled_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ViewCompat$OnUnhandledKeyEventListenerCompat", b"onUnhandledKeyEvent",
  b"(Landroid/view/View;Landroid/view/KeyEvent;)Z", false,
)

///|
/// Called when a hardware key is dispatched to a view after being unhandled during normal `KeyEvent` dispatch.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ViewCompat.OnUnhandledKeyEventListenerCompat#onUnhandledKeyEvent(android.view.View,%20android.view.KeyEvent)>
pub fn[T0 : @AndroidView.IsView, T1 : @AndroidView.IsKeyEvent] ViewCompat_OnUnhandledKeyEventListenerCompat::on_unhandled_key_event(
  self : ViewCompat_OnUnhandledKeyEventListenerCompat,
  v : T0,
  event : T1,
) -> Bool {
  let args = m_view_compat_on_unhandled_key_event_listener_compat__on_unhandled_key_event.borrow_args(
    2,
  )
  let held0 = v.as_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_view_compat_on_unhandled_key_event_listener_compat__on_unhandled_key_event.invoke_bool(
    self.0,
    args,
  )
  m_view_compat_on_unhandled_key_event_listener_compat__on_unhandled_key_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewCompat_OnUnhandledKeyEventListenerCompat::cast(
  obj : T,
) -> ViewCompat_OnUnhandledKeyEventListenerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ViewCompat$OnUnhandledKeyEventListenerCompat.onUnhandledKeyEvent`.
pub fn ViewCompat_OnUnhandledKeyEventListenerCompat::implement(
  on_unhandled_key_event : (@AndroidView.View, @AndroidView.KeyEvent) -> Bool raise?,
) -> ViewCompat_OnUnhandledKeyEventListenerCompat raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/ViewCompat$OnUnhandledKeyEventListenerCompat"],
    (__sig, __args) => {
      if __sig ==
        "onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z" &&
        __args.length() >= 2 {
        let __a0 : @AndroidView.View = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidView.View::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidView.View::from_jobject(obj)
        }
        let __a1 : @AndroidView.KeyEvent = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            @AndroidView.KeyEvent::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidView.KeyEvent::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(on_unhandled_key_event(__a0, __a1)))
      } else {
        None
      }
    },
  )
  ViewCompat_OnUnhandledKeyEventListenerCompat::from_jobject(__proxy)
}
