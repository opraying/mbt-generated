///|
/// A incremental builder for IKEv2 VPN profiles
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder>
/// java: android.net.Ikev2VpnProfile$Builder
pub struct Ikev2VpnProfile_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Ikev2VpnProfile_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Ikev2VpnProfile_Builder with fn from_jobject(
  obj,
) {
  Ikev2VpnProfile_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Ikev2VpnProfile_Builder with fn static_class_name() {
  Some(b"android/net/Ikev2VpnProfile$Builder")
}

///|
pub impl Eq for Ikev2VpnProfile_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Ikev2VpnProfile_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Ikev2VpnProfile_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Ikev2VpnProfile_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Ikev2VpnProfile_Builder with Eq::{equal, not_equal}

///|
pub extend Ikev2VpnProfile_Builder with Hash::{hash_combine, hash}

///|
pub extend Ikev2VpnProfile_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Ikev2VpnProfile_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Ikev2VpnProfile_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Ikev2VpnProfile_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsIkev2VpnProfile_Builder {
  fn as_ikev2vpn_profile_builder(Self) -> Ikev2VpnProfile_Builder
}

///|
pub impl IsIkev2VpnProfile_Builder for Ikev2VpnProfile_Builder with fn as_ikev2vpn_profile_builder(
  self,
) {
  self
}

///|
pub extend Ikev2VpnProfile_Builder with IsIkev2VpnProfile_Builder::{
  as_ikev2vpn_profile_builder,
}

///|
pub impl @JavaLang.IsObject for Ikev2VpnProfile_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Ikev2VpnProfile_Builder with @JavaLang.IsObject::{as_object}

///|
let m_ikev2vpn_profile_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"build", b"()Landroid/net/Ikev2VpnProfile;",
  false,
)

