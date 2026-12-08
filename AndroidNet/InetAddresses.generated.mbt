///|
/// Utility methods for `InetAddress` implementations.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/InetAddresses>
/// java: android.net.InetAddresses
pub struct InetAddresses(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InetAddresses with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InetAddresses with fn from_jobject(obj) {
  InetAddresses(obj)
}

///|
pub impl @JniRuntime.JavaObject for InetAddresses with fn static_class_name() {
  Some(b"android/net/InetAddresses")
}

///|
pub impl Eq for InetAddresses with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InetAddresses with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InetAddresses with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InetAddresses with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InetAddresses with Eq::{equal, not_equal}

///|
pub extend InetAddresses with Hash::{hash_combine, hash}

///|
pub extend InetAddresses with Show::{output, to_string}

///|
pub impl @debug.Debug for InetAddresses with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InetAddresses",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InetAddresses with @debug.Debug::{to_repr}

///|
pub(open) trait IsInetAddresses {
  fn as_inet_addresses(Self) -> InetAddresses
}

///|
pub impl IsInetAddresses for InetAddresses with fn as_inet_addresses(self) {
  self
}

///|
pub extend InetAddresses with IsInetAddresses::{as_inet_addresses}

///|
pub impl @JavaLang.IsObject for InetAddresses with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InetAddresses with @JavaLang.IsObject::{as_object}

///|
let m_inet_addresses__is_numeric_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/InetAddresses", b"isNumericAddress", b"(Ljava/lang/String;)Z", true,
)

///|
/// Checks to see if the `address` is a numeric address (such as `"192.0.2.1"` or `"2001:db8::1:2"`).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/InetAddresses#isNumericAddress(java.lang.String)>
pub fn InetAddresses::is_numeric_address(
  address : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_inet_addresses__is_numeric_address.borrow_args(1)
  args.set_string(0, address)
  let value = m_inet_addresses__is_numeric_address.invoke_static_bool(args)
  args.drop_locals()
  m_inet_addresses__is_numeric_address.release_args()
  value
}

///|
pub fn InetAddresses::is_numeric_address_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_inet_addresses__parse_numeric_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/InetAddresses", b"parseNumericAddress", b"(Ljava/lang/String;)Ljava/net/InetAddress;",
  true,
)

///|
/// Returns an InetAddress corresponding to the given numeric address (such as `"192.168.0.1"` or `"2001:4860:800d::68"`).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/InetAddresses#parseNumericAddress(java.lang.String)>
pub fn InetAddresses::parse_numeric_address(
  address : String,
) -> @JavaNet.InetAddress raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_inet_addresses__parse_numeric_address.borrow_args(1)
  args.set_string(0, address)
  let value = m_inet_addresses__parse_numeric_address.invoke_static_obj(args)
  args.drop_locals()
  m_inet_addresses__parse_numeric_address.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaNet.InetAddress::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaNet.InetAddress::from_jobject(obj)
  }
}

///|
pub fn InetAddresses::parse_numeric_address_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] InetAddresses::cast(
  obj : T,
) -> InetAddresses? {
  @JniRuntime.cast(obj.as_jobject())
}
