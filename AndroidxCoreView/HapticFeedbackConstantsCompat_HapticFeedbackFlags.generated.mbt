///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/HapticFeedbackConstantsCompat.HapticFeedbackFlags>
/// java: androidx.core.view.HapticFeedbackConstantsCompat$HapticFeedbackFlags
pub struct HapticFeedbackConstantsCompat_HapticFeedbackFlags(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for HapticFeedbackConstantsCompat_HapticFeedbackFlags with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HapticFeedbackConstantsCompat_HapticFeedbackFlags with fn from_jobject(
  obj,
) {
  HapticFeedbackConstantsCompat_HapticFeedbackFlags(obj)
}

///|
pub impl @JniRuntime.JavaObject for HapticFeedbackConstantsCompat_HapticFeedbackFlags with fn static_class_name() {
  Some(b"androidx/core/view/HapticFeedbackConstantsCompat$HapticFeedbackFlags")
}

///|
pub impl Eq for HapticFeedbackConstantsCompat_HapticFeedbackFlags with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for HapticFeedbackConstantsCompat_HapticFeedbackFlags with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HapticFeedbackConstantsCompat_HapticFeedbackFlags with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackFlags with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackFlags with Eq::{
  equal,
  not_equal,
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackFlags with Hash::{
  hash_combine,
  hash,
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackFlags with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for HapticFeedbackConstantsCompat_HapticFeedbackFlags with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "HapticFeedbackConstantsCompat_HapticFeedbackFlags",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackFlags with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsHapticFeedbackConstantsCompat_HapticFeedbackFlags {
  fn as_haptic_feedback_constants_compat_haptic_feedback_flags(Self) -> HapticFeedbackConstantsCompat_HapticFeedbackFlags
}

///|
pub impl IsHapticFeedbackConstantsCompat_HapticFeedbackFlags for HapticFeedbackConstantsCompat_HapticFeedbackFlags with fn as_haptic_feedback_constants_compat_haptic_feedback_flags(
  self,
) {
  self
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackFlags with IsHapticFeedbackConstantsCompat_HapticFeedbackFlags::{
  as_haptic_feedback_constants_compat_haptic_feedback_flags,
}

///|
pub impl @JavaLang.IsObject for HapticFeedbackConstantsCompat_HapticFeedbackFlags with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackFlags with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for HapticFeedbackConstantsCompat_HapticFeedbackFlags with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend HapticFeedbackConstantsCompat_HapticFeedbackFlags with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] HapticFeedbackConstantsCompat_HapticFeedbackFlags::cast(
  obj : T,
) -> HapticFeedbackConstantsCompat_HapticFeedbackFlags? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.HapticFeedbackConstantsCompat$HapticFeedbackFlags.annotationType`.
pub fn HapticFeedbackConstantsCompat_HapticFeedbackFlags::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> HapticFeedbackConstantsCompat_HapticFeedbackFlags raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/HapticFeedbackConstantsCompat$HapticFeedbackFlags"],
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
  HapticFeedbackConstantsCompat_HapticFeedbackFlags::from_jobject(__proxy)
}
