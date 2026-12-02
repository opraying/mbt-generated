/// java: android.hardware.biometrics.BiometricManager
/// shell: name only
pub struct BiometricManager(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for BiometricManager with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for BiometricManager with from_jobject(obj) {
  BiometricManager(obj)
}

pub impl @JniRuntime.JavaObject for BiometricManager with static_class_name() {
  Some(b"android/hardware/biometrics/BiometricManager")
}

pub impl Eq for BiometricManager with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for BiometricManager with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for BiometricManager with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend BiometricManager with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend BiometricManager with Eq::{equal, not_equal}

pub extend BiometricManager with Hash::{hash_combine, hash}

pub extend BiometricManager with Show::{output, to_string}

pub impl @debug.Debug for BiometricManager with to_repr(self) {
  @debug.Repr::opaque_("BiometricManager", @debug.Repr::literal(self.0.to_string()))
}

pub extend BiometricManager with @debug.Debug::{to_repr}

pub(open) trait IsBiometricManager {
  as_biometric_manager(Self) -> BiometricManager
}

pub impl IsBiometricManager for BiometricManager with as_biometric_manager(self) {
  self
}

pub extend BiometricManager with IsBiometricManager::{as_biometric_manager}

