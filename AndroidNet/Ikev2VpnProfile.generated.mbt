///|
/// The Ikev2VpnProfile is a configuration for the platform setup of IKEv2/IPsec VPNs.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile>
/// java: android.net.Ikev2VpnProfile
pub struct Ikev2VpnProfile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Ikev2VpnProfile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Ikev2VpnProfile with fn from_jobject(obj) {
  Ikev2VpnProfile(obj)
}

///|
pub impl @JniRuntime.JavaObject for Ikev2VpnProfile with fn static_class_name() {
  Some(b"android/net/Ikev2VpnProfile")
}

///|
pub impl Eq for Ikev2VpnProfile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Ikev2VpnProfile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Ikev2VpnProfile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Ikev2VpnProfile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Ikev2VpnProfile with Eq::{equal, not_equal}

///|
pub extend Ikev2VpnProfile with Hash::{hash_combine, hash}

///|
pub extend Ikev2VpnProfile with Show::{output, to_string}

///|
pub impl @debug.Debug for Ikev2VpnProfile with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Ikev2VpnProfile",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Ikev2VpnProfile with @debug.Debug::{to_repr}

///|
pub(open) trait IsIkev2VpnProfile {
  fn as_ikev2vpn_profile(Self) -> Ikev2VpnProfile
}

///|
pub impl IsIkev2VpnProfile for Ikev2VpnProfile with fn as_ikev2vpn_profile(self) {
  self
}

///|
pub extend Ikev2VpnProfile with IsIkev2VpnProfile::{as_ikev2vpn_profile}

///|
pub impl IsPlatformVpnProfile for Ikev2VpnProfile with fn as_platform_vpn_profile(
  self,
) {
  PlatformVpnProfile::from_jobject(self.0)
}

///|
pub extend Ikev2VpnProfile with IsPlatformVpnProfile::{as_platform_vpn_profile}

///|
pub impl @JavaLang.IsObject for Ikev2VpnProfile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Ikev2VpnProfile with @JavaLang.IsObject::{as_object}

///|
let m_ikev2vpn_profile__allowed_algorithms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"getAllowedAlgorithms", b"()Ljava/util/List;",
  false,
)

///|
/// Returns all the algorithms allowed by this VPN profile.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#getAllowedAlgorithms()>
pub fn Ikev2VpnProfile::allowed_algorithms(
  self : Ikev2VpnProfile,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__allowed_algorithms.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile::allowed_algorithms_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Ikev2VpnProfile::equals(
  self : Ikev2VpnProfile,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_ikev2vpn_profile__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn Ikev2VpnProfile::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#hashCode()>
pub fn Ikev2VpnProfile::hash_code(
  self : Ikev2VpnProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn Ikev2VpnProfile::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__ike_tunnel_connection_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"getIkeTunnelConnectionParams", b"()Landroid/net/ipsec/ike/IkeTunnelConnectionParams;",
  false,
)

///|
/// Retrieves the ikeTunnelConnectionParams contains IKEv2 configurations, if any was set.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#getIkeTunnelConnectionParams()>
pub fn Ikev2VpnProfile::ike_tunnel_connection_params(
  self : Ikev2VpnProfile,
) -> @AndroidNetIpsecIke.IkeTunnelConnectionParams? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_ikev2vpn_profile__ike_tunnel_connection_params.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidNetIpsecIke.IkeTunnelConnectionParams::from_jobject(obj))
  }
}

///|
pub fn Ikev2VpnProfile::ike_tunnel_connection_params_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ikev2vpn_profile__is_automatic_ip_version_selection_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"isAutomaticIpVersionSelectionEnabled", b"()Z",
  false,
)

///|
/// Returns whether automatic IP version selection is enabled.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#isAutomaticIpVersionSelectionEnabled()>
pub fn Ikev2VpnProfile::is_automatic_ip_version_selection_enabled(
  self : Ikev2VpnProfile,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_ikev2vpn_profile__is_automatic_ip_version_selection_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Ikev2VpnProfile::is_automatic_ip_version_selection_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_ikev2vpn_profile__is_automatic_natt_keepalive_timer_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"isAutomaticNattKeepaliveTimerEnabled", b"()Z",
  false,
)

///|
/// Returns whether automatic NAT-T keepalive timers are enabled.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#isAutomaticNattKeepaliveTimerEnabled()>
pub fn Ikev2VpnProfile::is_automatic_natt_keepalive_timer_enabled(
  self : Ikev2VpnProfile,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_ikev2vpn_profile__is_automatic_natt_keepalive_timer_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Ikev2VpnProfile::is_automatic_natt_keepalive_timer_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_ikev2vpn_profile__is_bypassable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"isBypassable", b"()Z", false,
)

///|
/// Returns whether or not the VPN profile should be bypassable.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#isBypassable()>
pub fn Ikev2VpnProfile::is_bypassable(
  self : Ikev2VpnProfile,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__is_bypassable.invoke_bool_0(self.0)
  value
}

///|
pub fn Ikev2VpnProfile::is_bypassable_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__is_metered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"isMetered", b"()Z", false,
)

///|
/// Returns whether or not the VPN profile should be always considered metered.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#isMetered()>
pub fn Ikev2VpnProfile::is_metered(
  self : Ikev2VpnProfile,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__is_metered.invoke_bool_0(self.0)
  value
}

///|
pub fn Ikev2VpnProfile::is_metered_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__max_mtu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"getMaxMtu", b"()I", false,
)