///|
/// Validates, builds and provisions the VpnProfile.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#build()>
pub fn Ikev2VpnProfile_Builder::build(
  self : Ikev2VpnProfile_Builder,
) -> Ikev2VpnProfile raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::build_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Creates a new builder with the basic parameters of an IKEv2/IPsec VPN.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#Builder(java.lang.String,%20java.lang.String)>
pub fn Ikev2VpnProfile_Builder::new(
  server_addr : String,
  identity : String,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_ikev2vpn_profile_builder__new.borrow_args(2)
  args.set_string(0, server_addr)
  args.set_string(1, identity)
  let made = m_ikev2vpn_profile_builder__new.invoke_new(args)
  args.drop_locals()
  m_ikev2vpn_profile_builder__new.release_args()
  match made {
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Ikev2VpnProfile_Builder::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile_builder__new_ike_tunnel_connection_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"<init>", b"(Landroid/net/ipsec/ike/IkeTunnelConnectionParams;)V",
  false,
)

///|
/// Creates a new builder from a `IkeTunnelConnectionParams`
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#Builder(android.net.ipsec.ike.IkeTunnelConnectionParams)>
pub fn[T : @AndroidNetIpsecIke.IsIkeTunnelConnectionParams] Ikev2VpnProfile_Builder::new_ike_tunnel_connection_params(
  ike_tun_conn_params : T,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_ikev2vpn_profile_builder__new_ike_tunnel_connection_params.invoke_new_obj(
    ike_tun_conn_params.as_ike_tunnel_connection_params().as_jobject(),
  )
  match made {
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Ikev2VpnProfile_Builder::new_ike_tunnel_connection_params_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ikev2vpn_profile_builder__set_allowed_algorithms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"setAllowedAlgorithms", b"(Ljava/util/List;)Landroid/net/Ikev2VpnProfile$Builder;",
  false,
)

///|
/// Sets the allowable set of IPsec algorithms
/// signature: (Ljava/util/List<Ljava/lang/String;>;)Landroid/net/Ikev2VpnProfile$Builder;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#setAllowedAlgorithms(java.util.List)>
pub fn[T : @JavaUtil.IsList] Ikev2VpnProfile_Builder::set_allowed_algorithms(
  self : Ikev2VpnProfile_Builder,
  algorithm_names : T,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile_builder__set_allowed_algorithms.invoke_obj_obj(
    self.0,
    algorithm_names.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::set_allowed_algorithms_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile_builder__set_auth_digital_signature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"setAuthDigitalSignature", b"(Ljava/security/cert/X509Certificate;Ljava/security/PrivateKey;Ljava/security/cert/X509Certificate;)Landroid/net/Ikev2VpnProfile$Builder;",
  false,
)

///|
/// Set the IKEv2 authentication to use Digital Signature Authentication with the given key.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#setAuthDigitalSignature(java.security.cert.X509Certificate,%20java.security.PrivateKey,%20java.security.cert.X509Certificate)>
pub fn[
  T0 : @JavaSecurityCert.IsX509Certificate,
  T1 : @JavaSecurity.IsPrivateKey,
  T2 : @JavaSecurityCert.IsX509Certificate,
] Ikev2VpnProfile_Builder::set_auth_digital_signature(
  self : Ikev2VpnProfile_Builder,
  user_cert : T0,
  key : T1,
  server_root_ca : T2?,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_ikev2vpn_profile_builder__set_auth_digital_signature.borrow_args(
    3,
  )
  let held0 = user_cert.as_x509certificate().as_jobject()
  args.set_obj(0, held0)
  let held1 = key.as_private_key().as_jobject()
  args.set_obj(1, held1)
  let held2 = match server_root_ca {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_x509certificate().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_ikev2vpn_profile_builder__set_auth_digital_signature.invoke_obj(
    self.0,
    args,
  )
  m_ikev2vpn_profile_builder__set_auth_digital_signature.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::set_auth_digital_signature_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile_builder__set_auth_psk : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"setAuthPsk", b"([B)Landroid/net/Ikev2VpnProfile$Builder;",
  false,
)

///|
/// Set the IKEv2 authentication to use Preshared keys.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#setAuthPsk(byte[])>
pub fn Ikev2VpnProfile_Builder::set_auth_psk(
  self : Ikev2VpnProfile_Builder,
  psk : @JniRuntime.JByteArray,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile_builder__set_auth_psk.invoke_obj_obj(
    self.0,
    psk.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::set_auth_psk_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile_builder__set_auth_username_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"setAuthUsernamePassword", b"(Ljava/lang/String;Ljava/lang/String;Ljava/security/cert/X509Certificate;)Landroid/net/Ikev2VpnProfile$Builder;",
  false,
)

///|
/// Set the IKEv2 authentication to use the provided username/password.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#setAuthUsernamePassword(java.lang.String,%20java.lang.String,%20java.security.cert.X509Certificate)>
pub fn[T : @JavaSecurityCert.IsX509Certificate] Ikev2VpnProfile_Builder::set_auth_username_password(
  self : Ikev2VpnProfile_Builder,
  user : String,
  pass : String,
  server_root_ca : T?,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_ikev2vpn_profile_builder__set_auth_username_password.borrow_args(
    3,
  )
  args.set_string(0, user)
  args.set_string(1, pass)
  let held2 = match server_root_ca {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_x509certificate().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_ikev2vpn_profile_builder__set_auth_username_password.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_ikev2vpn_profile_builder__set_auth_username_password.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::set_auth_username_password_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile_builder__set_automatic_ip_version_selection_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"setAutomaticIpVersionSelectionEnabled",
  b"(Z)Landroid/net/Ikev2VpnProfile$Builder;", false,
)

///|
/// Sets the enabled state of the automatic IP version selection
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#setAutomaticIpVersionSelectionEnabled(boolean)>
pub fn Ikev2VpnProfile_Builder::set_automatic_ip_version_selection_enabled(
  self : Ikev2VpnProfile_Builder,
  is_enabled : Bool,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_ikev2vpn_profile_builder__set_automatic_ip_version_selection_enabled.borrow_args(
    1,
  )
  args.set_bool(0, is_enabled)
  let value = m_ikev2vpn_profile_builder__set_automatic_ip_version_selection_enabled.invoke_obj(
    self.0,
    args,
  )
  m_ikev2vpn_profile_builder__set_automatic_ip_version_selection_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::set_automatic_ip_version_selection_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_ikev2vpn_profile_builder__set_automatic_natt_keepalive_timer_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"setAutomaticNattKeepaliveTimerEnabled",
  b"(Z)Landroid/net/Ikev2VpnProfile$Builder;", false,
)

///|
/// Sets the enabled state of the automatic NAT-T keepalive timers Note that if this builder was constructed with a `IkeTunnelConnectionParams`, but this is called with `true`, the framework
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#setAutomaticNattKeepaliveTimerEnabled(boolean)>
pub fn Ikev2VpnProfile_Builder::set_automatic_natt_keepalive_timer_enabled(
  self : Ikev2VpnProfile_Builder,
  is_enabled : Bool,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_ikev2vpn_profile_builder__set_automatic_natt_keepalive_timer_enabled.borrow_args(
    1,
  )
  args.set_bool(0, is_enabled)
  let value = m_ikev2vpn_profile_builder__set_automatic_natt_keepalive_timer_enabled.invoke_obj(
    self.0,
    args,
  )
  m_ikev2vpn_profile_builder__set_automatic_natt_keepalive_timer_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::set_automatic_natt_keepalive_timer_enabled_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_ikev2vpn_profile_builder__set_bypassable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"setBypassable", b"(Z)Landroid/net/Ikev2VpnProfile$Builder;",
  false,
)

///|
/// Sets whether apps can bypass this VPN connection.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#setBypassable(boolean)>
pub fn Ikev2VpnProfile_Builder::set_bypassable(
  self : Ikev2VpnProfile_Builder,
  is_bypassable : Bool,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_ikev2vpn_profile_builder__set_bypassable.borrow_args(1)
  args.set_bool(0, is_bypassable)
  let value = m_ikev2vpn_profile_builder__set_bypassable.invoke_obj(
    self.0,
    args,
  )
  m_ikev2vpn_profile_builder__set_bypassable.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::set_bypassable_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile_builder__set_local_routes_excluded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"setLocalRoutesExcluded", b"(Z)Landroid/net/Ikev2VpnProfile$Builder;",
  false,
)

///|
/// Sets whether the local traffic is exempted from the VPN.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#setLocalRoutesExcluded(boolean)>
pub fn Ikev2VpnProfile_Builder::set_local_routes_excluded(
  self : Ikev2VpnProfile_Builder,
  exclude_local_routes : Bool,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_ikev2vpn_profile_builder__set_local_routes_excluded.borrow_args(
    1,
  )
  args.set_bool(0, exclude_local_routes)
  let value = m_ikev2vpn_profile_builder__set_local_routes_excluded.invoke_obj(
    self.0,
    args,
  )
  m_ikev2vpn_profile_builder__set_local_routes_excluded.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::set_local_routes_excluded_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ikev2vpn_profile_builder__set_max_mtu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"setMaxMtu", b"(I)Landroid/net/Ikev2VpnProfile$Builder;",
  false,
)

///|
/// Set the upper bound of the maximum transmission unit (MTU) of the VPN interface.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#setMaxMtu(int)>
pub fn Ikev2VpnProfile_Builder::set_max_mtu(
  self : Ikev2VpnProfile_Builder,
  mtu : Int32,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_ikev2vpn_profile_builder__set_max_mtu.invoke_obj_i32(
    self.0,
    mtu,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::set_max_mtu_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile_builder__set_metered : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"setMetered", b"(Z)Landroid/net/Ikev2VpnProfile$Builder;",
  false,
)

///|
/// Marks the VPN network as metered.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#setMetered(boolean)>
pub fn Ikev2VpnProfile_Builder::set_metered(
  self : Ikev2VpnProfile_Builder,
  is_metered : Bool,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_ikev2vpn_profile_builder__set_metered.borrow_args(1)
  args.set_bool(0, is_metered)
  let value = m_ikev2vpn_profile_builder__set_metered.invoke_obj(self.0, args)
  m_ikev2vpn_profile_builder__set_metered.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::set_metered_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile_builder__set_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"setProxy", b"(Landroid/net/ProxyInfo;)Landroid/net/Ikev2VpnProfile$Builder;",
  false,
)

///|
/// Sets a proxy for the VPN network.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#setProxy(android.net.ProxyInfo)>
pub fn[T : IsProxyInfo] Ikev2VpnProfile_Builder::set_proxy(
  self : Ikev2VpnProfile_Builder,
  proxy : T?,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match proxy {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_proxy_info().as_jobject()
  }
  let value = m_ikev2vpn_profile_builder__set_proxy.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::set_proxy_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_ikev2vpn_profile_builder__set_requires_internet_validation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Ikev2VpnProfile$Builder", b"setRequiresInternetValidation", b"(Z)Landroid/net/Ikev2VpnProfile$Builder;",
  false,
)

///|
/// Request that this VPN undergoes Internet validation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/Ikev2VpnProfile.Builder#setRequiresInternetValidation(boolean)>
pub fn Ikev2VpnProfile_Builder::set_requires_internet_validation(
  self : Ikev2VpnProfile_Builder,
  requires_internet_validation : Bool,
) -> Ikev2VpnProfile_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_ikev2vpn_profile_builder__set_requires_internet_validation.borrow_args(
    1,
  )
  args.set_bool(0, requires_internet_validation)
  let value = m_ikev2vpn_profile_builder__set_requires_internet_validation.invoke_obj(
    self.0,
    args,
  )
  m_ikev2vpn_profile_builder__set_requires_internet_validation.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Ikev2VpnProfile_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Ikev2VpnProfile_Builder::from_jobject(obj)
  }
}

///|
pub fn Ikev2VpnProfile_Builder::set_requires_internet_validation_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] Ikev2VpnProfile_Builder::cast(
  obj : T,
) -> Ikev2VpnProfile_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
