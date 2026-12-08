///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.ProxyScheme>
/// java: androidx.webkit.ProxyConfig$ProxyScheme
pub struct ProxyConfig_ProxyScheme(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProxyConfig_ProxyScheme with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProxyConfig_ProxyScheme with fn from_jobject(
  obj,
) {
  ProxyConfig_ProxyScheme(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProxyConfig_ProxyScheme with fn static_class_name() {
  Some(b"androidx/webkit/ProxyConfig$ProxyScheme")
}

///|
pub impl Eq for ProxyConfig_ProxyScheme with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProxyConfig_ProxyScheme with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProxyConfig_ProxyScheme with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProxyConfig_ProxyScheme with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProxyConfig_ProxyScheme with Eq::{equal, not_equal}

///|
pub extend ProxyConfig_ProxyScheme with Hash::{hash_combine, hash}

///|
pub extend ProxyConfig_ProxyScheme with Show::{output, to_string}

///|
pub impl @debug.Debug for ProxyConfig_ProxyScheme with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProxyConfig_ProxyScheme",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProxyConfig_ProxyScheme with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxyConfig_ProxyScheme {
  fn as_proxy_config_proxy_scheme(Self) -> ProxyConfig_ProxyScheme
}

///|
pub impl IsProxyConfig_ProxyScheme for ProxyConfig_ProxyScheme with fn as_proxy_config_proxy_scheme(
  self,
) {
  self
}

///|
pub extend ProxyConfig_ProxyScheme with IsProxyConfig_ProxyScheme::{
  as_proxy_config_proxy_scheme,
}

///|
pub impl @JavaLang.IsObject for ProxyConfig_ProxyScheme with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProxyConfig_ProxyScheme with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for ProxyConfig_ProxyScheme with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend ProxyConfig_ProxyScheme with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] ProxyConfig_ProxyScheme::cast(
  obj : T,
) -> ProxyConfig_ProxyScheme? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.ProxyConfig$ProxyScheme.annotationType`.
pub fn ProxyConfig_ProxyScheme::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> ProxyConfig_ProxyScheme raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/ProxyConfig$ProxyScheme"],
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
  ProxyConfig_ProxyScheme::from_jobject(__proxy)
}
