///|
/// Builder used to construct `IpConfiguration` objects.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration.Builder>
/// java: android.net.IpConfiguration$Builder
pub struct IpConfiguration_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IpConfiguration_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IpConfiguration_Builder with fn from_jobject(
  obj,
) {
  IpConfiguration_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for IpConfiguration_Builder with fn static_class_name() {
  Some(b"android/net/IpConfiguration$Builder")
}

///|
pub impl Eq for IpConfiguration_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IpConfiguration_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IpConfiguration_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IpConfiguration_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IpConfiguration_Builder with Eq::{equal, not_equal}

///|
pub extend IpConfiguration_Builder with Hash::{hash_combine, hash}

///|
pub extend IpConfiguration_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for IpConfiguration_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IpConfiguration_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IpConfiguration_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsIpConfiguration_Builder {
  fn as_ip_configuration_builder(Self) -> IpConfiguration_Builder
}

///|
pub impl IsIpConfiguration_Builder for IpConfiguration_Builder with fn as_ip_configuration_builder(
  self,
) {
  self
}

///|
pub extend IpConfiguration_Builder with IsIpConfiguration_Builder::{
  as_ip_configuration_builder,
}

///|
pub impl @JavaLang.IsObject for IpConfiguration_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IpConfiguration_Builder with @JavaLang.IsObject::{as_object}

///|
let m_ip_configuration_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpConfiguration$Builder", b"build", b"()Landroid/net/IpConfiguration;",
  false,
)

///|
/// Construct an `IpConfiguration`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration.Builder#build()>
pub fn IpConfiguration_Builder::build(
  self : IpConfiguration_Builder,
) -> IpConfiguration raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_ip_configuration_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      IpConfiguration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpConfiguration::from_jobject(obj)
  }
}

///|
pub fn IpConfiguration_Builder::build_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ip_configuration_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpConfiguration$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration.Builder#Builder()>
pub fn IpConfiguration_Builder::new() -> IpConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_ip_configuration_builder__new.invoke_new_0()
  match made {
    Some(obj) => IpConfiguration_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IpConfiguration_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn IpConfiguration_Builder::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ip_configuration_builder__set_http_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpConfiguration$Builder", b"setHttpProxy", b"(Landroid/net/ProxyInfo;)Landroid/net/IpConfiguration$Builder;",
  false,
)

///|
/// Set a proxy configuration.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration.Builder#setHttpProxy(android.net.ProxyInfo)>
pub fn[T : IsProxyInfo] IpConfiguration_Builder::set_http_proxy(
  self : IpConfiguration_Builder,
  proxy_info : T?,
) -> IpConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match proxy_info {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_proxy_info().as_jobject()
  }
  let value = m_ip_configuration_builder__set_http_proxy.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IpConfiguration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpConfiguration_Builder::from_jobject(obj)
  }
}

///|
pub fn IpConfiguration_Builder::set_http_proxy_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ip_configuration_builder__set_static_ip_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpConfiguration$Builder", b"setStaticIpConfiguration", b"(Landroid/net/StaticIpConfiguration;)Landroid/net/IpConfiguration$Builder;",
  false,
)

///|
/// Set a static IP configuration.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration.Builder#setStaticIpConfiguration(android.net.StaticIpConfiguration)>
pub fn[T : IsStaticIpConfiguration] IpConfiguration_Builder::set_static_ip_configuration(
  self : IpConfiguration_Builder,
  config : T?,
) -> IpConfiguration_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match config {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_static_ip_configuration().as_jobject()
  }
  let value = m_ip_configuration_builder__set_static_ip_configuration.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IpConfiguration_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpConfiguration_Builder::from_jobject(obj)
  }
}

///|
pub fn IpConfiguration_Builder::set_static_ip_configuration_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] IpConfiguration_Builder::cast(
  obj : T,
) -> IpConfiguration_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
