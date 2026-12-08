///|
/// PlatformVpnProfile represents a configuration for a platform-based VPN implementation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/PlatformVpnProfile>
/// java: android.net.PlatformVpnProfile
pub struct PlatformVpnProfile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlatformVpnProfile with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlatformVpnProfile with fn from_jobject(obj) {
  PlatformVpnProfile(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlatformVpnProfile with fn static_class_name() {
  Some(b"android/net/PlatformVpnProfile")
}

///|
pub impl Eq for PlatformVpnProfile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PlatformVpnProfile with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlatformVpnProfile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlatformVpnProfile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlatformVpnProfile with Eq::{equal, not_equal}

///|
pub extend PlatformVpnProfile with Hash::{hash_combine, hash}

///|
pub extend PlatformVpnProfile with Show::{output, to_string}

///|
pub impl @debug.Debug for PlatformVpnProfile with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PlatformVpnProfile",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlatformVpnProfile with @debug.Debug::{to_repr}

///|
pub(open) trait IsPlatformVpnProfile {
  fn as_platform_vpn_profile(Self) -> PlatformVpnProfile
}

///|
pub impl IsPlatformVpnProfile for PlatformVpnProfile with fn as_platform_vpn_profile(
  self,
) {
  self
}

///|
pub extend PlatformVpnProfile with IsPlatformVpnProfile::{
  as_platform_vpn_profile,
}

///|
pub impl @JavaLang.IsObject for PlatformVpnProfile with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlatformVpnProfile with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/PlatformVpnProfile#TYPE_IKEV2_IPSEC_PSK>
pub const PlatformVpnProfile_TYPE_IKEV2_IPSEC_PSK : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/net/PlatformVpnProfile#TYPE_IKEV2_IPSEC_RSA>
pub const PlatformVpnProfile_TYPE_IKEV2_IPSEC_RSA : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/net/PlatformVpnProfile#TYPE_IKEV2_IPSEC_USER_PASS>
pub const PlatformVpnProfile_TYPE_IKEV2_IPSEC_USER_PASS : Int32 = 6

///|
let m_platform_vpn_profile__are_local_routes_excluded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/PlatformVpnProfile", b"areLocalRoutesExcluded", b"()Z", false,
)

///|
/// Returns whether the local traffic is exempted from the VPN.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/PlatformVpnProfile#areLocalRoutesExcluded()>
pub fn PlatformVpnProfile::are_local_routes_excluded(
  self : PlatformVpnProfile,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_platform_vpn_profile__are_local_routes_excluded.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PlatformVpnProfile::are_local_routes_excluded_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_platform_vpn_profile__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/PlatformVpnProfile", b"getType", b"()I", false,
)

///|
/// Returns the profile integer type.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/PlatformVpnProfile#getType()>
pub fn PlatformVpnProfile::get_type(
  self : PlatformVpnProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_platform_vpn_profile__get_type.invoke_i32_0(self.0)
  value
}

///|
pub fn PlatformVpnProfile::get_type_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_platform_vpn_profile__is_internet_validation_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/PlatformVpnProfile", b"isInternetValidationRequired", b"()Z", false,
)

///|
/// Returns whether this VPN should undergo Internet validation.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/PlatformVpnProfile#isInternetValidationRequired()>
pub fn PlatformVpnProfile::is_internet_validation_required(
  self : PlatformVpnProfile,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_platform_vpn_profile__is_internet_validation_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn PlatformVpnProfile::is_internet_validation_required_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_platform_vpn_profile__type_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/PlatformVpnProfile", b"getTypeString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a type string describing the VPN profile type
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/PlatformVpnProfile#getTypeString()>
pub fn PlatformVpnProfile::type_string(
  self : PlatformVpnProfile,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_platform_vpn_profile__type_string.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn PlatformVpnProfile::type_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] PlatformVpnProfile::cast(
  obj : T,
) -> PlatformVpnProfile? {
  @JniRuntime.cast(obj.as_jobject())
}
