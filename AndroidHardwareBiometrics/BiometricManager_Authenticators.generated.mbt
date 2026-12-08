///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager.Authenticators>
/// java: android.hardware.biometrics.BiometricManager$Authenticators
pub struct BiometricManager_Authenticators(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BiometricManager_Authenticators with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BiometricManager_Authenticators with fn from_jobject(
  obj,
) {
  BiometricManager_Authenticators(obj)
}

///|
pub impl @JniRuntime.JavaObject for BiometricManager_Authenticators with fn static_class_name() {
  Some(b"android/hardware/biometrics/BiometricManager$Authenticators")
}

///|
pub impl Eq for BiometricManager_Authenticators with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BiometricManager_Authenticators with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BiometricManager_Authenticators with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BiometricManager_Authenticators with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BiometricManager_Authenticators with Eq::{equal, not_equal}

///|
pub extend BiometricManager_Authenticators with Hash::{hash_combine, hash}

///|
pub extend BiometricManager_Authenticators with Show::{output, to_string}

///|
pub impl @debug.Debug for BiometricManager_Authenticators with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BiometricManager_Authenticators",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BiometricManager_Authenticators with @debug.Debug::{to_repr}

///|
pub(open) trait IsBiometricManager_Authenticators {
  fn as_biometric_manager_authenticators(Self) -> BiometricManager_Authenticators
}

///|
pub impl IsBiometricManager_Authenticators for BiometricManager_Authenticators with fn as_biometric_manager_authenticators(
  self,
) {
  self
}

///|
pub extend BiometricManager_Authenticators with IsBiometricManager_Authenticators::{
  as_biometric_manager_authenticators,
}

///|
pub impl @JavaLang.IsObject for BiometricManager_Authenticators with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BiometricManager_Authenticators with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager.Authenticators#BIOMETRIC_STRONG>
pub const BiometricManager_Authenticators_BIOMETRIC_STRONG : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager.Authenticators#BIOMETRIC_WEAK>
pub const BiometricManager_Authenticators_BIOMETRIC_WEAK : Int32 = 255

///|
/// Docs: <https://developer.android.com/reference/android/hardware/biometrics/BiometricManager.Authenticators#DEVICE_CREDENTIAL>
pub const BiometricManager_Authenticators_DEVICE_CREDENTIAL : Int32 = 32768

///|
pub fn[T : @JniRuntime.JavaObject] BiometricManager_Authenticators::cast(
  obj : T,
) -> BiometricManager_Authenticators? {
  @JniRuntime.cast(obj.as_jobject())
}
