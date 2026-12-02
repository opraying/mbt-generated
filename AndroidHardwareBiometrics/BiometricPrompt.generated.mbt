/// java: android.hardware.biometrics.BiometricPrompt
/// shell: name only
pub struct BiometricPrompt(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for BiometricPrompt with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for BiometricPrompt with from_jobject(obj) {
  BiometricPrompt(obj)
}

pub impl @JniRuntime.JavaObject for BiometricPrompt with static_class_name() {
  Some(b"android/hardware/biometrics/BiometricPrompt")
}

pub impl Eq for BiometricPrompt with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for BiometricPrompt with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for BiometricPrompt with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend BiometricPrompt with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend BiometricPrompt with Eq::{equal, not_equal}

pub extend BiometricPrompt with Hash::{hash_combine, hash}

pub extend BiometricPrompt with Show::{output, to_string}

pub impl @debug.Debug for BiometricPrompt with to_repr(self) {
  @debug.Repr::opaque_("BiometricPrompt", @debug.Repr::literal(self.0.to_string()))
}

pub extend BiometricPrompt with @debug.Debug::{to_repr}

pub(open) trait IsBiometricPrompt {
  as_biometric_prompt(Self) -> BiometricPrompt
}

pub impl IsBiometricPrompt for BiometricPrompt with as_biometric_prompt(self) {
  self
}

pub extend BiometricPrompt with IsBiometricPrompt::{as_biometric_prompt}

