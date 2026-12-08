///|
/// Detects scaling transformation gestures using the supplied `MotionEvent`s.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector>
/// java: android.view.ScaleGestureDetector
pub struct ScaleGestureDetector(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScaleGestureDetector with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScaleGestureDetector with fn from_jobject(
  obj,
) {
  ScaleGestureDetector(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScaleGestureDetector with fn static_class_name() {
  Some(b"android/view/ScaleGestureDetector")
}

///|
pub impl Eq for ScaleGestureDetector with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScaleGestureDetector with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScaleGestureDetector with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScaleGestureDetector with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScaleGestureDetector with Eq::{equal, not_equal}

///|
pub extend ScaleGestureDetector with Hash::{hash_combine, hash}

///|
pub extend ScaleGestureDetector with Show::{output, to_string}

///|
pub impl @debug.Debug for ScaleGestureDetector with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScaleGestureDetector",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScaleGestureDetector with @debug.Debug::{to_repr}

///|
pub(open) trait IsScaleGestureDetector {
  fn as_scale_gesture_detector(Self) -> ScaleGestureDetector
}

///|
pub impl IsScaleGestureDetector for ScaleGestureDetector with fn as_scale_gesture_detector(
  self,
) {
  self
}

///|
pub extend ScaleGestureDetector with IsScaleGestureDetector::{
  as_scale_gesture_detector,
}

///|
pub impl @JavaLang.IsObject for ScaleGestureDetector with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScaleGestureDetector with @JavaLang.IsObject::{as_object}

///|
let m_scale_gesture_detector__current_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"getCurrentSpan", b"()F", false,
)

///|
/// Return the average distance between each of the pointers forming the gesture in progress through the focal point.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#getCurrentSpan()>
pub fn ScaleGestureDetector::current_span(self : ScaleGestureDetector) -> Float {
  let value = m_scale_gesture_detector__current_span.invoke_f32_0(self.0)
  value
}

///|
let m_scale_gesture_detector__current_span_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"getCurrentSpanX", b"()F", false,
)

///|
/// Return the average X distance between each of the pointers forming the gesture in progress through the focal point.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#getCurrentSpanX()>
pub fn ScaleGestureDetector::current_span_x(
  self : ScaleGestureDetector,
) -> Float {
  let value = m_scale_gesture_detector__current_span_x.invoke_f32_0(self.0)
  value
}

///|
let m_scale_gesture_detector__current_span_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"getCurrentSpanY", b"()F", false,
)

///|
/// Return the average Y distance between each of the pointers forming the gesture in progress through the focal point.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#getCurrentSpanY()>
pub fn ScaleGestureDetector::current_span_y(
  self : ScaleGestureDetector,
) -> Float {
  let value = m_scale_gesture_detector__current_span_y.invoke_f32_0(self.0)
  value
}

///|
let m_scale_gesture_detector__event_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"getEventTime", b"()J", false,
)

///|
/// Return the event time of the current event being processed.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#getEventTime()>
pub fn ScaleGestureDetector::event_time(self : ScaleGestureDetector) -> Int64 {
  let value = m_scale_gesture_detector__event_time.invoke_i64_0(self.0)
  value
}

///|
let m_scale_gesture_detector__focus_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"getFocusX", b"()F", false,
)

///|
/// Get the X coordinate of the current gesture's focal point.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#getFocusX()>
pub fn ScaleGestureDetector::focus_x(self : ScaleGestureDetector) -> Float {
  let value = m_scale_gesture_detector__focus_x.invoke_f32_0(self.0)
  value
}

///|
let m_scale_gesture_detector__focus_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"getFocusY", b"()F", false,
)

///|
/// Get the Y coordinate of the current gesture's focal point.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#getFocusY()>
pub fn ScaleGestureDetector::focus_y(self : ScaleGestureDetector) -> Float {
  let value = m_scale_gesture_detector__focus_y.invoke_f32_0(self.0)
  value
}

///|
let m_scale_gesture_detector__is_in_progress : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"isInProgress", b"()Z", false,
)

///|
/// Returns `true` if a scale gesture is in progress.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#isInProgress()>
pub fn ScaleGestureDetector::is_in_progress(
  self : ScaleGestureDetector,
) -> Bool {
  let value = m_scale_gesture_detector__is_in_progress.invoke_bool_0(self.0)
  value
}

///|
let m_scale_gesture_detector__is_quick_scale_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"isQuickScaleEnabled", b"()Z", false,
)

///|
/// Return whether the quick scale gesture, in which the user performs a double tap followed by a swipe, should perform scaling.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#isQuickScaleEnabled()>
pub fn ScaleGestureDetector::is_quick_scale_enabled(
  self : ScaleGestureDetector,
) -> Bool {
  let value = m_scale_gesture_detector__is_quick_scale_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_scale_gesture_detector__is_stylus_scale_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"isStylusScaleEnabled", b"()Z", false,
)

///|
/// Return whether the stylus scale gesture, in which the user uses a stylus and presses the button, should perform scaling.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#isStylusScaleEnabled()>
pub fn ScaleGestureDetector::is_stylus_scale_enabled(
  self : ScaleGestureDetector,
) -> Bool {
  let value = m_scale_gesture_detector__is_stylus_scale_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_scale_gesture_detector__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"<init>", b"(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V",
  false,
)

