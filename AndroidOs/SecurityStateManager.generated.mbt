///|
/// SecurityStateManager provides the functionality to query the security status of the system and platform components.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SecurityStateManager>
/// java: android.os.SecurityStateManager
pub struct SecurityStateManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecurityStateManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecurityStateManager with fn from_jobject(
  obj,
) {
  SecurityStateManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecurityStateManager with fn static_class_name() {
  Some(b"android/os/SecurityStateManager")
}

///|
pub impl Eq for SecurityStateManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecurityStateManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecurityStateManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecurityStateManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecurityStateManager with Eq::{equal, not_equal}

///|
pub extend SecurityStateManager with Hash::{hash_combine, hash}

///|
pub extend SecurityStateManager with Show::{output, to_string}

///|
pub impl @debug.Debug for SecurityStateManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SecurityStateManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecurityStateManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecurityStateManager {
  fn as_security_state_manager(Self) -> SecurityStateManager
}

///|
pub impl IsSecurityStateManager for SecurityStateManager with fn as_security_state_manager(
  self,
) {
  self
}

///|
pub extend SecurityStateManager with IsSecurityStateManager::{
  as_security_state_manager,
}

///|
pub impl @JavaLang.IsObject for SecurityStateManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SecurityStateManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/os/SecurityStateManager#KEY_KERNEL_VERSION>
pub const SecurityStateManager_KEY_KERNEL_VERSION : String = "kernel_version"

///|
/// Docs: <https://developer.android.com/reference/android/os/SecurityStateManager#KEY_SYSTEM_SPL>
pub const SecurityStateManager_KEY_SYSTEM_SPL : String = "system_spl"

///|
/// Docs: <https://developer.android.com/reference/android/os/SecurityStateManager#KEY_VENDOR_SPL>
pub const SecurityStateManager_KEY_VENDOR_SPL : String = "vendor_spl"

///|
let m_security_state_manager__global_security_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/SecurityStateManager", b"getGlobalSecurityState", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Returns the current global security state.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/SecurityStateManager#getGlobalSecurityState()>
pub fn SecurityStateManager::global_security_state(
  self : SecurityStateManager,
) -> Bundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_security_state_manager__global_security_state.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Bundle::from_jobject(obj)
  }
}

///|
pub fn SecurityStateManager::global_security_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] SecurityStateManager::cast(
  obj : T,
) -> SecurityStateManager? {
  @JniRuntime.cast(obj.as_jobject())
}
