///|
/// java: kotlinx.coroutines.flow.MutableSharedFlow
/// shell: name only
pub struct MutableSharedFlow[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for MutableSharedFlow[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for MutableSharedFlow[T] with fn from_jobject(
  obj,
) {
  MutableSharedFlow(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for MutableSharedFlow[T] with fn static_class_name() {
  Some(b"kotlinx/coroutines/flow/MutableSharedFlow")
}

///|
pub impl[T] Eq for MutableSharedFlow[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for MutableSharedFlow[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for MutableSharedFlow[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableSharedFlow with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableSharedFlow with Eq::{equal, not_equal}

///|
pub extend MutableSharedFlow with Hash::{hash_combine, hash}

///|
pub extend MutableSharedFlow with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for MutableSharedFlow[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MutableSharedFlow",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MutableSharedFlow with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableSharedFlow {
  fn as_mutable_shared_flow(Self) -> MutableSharedFlow[@JniRuntime.JObject]
}

///|
pub impl[T] IsMutableSharedFlow for MutableSharedFlow[T] with fn as_mutable_shared_flow(
  self,
) {
  MutableSharedFlow::from_jobject(self.0)
}

///|
pub extend MutableSharedFlow with IsMutableSharedFlow::{as_mutable_shared_flow}

///|
pub impl[T] IsFlow for MutableSharedFlow[T] with fn as_flow(self) {
  Flow::from_jobject(self.0)
}

///|
pub extend MutableSharedFlow with IsFlow::{as_flow}

///|
pub impl[T] IsFlowCollector for MutableSharedFlow[T] with fn as_flow_collector(
  self,
) {
  FlowCollector::from_jobject(self.0)
}

///|
pub extend MutableSharedFlow with IsFlowCollector::{as_flow_collector}

///|
pub impl[T] IsSharedFlow for MutableSharedFlow[T] with fn as_shared_flow(self) {
  SharedFlow::from_jobject(self.0)
}

///|
pub extend MutableSharedFlow with IsSharedFlow::{as_shared_flow}
