///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/LinearLayoutCompat.OrientationMode>
/// java: androidx.appcompat.widget.LinearLayoutCompat$OrientationMode
pub struct LinearLayoutCompat_OrientationMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinearLayoutCompat_OrientationMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinearLayoutCompat_OrientationMode with fn from_jobject(
  obj,
) {
  LinearLayoutCompat_OrientationMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinearLayoutCompat_OrientationMode with fn static_class_name() {
  Some(b"androidx/appcompat/widget/LinearLayoutCompat$OrientationMode")
}

///|
pub impl Eq for LinearLayoutCompat_OrientationMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinearLayoutCompat_OrientationMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinearLayoutCompat_OrientationMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinearLayoutCompat_OrientationMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinearLayoutCompat_OrientationMode with Eq::{equal, not_equal}

///|
pub extend LinearLayoutCompat_OrientationMode with Hash::{hash_combine, hash}

///|
pub extend LinearLayoutCompat_OrientationMode with Show::{output, to_string}

///|
pub impl @debug.Debug for LinearLayoutCompat_OrientationMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LinearLayoutCompat_OrientationMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinearLayoutCompat_OrientationMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinearLayoutCompat_OrientationMode {
  fn as_linear_layout_compat_orientation_mode(Self) -> LinearLayoutCompat_OrientationMode
}

///|
pub impl IsLinearLayoutCompat_OrientationMode for LinearLayoutCompat_OrientationMode with fn as_linear_layout_compat_orientation_mode(
  self,
) {
  self
}

///|
pub extend LinearLayoutCompat_OrientationMode with IsLinearLayoutCompat_OrientationMode::{
  as_linear_layout_compat_orientation_mode,
}

///|
pub impl @JavaLang.IsObject for LinearLayoutCompat_OrientationMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinearLayoutCompat_OrientationMode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LinearLayoutCompat_OrientationMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LinearLayoutCompat_OrientationMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LinearLayoutCompat_OrientationMode::cast(
  obj : T,
) -> LinearLayoutCompat_OrientationMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.LinearLayoutCompat$OrientationMode.annotationType`.
pub fn LinearLayoutCompat_OrientationMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LinearLayoutCompat_OrientationMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/LinearLayoutCompat$OrientationMode"],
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
  LinearLayoutCompat_OrientationMode::from_jobject(__proxy)
}
