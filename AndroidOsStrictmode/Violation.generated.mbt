/// java: android.os.strictmode.Violation
/// shell: name only
pub struct Violation(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Violation with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Violation with from_jobject(obj) {
  Violation(obj)
}

pub impl @JniRuntime.JavaObject for Violation with static_class_name() {
  Some(b"android/os/strictmode/Violation")
}

pub impl Eq for Violation with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Violation with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Violation with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Violation with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Violation with Eq::{equal, not_equal}

pub extend Violation with Hash::{hash_combine, hash}

pub extend Violation with Show::{output, to_string}

pub impl @debug.Debug for Violation with to_repr(self) {
  @debug.Repr::opaque_("Violation", @debug.Repr::literal(self.0.to_string()))
}

pub extend Violation with @debug.Debug::{to_repr}

pub(open) trait IsViolation {
  as_violation(Self) -> Violation
}

pub impl IsViolation for Violation with as_violation(self) {
  self
}

pub extend Violation with IsViolation::{as_violation}

