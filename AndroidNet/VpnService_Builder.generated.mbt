///|
/// Helper class to create a VPN interface.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder>
/// java: android.net.VpnService$Builder
pub struct VpnService_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VpnService_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VpnService_Builder with fn from_jobject(obj) {
  VpnService_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for VpnService_Builder with fn static_class_name() {
  Some(b"android/net/VpnService$Builder")
}

///|
pub impl Eq for VpnService_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VpnService_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VpnService_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VpnService_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VpnService_Builder with Eq::{equal, not_equal}

///|
pub extend VpnService_Builder with Hash::{hash_combine, hash}

///|
pub extend VpnService_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for VpnService_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VpnService_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VpnService_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsVpnService_Builder {
  fn as_vpn_service_builder(Self) -> VpnService_Builder
}

///|
pub impl IsVpnService_Builder for VpnService_Builder with fn as_vpn_service_builder(
  self,
) {
  self
}

///|
pub extend VpnService_Builder with IsVpnService_Builder::{
  as_vpn_service_builder,
}

///|
pub impl @JavaLang.IsObject for VpnService_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VpnService_Builder with @JavaLang.IsObject::{as_object}

///|
let m_vpn_service_builder__add_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"addAddress", b"(Ljava/lang/String;I)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Convenience method to add a network address to the VPN interface using a numeric address string.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#addAddress(java.lang.String,%20int)>
pub fn VpnService_Builder::add_address(
  self : VpnService_Builder,
  address : String,
  prefix_length : Int32,
) -> VpnService_Builder {
  let args = m_vpn_service_builder__add_address.borrow_args(2)
  args.set_string(0, address)
  args.set_i32(1, prefix_length)
  let value = m_vpn_service_builder__add_address.invoke_obj(self.0, args)
  args.drop_locals()
  m_vpn_service_builder__add_address.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__add_address_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"addAddress", b"(Ljava/net/InetAddress;I)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Add a network address to the VPN interface.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#addAddress(java.net.InetAddress,%20int)>
pub fn[T : @JavaNet.IsInetAddress] VpnService_Builder::add_address_inet_address_int(
  self : VpnService_Builder,
  address : T,
  prefix_length : Int32,
) -> VpnService_Builder {
  let args = m_vpn_service_builder__add_address_inet_address_int.borrow_args(2)
  let held0 = address.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, prefix_length)
  let value = m_vpn_service_builder__add_address_inet_address_int.invoke_obj(
    self.0,
    args,
  )
  m_vpn_service_builder__add_address_inet_address_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__add_allowed_application : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"addAllowedApplication", b"(Ljava/lang/String;)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Adds an application that's allowed to access the VPN connection.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#addAllowedApplication(java.lang.String)>
pub fn VpnService_Builder::add_allowed_application(
  self : VpnService_Builder,
  package_name : String,
) -> VpnService_Builder raise @JniRuntime.JniError {
  let args = m_vpn_service_builder__add_allowed_application.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_vpn_service_builder__add_allowed_application.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_vpn_service_builder__add_allowed_application.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__add_disallowed_application : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"addDisallowedApplication", b"(Ljava/lang/String;)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Adds an application that's denied access to the VPN connection.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#addDisallowedApplication(java.lang.String)>
pub fn VpnService_Builder::add_disallowed_application(
  self : VpnService_Builder,
  package_name : String,
) -> VpnService_Builder raise @JniRuntime.JniError {
  let args = m_vpn_service_builder__add_disallowed_application.borrow_args(1)
  args.set_string(0, package_name)
  let value = m_vpn_service_builder__add_disallowed_application.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_vpn_service_builder__add_disallowed_application.release_args()
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__add_dns_server : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"addDnsServer", b"(Ljava/lang/String;)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Convenience method to add a DNS server to the VPN connection using a numeric address string.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#addDnsServer(java.lang.String)>
pub fn VpnService_Builder::add_dns_server(
  self : VpnService_Builder,
  address : String,
) -> VpnService_Builder {
  let args = m_vpn_service_builder__add_dns_server.borrow_args(1)
  args.set_string(0, address)
  let value = m_vpn_service_builder__add_dns_server.invoke_obj(self.0, args)
  args.drop_locals()
  m_vpn_service_builder__add_dns_server.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__add_dns_server_inet_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"addDnsServer", b"(Ljava/net/InetAddress;)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Add a DNS server to the VPN connection.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#addDnsServer(java.net.InetAddress)>
pub fn[T : @JavaNet.IsInetAddress] VpnService_Builder::add_dns_server_inet_address(
  self : VpnService_Builder,
  address : T,
) -> VpnService_Builder {
  let value = m_vpn_service_builder__add_dns_server_inet_address.invoke_obj_obj(
    self.0,
    address.as_inet_address().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__add_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"addRoute", b"(Ljava/lang/String;I)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Convenience method to add a network route to the VPN interface using a numeric address string.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#addRoute(java.lang.String,%20int)>
pub fn VpnService_Builder::add_route(
  self : VpnService_Builder,
  address : String,
  prefix_length : Int32,
) -> VpnService_Builder {
  let args = m_vpn_service_builder__add_route.borrow_args(2)
  args.set_string(0, address)
  args.set_i32(1, prefix_length)
  let value = m_vpn_service_builder__add_route.invoke_obj(self.0, args)
  args.drop_locals()
  m_vpn_service_builder__add_route.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__add_route_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"addRoute", b"(Ljava/net/InetAddress;I)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Add a network route to the VPN interface.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#addRoute(java.net.InetAddress,%20int)>
pub fn[T : @JavaNet.IsInetAddress] VpnService_Builder::add_route_inet_address_int(
  self : VpnService_Builder,
  address : T,
  prefix_length : Int32,
) -> VpnService_Builder {
  let args = m_vpn_service_builder__add_route_inet_address_int.borrow_args(2)
  let held0 = address.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, prefix_length)
  let value = m_vpn_service_builder__add_route_inet_address_int.invoke_obj(
    self.0,
    args,
  )
  m_vpn_service_builder__add_route_inet_address_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__add_route_ip_prefix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"addRoute", b"(Landroid/net/IpPrefix;)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Add a network route to the VPN interface.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#addRoute(android.net.IpPrefix)>
pub fn[T : IsIpPrefix] VpnService_Builder::add_route_ip_prefix(
  self : VpnService_Builder,
  prefix : T,
) -> VpnService_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_vpn_service_builder__add_route_ip_prefix.invoke_obj_obj(
    self.0,
    prefix.as_ip_prefix().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
pub fn VpnService_Builder::add_route_ip_prefix_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_service_builder__add_search_domain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"addSearchDomain", b"(Ljava/lang/String;)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Add a search domain to the DNS resolver.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#addSearchDomain(java.lang.String)>
pub fn VpnService_Builder::add_search_domain(
  self : VpnService_Builder,
  domain : String,
) -> VpnService_Builder {
  let args = m_vpn_service_builder__add_search_domain.borrow_args(1)
  args.set_string(0, domain)
  let value = m_vpn_service_builder__add_search_domain.invoke_obj(self.0, args)
  args.drop_locals()
  m_vpn_service_builder__add_search_domain.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__allow_bypass : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"allowBypass", b"()Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Allows all apps to bypass this VPN connection.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#allowBypass()>
pub fn VpnService_Builder::allow_bypass(
  self : VpnService_Builder,
) -> VpnService_Builder {
  let value = m_vpn_service_builder__allow_bypass.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__allow_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"allowFamily", b"(I)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Allows traffic from the specified address family.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#allowFamily(int)>
pub fn VpnService_Builder::allow_family(
  self : VpnService_Builder,
  family : Int32,
) -> VpnService_Builder {
  let value = m_vpn_service_builder__allow_family.invoke_obj_i32(self.0, family)
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__establish : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"establish", b"()Landroid/os/ParcelFileDescriptor;",
  false,
)

///|
/// Create a VPN interface using the parameters supplied to this builder.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#establish()>
pub fn VpnService_Builder::establish(
  self : VpnService_Builder,
) -> @AndroidOs.ParcelFileDescriptor? {
  let value = m_vpn_service_builder__establish.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.ParcelFileDescriptor::from_jobject(obj))
  }
}

///|
let m_vpn_service_builder__exclude_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"excludeRoute", b"(Landroid/net/IpPrefix;)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Exclude a network route from the VPN interface.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#excludeRoute(android.net.IpPrefix)>
pub fn[T : IsIpPrefix] VpnService_Builder::exclude_route(
  self : VpnService_Builder,
  prefix : T,
) -> VpnService_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_vpn_service_builder__exclude_route.invoke_obj_obj(
    self.0,
    prefix.as_ip_prefix().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
pub fn VpnService_Builder::exclude_route_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_service_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"<init>", b"(Landroid/net/VpnService;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#Builder(android.net.VpnService)>
pub fn[T : IsVpnService] VpnService_Builder::new(
  arg0 : T,
) -> VpnService_Builder {
  let made = m_vpn_service_builder__new.invoke_new_obj(
    arg0.as_vpn_service().as_jobject(),
  )
  match made {
    Some(obj) => VpnService_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_vpn_service_builder__set_blocking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"setBlocking", b"(Z)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Sets the VPN interface's file descriptor to be in blocking/non-blocking mode.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#setBlocking(boolean)>
pub fn VpnService_Builder::set_blocking(
  self : VpnService_Builder,
  blocking : Bool,
) -> VpnService_Builder {
  let args = m_vpn_service_builder__set_blocking.borrow_args(1)
  args.set_bool(0, blocking)
  let value = m_vpn_service_builder__set_blocking.invoke_obj(self.0, args)
  m_vpn_service_builder__set_blocking.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__set_configure_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"setConfigureIntent", b"(Landroid/app/PendingIntent;)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Set the `PendingIntent` to an activity for users to configure the VPN connection.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#setConfigureIntent(android.app.PendingIntent)>
pub fn VpnService_Builder::set_configure_intent(
  self : VpnService_Builder,
  intent : @JniRuntime.JObject,
) -> VpnService_Builder {
  let value = m_vpn_service_builder__set_configure_intent.invoke_obj_obj(
    self.0,
    intent.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__set_http_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"setHttpProxy", b"(Landroid/net/ProxyInfo;)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Sets an HTTP proxy for the VPN network.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#setHttpProxy(android.net.ProxyInfo)>
pub fn[T : IsProxyInfo] VpnService_Builder::set_http_proxy(
  self : VpnService_Builder,
  proxy_info : T,
) -> VpnService_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_vpn_service_builder__set_http_proxy.invoke_obj_obj(
    self.0,
    proxy_info.as_proxy_info().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
pub fn VpnService_Builder::set_http_proxy_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_vpn_service_builder__set_metered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"setMetered", b"(Z)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Marks the VPN network as metered.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#setMetered(boolean)>
pub fn VpnService_Builder::set_metered(
  self : VpnService_Builder,
  is_metered : Bool,
) -> VpnService_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_vpn_service_builder__set_metered.borrow_args(1)
  args.set_bool(0, is_metered)
  let value = m_vpn_service_builder__set_metered.invoke_obj(self.0, args)
  m_vpn_service_builder__set_metered.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
pub fn VpnService_Builder::set_metered_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_vpn_service_builder__set_mtu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"setMtu", b"(I)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Set the maximum transmission unit (MTU) of the VPN interface.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#setMtu(int)>
pub fn VpnService_Builder::set_mtu(
  self : VpnService_Builder,
  mtu : Int32,
) -> VpnService_Builder {
  let value = m_vpn_service_builder__set_mtu.invoke_obj_i32(self.0, mtu)
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__set_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"setSession", b"(Ljava/lang/String;)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Set the name of this session.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#setSession(java.lang.String)>
pub fn VpnService_Builder::set_session(
  self : VpnService_Builder,
  session : String,
) -> VpnService_Builder {
  let args = m_vpn_service_builder__set_session.borrow_args(1)
  args.set_string(0, session)
  let value = m_vpn_service_builder__set_session.invoke_obj(self.0, args)
  args.drop_locals()
  m_vpn_service_builder__set_session.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
let m_vpn_service_builder__set_underlying_networks : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnService$Builder", b"setUnderlyingNetworks", b"([Landroid/net/Network;)Landroid/net/VpnService$Builder;",
  false,
)

///|
/// Sets the underlying networks used by the VPN for its upstream connections.
/// Docs: <https://developer.android.com/reference/android/net/VpnService.Builder#setUnderlyingNetworks(android.net.Network[])>
pub fn VpnService_Builder::set_underlying_networks(
  self : VpnService_Builder,
  networks : @JniRuntime.JObjectArray[Network]?,
) -> VpnService_Builder {
  let held0 = match networks {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  let value = m_vpn_service_builder__set_underlying_networks.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      VpnService_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => VpnService_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] VpnService_Builder::cast(
  obj : T,
) -> VpnService_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
