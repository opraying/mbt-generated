///|
/// Describes the properties of a network link.
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties>
/// java: android.net.LinkProperties
pub struct LinkProperties(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinkProperties with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinkProperties with fn from_jobject(obj) {
  LinkProperties(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinkProperties with fn static_class_name() {
  Some(b"android/net/LinkProperties")
}

///|
pub impl Eq for LinkProperties with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinkProperties with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinkProperties with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinkProperties with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinkProperties with Eq::{equal, not_equal}

///|
pub extend LinkProperties with Hash::{hash_combine, hash}

///|
pub extend LinkProperties with Show::{output, to_string}

///|
pub impl @debug.Debug for LinkProperties with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LinkProperties",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinkProperties with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinkProperties {
  fn as_link_properties(Self) -> LinkProperties
}

///|
pub impl IsLinkProperties for LinkProperties with fn as_link_properties(self) {
  self
}

///|
pub extend LinkProperties with IsLinkProperties::{as_link_properties}

///|
pub impl @AndroidOs.IsParcelable for LinkProperties with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend LinkProperties with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for LinkProperties with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinkProperties with @JavaLang.IsObject::{as_object}

///|
let f_link_properties__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/LinkProperties", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/LinkProperties;>;
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#CREATOR>
pub fn LinkProperties::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_link_properties__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_link_properties__add_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"addRoute", b"(Landroid/net/RouteInfo;)Z", false,
)

///|
/// Adds a `RouteInfo` to this `LinkProperties`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#addRoute(android.net.RouteInfo)>
pub fn[T : IsRouteInfo] LinkProperties::add_route(
  self : LinkProperties,
  route : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_link_properties__add_route.invoke_bool_obj(
    self.0,
    route.as_route_info().as_jobject(),
  )
  value
}

///|
pub fn LinkProperties::add_route_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_link_properties__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"clear", b"()V", false,
)

///|
/// Clears this object to its initial state.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#clear()>
pub fn LinkProperties::clear(
  self : LinkProperties,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_link_properties__clear.invoke_void_0(self.0)
}

///|
pub fn LinkProperties::clear_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_link_properties__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"describeContents", b"()I", false,
)

///|
/// Implement the Parcelable interface
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#describeContents()>
pub fn LinkProperties::describe_contents(self : LinkProperties) -> Int32 {
  let value = m_link_properties__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_link_properties__dhcp_server_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"getDhcpServerAddress", b"()Ljava/net/Inet4Address;",
  false,
)

///|
/// Get DHCP server address
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#getDhcpServerAddress()>
pub fn LinkProperties::dhcp_server_address(
  self : LinkProperties,
) -> @JavaNet.Inet4Address? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_link_properties__dhcp_server_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNet.Inet4Address::from_jobject(obj))
  }
}

///|
pub fn LinkProperties::dhcp_server_address_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_link_properties__dns_servers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"getDnsServers", b"()Ljava/util/List;", false,
)

///|
/// Returns all the `InetAddress` for DNS servers on this link.
/// signature: ()Ljava/util/List<Ljava/net/InetAddress;>;
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#getDnsServers()>
pub fn LinkProperties::dns_servers(
  self : LinkProperties,
) -> @JavaUtil.List[@JavaNet.InetAddress] {
  let value = m_link_properties__dns_servers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_link_properties__domains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"getDomains", b"()Ljava/lang/String;", false,
)

///|
/// Get the DNS domains search path set for this link.
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#getDomains()>
pub fn LinkProperties::domains(self : LinkProperties) -> String? {
  let value = m_link_properties__domains.invoke_string_0(self.0)
  value
}

///|
let m_link_properties__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this `LinkProperties` instance against the target LinkProperties in `obj`.
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LinkProperties::equals(
  self : LinkProperties,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_link_properties__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_link_properties__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"hashCode", b"()I", false,
)

///|
/// Generate hashcode based on significant fields Equal objects must produce the same hash code, while unequal objects may have the same hash codes.
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#hashCode()>
pub fn LinkProperties::hash_code(self : LinkProperties) -> Int32 {
  let value = m_link_properties__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_link_properties__http_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"getHttpProxy", b"()Landroid/net/ProxyInfo;", false,
)

///|
/// Gets the recommended `ProxyInfo` (or `null`) set on this link.
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#getHttpProxy()>
pub fn LinkProperties::http_proxy(self : LinkProperties) -> ProxyInfo? {
  let value = m_link_properties__http_proxy.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ProxyInfo::from_jobject(obj))
  }
}

