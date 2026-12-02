/// java: androidx.constraintlayout.core.Metrics
/// shell: name only
pub struct Metrics(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Metrics with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Metrics with from_jobject(obj) {
  Metrics(obj)
}

pub impl @JniRuntime.JavaObject for Metrics with static_class_name() {
  Some(b"androidx/constraintlayout/core/Metrics")
}

pub impl Eq for Metrics with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Metrics with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Metrics with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Metrics with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Metrics with Eq::{equal, not_equal}

pub extend Metrics with Hash::{hash_combine, hash}

pub extend Metrics with Show::{output, to_string}

pub impl @debug.Debug for Metrics with to_repr(self) {
  @debug.Repr::opaque_("Metrics", @debug.Repr::literal(self.0.to_string()))
}

pub extend Metrics with @debug.Debug::{to_repr}

pub(open) trait IsMetrics {
  as_metrics(Self) -> Metrics
}

pub impl IsMetrics for Metrics with as_metrics(self) {
  self
}

pub extend Metrics with IsMetrics::{as_metrics}

