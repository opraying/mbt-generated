///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat.Source>
/// java: androidx.core.view.ContentInfoCompat$Source
pub struct ContentInfoCompat_Source(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentInfoCompat_Source with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentInfoCompat_Source with fn from_jobject(
  obj,
) {
  ContentInfoCompat_Source(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentInfoCompat_Source with fn static_class_name() {
  Some(b"androidx/core/view/ContentInfoCompat$Source")
}

///|
pub impl Eq for ContentInfoCompat_Source with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentInfoCompat_Source with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentInfoCompat_Source with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentInfoCompat_Source with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentInfoCompat_Source with Eq::{equal, not_equal}

///|
pub extend ContentInfoCompat_Source with Hash::{hash_combine, hash}

///|
pub extend ContentInfoCompat_Source with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentInfoCompat_Source with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentInfoCompat_Source",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentInfoCompat_Source with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentInfoCompat_Source {
  fn as_content_info_compat_source(Self) -> ContentInfoCompat_Source
}

///|
pub impl IsContentInfoCompat_Source for ContentInfoCompat_Source with fn as_content_info_compat_source(
  self,
) {
  self
}

///|
pub extend ContentInfoCompat_Source with IsContentInfoCompat_Source::{
  as_content_info_compat_source,
}

///|
pub impl @JavaLang.IsObject for ContentInfoCompat_Source with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentInfoCompat_Source with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ContentInfoCompat_Source with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ContentInfoCompat_Source with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentInfoCompat_Source::cast(
  obj : T,
) -> ContentInfoCompat_Source? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ContentInfoCompat$Source.annotationType`.
pub fn ContentInfoCompat_Source::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ContentInfoCompat_Source raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/ContentInfoCompat$Source"],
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
  ContentInfoCompat_Source::from_jobject(__proxy)
}
