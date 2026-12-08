///|
/// A container for transport-specific capabilities which is returned by `NetworkCapabilities#getTransportInfo()`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TransportInfo>
/// java: android.net.TransportInfo
pub struct TransportInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TransportInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TransportInfo with fn from_jobject(obj) {
  TransportInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for TransportInfo with fn static_class_name() {
  Some(b"android/net/TransportInfo")
}

///|
pub impl Eq for TransportInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TransportInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TransportInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TransportInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TransportInfo with Eq::{equal, not_equal}

///|
pub extend TransportInfo with Hash::{hash_combine, hash}

///|
pub extend TransportInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for TransportInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TransportInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TransportInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsTransportInfo {
  fn as_transport_info(Self) -> TransportInfo
}

///|
pub impl IsTransportInfo for TransportInfo with fn as_transport_info(self) {
  self
}

///|
pub extend TransportInfo with IsTransportInfo::{as_transport_info}

///|
pub impl @JavaLang.IsObject for TransportInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TransportInfo with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] TransportInfo::cast(
  obj : T,
) -> TransportInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
