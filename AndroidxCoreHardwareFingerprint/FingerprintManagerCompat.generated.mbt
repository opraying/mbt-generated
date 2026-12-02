/// java: androidx.core.hardware.fingerprint.FingerprintManagerCompat
/// shell: name only
pub struct FingerprintManagerCompat(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for FingerprintManagerCompat with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for FingerprintManagerCompat with from_jobject(obj) {
  FingerprintManagerCompat(obj)
}

pub impl @JniRuntime.JavaObject for FingerprintManagerCompat with static_class_name() {
  Some(b"androidx/core/hardware/fingerprint/FingerprintManagerCompat")
}

pub impl Eq for FingerprintManagerCompat with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for FingerprintManagerCompat with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for FingerprintManagerCompat with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend FingerprintManagerCompat with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend FingerprintManagerCompat with Eq::{equal, not_equal}

pub extend FingerprintManagerCompat with Hash::{hash_combine, hash}

pub extend FingerprintManagerCompat with Show::{output, to_string}

pub impl @debug.Debug for FingerprintManagerCompat with to_repr(self) {
  @debug.Repr::opaque_("FingerprintManagerCompat", @debug.Repr::literal(self.0.to_string()))
}

pub extend FingerprintManagerCompat with @debug.Debug::{to_repr}

pub(open) trait IsFingerprintManagerCompat {
  as_fingerprint_manager_compat(Self) -> FingerprintManagerCompat
}

pub impl IsFingerprintManagerCompat for FingerprintManagerCompat with as_fingerprint_manager_compat(self) {
  self
}

pub extend FingerprintManagerCompat with IsFingerprintManagerCompat::{as_fingerprint_manager_compat}

