///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/TrustManager>
/// java: javax.net.ssl.TrustManager
pub struct TrustManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustManager with fn from_jobject(obj) {
  TrustManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustManager with fn static_class_name() {
  Some(b"javax/net/ssl/TrustManager")
}

///|
pub impl Eq for TrustManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrustManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustManager with Eq::{equal, not_equal}

///|
pub extend TrustManager with Hash::{hash_combine, hash}

///|
pub extend TrustManager with Show::{output, to_string}

///|
pub impl @debug.Debug for TrustManager with fn to_repr(self) {
  @debug.Repr::opaque_("TrustManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TrustManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustManager {
  fn as_trust_manager(Self) -> TrustManager
}

///|
pub impl IsTrustManager for TrustManager with fn as_trust_manager(self) {
  self
}

///|
pub extend TrustManager with IsTrustManager::{as_trust_manager}

///|
pub impl @JavaLang.IsObject for TrustManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustManager with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] TrustManager::cast(obj : T) -> TrustManager? {
  @JniRuntime.cast(obj.as_jobject())
}
