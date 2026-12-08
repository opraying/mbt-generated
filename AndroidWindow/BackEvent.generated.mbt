///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/BackEvent>
/// java: android.window.BackEvent
pub struct BackEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BackEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BackEvent with fn from_jobject(obj) {
  BackEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for BackEvent with fn static_class_name() {
  Some(b"android/window/BackEvent")
}

///|
pub impl Eq for BackEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BackEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BackEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BackEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BackEvent with Eq::{equal, not_equal}

///|
pub extend BackEvent with Hash::{hash_combine, hash}

///|
pub extend BackEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for BackEvent with fn to_repr(self) {
  @debug.Repr::opaque_("BackEvent", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend BackEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsBackEvent {
  fn as_back_event(Self) -> BackEvent
}

///|
pub impl IsBackEvent for BackEvent with fn as_back_event(self) {
  self
}

///|
pub extend BackEvent with IsBackEvent::{as_back_event}

///|
pub impl @JavaLang.IsObject for BackEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BackEvent with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/window/BackEvent#EDGE_LEFT>
pub const BackEvent_EDGE_LEFT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/window/BackEvent#EDGE_RIGHT>
pub const BackEvent_EDGE_RIGHT : Int32 = 1

///|
let m_back_event__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/BackEvent", b"<init>", b"(FFFI)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/BackEvent#BackEvent(float,%20float,%20float,%20int)>
pub fn BackEvent::new(
  touch_x : Float,
  touch_y : Float,
  progress : Float,
  swipe_edge : Int32,
) -> BackEvent raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_back_event__new.borrow_args(4)
  args.set_f32(0, touch_x)
  args.set_f32(1, touch_y)
  args.set_f32(2, progress)
  args.set_i32(3, swipe_edge)
  let made = m_back_event__new.invoke_new(args)
  m_back_event__new.release_args()
  match made {
    Some(obj) => BackEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BackEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BackEvent::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_back_event__progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/BackEvent", b"getProgress", b"()F", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/BackEvent#getProgress()>
pub fn BackEvent::progress(
  self : BackEvent,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_back_event__progress.invoke_f32_0(self.0)
  value
}

///|
pub fn BackEvent::progress_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_back_event__swipe_edge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/BackEvent", b"getSwipeEdge", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/BackEvent#getSwipeEdge()>
pub fn BackEvent::swipe_edge(
  self : BackEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_back_event__swipe_edge.invoke_i32_0(self.0)
  value
}

///|
pub fn BackEvent::swipe_edge_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_back_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/BackEvent", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/BackEvent#toString()>
pub fn BackEvent::to_string_(
  self : BackEvent,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_back_event__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn BackEvent::to_string__available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_back_event__touch_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/BackEvent", b"getTouchX", b"()F", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/BackEvent#getTouchX()>
pub fn BackEvent::touch_x(self : BackEvent) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_back_event__touch_x.invoke_f32_0(self.0)
  value
}

///|
pub fn BackEvent::touch_x_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_back_event__touch_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/BackEvent", b"getTouchY", b"()F", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/BackEvent#getTouchY()>
pub fn BackEvent::touch_y(self : BackEvent) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_back_event__touch_y.invoke_f32_0(self.0)
  value
}

///|
pub fn BackEvent::touch_y_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] BackEvent::cast(obj : T) -> BackEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
