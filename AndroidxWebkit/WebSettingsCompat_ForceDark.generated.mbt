///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat.ForceDark>
/// java: androidx.webkit.WebSettingsCompat$ForceDark
pub struct WebSettingsCompat_ForceDark(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_ForceDark with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_ForceDark with fn from_jobject(
  obj,
) {
  WebSettingsCompat_ForceDark(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_ForceDark with fn static_class_name() {
  Some(b"androidx/webkit/WebSettingsCompat$ForceDark")
}

///|
pub impl Eq for WebSettingsCompat_ForceDark with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebSettingsCompat_ForceDark with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebSettingsCompat_ForceDark with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebSettingsCompat_ForceDark with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebSettingsCompat_ForceDark with Eq::{equal, not_equal}

///|
pub extend WebSettingsCompat_ForceDark with Hash::{hash_combine, hash}

///|
pub extend WebSettingsCompat_ForceDark with Show::{output, to_string}

///|
pub impl @debug.Debug for WebSettingsCompat_ForceDark with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebSettingsCompat_ForceDark",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebSettingsCompat_ForceDark with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebSettingsCompat_ForceDark {
  fn as_web_settings_compat_force_dark(Self) -> WebSettingsCompat_ForceDark
}

///|
pub impl IsWebSettingsCompat_ForceDark for WebSettingsCompat_ForceDark with fn as_web_settings_compat_force_dark(
  self,
) {
  self
}

///|
pub extend WebSettingsCompat_ForceDark with IsWebSettingsCompat_ForceDark::{
  as_web_settings_compat_force_dark,
}

///|
pub impl @JavaLang.IsObject for WebSettingsCompat_ForceDark with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebSettingsCompat_ForceDark with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebSettingsCompat_ForceDark with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebSettingsCompat_ForceDark with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebSettingsCompat_ForceDark::cast(
  obj : T,
) -> WebSettingsCompat_ForceDark? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebSettingsCompat$ForceDark.annotationType`.
pub fn WebSettingsCompat_ForceDark::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebSettingsCompat_ForceDark raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebSettingsCompat$ForceDark"],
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
  WebSettingsCompat_ForceDark::from_jobject(__proxy)
}
