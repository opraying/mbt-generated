///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/ContentInfoCompat.Flags>
/// java: androidx.core.view.ContentInfoCompat$Flags
pub struct ContentInfoCompat_Flags(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentInfoCompat_Flags with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentInfoCompat_Flags with fn from_jobject(
  obj,
) {
  ContentInfoCompat_Flags(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentInfoCompat_Flags with fn static_class_name() {
  Some(b"androidx/core/view/ContentInfoCompat$Flags")
}

///|
pub impl Eq for ContentInfoCompat_Flags with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentInfoCompat_Flags with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentInfoCompat_Flags with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentInfoCompat_Flags with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentInfoCompat_Flags with Eq::{equal, not_equal}

///|
pub extend ContentInfoCompat_Flags with Hash::{hash_combine, hash}

///|
pub extend ContentInfoCompat_Flags with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentInfoCompat_Flags with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentInfoCompat_Flags",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentInfoCompat_Flags with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentInfoCompat_Flags {
  fn as_content_info_compat_flags(Self) -> ContentInfoCompat_Flags
}

///|
pub impl IsContentInfoCompat_Flags for ContentInfoCompat_Flags with fn as_content_info_compat_flags(
  self,
) {
  self
}

///|
pub extend ContentInfoCompat_Flags with IsContentInfoCompat_Flags::{
  as_content_info_compat_flags,
}

///|
pub impl @JavaLang.IsObject for ContentInfoCompat_Flags with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentInfoCompat_Flags with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ContentInfoCompat_Flags with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ContentInfoCompat_Flags with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ContentInfoCompat_Flags::cast(
  obj : T,
) -> ContentInfoCompat_Flags? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.view.ContentInfoCompat$Flags.annotationType`.
pub fn ContentInfoCompat_Flags::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ContentInfoCompat_Flags raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/view/ContentInfoCompat$Flags"],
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
  ContentInfoCompat_Flags::from_jobject(__proxy)
}
