///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address>
/// java: java.net.Inet4Address
pub struct Inet4Address(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Inet4Address with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Inet4Address with fn from_jobject(obj) {
  Inet4Address(obj)
}

///|
pub impl @JniRuntime.JavaObject for Inet4Address with fn static_class_name() {
  Some(b"java/net/Inet4Address")
}

///|
pub impl Eq for Inet4Address with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Inet4Address with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Inet4Address with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Inet4Address with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Inet4Address with Eq::{equal, not_equal}

///|
pub extend Inet4Address with Hash::{hash_combine, hash}

///|
pub extend Inet4Address with Show::{output, to_string}

///|
pub impl @debug.Debug for Inet4Address with fn to_repr(self) {
  @debug.Repr::opaque_("Inet4Address", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Inet4Address with @debug.Debug::{to_repr}

///|
pub(open) trait IsInet4Address {
  fn as_inet4address(Self) -> Inet4Address
}

///|
pub impl IsInet4Address for Inet4Address with fn as_inet4address(self) {
  self
}

///|
pub extend Inet4Address with IsInet4Address::{as_inet4address}

///|
pub impl @JavaIo.IsSerializable for Inet4Address with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Inet4Address with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for Inet4Address with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Inet4Address with @JavaLang.IsObject::{as_object}

///|
pub impl IsInetAddress for Inet4Address with fn as_inet_address(self) {
  InetAddress::from_jobject(self.0)
}

///|
pub extend Inet4Address with IsInetAddress::{as_inet_address}

///|
let m_inet4address__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"getAddress", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#getAddress()>
pub fn Inet4Address::address(self : Inet4Address) -> @JniRuntime.JByteArray? {
  let value = m_inet4address__address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_inet4address__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Inet4Address::equals(
  self : Inet4Address,
  obj : T,
) -> Bool {
  let value = m_inet4address__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_inet4address__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#hashCode()>
pub fn Inet4Address::hash_code(self : Inet4Address) -> Int32 {
  let value = m_inet4address__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_inet4address__host_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"getHostAddress", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#getHostAddress()>
pub fn Inet4Address::host_address(self : Inet4Address) -> String? {
  let value = m_inet4address__host_address.invoke_string_0(self.0)
  value
}

///|
let m_inet4address__is_any_local_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"isAnyLocalAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#isAnyLocalAddress()>
pub fn Inet4Address::is_any_local_address(self : Inet4Address) -> Bool {
  let value = m_inet4address__is_any_local_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet4address__is_link_local_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"isLinkLocalAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#isLinkLocalAddress()>
pub fn Inet4Address::is_link_local_address(self : Inet4Address) -> Bool {
  let value = m_inet4address__is_link_local_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet4address__is_loopback_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"isLoopbackAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#isLoopbackAddress()>
pub fn Inet4Address::is_loopback_address(self : Inet4Address) -> Bool {
  let value = m_inet4address__is_loopback_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet4address__is_mc_global : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"isMCGlobal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#isMCGlobal()>
pub fn Inet4Address::is_mc_global(self : Inet4Address) -> Bool {
  let value = m_inet4address__is_mc_global.invoke_bool_0(self.0)
  value
}

///|
let m_inet4address__is_mc_link_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"isMCLinkLocal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#isMCLinkLocal()>
pub fn Inet4Address::is_mc_link_local(self : Inet4Address) -> Bool {
  let value = m_inet4address__is_mc_link_local.invoke_bool_0(self.0)
  value
}

///|
let m_inet4address__is_mc_node_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"isMCNodeLocal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#isMCNodeLocal()>
pub fn Inet4Address::is_mc_node_local(self : Inet4Address) -> Bool {
  let value = m_inet4address__is_mc_node_local.invoke_bool_0(self.0)
  value
}

///|
let m_inet4address__is_mc_org_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"isMCOrgLocal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#isMCOrgLocal()>
pub fn Inet4Address::is_mc_org_local(self : Inet4Address) -> Bool {
  let value = m_inet4address__is_mc_org_local.invoke_bool_0(self.0)
  value
}

///|
let m_inet4address__is_mc_site_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"isMCSiteLocal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#isMCSiteLocal()>
pub fn Inet4Address::is_mc_site_local(self : Inet4Address) -> Bool {
  let value = m_inet4address__is_mc_site_local.invoke_bool_0(self.0)
  value
}

///|
let m_inet4address__is_multicast_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"isMulticastAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#isMulticastAddress()>
pub fn Inet4Address::is_multicast_address(self : Inet4Address) -> Bool {
  let value = m_inet4address__is_multicast_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet4address__is_site_local_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet4Address", b"isSiteLocalAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet4Address#isSiteLocalAddress()>
pub fn Inet4Address::is_site_local_address(self : Inet4Address) -> Bool {
  let value = m_inet4address__is_site_local_address.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Inet4Address::cast(obj : T) -> Inet4Address? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isReachable(int)>
pub fn Inet4Address::is_reachable(
  self : Inet4Address,
  timeout : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_inet_address().is_reachable(timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isReachable(java.net.NetworkInterface,%20int,%20int)>
pub fn[T : IsNetworkInterface] Inet4Address::is_reachable_network_interface_int_int(
  self : Inet4Address,
  netif : T?,
  ttl : Int32,
  timeout : Int32,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_inet_address()
  .is_reachable_network_interface_int_int(netif, ttl, timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getHostName()>
pub fn Inet4Address::host_name(self : Inet4Address) -> String {
  self.as_inet_address().host_name()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getCanonicalHostName()>
pub fn Inet4Address::canonical_host_name(self : Inet4Address) -> String {
  self.as_inet_address().canonical_host_name()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#toString()>
pub fn Inet4Address::to_string_(self : Inet4Address) -> String {
  self.as_inet_address().to_string_()
}
