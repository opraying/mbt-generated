///|
/// java: java.util.concurrent.ExecutorService
/// shell: name only
pub struct ExecutorService {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for ExecutorService with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for ExecutorService with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for ExecutorService with fn static_class_name() {
  Some(b"java/util/concurrent/ExecutorService")
}

///|
pub impl Eq for ExecutorService with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for ExecutorService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for ExecutorService with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend ExecutorService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend ExecutorService with Eq::{equal, not_equal}

///|
pub extend ExecutorService with Hash::{hash_combine, hash}

///|
pub extend ExecutorService with Show::{output, to_string}

///|
pub impl @debug.Debug for ExecutorService with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExecutorService",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend ExecutorService with @debug.Debug::{to_repr}

///|
pub(open) trait IsExecutorService {
  fn as_executor_service(Self) -> ExecutorService
}

///|
pub impl IsExecutorService for ExecutorService with fn as_executor_service(self) {
  self
}

///|
pub extend ExecutorService with IsExecutorService::{as_executor_service}

///|
pub impl IsExecutor for ExecutorService with fn as_executor(self) {
  Executor::from_jobject(self.obj)
}

///|
pub extend ExecutorService with IsExecutor::{as_executor}
