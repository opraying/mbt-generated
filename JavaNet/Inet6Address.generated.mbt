///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address>
/// java: java.net.Inet6Address
pub struct Inet6Address(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Inet6Address with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Inet6Address with fn from_jobject(obj) {
  Inet6Address(obj)
}

///|
pub impl @JniRuntime.JavaObject for Inet6Address with fn static_class_name() {
  Some(b"java/net/Inet6Address")
}

///|
pub impl Eq for Inet6Address with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Inet6Address with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Inet6Address with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Inet6Address with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Inet6Address with Eq::{equal, not_equal}

///|
pub extend Inet6Address with Hash::{hash_combine, hash}

///|
pub extend Inet6Address with Show::{output, to_string}

///|
pub impl @debug.Debug for Inet6Address with fn to_repr(self) {
  @debug.Repr::opaque_("Inet6Address", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Inet6Address with @debug.Debug::{to_repr}

///|
pub(open) trait IsInet6Address {
  fn as_inet6address(Self) -> Inet6Address
}

///|
pub impl IsInet6Address for Inet6Address with fn as_inet6address(self) {
  self
}

///|
pub extend Inet6Address with IsInet6Address::{as_inet6address}

///|
pub impl @JavaIo.IsSerializable for Inet6Address with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Inet6Address with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for Inet6Address with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Inet6Address with @JavaLang.IsObject::{as_object}

///|
pub impl IsInetAddress for Inet6Address with fn as_inet_address(self) {
  InetAddress::from_jobject(self.0)
}

///|
pub extend Inet6Address with IsInetAddress::{as_inet_address}

///|
let m_inet6address__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"getAddress", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#getAddress()>
pub fn Inet6Address::address(self : Inet6Address) -> @JniRuntime.JByteArray? {
  let value = m_inet6address__address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_inet6address__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Inet6Address::equals(
  self : Inet6Address,
  obj : T,
) -> Bool {
  let value = m_inet6address__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_inet6address__get_by_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"getByAddress", b"(Ljava/lang/String;[BLjava/net/NetworkInterface;)Ljava/net/Inet6Address;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#getByAddress(java.lang.String,%20byte[],%20java.net.NetworkInterface)>
pub fn[T : IsNetworkInterface] Inet6Address::get_by_address(
  host : String,
  addr : @JniRuntime.JByteArray,
  nif : T,
) -> Inet6Address? raise @JniRuntime.JniError {
  let args = m_inet6address__get_by_address.borrow_args(3)
  args.set_string(0, host)
  let held1 = addr.as_jobject()
  args.set_obj(1, held1)
  let held2 = nif.as_network_interface().as_jobject()
  args.set_obj(2, held2)
  let value = m_inet6address__get_by_address.invoke_static_obj(args)
  args.drop_locals()
  m_inet6address__get_by_address.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Inet6Address::from_jobject(obj))
  }
}

///|
let m_inet6address__get_by_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"getByAddress", b"(Ljava/lang/String;[BI)Ljava/net/Inet6Address;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#getByAddress(java.lang.String,%20byte[],%20int)>
pub fn Inet6Address::get_by_address_int(
  host : String,
  addr : @JniRuntime.JByteArray,
  scope_id : Int32,
) -> Inet6Address? raise @JniRuntime.JniError {
  let args = m_inet6address__get_by_address_int.borrow_args(3)
  args.set_string(0, host)
  let held1 = addr.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, scope_id)
  let value = m_inet6address__get_by_address_int.invoke_static_obj(args)
  args.drop_locals()
  m_inet6address__get_by_address_int.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Inet6Address::from_jobject(obj))
  }
}

