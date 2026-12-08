///|
/// Docs: <https://developer.android.com/reference/java/net/SocketAddress>
/// java: java.net.SocketAddress
pub struct SocketAddress(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SocketAddress with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SocketAddress with fn from_jobject(obj) {
  SocketAddress(obj)
}

///|
pub impl @JniRuntime.JavaObject for SocketAddress with fn static_class_name() {
  Some(b"java/net/SocketAddress")
}

///|
pub impl Eq for SocketAddress with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SocketAddress with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SocketAddress with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SocketAddress with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SocketAddress with Eq::{equal, not_equal}

///|
pub extend SocketAddress with Hash::{hash_combine, hash}

///|
pub extend SocketAddress with Show::{output, to_string}

///|
pub impl @debug.Debug for SocketAddress with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SocketAddress",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SocketAddress with @debug.Debug::{to_repr}

///|
pub(open) trait IsSocketAddress {
  fn as_socket_address(Self) -> SocketAddress
}

///|
pub impl IsSocketAddress for SocketAddress with fn as_socket_address(self) {
  self
}

///|
pub extend SocketAddress with IsSocketAddress::{as_socket_address}

///|
pub impl @JavaIo.IsSerializable for SocketAddress with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SocketAddress with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for SocketAddress with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SocketAddress with @JavaLang.IsObject::{as_object}

///|
let m_socket_address__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/SocketAddress", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/SocketAddress#SocketAddress()>
pub fn SocketAddress::new() -> SocketAddress {
  let made = m_socket_address__new.invoke_new_0()
  match made {
    Some(obj) => SocketAddress::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SocketAddress::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SocketAddress::cast(
  obj : T,
) -> SocketAddress? {
  @JniRuntime.cast(obj.as_jobject())
}
