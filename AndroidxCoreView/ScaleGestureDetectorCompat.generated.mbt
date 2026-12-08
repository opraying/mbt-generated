///|
/// Helper for accessing features in `ScaleGestureDetector`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScaleGestureDetectorCompat>
/// java: androidx.core.view.ScaleGestureDetectorCompat
pub struct ScaleGestureDetectorCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScaleGestureDetectorCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScaleGestureDetectorCompat with fn from_jobject(
  obj,
) {
  ScaleGestureDetectorCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScaleGestureDetectorCompat with fn static_class_name() {
  Some(b"androidx/core/view/ScaleGestureDetectorCompat")
}

///|
pub impl Eq for ScaleGestureDetectorCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScaleGestureDetectorCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScaleGestureDetectorCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScaleGestureDetectorCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScaleGestureDetectorCompat with Eq::{equal, not_equal}

///|
pub extend ScaleGestureDetectorCompat with Hash::{hash_combine, hash}

///|
pub extend ScaleGestureDetectorCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ScaleGestureDetectorCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScaleGestureDetectorCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScaleGestureDetectorCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsScaleGestureDetectorCompat {
  fn as_scale_gesture_detector_compat(Self) -> ScaleGestureDetectorCompat
}

///|
pub impl IsScaleGestureDetectorCompat for ScaleGestureDetectorCompat with fn as_scale_gesture_detector_compat(
  self,
) {
  self
}

///|
pub extend ScaleGestureDetectorCompat with IsScaleGestureDetectorCompat::{
  as_scale_gesture_detector_compat,
}

///|
pub impl @JavaLang.IsObject for ScaleGestureDetectorCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScaleGestureDetectorCompat with @JavaLang.IsObject::{as_object}

///|
let m_scale_gesture_detector_compat__is_quick_scale_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ScaleGestureDetectorCompat", b"isQuickScaleEnabled", b"(Landroid/view/ScaleGestureDetector;)Z",
  true,
)

///|
/// Returns whether the quick scale gesture, in which the user performs a double tap followed by a swipe, should perform scaling.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScaleGestureDetectorCompat#isQuickScaleEnabled(android.view.ScaleGestureDetector)>
pub fn[T : @AndroidView.IsScaleGestureDetector] ScaleGestureDetectorCompat::is_quick_scale_enabled(
  scale_gesture_detector : T,
) -> Bool {
  let value = m_scale_gesture_detector_compat__is_quick_scale_enabled.invoke_static_bool_obj(
    scale_gesture_detector.as_scale_gesture_detector().as_jobject(),
  )
  value
}

///|
let m_scale_gesture_detector_compat__is_quick_scale_enabled_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ScaleGestureDetectorCompat", b"isQuickScaleEnabled", b"(Ljava/lang/Object;)Z",
  true,
)

///|
/// Returns whether the quick scale gesture, in which the user performs a double tap followed by a swipe, should perform scaling.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScaleGestureDetectorCompat#isQuickScaleEnabled(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ScaleGestureDetectorCompat::is_quick_scale_enabled_object(
  scale_gesture_detector : T,
) -> Bool {
  let value = m_scale_gesture_detector_compat__is_quick_scale_enabled_object.invoke_static_bool_obj(
    scale_gesture_detector.as_object().as_jobject(),
  )
  value
}

///|
let m_scale_gesture_detector_compat__set_quick_scale_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ScaleGestureDetectorCompat", b"setQuickScaleEnabled", b"(Landroid/view/ScaleGestureDetector;Z)V",
  true,
)

///|
/// Sets whether the associated `ScaleGestureDetector.OnScaleGestureListener` should receive onScale callbacks when the user performs a doubleTap followed by a swipe.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScaleGestureDetectorCompat#setQuickScaleEnabled(android.view.ScaleGestureDetector,%20boolean)>
pub fn[T : @AndroidView.IsScaleGestureDetector] ScaleGestureDetectorCompat::set_quick_scale_enabled(
  scale_gesture_detector : T,
  enabled : Bool,
) -> Unit {
  let args = m_scale_gesture_detector_compat__set_quick_scale_enabled.borrow_args(
    2,
  )
  let held0 = scale_gesture_detector.as_scale_gesture_detector().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_scale_gesture_detector_compat__set_quick_scale_enabled.invoke_static_void(
    args,
  )
  m_scale_gesture_detector_compat__set_quick_scale_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_scale_gesture_detector_compat__set_quick_scale_enabled_object_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/ScaleGestureDetectorCompat", b"setQuickScaleEnabled", b"(Ljava/lang/Object;Z)V",
  true,
)

///|
/// Sets whether the associated `ScaleGestureDetector.OnScaleGestureListener` should receive onScale callbacks when the user performs a doubleTap followed by a swipe.
/// Docs: <https://developer.android.com/reference/androidx/core/view/ScaleGestureDetectorCompat#setQuickScaleEnabled(java.lang.Object,%20boolean)>
pub fn[T : @JavaLang.IsObject] ScaleGestureDetectorCompat::set_quick_scale_enabled_object_bool(
  scale_gesture_detector : T,
  enabled : Bool,
) -> Unit {
  let args = m_scale_gesture_detector_compat__set_quick_scale_enabled_object_bool.borrow_args(
    2,
  )
  let held0 = scale_gesture_detector.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_scale_gesture_detector_compat__set_quick_scale_enabled_object_bool.invoke_static_void(
    args,
  )
  m_scale_gesture_detector_compat__set_quick_scale_enabled_object_bool.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ScaleGestureDetectorCompat::cast(
  obj : T,
) -> ScaleGestureDetectorCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