///|
/// Creates a ScaleGestureDetector with the supplied listener.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#ScaleGestureDetector(android.content.Context,%20android.view.ScaleGestureDetector.OnScaleGestureListener)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsScaleGestureDetector_OnScaleGestureListener,
] ScaleGestureDetector::new(
  context : T0,
  listener : T1,
) -> ScaleGestureDetector {
  let args = m_scale_gesture_detector__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener
    .as_scale_gesture_detector_on_scale_gesture_listener()
    .as_jobject()
  args.set_obj(1, held1)
  let made = m_scale_gesture_detector__new.invoke_new(args)
  m_scale_gesture_detector__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ScaleGestureDetector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScaleGestureDetector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scale_gesture_detector__new_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"<init>", b"(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Creates a ScaleGestureDetector with the supplied listener.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#ScaleGestureDetector(android.content.Context,%20android.view.ScaleGestureDetector.OnScaleGestureListener,%20android.os.Handler)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsScaleGestureDetector_OnScaleGestureListener,
  T2 : @AndroidOs.IsHandler,
] ScaleGestureDetector::new_handler(
  context : T0,
  listener : T1,
  handler : T2?,
) -> ScaleGestureDetector {
  let args = m_scale_gesture_detector__new_handler.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener
    .as_scale_gesture_detector_on_scale_gesture_listener()
    .as_jobject()
  args.set_obj(1, held1)
  let held2 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  args.set_obj(2, held2)
  let made = m_scale_gesture_detector__new_handler.invoke_new(args)
  m_scale_gesture_detector__new_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ScaleGestureDetector::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScaleGestureDetector::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_scale_gesture_detector__on_touch_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"onTouchEvent", b"(Landroid/view/MotionEvent;)Z",
  false,
)

///|
/// Accepts MotionEvents and dispatches events to a `OnScaleGestureListener` when appropriate.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#onTouchEvent(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] ScaleGestureDetector::on_touch_event(
  self : ScaleGestureDetector,
  event : T,
) -> Bool {
  let value = m_scale_gesture_detector__on_touch_event.invoke_bool_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_scale_gesture_detector__previous_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"getPreviousSpan", b"()F", false,
)

///|
/// Return the previous average distance between each of the pointers forming the gesture in progress through the focal point.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#getPreviousSpan()>
pub fn ScaleGestureDetector::previous_span(
  self : ScaleGestureDetector,
) -> Float {
  let value = m_scale_gesture_detector__previous_span.invoke_f32_0(self.0)
  value
}

///|
let m_scale_gesture_detector__previous_span_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"getPreviousSpanX", b"()F", false,
)

///|
/// Return the previous average X distance between each of the pointers forming the gesture in progress through the focal point.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#getPreviousSpanX()>
pub fn ScaleGestureDetector::previous_span_x(
  self : ScaleGestureDetector,
) -> Float {
  let value = m_scale_gesture_detector__previous_span_x.invoke_f32_0(self.0)
  value
}

///|
let m_scale_gesture_detector__previous_span_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"getPreviousSpanY", b"()F", false,
)

///|
/// Return the previous average Y distance between each of the pointers forming the gesture in progress through the focal point.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#getPreviousSpanY()>
pub fn ScaleGestureDetector::previous_span_y(
  self : ScaleGestureDetector,
) -> Float {
  let value = m_scale_gesture_detector__previous_span_y.invoke_f32_0(self.0)
  value
}

///|
let m_scale_gesture_detector__scale_factor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"getScaleFactor", b"()F", false,
)

///|
/// Return the scaling factor from the previous scale event to the current event.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#getScaleFactor()>
pub fn ScaleGestureDetector::scale_factor(self : ScaleGestureDetector) -> Float {
  let value = m_scale_gesture_detector__scale_factor.invoke_f32_0(self.0)
  value
}

///|
let m_scale_gesture_detector__set_quick_scale_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"setQuickScaleEnabled", b"(Z)V", false,
)

///|
/// Set whether the associated `OnScaleGestureListener` should receive onScale callbacks when the user performs a doubleTap followed by a swipe.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#setQuickScaleEnabled(boolean)>
pub fn ScaleGestureDetector::set_quick_scale_enabled(
  self : ScaleGestureDetector,
  scales : Bool,
) -> Unit {
  m_scale_gesture_detector__set_quick_scale_enabled.invoke_void_bool(
    self.0,
    scales,
  )
}

///|
let m_scale_gesture_detector__set_stylus_scale_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"setStylusScaleEnabled", b"(Z)V", false,
)

///|
/// Sets whether the associates `OnScaleGestureListener` should receive onScale callbacks when the user uses a stylus and presses the button.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#setStylusScaleEnabled(boolean)>
pub fn ScaleGestureDetector::set_stylus_scale_enabled(
  self : ScaleGestureDetector,
  scales : Bool,
) -> Unit {
  m_scale_gesture_detector__set_stylus_scale_enabled.invoke_void_bool(
    self.0,
    scales,
  )
}

///|
let m_scale_gesture_detector__time_delta : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector", b"getTimeDelta", b"()J", false,
)

///|
/// Return the time difference in milliseconds between the previous accepted scaling event and the current scaling event.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector#getTimeDelta()>
pub fn ScaleGestureDetector::time_delta(self : ScaleGestureDetector) -> Int64 {
  let value = m_scale_gesture_detector__time_delta.invoke_i64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ScaleGestureDetector::cast(
  obj : T,
) -> ScaleGestureDetector? {
  @JniRuntime.cast(obj.as_jobject())
}
