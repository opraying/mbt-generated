///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat.ForceDarkStrategy>
/// java: androidx.webkit.WebSettingsCompat$ForceDarkStrategy
pub struct WebSettingsCompat_ForceDarkStrategy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_ForceDarkStrategy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_ForceDarkStrategy with fn from_jobject(
  obj,
) {
  WebSettingsCompat_ForceDarkStrategy(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat_ForceDarkStrategy with fn static_class_name() {
  Some(b"androidx/webkit/WebSettingsCompat$ForceDarkStrategy")
}

///|
pub impl Eq for WebSettingsCompat_ForceDarkStrategy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebSettingsCompat_ForceDarkStrategy with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebSettingsCompat_ForceDarkStrategy with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebSettingsCompat_ForceDarkStrategy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebSettingsCompat_ForceDarkStrategy with Eq::{equal, not_equal}

///|
pub extend WebSettingsCompat_ForceDarkStrategy with Hash::{hash_combine, hash}

///|
pub extend WebSettingsCompat_ForceDarkStrategy with Show::{output, to_string}

///|
pub impl @debug.Debug for WebSettingsCompat_ForceDarkStrategy with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebSettingsCompat_ForceDarkStrategy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebSettingsCompat_ForceDarkStrategy with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebSettingsCompat_ForceDarkStrategy {
  fn as_web_settings_compat_force_dark_strategy(Self) -> WebSettingsCompat_ForceDarkStrategy
}

///|
pub impl IsWebSettingsCompat_ForceDarkStrategy for WebSettingsCompat_ForceDarkStrategy with fn as_web_settings_compat_force_dark_strategy(
  self,
) {
  self
}

///|
pub extend WebSettingsCompat_ForceDarkStrategy with IsWebSettingsCompat_ForceDarkStrategy::{
  as_web_settings_compat_force_dark_strategy,
}

///|
pub impl @JavaLang.IsObject for WebSettingsCompat_ForceDarkStrategy with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebSettingsCompat_ForceDarkStrategy with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for WebSettingsCompat_ForceDarkStrategy with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend WebSettingsCompat_ForceDarkStrategy with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] WebSettingsCompat_ForceDarkStrategy::cast(
  obj : T,
) -> WebSettingsCompat_ForceDarkStrategy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebSettingsCompat$ForceDarkStrategy.annotationType`.
pub fn WebSettingsCompat_ForceDarkStrategy::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> WebSettingsCompat_ForceDarkStrategy raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebSettingsCompat$ForceDarkStrategy"],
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
  WebSettingsCompat_ForceDarkStrategy::from_jobject(__proxy)
}
