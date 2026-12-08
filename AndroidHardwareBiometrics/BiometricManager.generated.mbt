///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager>
/// java: android.hardware.biometrics.BiometricManager
pub struct BiometricManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricManager with fn from_jobject(obj) {
  BiometricManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricManager with fn static_class_name() {
  Some(b"android/hardware/biometrics/BiometricManager")
}

///|
pub impl Eq for BiometricManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricManager with Eq::{equal, not_equal}

///|
pub extend BiometricManager with Hash::{hash_combine, hash}

///|
pub extend BiometricManager with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BiometricManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricManager {
  fn as_biometric_manager(Self) -> BiometricManager
}

///|
pub impl IsBiometricManager for BiometricManager with fn as_biometric_manager(
  self,
) {
  self
}

///|
pub extend BiometricManager with IsBiometricManager::{as_biometric_manager}

///|
pub impl @JavaLang.IsObject for BiometricManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager#BIOMETRIC_ERROR_HW_UNAVAILABLE>
pub const BiometricManager_BIOMETRIC_ERROR_HW_UNAVAILABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager#BIOMETRIC_ERROR_NONE_ENROLLED>
pub const BiometricManager_BIOMETRIC_ERROR_NONE_ENROLLED : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager#BIOMETRIC_ERROR_NO_HARDWARE>
pub const BiometricManager_BIOMETRIC_ERROR_NO_HARDWARE : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager#BIOMETRIC_ERROR_SECURITY_UPDATE_REQUIRED>
pub const BiometricManager_BIOMETRIC_ERROR_SECURITY_UPDATE_REQUIRED : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager#BIOMETRIC_NO_AUTHENTICATION>
pub const BiometricManager_BIOMETRIC_NO_AUTHENTICATION : Int64 = -1L

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager#BIOMETRIC_SUCCESS>
pub const BiometricManager_BIOMETRIC_SUCCESS : Int32 = 0

///|
let m_biometric_manager__can_authenticate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricManager", b"canAuthenticate", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager#canAuthenticate()>
pub fn BiometricManager::can_authenticate(
  self : BiometricManager,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_biometric_manager__can_authenticate.invoke_i32_0(self.0)
  value
}

///|
pub fn BiometricManager::can_authenticate_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_biometric_manager__can_authenticate_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricManager", b"canAuthenticate", b"(I)I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager#canAuthenticate(int)>
pub fn BiometricManager::can_authenticate_int(
  self : BiometricManager,
  authenticators : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_biometric_manager__can_authenticate_int.invoke_i32_i32(
    self.0,
    authenticators,
  )
  value
}

///|
pub fn BiometricManager::can_authenticate_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_biometric_manager__get_last_authentication_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricManager", b"getLastAuthenticationTime",
  b"(I)J", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager#getLastAuthenticationTime(int)>
pub fn BiometricManager::get_last_authentication_time(
  self : BiometricManager,
  authenticators : Int32,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_biometric_manager__get_last_authentication_time.invoke_i64_i32(
    self.0,
    authenticators,
  )
  value
}

///|
pub fn BiometricManager::get_last_authentication_time_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_biometric_manager__get_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/biometrics/BiometricManager", b"getStrings", b"(I)Landroid/hardware/biometrics/BiometricManager$Strings;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager#getStrings(int)>
pub fn BiometricManager::get_strings(
  self : BiometricManager,
  authenticators : Int32,
) -> BiometricManager_Strings raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_biometric_manager__get_strings.invoke_obj_i32(
    self.0,
    authenticators,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BiometricManager_Strings::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BiometricManager_Strings::from_jobject(obj)
  }
}

///|
pub fn BiometricManager::get_strings_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] BiometricManager::cast(
  obj : T,
) -> BiometricManager? {
  @JniRuntime.cast(obj.as_jobject())
}
