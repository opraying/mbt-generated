///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/LabelVisibilityMode>
/// java: com.google.android.material.bottomnavigation.LabelVisibilityMode
pub struct LabelVisibilityMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LabelVisibilityMode with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LabelVisibilityMode with fn from_jobject(
  obj,
) {
  LabelVisibilityMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for LabelVisibilityMode with fn static_class_name() {
  Some(b"com/google/android/material/bottomnavigation/LabelVisibilityMode")
}

///|
pub impl Eq for LabelVisibilityMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LabelVisibilityMode with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LabelVisibilityMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LabelVisibilityMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LabelVisibilityMode with Eq::{equal, not_equal}

///|
pub extend LabelVisibilityMode with Hash::{hash_combine, hash}

///|
pub extend LabelVisibilityMode with Show::{output, to_string}

///|
pub impl @debug.Debug for LabelVisibilityMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LabelVisibilityMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LabelVisibilityMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsLabelVisibilityMode {
  fn as_label_visibility_mode(Self) -> LabelVisibilityMode
}

///|
pub impl IsLabelVisibilityMode for LabelVisibilityMode with fn as_label_visibility_mode(
  self,
) {
  self
}

///|
pub extend LabelVisibilityMode with IsLabelVisibilityMode::{
  as_label_visibility_mode,
}

///|
pub impl @JavaLang.IsObject for LabelVisibilityMode with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LabelVisibilityMode with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LabelVisibilityMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LabelVisibilityMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/LabelVisibilityMode#LABEL_VISIBILITY_AUTO>
pub const LabelVisibilityMode_LABEL_VISIBILITY_AUTO : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/LabelVisibilityMode#LABEL_VISIBILITY_LABELED>
pub const LabelVisibilityMode_LABEL_VISIBILITY_LABELED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/LabelVisibilityMode#LABEL_VISIBILITY_SELECTED>
pub const LabelVisibilityMode_LABEL_VISIBILITY_SELECTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/com/google/android/material/bottomnavigation/LabelVisibilityMode#LABEL_VISIBILITY_UNLABELED>
pub const LabelVisibilityMode_LABEL_VISIBILITY_UNLABELED : Int32 = 2

///|
pub fn[T : @JniRuntime.JavaObject] LabelVisibilityMode::cast(
  obj : T,
) -> LabelVisibilityMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `com.google.android.material.bottomnavigation.LabelVisibilityMode.annotationType`.
pub fn LabelVisibilityMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LabelVisibilityMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"com/google/android/material/bottomnavigation/LabelVisibilityMode"],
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
  LabelVisibilityMode::from_jobject(__proxy)
}
