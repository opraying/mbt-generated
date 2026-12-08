///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/VelocityTrackerCompat.VelocityTrackableMotionEventAxis>
/// java: androidx.core.view.VelocityTrackerCompat$VelocityTrackableMotionEventAxis
pub struct VelocityTrackerCompat_VelocityTrackableMotionEventAxis(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for VelocityTrackerCompat_VelocityTrackableMotionEventAxis with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VelocityTrackerCompat_VelocityTrackableMotionEventAxis with fn from_jobject(
  obj,
) {
  VelocityTrackerCompat_VelocityTrackableMotionEventAxis(obj)
}

///|
pub impl @JniRuntime.JavaObject for VelocityTrackerCompat_VelocityTrackableMotionEventAxis with fn static_class_name() {
  Some(
    b"androidx/core/view/VelocityTrackerCompat$VelocityTrackableMotionEventAxis",
  )
}

///|
pub impl Eq for VelocityTrackerCompat_VelocityTrackableMotionEventAxis with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for VelocityTrackerCompat_VelocityTrackableMotionEventAxis with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VelocityTrackerCompat_VelocityTrackableMotionEventAxis with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VelocityTrackerCompat_VelocityTrackableMotionEventAxis with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VelocityTrackerCompat_VelocityTrackableMotionEventAxis with Eq::{
  equal,
  not_equal,
}

///|
pub extend VelocityTrackerCompat_VelocityTrackableMotionEventAxis with Hash::{
  hash_combine,
  hash,
}

///|
pub extend VelocityTrackerCompat_VelocityTrackableMotionEventAxis with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for VelocityTrackerCompat_VelocityTrackableMotionEventAxis with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "VelocityTrackerCompat_VelocityTrackableMotionEventAxis",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VelocityTrackerCompat_VelocityTrackableMotionEventAxis with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsVelocityTrackerCompat_VelocityTrackableMotionEventAxis {
  fn as_velocity_tracker_compat_velocity_trackable_motion_event_axis(Self) -> VelocityTrackerCompat_VelocityTrackableMotionEventAxis
}

///|
pub impl IsVelocityTrackerCompat_VelocityTrackableMotionEventAxis for VelocityTrackerCompat_VelocityTrackableMotionEventAxis with fn as_velocity_tracker_compat_velocity_trackable_motion_event_axis(
  self,
) {
  self
}

///|
pub extend VelocityTrackerCompat_VelocityTrackableMotionEventAxis with IsVelocityTrackerCompat_VelocityTrackableMotionEventAxis::{
  as_velocity_tracker_compat_velocity_trackable_motion_event_axis,
}

///|
pub impl @JavaLang.IsObject for VelocityTrackerCompat_VelocityTrackableMotionEventAxis with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VelocityTrackerCompat_VelocityTrackableMotionEventAxis with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for VelocityTrackerCompat_VelocityTrackableMotionEventAxis with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend VelocityTrackerCompat_VelocityTrackableMotionEventAxis with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] VelocityTrackerCompat_VelocityTrackableMotionEventAxis::cast(
  obj : T,
) -> VelocityTrackerCompat_VelocityTrackableMotionEventAxis? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.VelocityTrackerCompat$VelocityTrackableMotionEventAxis.annotationType`.
pub fn VelocityTrackerCompat_VelocityTrackableMotionEventAxis::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> VelocityTrackerCompat_VelocityTrackableMotionEventAxis raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/core/view/VelocityTrackerCompat$VelocityTrackableMotionEventAxis",
    ],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  VelocityTrackerCompat_VelocityTrackableMotionEventAxis::from_jobject(__proxy)
}
