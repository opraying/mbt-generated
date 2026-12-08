///|
/// Describes specific properties of a requested network for use in a `NetworkRequest`.
/// Docs: <https://developer.android.com/reference/android/net/NetworkSpecifier>
/// java: android.net.NetworkSpecifier
pub struct NetworkSpecifier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NetworkSpecifier with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NetworkSpecifier with fn from_jobject(obj) {
  NetworkSpecifier(obj)
}

///|
pub impl @JniRuntime.JavaObject for NetworkSpecifier with fn static_class_name() {
  Some(b"android/net/NetworkSpecifier")
}

///|
pub impl Eq for NetworkSpecifier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NetworkSpecifier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NetworkSpecifier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NetworkSpecifier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NetworkSpecifier with Eq::{equal, not_equal}

///|
pub extend NetworkSpecifier with Hash::{hash_combine, hash}

///|
pub extend NetworkSpecifier with Show::{output, to_string}

///|
pub impl @debug.Debug for NetworkSpecifier with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NetworkSpecifier",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NetworkSpecifier with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetworkSpecifier {
  fn as_network_specifier(Self) -> NetworkSpecifier
}

///|
pub impl IsNetworkSpecifier for NetworkSpecifier with fn as_network_specifier(
  self,
) {
  self
}

///|
pub extend NetworkSpecifier with IsNetworkSpecifier::{as_network_specifier}

///|
pub impl @JavaLang.IsObject for NetworkSpecifier with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NetworkSpecifier with @JavaLang.IsObject::{as_object}

///|
let m_network_specifier__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkSpecifier", b"<init>", b"()V", false,
)

///|
/// Create a placeholder object.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkSpecifier#NetworkSpecifier()>
pub fn NetworkSpecifier::new() -> NetworkSpecifier raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_network_specifier__new.invoke_new_0()
  match made {
    Some(obj) => NetworkSpecifier::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NetworkSpecifier::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn NetworkSpecifier::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] NetworkSpecifier::cast(
  obj : T,
) -> NetworkSpecifier? {
  @JniRuntime.cast(obj.as_jobject())
}
