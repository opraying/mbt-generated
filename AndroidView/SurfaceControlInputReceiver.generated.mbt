///|
/// Provides a mechanism for a SurfaceControl to receive input events.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlInputReceiver>
/// java: android.view.SurfaceControlInputReceiver
pub struct SurfaceControlInputReceiver(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceControlInputReceiver with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControlInputReceiver with fn from_jobject(
  obj,
) {
  SurfaceControlInputReceiver(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControlInputReceiver with fn static_class_name() {
  Some(b"android/view/SurfaceControlInputReceiver")
}

///|
pub impl Eq for SurfaceControlInputReceiver with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceControlInputReceiver with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceControlInputReceiver with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceControlInputReceiver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceControlInputReceiver with Eq::{equal, not_equal}

///|
pub extend SurfaceControlInputReceiver with Hash::{hash_combine, hash}

///|
pub extend SurfaceControlInputReceiver with Show::{output, to_string}

///|
pub impl @debug.Debug for SurfaceControlInputReceiver with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SurfaceControlInputReceiver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceControlInputReceiver with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurfaceControlInputReceiver {
  fn as_surface_control_input_receiver(Self) -> SurfaceControlInputReceiver
}

///|
pub impl IsSurfaceControlInputReceiver for SurfaceControlInputReceiver with fn as_surface_control_input_receiver(
  self,
) {
  self
}

///|
pub extend SurfaceControlInputReceiver with IsSurfaceControlInputReceiver::{
  as_surface_control_input_receiver,
}

///|
pub impl @JavaLang.IsObject for SurfaceControlInputReceiver with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceControlInputReceiver with @JavaLang.IsObject::{as_object}

///|
let m_surface_control_input_receiver__on_input_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControlInputReceiver", b"onInputEvent", b"(Landroid/view/InputEvent;)Z",
  false,
)

///|
/// When input events are batched, this is called at most once per frame.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControlInputReceiver#onInputEvent(android.view.InputEvent)>
pub fn[T : IsInputEvent] SurfaceControlInputReceiver::on_input_event(
  self : SurfaceControlInputReceiver,
  event : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_surface_control_input_receiver__on_input_event.invoke_bool_obj(
    self.0,
    event.as_input_event().as_jobject(),
  )
  value
}

///|
pub fn SurfaceControlInputReceiver::on_input_event_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceControlInputReceiver::cast(
  obj : T,
) -> SurfaceControlInputReceiver? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.SurfaceControlInputReceiver.onInputEvent`.
pub fn SurfaceControlInputReceiver::implement(
  on_input_event : (InputEvent) -> Bool raise?,
) -> SurfaceControlInputReceiver raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/SurfaceControlInputReceiver"],
    (__sig, __args) => {
      if __sig == "onInputEvent(Landroid/view/InputEvent;)Z" &&
        __args.length() >= 1 {
        let __a0 : InputEvent = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            InputEvent::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => InputEvent::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(on_input_event(__a0)))
      } else {
        None
      }
    },
  )
  SurfaceControlInputReceiver::from_jobject(__proxy)
}
