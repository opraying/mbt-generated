///|
/// A convenience class to extend when you only want to listen for a subset of scaling-related events.
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector.SimpleOnScaleGestureListener>
/// java: android.view.ScaleGestureDetector$SimpleOnScaleGestureListener
pub struct ScaleGestureDetector_SimpleOnScaleGestureListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ScaleGestureDetector_SimpleOnScaleGestureListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScaleGestureDetector_SimpleOnScaleGestureListener with fn from_jobject(
  obj,
) {
  ScaleGestureDetector_SimpleOnScaleGestureListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScaleGestureDetector_SimpleOnScaleGestureListener with fn static_class_name() {
  Some(b"android/view/ScaleGestureDetector$SimpleOnScaleGestureListener")
}

///|
pub impl Eq for ScaleGestureDetector_SimpleOnScaleGestureListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ScaleGestureDetector_SimpleOnScaleGestureListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScaleGestureDetector_SimpleOnScaleGestureListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScaleGestureDetector_SimpleOnScaleGestureListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScaleGestureDetector_SimpleOnScaleGestureListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend ScaleGestureDetector_SimpleOnScaleGestureListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ScaleGestureDetector_SimpleOnScaleGestureListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ScaleGestureDetector_SimpleOnScaleGestureListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ScaleGestureDetector_SimpleOnScaleGestureListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScaleGestureDetector_SimpleOnScaleGestureListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsScaleGestureDetector_SimpleOnScaleGestureListener {
  fn as_scale_gesture_detector_simple_on_scale_gesture_listener(Self) -> ScaleGestureDetector_SimpleOnScaleGestureListener
}

///|
pub impl IsScaleGestureDetector_SimpleOnScaleGestureListener for ScaleGestureDetector_SimpleOnScaleGestureListener with fn as_scale_gesture_detector_simple_on_scale_gesture_listener(
  self,
) {
  self
}

///|
pub extend ScaleGestureDetector_SimpleOnScaleGestureListener with IsScaleGestureDetector_SimpleOnScaleGestureListener::{
  as_scale_gesture_detector_simple_on_scale_gesture_listener,
}

///|
pub impl IsScaleGestureDetector_OnScaleGestureListener for ScaleGestureDetector_SimpleOnScaleGestureListener with fn as_scale_gesture_detector_on_scale_gesture_listener(
  self,
) {
  ScaleGestureDetector_OnScaleGestureListener::from_jobject(self.0)
}

///|
pub extend ScaleGestureDetector_SimpleOnScaleGestureListener with IsScaleGestureDetector_OnScaleGestureListener::{
  as_scale_gesture_detector_on_scale_gesture_listener,
}

///|
pub impl @JavaLang.IsObject for ScaleGestureDetector_SimpleOnScaleGestureListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScaleGestureDetector_SimpleOnScaleGestureListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_scale_gesture_detector_simple_on_scale_gesture_listener__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector$SimpleOnScaleGestureListener", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector.SimpleOnScaleGestureListener#SimpleOnScaleGestureListener()>
pub fn ScaleGestureDetector_SimpleOnScaleGestureListener::new() -> ScaleGestureDetector_SimpleOnScaleGestureListener {
  let made = m_scale_gesture_detector_simple_on_scale_gesture_listener__new.invoke_new_0()
  match made {
    Some(obj) =>
      ScaleGestureDetector_SimpleOnScaleGestureListener::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ScaleGestureDetector_SimpleOnScaleGestureListener::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_scale_gesture_detector_simple_on_scale_gesture_listener__on_scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector$SimpleOnScaleGestureListener", b"onScale",
  b"(Landroid/view/ScaleGestureDetector;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector.SimpleOnScaleGestureListener#onScale(android.view.ScaleGestureDetector)>
pub fn[T : IsScaleGestureDetector] ScaleGestureDetector_SimpleOnScaleGestureListener::on_scale(
  self : ScaleGestureDetector_SimpleOnScaleGestureListener,
  detector : T,
) -> Bool {
  let value = m_scale_gesture_detector_simple_on_scale_gesture_listener__on_scale.invoke_bool_obj(
    self.0,
    detector.as_scale_gesture_detector().as_jobject(),
  )
  value
}

///|
let m_scale_gesture_detector_simple_on_scale_gesture_listener__on_scale_begin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector$SimpleOnScaleGestureListener", b"onScaleBegin",
  b"(Landroid/view/ScaleGestureDetector;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector.SimpleOnScaleGestureListener#onScaleBegin(android.view.ScaleGestureDetector)>
pub fn[T : IsScaleGestureDetector] ScaleGestureDetector_SimpleOnScaleGestureListener::on_scale_begin(
  self : ScaleGestureDetector_SimpleOnScaleGestureListener,
  detector : T,
) -> Bool {
  let value = m_scale_gesture_detector_simple_on_scale_gesture_listener__on_scale_begin.invoke_bool_obj(
    self.0,
    detector.as_scale_gesture_detector().as_jobject(),
  )
  value
}

///|
let m_scale_gesture_detector_simple_on_scale_gesture_listener__on_scale_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ScaleGestureDetector$SimpleOnScaleGestureListener", b"onScaleEnd",
  b"(Landroid/view/ScaleGestureDetector;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ScaleGestureDetector.SimpleOnScaleGestureListener#onScaleEnd(android.view.ScaleGestureDetector)>
pub fn[T : IsScaleGestureDetector] ScaleGestureDetector_SimpleOnScaleGestureListener::on_scale_end(
  self : ScaleGestureDetector_SimpleOnScaleGestureListener,
  detector : T,
) -> Unit {
  m_scale_gesture_detector_simple_on_scale_gesture_listener__on_scale_end.invoke_void_obj(
    self.0,
    detector.as_scale_gesture_detector().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ScaleGestureDetector_SimpleOnScaleGestureListener::cast(
  obj : T,
) -> ScaleGestureDetector_SimpleOnScaleGestureListener? {
  @JniRuntime.cast(obj.as_jobject())
}
