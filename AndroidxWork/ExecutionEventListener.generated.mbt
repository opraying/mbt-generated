///|
/// Docs: <https://developer.android.com/reference/androidx/work/ExecutionEventListener>
/// java: androidx.work.ExecutionEventListener
pub struct ExecutionEventListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExecutionEventListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExecutionEventListener with fn from_jobject(
  obj,
) {
  ExecutionEventListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExecutionEventListener with fn static_class_name() {
  Some(b"androidx/work/ExecutionEventListener")
}

///|
pub impl Eq for ExecutionEventListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExecutionEventListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExecutionEventListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExecutionEventListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExecutionEventListener with Eq::{equal, not_equal}

///|
pub extend ExecutionEventListener with Hash::{hash_combine, hash}

///|
pub extend ExecutionEventListener with Show::{output, to_string}

///|
pub impl @debug.Debug for ExecutionEventListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExecutionEventListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExecutionEventListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsExecutionEventListener {
  fn as_execution_event_listener(Self) -> ExecutionEventListener
}

///|
pub impl IsExecutionEventListener for ExecutionEventListener with fn as_execution_event_listener(
  self,
) {
  self
}

///|
pub extend ExecutionEventListener with IsExecutionEventListener::{
  as_execution_event_listener,
}

///|
pub impl @JavaLang.IsObject for ExecutionEventListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExecutionEventListener with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ExecutionEventListener::cast(
  obj : T,
) -> ExecutionEventListener? {
  @JniRuntime.cast(obj.as_jobject())
}
