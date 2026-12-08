///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/OnBackAnimationCallback>
/// java: android.window.OnBackAnimationCallback
pub struct OnBackAnimationCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OnBackAnimationCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OnBackAnimationCallback with fn from_jobject(
  obj,
) {
  OnBackAnimationCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for OnBackAnimationCallback with fn static_class_name() {
  Some(b"android/window/OnBackAnimationCallback")
}

///|
pub impl Eq for OnBackAnimationCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OnBackAnimationCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OnBackAnimationCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OnBackAnimationCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OnBackAnimationCallback with Eq::{equal, not_equal}

///|
pub extend OnBackAnimationCallback with Hash::{hash_combine, hash}

///|
pub extend OnBackAnimationCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for OnBackAnimationCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OnBackAnimationCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OnBackAnimationCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsOnBackAnimationCallback {
  fn as_on_back_animation_callback(Self) -> OnBackAnimationCallback
}

///|
pub impl IsOnBackAnimationCallback for OnBackAnimationCallback with fn as_on_back_animation_callback(
  self,
) {
  self
}

///|
pub extend OnBackAnimationCallback with IsOnBackAnimationCallback::{
  as_on_back_animation_callback,
}

///|
pub impl IsOnBackInvokedCallback for OnBackAnimationCallback with fn as_on_back_invoked_callback(
  self,
) {
  OnBackInvokedCallback::from_jobject(self.0)
}

///|
pub extend OnBackAnimationCallback with IsOnBackInvokedCallback::{
  as_on_back_invoked_callback,
}

///|
pub impl @JavaLang.IsObject for OnBackAnimationCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OnBackAnimationCallback with @JavaLang.IsObject::{as_object}

///|
let m_on_back_animation_callback__on_back_cancelled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/OnBackAnimationCallback", b"onBackCancelled", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/OnBackAnimationCallback#onBackCancelled()>
pub fn OnBackAnimationCallback::on_back_cancelled(
  self : OnBackAnimationCallback,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_on_back_animation_callback__on_back_cancelled.invoke_void_0(self.0)
}

///|
pub fn OnBackAnimationCallback::on_back_cancelled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_on_back_animation_callback__on_back_progressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/OnBackAnimationCallback", b"onBackProgressed", b"(Landroid/window/BackEvent;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/OnBackAnimationCallback#onBackProgressed(android.window.BackEvent)>
pub fn[T : IsBackEvent] OnBackAnimationCallback::on_back_progressed(
  self : OnBackAnimationCallback,
  back_event : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_on_back_animation_callback__on_back_progressed.invoke_void_obj(
    self.0,
    back_event.as_back_event().as_jobject(),
  )
}

///|
pub fn OnBackAnimationCallback::on_back_progressed_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_on_back_animation_callback__on_back_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/OnBackAnimationCallback", b"onBackStarted", b"(Landroid/window/BackEvent;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/OnBackAnimationCallback#onBackStarted(android.window.BackEvent)>
pub fn[T : IsBackEvent] OnBackAnimationCallback::on_back_started(
  self : OnBackAnimationCallback,
  back_event : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_on_back_animation_callback__on_back_started.invoke_void_obj(
    self.0,
    back_event.as_back_event().as_jobject(),
  )
}

///|
pub fn OnBackAnimationCallback::on_back_started_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] OnBackAnimationCallback::cast(
  obj : T,
) -> OnBackAnimationCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/OnBackInvokedCallback#onBackInvoked()>
pub fn OnBackAnimationCallback::on_back_invoked(
  self : OnBackAnimationCallback,
) -> Unit raise @JniRuntime.JniError {
  self.as_on_back_invoked_callback().on_back_invoked()
}

///|
/// Proxy implementing `android.window.OnBackAnimationCallback.onBackInvoked`.
pub fn OnBackAnimationCallback::implement(
  on_back_invoked : () -> Unit raise?,
) -> OnBackAnimationCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/window/OnBackAnimationCallback"],
    (__sig, _args) => {
      if __sig == "onBackInvoked()V" {
        on_back_invoked()
        None
      } else {
        None
      }
    },
  )
  OnBackAnimationCallback::from_jobject(__proxy)
}