///|
let m_inet6address__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#hashCode()>
pub fn Inet6Address::hash_code(self : Inet6Address) -> Int32 {
  let value = m_inet6address__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_inet6address__host_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"getHostAddress", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#getHostAddress()>
pub fn Inet6Address::host_address(self : Inet6Address) -> String? {
  let value = m_inet6address__host_address.invoke_string_0(self.0)
  value
}

///|
let m_inet6address__is_any_local_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"isAnyLocalAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#isAnyLocalAddress()>
pub fn Inet6Address::is_any_local_address(self : Inet6Address) -> Bool {
  let value = m_inet6address__is_any_local_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet6address__is_i_pv4compatible_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"isIPv4CompatibleAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#isIPv4CompatibleAddress()>
pub fn Inet6Address::is_i_pv4compatible_address(self : Inet6Address) -> Bool {
  let value = m_inet6address__is_i_pv4compatible_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet6address__is_link_local_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"isLinkLocalAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#isLinkLocalAddress()>
pub fn Inet6Address::is_link_local_address(self : Inet6Address) -> Bool {
  let value = m_inet6address__is_link_local_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet6address__is_loopback_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"isLoopbackAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#isLoopbackAddress()>
pub fn Inet6Address::is_loopback_address(self : Inet6Address) -> Bool {
  let value = m_inet6address__is_loopback_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet6address__is_mc_global : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"isMCGlobal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#isMCGlobal()>
pub fn Inet6Address::is_mc_global(self : Inet6Address) -> Bool {
  let value = m_inet6address__is_mc_global.invoke_bool_0(self.0)
  value
}

///|
let m_inet6address__is_mc_link_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"isMCLinkLocal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#isMCLinkLocal()>
pub fn Inet6Address::is_mc_link_local(self : Inet6Address) -> Bool {
  let value = m_inet6address__is_mc_link_local.invoke_bool_0(self.0)
  value
}

///|
let m_inet6address__is_mc_node_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"isMCNodeLocal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#isMCNodeLocal()>
pub fn Inet6Address::is_mc_node_local(self : Inet6Address) -> Bool {
  let value = m_inet6address__is_mc_node_local.invoke_bool_0(self.0)
  value
}

///|
let m_inet6address__is_mc_org_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"isMCOrgLocal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#isMCOrgLocal()>
pub fn Inet6Address::is_mc_org_local(self : Inet6Address) -> Bool {
  let value = m_inet6address__is_mc_org_local.invoke_bool_0(self.0)
  value
}

///|
let m_inet6address__is_mc_site_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"isMCSiteLocal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#isMCSiteLocal()>
pub fn Inet6Address::is_mc_site_local(self : Inet6Address) -> Bool {
  let value = m_inet6address__is_mc_site_local.invoke_bool_0(self.0)
  value
}

///|
let m_inet6address__is_multicast_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"isMulticastAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#isMulticastAddress()>
pub fn Inet6Address::is_multicast_address(self : Inet6Address) -> Bool {
  let value = m_inet6address__is_multicast_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet6address__is_site_local_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"isSiteLocalAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#isSiteLocalAddress()>
pub fn Inet6Address::is_site_local_address(self : Inet6Address) -> Bool {
  let value = m_inet6address__is_site_local_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet6address__scope_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"getScopeId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#getScopeId()>
pub fn Inet6Address::scope_id(self : Inet6Address) -> Int32 {
  let value = m_inet6address__scope_id.invoke_i32_0(self.0)
  value
}

///|
let m_inet6address__scoped_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/Inet6Address", b"getScopedInterface", b"()Ljava/net/NetworkInterface;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/Inet6Address#getScopedInterface()>
pub fn Inet6Address::scoped_interface(self : Inet6Address) -> NetworkInterface? {
  let value = m_inet6address__scoped_interface.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NetworkInterface::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Inet6Address::cast(obj : T) -> Inet6Address? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isReachable(int)>
pub fn Inet6Address::is_reachable(
  self : Inet6Address,
  timeout : Int32,
) -> Bool raise @JniRuntime.JniError {
  self.as_inet_address().is_reachable(timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isReachable(java.net.NetworkInterface,%20int,%20int)>
pub fn[T : IsNetworkInterface] Inet6Address::is_reachable_network_interface_int_int(
  self : Inet6Address,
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
pub fn Inet6Address::host_name(self : Inet6Address) -> String {
  self.as_inet_address().host_name()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getCanonicalHostName()>
pub fn Inet6Address::canonical_host_name(self : Inet6Address) -> String {
  self.as_inet_address().canonical_host_name()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#toString()>
pub fn Inet6Address::to_string_(self : Inet6Address) -> String {
  self.as_inet_address().to_string_()
}
