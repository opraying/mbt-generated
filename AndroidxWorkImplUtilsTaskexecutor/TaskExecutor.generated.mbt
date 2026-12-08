///|
/// java: androidx.work.impl.utils.taskexecutor.TaskExecutor
/// shell: name only
pub struct TaskExecutor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TaskExecutor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TaskExecutor with fn from_jobject(obj) {
  TaskExecutor(obj)
}

///|
pub impl @JniRuntime.JavaObject for TaskExecutor with fn static_class_name() {
  Some(b"androidx/work/impl/utils/taskexecutor/TaskExecutor")
}

///|
pub impl Eq for TaskExecutor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TaskExecutor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TaskExecutor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TaskExecutor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TaskExecutor with Eq::{equal, not_equal}

///|
pub extend TaskExecutor with Hash::{hash_combine, hash}

///|
pub extend TaskExecutor with Show::{output, to_string}

///|
pub impl @debug.Debug for TaskExecutor with fn to_repr(self) {
  @debug.Repr::opaque_("TaskExecutor", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TaskExecutor with @debug.Debug::{to_repr}

///|
pub(open) trait IsTaskExecutor {
  fn as_task_executor(Self) -> TaskExecutor
}

///|
pub impl IsTaskExecutor for TaskExecutor with fn as_task_executor(self) {
  self
}

///|
pub extend TaskExecutor with IsTaskExecutor::{as_task_executor}
