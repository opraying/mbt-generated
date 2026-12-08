///|
/// java: kotlinx.coroutines.Job
/// shell: name only
pub struct Job(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Job with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Job with fn from_jobject(obj) {
  Job(obj)
}

///|
pub impl @JniRuntime.JavaObject for Job with fn static_class_name() {
  Some(b"kotlinx/coroutines/Job")
}

///|
pub impl Eq for Job with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Job with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Job with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Job with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Job with Eq::{equal, not_equal}

///|
pub extend Job with Hash::{hash_combine, hash}

///|
pub extend Job with Show::{output, to_string}

///|
pub impl @debug.Debug for Job with fn to_repr(self) {
  @debug.Repr::opaque_("Job", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Job with @debug.Debug::{to_repr}

///|
pub(open) trait IsJob {
  fn as_job(Self) -> Job
}

///|
pub impl IsJob for Job with fn as_job(self) {
  self
}

///|
pub extend Job with IsJob::{as_job}