///|
let m_link_properties__interface_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"getInterfaceName", b"()Ljava/lang/String;", false,
)

///|
/// Gets the interface name for this link.
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#getInterfaceName()>
pub fn LinkProperties::interface_name(self : LinkProperties) -> String? {
  let value = m_link_properties__interface_name.invoke_string_0(self.0)
  value
}

///|
let m_link_properties__is_private_dns_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"isPrivateDnsActive", b"()Z", false,
)

///|
/// Returns whether private DNS is currently in use on this network.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#isPrivateDnsActive()>
pub fn LinkProperties::is_private_dns_active(
  self : LinkProperties,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_link_properties__is_private_dns_active.invoke_bool_0(self.0)
  value
}

///|
pub fn LinkProperties::is_private_dns_active_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_link_properties__is_wake_on_lan_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"isWakeOnLanSupported", b"()Z", false,
)

///|
/// Returns whether the network interface supports WakeOnLAN
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#isWakeOnLanSupported()>
pub fn LinkProperties::is_wake_on_lan_supported(
  self : LinkProperties,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_link_properties__is_wake_on_lan_supported.invoke_bool_0(self.0)
  value
}

///|
pub fn LinkProperties::is_wake_on_lan_supported_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_link_properties__link_addresses : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"getLinkAddresses", b"()Ljava/util/List;", false,
)

///|
/// Returns all the `LinkAddress` on this link.
/// signature: ()Ljava/util/List<Landroid/net/LinkAddress;>;
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#getLinkAddresses()>
pub fn LinkProperties::link_addresses(
  self : LinkProperties,
) -> @JavaUtil.List[LinkAddress] {
  let value = m_link_properties__link_addresses.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_link_properties__mtu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"getMtu", b"()I", false,
)

///|
/// Gets any non-default MTU size set for this link.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#getMtu()>
pub fn LinkProperties::mtu(
  self : LinkProperties,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_link_properties__mtu.invoke_i32_0(self.0)
  value
}

///|
pub fn LinkProperties::mtu_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_link_properties__nat64prefix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"getNat64Prefix", b"()Landroid/net/IpPrefix;",
  false,
)

///|
/// Returns the NAT64 prefix in use on this link, if any.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#getNat64Prefix()>
pub fn LinkProperties::nat64prefix(
  self : LinkProperties,
) -> IpPrefix? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_link_properties__nat64prefix.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(IpPrefix::from_jobject(obj))
  }
}

///|
pub fn LinkProperties::nat64prefix_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_link_properties__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"<init>", b"()V", false,
)

///|
/// Constructs a new `LinkProperties` with default values.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#LinkProperties()>
pub fn LinkProperties::new() -> LinkProperties raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_link_properties__new.invoke_new_0()
  match made {
    Some(obj) => LinkProperties::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkProperties::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LinkProperties::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_link_properties__private_dns_server_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"getPrivateDnsServerName", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the private DNS server name that is in use.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#getPrivateDnsServerName()>
pub fn LinkProperties::private_dns_server_name(
  self : LinkProperties,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_link_properties__private_dns_server_name.invoke_string_0(self.0)
  value
}

///|
pub fn LinkProperties::private_dns_server_name_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_link_properties__routes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"getRoutes", b"()Ljava/util/List;", false,
)

///|
/// Returns all the `RouteInfo` set on this link.
/// signature: ()Ljava/util/List<Landroid/net/RouteInfo;>;
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#getRoutes()>
pub fn LinkProperties::routes(
  self : LinkProperties,
) -> @JavaUtil.List[RouteInfo] {
  let value = m_link_properties__routes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_link_properties__set_dhcp_server_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"setDhcpServerAddress", b"(Ljava/net/Inet4Address;)V",
  false,
)

///|
/// Set DHCP server address.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#setDhcpServerAddress(java.net.Inet4Address)>
pub fn[T : @JavaNet.IsInet4Address] LinkProperties::set_dhcp_server_address(
  self : LinkProperties,
  server_address : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match server_address {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_inet4address().as_jobject()
  }
  m_link_properties__set_dhcp_server_address.invoke_void_obj(self.0, held0)
}

