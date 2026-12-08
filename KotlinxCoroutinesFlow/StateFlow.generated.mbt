///|
/// java: kotlinx.coroutines.flow.StateFlow
/// shell: name only
pub struct StateFlow[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for StateFlow[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for StateFlow[T] with fn from_jobject(obj) {
  StateFlow(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for StateFlow[T] with fn static_class_name() {
  Some(b"kotlinx/coroutines/flow/StateFlow")
}

///|
pub impl[T] Eq for StateFlow[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for StateFlow[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for StateFlow[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StateFlow with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StateFlow with Eq::{equal, not_equal}

///|
pub extend StateFlow with Hash::{hash_combine, hash}

///|
pub extend StateFlow with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for StateFlow[T] with fn to_repr(self) {
  @debug.Repr::opaque_("StateFlow", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StateFlow with @debug.Debug::{to_repr}

///|
pub(open) trait IsStateFlow {
  fn as_state_flow(Self) -> StateFlow[@JniRuntime.JObject]
}

///|
pub impl[T] IsStateFlow for StateFlow[T] with fn as_state_flow(self) {
  StateFlow::from_jobject(self.0)
}

///|
pub extend StateFlow with IsStateFlow::{as_state_flow}

///|
pub impl[T] IsFlow for StateFlow[T] with fn as_flow(self) {
  Flow::from_jobject(self.0)
}

///|
pub extend StateFlow with IsFlow::{as_flow}

///|
pub impl[T] IsSharedFlow for StateFlow[T] with fn as_shared_flow(self) {
  SharedFlow::from_jobject(self.0)
}

///|
pub extend StateFlow with IsSharedFlow::{as_shared_flow}