///|
/// Retrieves the maximum MTU set for this VPN profile.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#getMaxMtu()>
pub fn Ikev2VpnProfile::max_mtu(
  self : Ikev2VpnProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__max_mtu.invoke_i32_0(self.0)
  value
}

///|
pub fn Ikev2VpnProfile::max_mtu_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"getPassword", b"()Ljava/lang/String;", false,
)

///|
/// Retrieves the password.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#getPassword()>
pub fn Ikev2VpnProfile::password(
  self : Ikev2VpnProfile,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__password.invoke_string_0(self.0)
  value
}

///|
pub fn Ikev2VpnProfile::password_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__preshared_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"getPresharedKey", b"()[B", false,
)

///|
/// Retrieves the pre-shared key.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#getPresharedKey()>
pub fn Ikev2VpnProfile::preshared_key(
  self : Ikev2VpnProfile,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__preshared_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn Ikev2VpnProfile::preshared_key_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__proxy_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"getProxyInfo", b"()Landroid/net/ProxyInfo;",
  false,
)

///|
/// Retrieves the proxy information if any was set
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#getProxyInfo()>
pub fn Ikev2VpnProfile::proxy_info(
  self : Ikev2VpnProfile,
) -> ProxyInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__proxy_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ProxyInfo::from_jobject(obj))
  }
}

///|
pub fn Ikev2VpnProfile::proxy_info_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__rsa_private_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"getRsaPrivateKey", b"()Ljava/security/PrivateKey;",
  false,
)

///|
/// Retrieves the RSA private key.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#getRsaPrivateKey()>
pub fn Ikev2VpnProfile::rsa_private_key(
  self : Ikev2VpnProfile,
) -> @JavaSecurity.PrivateKey? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__rsa_private_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.PrivateKey::from_jobject(obj))
  }
}

///|
pub fn Ikev2VpnProfile::rsa_private_key_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__server_addr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"getServerAddr", b"()Ljava/lang/String;", false,
)

///|
/// Retrieves the server address string.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#getServerAddr()>
pub fn Ikev2VpnProfile::server_addr(
  self : Ikev2VpnProfile,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__server_addr.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Ikev2VpnProfile::server_addr_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__server_root_ca_cert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"getServerRootCaCert", b"()Ljava/security/cert/X509Certificate;",
  false,
)

///|
/// Retrieves the certificate for the server's root CA.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#getServerRootCaCert()>
pub fn Ikev2VpnProfile::server_root_ca_cert(
  self : Ikev2VpnProfile,
) -> @JavaSecurityCert.X509Certificate? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__server_root_ca_cert.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurityCert.X509Certificate::from_jobject(obj))
  }
}

///|
pub fn Ikev2VpnProfile::server_root_ca_cert_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#toString()>
pub fn Ikev2VpnProfile::to_string_(
  self : Ikev2VpnProfile,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn Ikev2VpnProfile::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__user_cert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"getUserCert", b"()Ljava/security/cert/X509Certificate;",
  false,
)

///|
/// Retrieves the user certificate, if any was set.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#getUserCert()>
pub fn Ikev2VpnProfile::user_cert(
  self : Ikev2VpnProfile,
) -> @JavaSecurityCert.X509Certificate? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__user_cert.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurityCert.X509Certificate::from_jobject(obj))
  }
}

///|
pub fn Ikev2VpnProfile::user_cert_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__user_identity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"getUserIdentity", b"()Ljava/lang/String;", false,
)

///|
/// Retrieves the user identity.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#getUserIdentity()>
pub fn Ikev2VpnProfile::user_identity(
  self : Ikev2VpnProfile,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__user_identity.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn Ikev2VpnProfile::user_identity_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile__username : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile", b"getUsername", b"()Ljava/lang/String;", false,
)

///|
/// Retrieves the username.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile#getUsername()>
pub fn Ikev2VpnProfile::username(
  self : Ikev2VpnProfile,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile__username.invoke_string_0(self.0)
  value
}

///|
pub fn Ikev2VpnProfile::username_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] Ikev2VpnProfile::cast(
  obj : T,
) -> Ikev2VpnProfile? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the profile integer type.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/PlatformVpnProfile#getType()>
pub fn Ikev2VpnProfile::get_type(
  self : Ikev2VpnProfile,
) -> Int32 raise @JniRuntime.JniError {
  self.as_platform_vpn_profile().get_type()
}

///|
/// Returns whether the local traffic is exempted from the VPN.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/PlatformVpnProfile#areLocalRoutesExcluded()>
pub fn Ikev2VpnProfile::are_local_routes_excluded(
  self : Ikev2VpnProfile,
) -> Bool raise @JniRuntime.JniError {
  self.as_platform_vpn_profile().are_local_routes_excluded()
}

///|
/// Returns whether this VPN should undergo Internet validation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/PlatformVpnProfile#isInternetValidationRequired()>
pub fn Ikev2VpnProfile::is_internet_validation_required(
  self : Ikev2VpnProfile,
) -> Bool raise @JniRuntime.JniError {
  self.as_platform_vpn_profile().is_internet_validation_required()
}

///|
/// Returns a type string describing the VPN profile type
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/PlatformVpnProfile#getTypeString()>
pub fn Ikev2VpnProfile::type_string(
  self : Ikev2VpnProfile,
) -> String raise @JniRuntime.JniError {
  self.as_platform_vpn_profile().type_string()
}
