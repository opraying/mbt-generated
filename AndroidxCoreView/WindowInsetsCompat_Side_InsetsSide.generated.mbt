///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Side.InsetsSide>
/// java: androidx.core.view.WindowInsetsCompat$Side$InsetsSide
pub struct WindowInsetsCompat_Side_InsetsSide(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Side_InsetsSide with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Side_InsetsSide with fn from_jobject(
  obj,
) {
  WindowInsetsCompat_Side_InsetsSide(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Side_InsetsSide with fn static_class_name() {
  Some(b"androidx/core/view/WindowInsetsCompat$Side$InsetsSide")
}

///|
pub impl Eq for WindowInsetsCompat_Side_InsetsSide with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsCompat_Side_InsetsSide with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsCompat_Side_InsetsSide with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsCompat_Side_InsetsSide with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsCompat_Side_InsetsSide with Eq::{equal, not_equal}

///|
pub extend WindowInsetsCompat_Side_InsetsSide with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsCompat_Side_InsetsSide with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsCompat_Side_InsetsSide with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WindowInsetsCompat_Side_InsetsSide",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsCompat_Side_InsetsSide with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsCompat_Side_InsetsSide {
  fn as_window_insets_compat_side_insets_side(Self) -> WindowInsetsCompat_Side_InsetsSide
}

///|
pub impl IsWindowInsetsCompat_Side_InsetsSide for WindowInsetsCompat_Side_InsetsSide with fn as_window_insets_compat_side_insets_side(
  self,
) {
  self
}

///|
pub extend WindowInsetsCompat_Side_InsetsSide with IsWindowInsetsCompat_Side_InsetsSide::{
  as_window_insets_compat_side_insets_side,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsCompat_Side_InsetsSide with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsCompat_Side_InsetsSide with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WindowInsetsCompat_Side_InsetsSide with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WindowInsetsCompat_Side_InsetsSide with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsCompat_Side_InsetsSide::cast(
  obj : T,
) -> WindowInsetsCompat_Side_InsetsSide? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.WindowInsetsCompat$Side$InsetsSide.annotationType`.
pub fn WindowInsetsCompat_Side_InsetsSide::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WindowInsetsCompat_Side_InsetsSide raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/WindowInsetsCompat$Side$InsetsSide"],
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
  WindowInsetsCompat_Side_InsetsSide::from_jobject(__proxy)
}
