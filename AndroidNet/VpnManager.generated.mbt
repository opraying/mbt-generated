///|
/// This class provides an interface for apps to manage platform VPN profiles
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnManager>
/// java: android.net.VpnManager
pub struct VpnManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VpnManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VpnManager with fn from_jobject(obj) {
  VpnManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for VpnManager with fn static_class_name() {
  Some(b"android/net/VpnManager")
}

///|
pub impl Eq for VpnManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VpnManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VpnManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VpnManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VpnManager with Eq::{equal, not_equal}

///|
pub extend VpnManager with Hash::{hash_combine, hash}

///|
pub extend VpnManager with Show::{output, to_string}

///|
pub impl @debug.Debug for VpnManager with fn to_repr(self) {
  @debug.Repr::opaque_("VpnManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend VpnManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsVpnManager {
  fn as_vpn_manager(Self) -> VpnManager
}

///|
pub impl IsVpnManager for VpnManager with fn as_vpn_manager(self) {
  self
}

///|
pub extend VpnManager with IsVpnManager::{as_vpn_manager}

///|
pub impl @JavaLang.IsObject for VpnManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VpnManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#ACTION_VPN_MANAGER_EVENT>
pub const VpnManager_ACTION_VPN_MANAGER_EVENT : String = "android.net.action.VPN_MANAGER_EVENT"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#CATEGORY_EVENT_ALWAYS_ON_STATE_CHANGED>
pub const VpnManager_CATEGORY_EVENT_ALWAYS_ON_STATE_CHANGED : String = "android.net.category.EVENT_ALWAYS_ON_STATE_CHANGED"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#CATEGORY_EVENT_DEACTIVATED_BY_USER>
pub const VpnManager_CATEGORY_EVENT_DEACTIVATED_BY_USER : String = "android.net.category.EVENT_DEACTIVATED_BY_USER"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#CATEGORY_EVENT_IKE_ERROR>
pub const VpnManager_CATEGORY_EVENT_IKE_ERROR : String = "android.net.category.EVENT_IKE_ERROR"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#CATEGORY_EVENT_NETWORK_ERROR>
pub const VpnManager_CATEGORY_EVENT_NETWORK_ERROR : String = "android.net.category.EVENT_NETWORK_ERROR"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#ERROR_CLASS_NOT_RECOVERABLE>
pub const VpnManager_ERROR_CLASS_NOT_RECOVERABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#ERROR_CLASS_RECOVERABLE>
pub const VpnManager_ERROR_CLASS_RECOVERABLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#ERROR_CODE_NETWORK_IO>
pub const VpnManager_ERROR_CODE_NETWORK_IO : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#ERROR_CODE_NETWORK_LOST>
pub const VpnManager_ERROR_CODE_NETWORK_LOST : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#ERROR_CODE_NETWORK_PROTOCOL_TIMEOUT>
pub const VpnManager_ERROR_CODE_NETWORK_PROTOCOL_TIMEOUT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#ERROR_CODE_NETWORK_UNKNOWN_HOST>
pub const VpnManager_ERROR_CODE_NETWORK_UNKNOWN_HOST : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#EXTRA_ERROR_CLASS>
pub const VpnManager_EXTRA_ERROR_CLASS : String = "android.net.extra.ERROR_CLASS"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#EXTRA_ERROR_CODE>
pub const VpnManager_EXTRA_ERROR_CODE : String = "android.net.extra.ERROR_CODE"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#EXTRA_SESSION_KEY>
pub const VpnManager_EXTRA_SESSION_KEY : String = "android.net.extra.SESSION_KEY"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#EXTRA_TIMESTAMP_MILLIS>
pub const VpnManager_EXTRA_TIMESTAMP_MILLIS : String = "android.net.extra.TIMESTAMP_MILLIS"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#EXTRA_UNDERLYING_LINK_PROPERTIES>
pub const VpnManager_EXTRA_UNDERLYING_LINK_PROPERTIES : String = "android.net.extra.UNDERLYING_LINK_PROPERTIES"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#EXTRA_UNDERLYING_NETWORK>
pub const VpnManager_EXTRA_UNDERLYING_NETWORK : String = "android.net.extra.UNDERLYING_NETWORK"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#EXTRA_UNDERLYING_NETWORK_CAPABILITIES>
pub const VpnManager_EXTRA_UNDERLYING_NETWORK_CAPABILITIES : String = "android.net.extra.UNDERLYING_NETWORK_CAPABILITIES"

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#EXTRA_VPN_PROFILE_STATE>
pub const VpnManager_EXTRA_VPN_PROFILE_STATE : String = "android.net.extra.VPN_PROFILE_STATE"

///|
let m_vpn_manager__delete_provisioned_vpn_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnManager", b"deleteProvisionedVpnProfile", b"()V", false,
)

///|
/// Delete the VPN profile configuration that was provisioned by the calling app
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#deleteProvisionedVpnProfile()>
pub fn VpnManager::delete_provisioned_vpn_profile(
  self : VpnManager,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_vpn_manager__delete_provisioned_vpn_profile.invoke_void_0(self.0)
}

///|
pub fn VpnManager::delete_provisioned_vpn_profile_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vpn_manager__provision_vpn_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnManager", b"provisionVpnProfile", b"(Landroid/net/PlatformVpnProfile;)Landroid/content/Intent;",
  false,
)

