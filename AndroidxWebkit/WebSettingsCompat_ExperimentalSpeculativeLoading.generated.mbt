///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat.ExperimentalSpeculativeLoading>
/// java: androidx.webkit.WebSettingsCompat$ExperimentalSpeculativeLoading
pub struct WebSettingsCompat_ExperimentalSpeculativeLoading(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_ExperimentalSpeculativeLoading with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_ExperimentalSpeculativeLoading with fn from_jobject(
  obj,
) {
  WebSettingsCompat_ExperimentalSpeculativeLoading(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_ExperimentalSpeculativeLoading with fn static_class_name() {
  Some(b"androidx/webkit/WebSettingsCompat$ExperimentalSpeculativeLoading")
}

///|
pub impl Eq for WebSettingsCompat_ExperimentalSpeculativeLoading with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WebSettingsCompat_ExperimentalSpeculativeLoading with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebSettingsCompat_ExperimentalSpeculativeLoading with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebSettingsCompat_ExperimentalSpeculativeLoading with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebSettingsCompat_ExperimentalSpeculativeLoading with Eq::{
  equal,
  not_equal,
}

///|
pub extend WebSettingsCompat_ExperimentalSpeculativeLoading with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WebSettingsCompat_ExperimentalSpeculativeLoading with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WebSettingsCompat_ExperimentalSpeculativeLoading with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebSettingsCompat_ExperimentalSpeculativeLoading",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebSettingsCompat_ExperimentalSpeculativeLoading with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWebSettingsCompat_ExperimentalSpeculativeLoading {
  fn as_web_settings_compat_experimental_speculative_loading(Self) -> WebSettingsCompat_ExperimentalSpeculativeLoading
}

///|
pub impl IsWebSettingsCompat_ExperimentalSpeculativeLoading for WebSettingsCompat_ExperimentalSpeculativeLoading with fn as_web_settings_compat_experimental_speculative_loading(
  self,
) {
  self
}

///|
pub extend WebSettingsCompat_ExperimentalSpeculativeLoading with IsWebSettingsCompat_ExperimentalSpeculativeLoading::{
  as_web_settings_compat_experimental_speculative_loading,
}

///|
pub impl @JavaLang.IsObject for WebSettingsCompat_ExperimentalSpeculativeLoading with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebSettingsCompat_ExperimentalSpeculativeLoading with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebSettingsCompat_ExperimentalSpeculativeLoading with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebSettingsCompat_ExperimentalSpeculativeLoading with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebSettingsCompat_ExperimentalSpeculativeLoading::cast(
  obj : T,
) -> WebSettingsCompat_ExperimentalSpeculativeLoading? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebSettingsCompat$ExperimentalSpeculativeLoading.annotationType`.
pub fn WebSettingsCompat_ExperimentalSpeculativeLoading::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebSettingsCompat_ExperimentalSpeculativeLoading raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebSettingsCompat$ExperimentalSpeculativeLoading"],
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
  WebSettingsCompat_ExperimentalSpeculativeLoading::from_jobject(__proxy)
}
