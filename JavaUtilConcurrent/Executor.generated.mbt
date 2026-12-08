///|
/// java: java.util.concurrent.Executor
/// shell: name only
pub struct Executor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Executor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Executor with fn from_jobject(obj) {
  Executor(obj)
}

///|
pub impl @JniRuntime.JavaObject for Executor with fn static_class_name() {
  Some(b"java/util/concurrent/Executor")
}

///|
pub impl Eq for Executor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Executor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Executor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Executor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Executor with Eq::{equal, not_equal}

///|
pub extend Executor with Hash::{hash_combine, hash}

///|
pub extend Executor with Show::{output, to_string}

///|
pub impl @debug.Debug for Executor with fn to_repr(self) {
  @debug.Repr::opaque_("Executor", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Executor with @debug.Debug::{to_repr}

///|
pub(open) trait IsExecutor {
  fn as_executor(Self) -> Executor
}

///|
pub impl IsExecutor for Executor with fn as_executor(self) {
  self
}

///|
pub extend Executor with IsExecutor::{as_executor}
