///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Type.InsetsType>
/// java: androidx.core.view.WindowInsetsCompat$Type$InsetsType
pub struct WindowInsetsCompat_Type_InsetsType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Type_InsetsType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Type_InsetsType with fn from_jobject(
  obj,
) {
  WindowInsetsCompat_Type_InsetsType(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Type_InsetsType with fn static_class_name() {
  Some(b"androidx/core/view/WindowInsetsCompat$Type$InsetsType")
}

///|
pub impl Eq for WindowInsetsCompat_Type_InsetsType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsCompat_Type_InsetsType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsCompat_Type_InsetsType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsCompat_Type_InsetsType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsCompat_Type_InsetsType with Eq::{equal, not_equal}

///|
pub extend WindowInsetsCompat_Type_InsetsType with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsCompat_Type_InsetsType with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsCompat_Type_InsetsType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WindowInsetsCompat_Type_InsetsType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsCompat_Type_InsetsType with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsCompat_Type_InsetsType {
  fn as_window_insets_compat_type_insets_type(Self) -> WindowInsetsCompat_Type_InsetsType
}

///|
pub impl IsWindowInsetsCompat_Type_InsetsType for WindowInsetsCompat_Type_InsetsType with fn as_window_insets_compat_type_insets_type(
  self,
) {
  self
}

///|
pub extend WindowInsetsCompat_Type_InsetsType with IsWindowInsetsCompat_Type_InsetsType::{
  as_window_insets_compat_type_insets_type,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsCompat_Type_InsetsType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsCompat_Type_InsetsType with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WindowInsetsCompat_Type_InsetsType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WindowInsetsCompat_Type_InsetsType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsCompat_Type_InsetsType::cast(
  obj : T,
) -> WindowInsetsCompat_Type_InsetsType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.WindowInsetsCompat$Type$InsetsType.annotationType`.
pub fn WindowInsetsCompat_Type_InsetsType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WindowInsetsCompat_Type_InsetsType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/WindowInsetsCompat$Type$InsetsType"],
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
  WindowInsetsCompat_Type_InsetsType::from_jobject(__proxy)
}
