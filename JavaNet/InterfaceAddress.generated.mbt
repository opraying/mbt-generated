///|
/// Docs: <https://developer.android.com/reference/java/net/InterfaceAddress>
/// java: java.net.InterfaceAddress
pub struct InterfaceAddress(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InterfaceAddress with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InterfaceAddress with fn from_jobject(obj) {
  InterfaceAddress(obj)
}

///|
pub impl @JniRuntime.JavaObject for InterfaceAddress with fn static_class_name() {
  Some(b"java/net/InterfaceAddress")
}

///|
pub impl Eq for InterfaceAddress with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InterfaceAddress with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InterfaceAddress with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InterfaceAddress with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InterfaceAddress with Eq::{equal, not_equal}

///|
pub extend InterfaceAddress with Hash::{hash_combine, hash}

///|
pub extend InterfaceAddress with Show::{output, to_string}

///|
pub impl @debug.Debug for InterfaceAddress with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InterfaceAddress",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InterfaceAddress with @debug.Debug::{to_repr}

///|
pub(open) trait IsInterfaceAddress {
  fn as_interface_address(Self) -> InterfaceAddress
}

///|
pub impl IsInterfaceAddress for InterfaceAddress with fn as_interface_address(
  self,
) {
  self
}

///|
pub extend InterfaceAddress with IsInterfaceAddress::{as_interface_address}

///|
pub impl @JavaLang.IsObject for InterfaceAddress with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InterfaceAddress with @JavaLang.IsObject::{as_object}

///|
let m_interface_address__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InterfaceAddress", b"getAddress", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InterfaceAddress#getAddress()>
pub fn InterfaceAddress::address(self : InterfaceAddress) -> InetAddress? {
  let value = m_interface_address__address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_interface_address__broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InterfaceAddress", b"getBroadcast", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InterfaceAddress#getBroadcast()>
pub fn InterfaceAddress::broadcast(self : InterfaceAddress) -> InetAddress? {
  let value = m_interface_address__broadcast.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_interface_address__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InterfaceAddress", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InterfaceAddress#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InterfaceAddress::equals(
  self : InterfaceAddress,
  obj : T,
) -> Bool {
  let value = m_interface_address__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_interface_address__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InterfaceAddress", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InterfaceAddress#hashCode()>
pub fn InterfaceAddress::hash_code(self : InterfaceAddress) -> Int32 {
  let value = m_interface_address__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_interface_address__network_prefix_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InterfaceAddress", b"getNetworkPrefixLength", b"()S", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InterfaceAddress#getNetworkPrefixLength()>
pub fn InterfaceAddress::network_prefix_length(
  self : InterfaceAddress,
) -> Int16 {
  let value = m_interface_address__network_prefix_length.invoke_i16_0(self.0)
  value
}

///|
let m_interface_address__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InterfaceAddress", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InterfaceAddress#toString()>
pub fn InterfaceAddress::to_string_(self : InterfaceAddress) -> String? {
  let value = m_interface_address__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] InterfaceAddress::cast(
  obj : T,
) -> InterfaceAddress? {
  @JniRuntime.cast(obj.as_jobject())
}
