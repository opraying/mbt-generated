///|
/// java: androidx.work.impl.model.WorkSpec
/// shell: name only
pub struct WorkSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkSpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkSpec with fn from_jobject(obj) {
  WorkSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkSpec with fn static_class_name() {
  Some(b"androidx/work/impl/model/WorkSpec")
}

///|
pub impl Eq for WorkSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkSpec with Eq::{equal, not_equal}

///|
pub extend WorkSpec with Hash::{hash_combine, hash}

///|
pub extend WorkSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkSpec with fn to_repr(self) {
  @debug.Repr::opaque_("WorkSpec", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WorkSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkSpec {
  fn as_work_spec(Self) -> WorkSpec
}

///|
pub impl IsWorkSpec for WorkSpec with fn as_work_spec(self) {
  self
}

///|
pub extend WorkSpec with IsWorkSpec::{as_work_spec}
