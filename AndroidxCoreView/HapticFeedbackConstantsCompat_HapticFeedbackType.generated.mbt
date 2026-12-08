///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat.HapticFeedbackType>
/// java: androidx.core.view.HapticFeedbackConstantsCompat$HapticFeedbackType
pub struct HapticFeedbackConstantsCompat_HapticFeedbackType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HapticFeedbackConstantsCompat_HapticFeedbackType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HapticFeedbackConstantsCompat_HapticFeedbackType with fn from_jobject(
  obj,
) {
  HapticFeedbackConstantsCompat_HapticFeedbackType(obj)
}

///|
pub impl @JniRuntime.JavaObject for HapticFeedbackConstantsCompat_HapticFeedbackType with fn static_class_name() {
  Some(b"androidx/core/view/HapticFeedbackConstantsCompat$HapticFeedbackType")
}

///|
pub impl Eq for HapticFeedbackConstantsCompat_HapticFeedbackType with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for HapticFeedbackConstantsCompat_HapticFeedbackType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HapticFeedbackConstantsCompat_HapticFeedbackType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackType with Eq::{
  equal,
  not_equal,
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackType with Hash::{
  hash_combine,
  hash,
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackType with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for HapticFeedbackConstantsCompat_HapticFeedbackType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "HapticFeedbackConstantsCompat_HapticFeedbackType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackType with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsHapticFeedbackConstantsCompat_HapticFeedbackType {
  fn as_haptic_feedback_constants_compat_haptic_feedback_type(Self) -> HapticFeedbackConstantsCompat_HapticFeedbackType
}

///|
pub impl IsHapticFeedbackConstantsCompat_HapticFeedbackType for HapticFeedbackConstantsCompat_HapticFeedbackType with fn as_haptic_feedback_constants_compat_haptic_feedback_type(
  self,
) {
  self
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackType with IsHapticFeedbackConstantsCompat_HapticFeedbackType::{
  as_haptic_feedback_constants_compat_haptic_feedback_type,
}

///|
pub impl @JavaLang.IsObject for HapticFeedbackConstantsCompat_HapticFeedbackType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackType with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for HapticFeedbackConstantsCompat_HapticFeedbackType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] HapticFeedbackConstantsCompat_HapticFeedbackType::cast(
  obj : T,
) -> HapticFeedbackConstantsCompat_HapticFeedbackType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.HapticFeedbackConstantsCompat$HapticFeedbackType.annotationType`.
pub fn HapticFeedbackConstantsCompat_HapticFeedbackType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> HapticFeedbackConstantsCompat_HapticFeedbackType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/HapticFeedbackConstantsCompat$HapticFeedbackType"],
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
  HapticFeedbackConstantsCompat_HapticFeedbackType::from_jobject(__proxy)
}