///|
/// Install a VpnProfile configuration keyed on the calling app's package name.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#provisionVpnProfile(android.net.PlatformVpnProfile)>
pub fn[T : IsPlatformVpnProfile] VpnManager::provision_vpn_profile(
  self : VpnManager,
  profile : T,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_vpn_manager__provision_vpn_profile.invoke_obj_obj(
    self.0,
    profile.as_platform_vpn_profile().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
pub fn VpnManager::provision_vpn_profile_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vpn_manager__provisioned_vpn_profile_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnManager", b"getProvisionedVpnProfileState", b"()Landroid/net/VpnProfileState;",
  false,
)

///|
/// Retrieve the VpnProfileState for the profile provisioned by the calling package.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#getProvisionedVpnProfileState()>
pub fn VpnManager::provisioned_vpn_profile_state(
  self : VpnManager,
) -> VpnProfileState? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_vpn_manager__provisioned_vpn_profile_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(VpnProfileState::from_jobject(obj))
  }
}

///|
pub fn VpnManager::provisioned_vpn_profile_state_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_manager__start_provisioned_vpn_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnManager", b"startProvisionedVpnProfile", b"()V", false,
)

///|
/// Request the startup of a previously provisioned VPN.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#startProvisionedVpnProfile()>
pub fn VpnManager::start_provisioned_vpn_profile(
  self : VpnManager,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_vpn_manager__start_provisioned_vpn_profile.invoke_void_0(self.0)
}

///|
pub fn VpnManager::start_provisioned_vpn_profile_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_vpn_manager__start_provisioned_vpn_profile_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnManager", b"startProvisionedVpnProfileSession", b"()Ljava/lang/String;",
  false,
)

///|
/// Request the startup of a previously provisioned VPN.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#startProvisionedVpnProfileSession()>
pub fn VpnManager::start_provisioned_vpn_profile_session(
  self : VpnManager,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_vpn_manager__start_provisioned_vpn_profile_session.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn VpnManager::start_provisioned_vpn_profile_session_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_manager__stop_provisioned_vpn_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnManager", b"stopProvisionedVpnProfile", b"()V", false,
)

///|
/// Tear down the VPN provided by the calling app (if any)
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnManager#stopProvisionedVpnProfile()>
pub fn VpnManager::stop_provisioned_vpn_profile(
  self : VpnManager,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_vpn_manager__stop_provisioned_vpn_profile.invoke_void_0(self.0)
}

///|
pub fn VpnManager::stop_provisioned_vpn_profile_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] VpnManager::cast(obj : T) -> VpnManager? {
  @JniRuntime.cast(obj.as_jobject())
}