///|
pub fn LinkProperties::set_dhcp_server_address_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_link_properties__set_dns_servers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"setDnsServers", b"(Ljava/util/Collection;)V",
  false,
)

///|
/// Replaces the DNS servers in this `LinkProperties` with the given `Collection` of `InetAddress` objects.
/// signature: (Ljava/util/Collection<Ljava/net/InetAddress;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#setDnsServers(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] LinkProperties::set_dns_servers(
  self : LinkProperties,
  dns_servers : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_link_properties__set_dns_servers.invoke_void_obj(
    self.0,
    dns_servers.as_collection().as_jobject(),
  )
}

///|
pub fn LinkProperties::set_dns_servers_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_link_properties__set_domains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"setDomains", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the DNS domain search path used on this link.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#setDomains(java.lang.String)>
pub fn LinkProperties::set_domains(
  self : LinkProperties,
  domains : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_link_properties__set_domains.borrow_args(1)
  args.set_string_opt(0, domains)
  m_link_properties__set_domains.invoke_void(self.0, args)
  args.drop_locals()
  m_link_properties__set_domains.release_args()
}

///|
pub fn LinkProperties::set_domains_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_link_properties__set_http_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"setHttpProxy", b"(Landroid/net/ProxyInfo;)V",
  false,
)

///|
/// Sets the recommended `ProxyInfo` to use on this link, or `null` for none.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#setHttpProxy(android.net.ProxyInfo)>
pub fn[T : IsProxyInfo] LinkProperties::set_http_proxy(
  self : LinkProperties,
  proxy : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match proxy {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_proxy_info().as_jobject()
  }
  m_link_properties__set_http_proxy.invoke_void_obj(self.0, held0)
}

///|
pub fn LinkProperties::set_http_proxy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_link_properties__set_interface_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"setInterfaceName", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the interface name for this link.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#setInterfaceName(java.lang.String)>
pub fn LinkProperties::set_interface_name(
  self : LinkProperties,
  iface : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_link_properties__set_interface_name.borrow_args(1)
  args.set_string_opt(0, iface)
  m_link_properties__set_interface_name.invoke_void(self.0, args)
  args.drop_locals()
  m_link_properties__set_interface_name.release_args()
}

///|
pub fn LinkProperties::set_interface_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_link_properties__set_link_addresses : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"setLinkAddresses", b"(Ljava/util/Collection;)V",
  false,
)

///|
/// Replaces the `LinkAddress` in this `LinkProperties` with the given `Collection` of `LinkAddress`.
/// signature: (Ljava/util/Collection<Landroid/net/LinkAddress;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#setLinkAddresses(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] LinkProperties::set_link_addresses(
  self : LinkProperties,
  addresses : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_link_properties__set_link_addresses.invoke_void_obj(
    self.0,
    addresses.as_collection().as_jobject(),
  )
}

///|
pub fn LinkProperties::set_link_addresses_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_link_properties__set_mtu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"setMtu", b"(I)V", false,
)

///|
/// Sets the Maximum Transmission Unit size to use on this link.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#setMtu(int)>
pub fn LinkProperties::set_mtu(
  self : LinkProperties,
  mtu : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_link_properties__set_mtu.invoke_void_i32(self.0, mtu)
}

///|
pub fn LinkProperties::set_mtu_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_link_properties__set_nat64prefix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"setNat64Prefix", b"(Landroid/net/IpPrefix;)V",
  false,
)

///|
/// Sets the NAT64 prefix in use on this link.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#setNat64Prefix(android.net.IpPrefix)>
pub fn[T : IsIpPrefix] LinkProperties::set_nat64prefix(
  self : LinkProperties,
  prefix : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match prefix {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_ip_prefix().as_jobject()
  }
  m_link_properties__set_nat64prefix.invoke_void_obj(self.0, held0)
}

///|
pub fn LinkProperties::set_nat64prefix_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_link_properties__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#toString()>
pub fn LinkProperties::to_string_(self : LinkProperties) -> String? {
  let value = m_link_properties__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_link_properties__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkProperties", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Implement the Parcelable interface.
/// Docs: <https://developer.android.com/reference/android/net/LinkProperties#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LinkProperties::write_to_parcel(
  self : LinkProperties,
  dest : T,
  flags : Int32,
) -> Unit {
  m_link_properties__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LinkProperties::cast(
  obj : T,
) -> LinkProperties? {
  @JniRuntime.cast(obj.as_jobject())
}
