///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress>
/// java: java.net.InetAddress
pub struct InetAddress(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InetAddress with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InetAddress with fn from_jobject(obj) {
  InetAddress(obj)
}

///|
pub impl @JniRuntime.JavaObject for InetAddress with fn static_class_name() {
  Some(b"java/net/InetAddress")
}

///|
pub impl Eq for InetAddress with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InetAddress with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InetAddress with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InetAddress with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InetAddress with Eq::{equal, not_equal}

///|
pub extend InetAddress with Hash::{hash_combine, hash}

///|
pub extend InetAddress with Show::{output, to_string}

///|
pub impl @debug.Debug for InetAddress with fn to_repr(self) {
  @debug.Repr::opaque_("InetAddress", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend InetAddress with @debug.Debug::{to_repr}

///|
pub(open) trait IsInetAddress {
  fn as_inet_address(Self) -> InetAddress
}

///|
pub impl IsInetAddress for InetAddress with fn as_inet_address(self) {
  self
}

///|
pub extend InetAddress with IsInetAddress::{as_inet_address}

///|
pub impl @JavaIo.IsSerializable for InetAddress with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend InetAddress with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for InetAddress with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InetAddress with @JavaLang.IsObject::{as_object}

///|
let m_inet_address__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"getAddress", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getAddress()>
pub fn InetAddress::address(self : InetAddress) -> @JniRuntime.JByteArray? {
  let value = m_inet_address__address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_inet_address__canonical_host_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"getCanonicalHostName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getCanonicalHostName()>
pub fn InetAddress::canonical_host_name(self : InetAddress) -> String {
  let value = m_inet_address__canonical_host_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_inet_address__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] InetAddress::equals(
  self : InetAddress,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_inet_address__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_inet_address__get_all_by_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"getAllByName", b"(Ljava/lang/String;)[Ljava/net/InetAddress;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getAllByName(java.lang.String)>
pub fn InetAddress::get_all_by_name(
  host : String?,
) -> @JniRuntime.JObjectArray[InetAddress]? raise @JniRuntime.JniError {
  let args = m_inet_address__get_all_by_name.borrow_args(1)
  args.set_string_opt(0, host)
  let value = m_inet_address__get_all_by_name.invoke_static_obj(args)
  args.drop_locals()
  m_inet_address__get_all_by_name.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_inet_address__get_by_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"getByAddress", b"([B)Ljava/net/InetAddress;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getByAddress(byte[])>
pub fn InetAddress::get_by_address(
  addr : @JniRuntime.JByteArray,
) -> InetAddress raise @JniRuntime.JniError {
  let value = m_inet_address__get_by_address.invoke_static_obj_obj(
    addr.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      InetAddress::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InetAddress::from_jobject(obj)
  }
}

///|
let m_inet_address__get_by_address_string_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"getByAddress", b"(Ljava/lang/String;[B)Ljava/net/InetAddress;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getByAddress(java.lang.String,%20byte[])>
pub fn InetAddress::get_by_address_string_array_byte(
  host : String?,
  addr : @JniRuntime.JByteArray,
) -> InetAddress raise @JniRuntime.JniError {
  let args = m_inet_address__get_by_address_string_array_byte.borrow_args(2)
  args.set_string_opt(0, host)
  let held1 = addr.as_jobject()
  args.set_obj(1, held1)
  let value = m_inet_address__get_by_address_string_array_byte.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_inet_address__get_by_address_string_array_byte.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      InetAddress::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InetAddress::from_jobject(obj)
  }
}

///|
let m_inet_address__get_by_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"getByName", b"(Ljava/lang/String;)Ljava/net/InetAddress;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getByName(java.lang.String)>
pub fn InetAddress::get_by_name(
  host : String?,
) -> InetAddress raise @JniRuntime.JniError {
  let args = m_inet_address__get_by_name.borrow_args(1)
  args.set_string_opt(0, host)
  let value = m_inet_address__get_by_name.invoke_static_obj(args)
  args.drop_locals()
  m_inet_address__get_by_name.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      InetAddress::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InetAddress::from_jobject(obj)
  }
}

///|
let m_inet_address__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#hashCode()>
pub fn InetAddress::hash_code(self : InetAddress) -> Int32 {
  let value = m_inet_address__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_inet_address__host_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"getHostAddress", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getHostAddress()>
pub fn InetAddress::host_address(self : InetAddress) -> String? {
  let value = m_inet_address__host_address.invoke_string_0(self.0)
  value
}

///|
let m_inet_address__host_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"getHostName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getHostName()>
pub fn InetAddress::host_name(self : InetAddress) -> String {
  let value = m_inet_address__host_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_inet_address__is_any_local_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"isAnyLocalAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isAnyLocalAddress()>
pub fn InetAddress::is_any_local_address(self : InetAddress) -> Bool {
  let value = m_inet_address__is_any_local_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet_address__is_link_local_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"isLinkLocalAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isLinkLocalAddress()>
pub fn InetAddress::is_link_local_address(self : InetAddress) -> Bool {
  let value = m_inet_address__is_link_local_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet_address__is_loopback_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"isLoopbackAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isLoopbackAddress()>
pub fn InetAddress::is_loopback_address(self : InetAddress) -> Bool {
  let value = m_inet_address__is_loopback_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet_address__is_mc_global : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"isMCGlobal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isMCGlobal()>
pub fn InetAddress::is_mc_global(self : InetAddress) -> Bool {
  let value = m_inet_address__is_mc_global.invoke_bool_0(self.0)
  value
}

///|
let m_inet_address__is_mc_link_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"isMCLinkLocal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isMCLinkLocal()>
pub fn InetAddress::is_mc_link_local(self : InetAddress) -> Bool {
  let value = m_inet_address__is_mc_link_local.invoke_bool_0(self.0)
  value
}

///|
let m_inet_address__is_mc_node_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"isMCNodeLocal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isMCNodeLocal()>
pub fn InetAddress::is_mc_node_local(self : InetAddress) -> Bool {
  let value = m_inet_address__is_mc_node_local.invoke_bool_0(self.0)
  value
}

///|
let m_inet_address__is_mc_org_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"isMCOrgLocal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isMCOrgLocal()>
pub fn InetAddress::is_mc_org_local(self : InetAddress) -> Bool {
  let value = m_inet_address__is_mc_org_local.invoke_bool_0(self.0)
  value
}

///|
let m_inet_address__is_mc_site_local : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"isMCSiteLocal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isMCSiteLocal()>
pub fn InetAddress::is_mc_site_local(self : InetAddress) -> Bool {
  let value = m_inet_address__is_mc_site_local.invoke_bool_0(self.0)
  value
}

///|
let m_inet_address__is_multicast_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"isMulticastAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isMulticastAddress()>
pub fn InetAddress::is_multicast_address(self : InetAddress) -> Bool {
  let value = m_inet_address__is_multicast_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet_address__is_reachable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"isReachable", b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isReachable(int)>
pub fn InetAddress::is_reachable(
  self : InetAddress,
  timeout : Int32,
) -> Bool raise @JniRuntime.JniError {
  let value = m_inet_address__is_reachable.invoke_bool_i32(self.0, timeout)
  @JniRuntime.check_jni()
  value
}

///|
let m_inet_address__is_reachable_network_interface_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"isReachable", b"(Ljava/net/NetworkInterface;II)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isReachable(java.net.NetworkInterface,%20int,%20int)>
pub fn[T : IsNetworkInterface] InetAddress::is_reachable_network_interface_int_int(
  self : InetAddress,
  netif : T?,
  ttl : Int32,
  timeout : Int32,
) -> Bool raise @JniRuntime.JniError {
  let args = m_inet_address__is_reachable_network_interface_int_int.borrow_args(
    3,
  )
  let held0 = match netif {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network_interface().as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, ttl)
  args.set_i32(2, timeout)
  let value = m_inet_address__is_reachable_network_interface_int_int.invoke_bool(
    self.0,
    args,
  )
  m_inet_address__is_reachable_network_interface_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_inet_address__is_site_local_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"isSiteLocalAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#isSiteLocalAddress()>
pub fn InetAddress::is_site_local_address(self : InetAddress) -> Bool {
  let value = m_inet_address__is_site_local_address.invoke_bool_0(self.0)
  value
}

///|
let m_inet_address__local_host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"getLocalHost", b"()Ljava/net/InetAddress;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getLocalHost()>
pub fn InetAddress::local_host() -> InetAddress raise @JniRuntime.JniError {
  let value = m_inet_address__local_host.invoke_static_obj_0()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      InetAddress::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InetAddress::from_jobject(obj)
  }
}

///|
let m_inet_address__loopback_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"getLoopbackAddress", b"()Ljava/net/InetAddress;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#getLoopbackAddress()>
pub fn InetAddress::loopback_address() -> InetAddress {
  let value = m_inet_address__loopback_address.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      InetAddress::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => InetAddress::from_jobject(obj)
  }
}

///|
let m_inet_address__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/InetAddress", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/InetAddress#toString()>
pub fn InetAddress::to_string_(self : InetAddress) -> String {
  let value = m_inet_address__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InetAddress::cast(obj : T) -> InetAddress? {
  @JniRuntime.cast(obj.as_jobject())
}
