///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat.ExperimentalBackForwardCacheSettings>
/// java: androidx.webkit.WebSettingsCompat$ExperimentalBackForwardCacheSettings
pub struct WebSettingsCompat_ExperimentalBackForwardCacheSettings(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_ExperimentalBackForwardCacheSettings with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_ExperimentalBackForwardCacheSettings with fn from_jobject(
  obj,
) {
  WebSettingsCompat_ExperimentalBackForwardCacheSettings(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_ExperimentalBackForwardCacheSettings with fn static_class_name() {
  Some(
    b"androidx/webkit/WebSettingsCompat$ExperimentalBackForwardCacheSettings",
  )
}

///|
pub impl Eq for WebSettingsCompat_ExperimentalBackForwardCacheSettings with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WebSettingsCompat_ExperimentalBackForwardCacheSettings with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebSettingsCompat_ExperimentalBackForwardCacheSettings with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebSettingsCompat_ExperimentalBackForwardCacheSettings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebSettingsCompat_ExperimentalBackForwardCacheSettings with Eq::{
  equal,
  not_equal,
}

///|
pub extend WebSettingsCompat_ExperimentalBackForwardCacheSettings with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WebSettingsCompat_ExperimentalBackForwardCacheSettings with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WebSettingsCompat_ExperimentalBackForwardCacheSettings with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebSettingsCompat_ExperimentalBackForwardCacheSettings",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebSettingsCompat_ExperimentalBackForwardCacheSettings with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWebSettingsCompat_ExperimentalBackForwardCacheSettings {
  fn as_web_settings_compat_experimental_back_forward_cache_settings(Self) -> WebSettingsCompat_ExperimentalBackForwardCacheSettings
}

///|
pub impl IsWebSettingsCompat_ExperimentalBackForwardCacheSettings for WebSettingsCompat_ExperimentalBackForwardCacheSettings with fn as_web_settings_compat_experimental_back_forward_cache_settings(
  self,
) {
  self
}

///|
pub extend WebSettingsCompat_ExperimentalBackForwardCacheSettings with IsWebSettingsCompat_ExperimentalBackForwardCacheSettings::{
  as_web_settings_compat_experimental_back_forward_cache_settings,
}

///|
pub impl @JavaLang.IsObject for WebSettingsCompat_ExperimentalBackForwardCacheSettings with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebSettingsCompat_ExperimentalBackForwardCacheSettings with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebSettingsCompat_ExperimentalBackForwardCacheSettings with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebSettingsCompat_ExperimentalBackForwardCacheSettings with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebSettingsCompat_ExperimentalBackForwardCacheSettings::cast(
  obj : T,
) -> WebSettingsCompat_ExperimentalBackForwardCacheSettings? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebSettingsCompat$ExperimentalBackForwardCacheSettings.annotationType`.
pub fn WebSettingsCompat_ExperimentalBackForwardCacheSettings::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebSettingsCompat_ExperimentalBackForwardCacheSettings raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebSettingsCompat$ExperimentalBackForwardCacheSettings"],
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
  WebSettingsCompat_ExperimentalBackForwardCacheSettings::from_jobject(__proxy)
}
