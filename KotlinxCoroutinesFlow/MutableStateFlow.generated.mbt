///|
/// java: kotlinx.coroutines.flow.MutableStateFlow
/// shell: name only
pub struct MutableStateFlow[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for MutableStateFlow[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for MutableStateFlow[T] with fn from_jobject(
  obj,
) {
  MutableStateFlow(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for MutableStateFlow[T] with fn static_class_name() {
  Some(b"kotlinx/coroutines/flow/MutableStateFlow")
}

///|
pub impl[T] Eq for MutableStateFlow[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for MutableStateFlow[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for MutableStateFlow[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableStateFlow with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableStateFlow with Eq::{equal, not_equal}

///|
pub extend MutableStateFlow with Hash::{hash_combine, hash}

///|
pub extend MutableStateFlow with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for MutableStateFlow[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MutableStateFlow",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MutableStateFlow with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableStateFlow {
  fn as_mutable_state_flow(Self) -> MutableStateFlow[@JniRuntime.JObject]
}

///|
pub impl[T] IsMutableStateFlow for MutableStateFlow[T] with fn as_mutable_state_flow(
  self,
) {
  MutableStateFlow::from_jobject(self.0)
}

///|
pub extend MutableStateFlow with IsMutableStateFlow::{as_mutable_state_flow}

///|
pub impl[T] IsFlow for MutableStateFlow[T] with fn as_flow(self) {
  Flow::from_jobject(self.0)
}

///|
pub extend MutableStateFlow with IsFlow::{as_flow}

///|
pub impl[T] IsFlowCollector for MutableStateFlow[T] with fn as_flow_collector(
  self,
) {
  FlowCollector::from_jobject(self.0)
}

///|
pub extend MutableStateFlow with IsFlowCollector::{as_flow_collector}

///|
pub impl[T] IsMutableSharedFlow for MutableStateFlow[T] with fn as_mutable_shared_flow(
  self,
) {
  MutableSharedFlow::from_jobject(self.0)
}

///|
pub extend MutableStateFlow with IsMutableSharedFlow::{as_mutable_shared_flow}

///|
pub impl[T] IsSharedFlow for MutableStateFlow[T] with fn as_shared_flow(self) {
  SharedFlow::from_jobject(self.0)
}

///|
pub extend MutableStateFlow with IsSharedFlow::{as_shared_flow}

///|
pub impl[T] IsStateFlow for MutableStateFlow[T] with fn as_state_flow(self) {
  StateFlow::from_jobject(self.0)
}

///|
pub extend MutableStateFlow with IsStateFlow::{as_state_flow}
