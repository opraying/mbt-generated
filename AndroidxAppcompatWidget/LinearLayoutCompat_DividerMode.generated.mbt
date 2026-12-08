///|
/// Docs: <https://developer.android.com/reference/androidx/appcompat/widget/LinearLayoutCompat.DividerMode>
/// java: androidx.appcompat.widget.LinearLayoutCompat$DividerMode
pub struct LinearLayoutCompat_DividerMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinearLayoutCompat_DividerMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinearLayoutCompat_DividerMode with fn from_jobject(
  obj,
) {
  LinearLayoutCompat_DividerMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinearLayoutCompat_DividerMode with fn static_class_name() {
  Some(b"androidx/appcompat/widget/LinearLayoutCompat$DividerMode")
}

///|
pub impl Eq for LinearLayoutCompat_DividerMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinearLayoutCompat_DividerMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinearLayoutCompat_DividerMode with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinearLayoutCompat_DividerMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinearLayoutCompat_DividerMode with Eq::{equal, not_equal}

///|
pub extend LinearLayoutCompat_DividerMode with Hash::{hash_combine, hash}

///|
pub extend LinearLayoutCompat_DividerMode with Show::{output, to_string}

///|
pub impl @debug.Debug for LinearLayoutCompat_DividerMode with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LinearLayoutCompat_DividerMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinearLayoutCompat_DividerMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinearLayoutCompat_DividerMode {
  fn as_linear_layout_compat_divider_mode(Self) -> LinearLayoutCompat_DividerMode
}

///|
pub impl IsLinearLayoutCompat_DividerMode for LinearLayoutCompat_DividerMode with fn as_linear_layout_compat_divider_mode(
  self,
) {
  self
}

///|
pub extend LinearLayoutCompat_DividerMode with IsLinearLayoutCompat_DividerMode::{
  as_linear_layout_compat_divider_mode,
}

///|
pub impl @JavaLang.IsObject for LinearLayoutCompat_DividerMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinearLayoutCompat_DividerMode with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for LinearLayoutCompat_DividerMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend LinearLayoutCompat_DividerMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] LinearLayoutCompat_DividerMode::cast(
  obj : T,
) -> LinearLayoutCompat_DividerMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.appcompat.widget.LinearLayoutCompat$DividerMode.annotationType`.
pub fn LinearLayoutCompat_DividerMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> LinearLayoutCompat_DividerMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/appcompat/widget/LinearLayoutCompat$DividerMode"],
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
  LinearLayoutCompat_DividerMode::from_jobject(__proxy)
}
