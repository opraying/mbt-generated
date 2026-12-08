///|
/// java: androidx.constraintlayout.core.Metrics
/// shell: name only
pub struct Metrics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Metrics with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Metrics with fn from_jobject(obj) {
  Metrics(obj)
}

///|
pub impl @JniRuntime.JavaObject for Metrics with fn static_class_name() {
  Some(b"androidx/constraintlayout/core/Metrics")
}

///|
pub impl Eq for Metrics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Metrics with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Metrics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Metrics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Metrics with Eq::{equal, not_equal}

///|
pub extend Metrics with Hash::{hash_combine, hash}

///|
pub extend Metrics with Show::{output, to_string}

///|
pub impl @debug.Debug for Metrics with fn to_repr(self) {
  @debug.Repr::opaque_("Metrics", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Metrics with @debug.Debug::{to_repr}

///|
pub(open) trait IsMetrics {
  fn as_metrics(Self) -> Metrics
}

///|
pub impl IsMetrics for Metrics with fn as_metrics(self) {
  self
}

///|
pub extend Metrics with IsMetrics::{as_metrics}
