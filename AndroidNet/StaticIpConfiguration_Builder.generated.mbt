///|
/// Helper class to build a new instance of `StaticIpConfiguration`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration.Builder>
/// java: android.net.StaticIpConfiguration$Builder
pub struct StaticIpConfiguration_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StaticIpConfiguration_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StaticIpConfiguration_Builder with fn from_jobject(
  obj,
) {
  StaticIpConfiguration_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for StaticIpConfiguration_Builder with fn static_class_name() {
  Some(b"android/net/StaticIpConfiguration$Builder")
}

///|
pub impl Eq for StaticIpConfiguration_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StaticIpConfiguration_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StaticIpConfiguration_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StaticIpConfiguration_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StaticIpConfiguration_Builder with Eq::{equal, not_equal}

///|
pub extend StaticIpConfiguration_Builder with Hash::{hash_combine, hash}

///|
pub extend StaticIpConfiguration_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for StaticIpConfiguration_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StaticIpConfiguration_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StaticIpConfiguration_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsStaticIpConfiguration_Builder {
  fn as_static_ip_configuration_builder(Self) -> StaticIpConfiguration_Builder
}

///|
pub impl IsStaticIpConfiguration_Builder for StaticIpConfiguration_Builder with fn as_static_ip_configuration_builder(
  self,
) {
  self
}

///|
pub extend StaticIpConfiguration_Builder with IsStaticIpConfiguration_Builder::{
  as_static_ip_configuration_builder,
}

///|
pub impl @JavaLang.IsObject for StaticIpConfiguration_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StaticIpConfiguration_Builder with @JavaLang.IsObject::{as_object}

///|
let m_static_ip_configuration_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration$Builder", b"build", b"()Landroid/net/StaticIpConfiguration;",
  false,
)

///|
/// Create a `StaticIpConfiguration` from the parameters in this `Builder`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration.Builder#build()>
pub fn StaticIpConfiguration_Builder::build(
  self : StaticIpConfiguration_Builder,
) -> StaticIpConfiguration raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_static_ip_configuration_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticIpConfiguration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticIpConfiguration::from_jobject(obj)
  }
}

///|
pub fn StaticIpConfiguration_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration.Builder#Builder()>
pub fn StaticIpConfiguration_Builder::new() -> StaticIpConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_static_ip_configuration_builder__new.invoke_new_0()
  match made {
    Some(obj) => StaticIpConfiguration_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaticIpConfiguration_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn StaticIpConfiguration_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration_builder__set_dns_servers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration$Builder", b"setDnsServers", b"(Ljava/lang/Iterable;)Landroid/net/StaticIpConfiguration$Builder;",
  false,
)

///|
/// Set the addresses of the DNS servers included in the configuration; empty by default.
/// signature: (Ljava/lang/Iterable<Ljava/net/InetAddress;>;)Landroid/net/StaticIpConfiguration$Builder;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration.Builder#setDnsServers(java.lang.Iterable)>
pub fn[T : @JavaLang.IsIterable] StaticIpConfiguration_Builder::set_dns_servers(
  self : StaticIpConfiguration_Builder,
  dns_servers : T,
) -> StaticIpConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_static_ip_configuration_builder__set_dns_servers.invoke_obj_obj(
    self.0,
    dns_servers.as_iterable().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticIpConfiguration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticIpConfiguration_Builder::from_jobject(obj)
  }
}

///|
pub fn StaticIpConfiguration_Builder::set_dns_servers_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration_builder__set_domains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration$Builder", b"setDomains", b"(Ljava/lang/String;)Landroid/net/StaticIpConfiguration$Builder;",
  false,
)

///|
/// Sets the DNS domain search path to be used on the link; null by default.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration.Builder#setDomains(java.lang.String)>
pub fn StaticIpConfiguration_Builder::set_domains(
  self : StaticIpConfiguration_Builder,
  new_domains : String?,
) -> StaticIpConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_static_ip_configuration_builder__set_domains.borrow_args(1)
  args.set_string_opt(0, new_domains)
  let value = m_static_ip_configuration_builder__set_domains.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_static_ip_configuration_builder__set_domains.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticIpConfiguration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticIpConfiguration_Builder::from_jobject(obj)
  }
}

///|
pub fn StaticIpConfiguration_Builder::set_domains_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration_builder__set_gateway : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration$Builder", b"setGateway", b"(Ljava/net/InetAddress;)Landroid/net/StaticIpConfiguration$Builder;",
  false,
)

///|
/// Set the address of the gateway to be included in the configuration; null by default.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration.Builder#setGateway(java.net.InetAddress)>
pub fn[T : @JavaNet.IsInetAddress] StaticIpConfiguration_Builder::set_gateway(
  self : StaticIpConfiguration_Builder,
  gateway : T?,
) -> StaticIpConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match gateway {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_inet_address().as_jobject()
  }
  let value = m_static_ip_configuration_builder__set_gateway.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticIpConfiguration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticIpConfiguration_Builder::from_jobject(obj)
  }
}

///|
pub fn StaticIpConfiguration_Builder::set_gateway_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration_builder__set_ip_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration$Builder", b"setIpAddress", b"(Landroid/net/LinkAddress;)Landroid/net/StaticIpConfiguration$Builder;",
  false,
)

///|
/// Set the IP address to be included in the configuration.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration.Builder#setIpAddress(android.net.LinkAddress)>
pub fn[T : IsLinkAddress] StaticIpConfiguration_Builder::set_ip_address(
  self : StaticIpConfiguration_Builder,
  ip_address : T,
) -> StaticIpConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_static_ip_configuration_builder__set_ip_address.invoke_obj_obj(
    self.0,
    ip_address.as_link_address().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StaticIpConfiguration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StaticIpConfiguration_Builder::from_jobject(obj)
  }
}

///|
pub fn StaticIpConfiguration_Builder::set_ip_address_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] StaticIpConfiguration_Builder::cast(
  obj : T,
) -> StaticIpConfiguration_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
