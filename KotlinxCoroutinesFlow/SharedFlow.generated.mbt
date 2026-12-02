/// java: kotlinx.coroutines.flow.SharedFlow
/// shell: name only
pub struct SharedFlow[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for SharedFlow[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for SharedFlow[T] with from_jobject(obj) {
  SharedFlow(obj)
}

pub impl[T] @JniRuntime.JavaObject for SharedFlow[T] with static_class_name() {
  Some(b"kotlinx/coroutines/flow/SharedFlow")
}

pub impl[T] Eq for SharedFlow[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for SharedFlow[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for SharedFlow[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SharedFlow with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SharedFlow with Eq::{equal, not_equal}

pub extend SharedFlow with Hash::{hash_combine, hash}

pub extend SharedFlow with Show::{output, to_string}

pub impl[T] @debug.Debug for SharedFlow[T] with to_repr(self) {
  @debug.Repr::opaque_("SharedFlow", @debug.Repr::literal(self.0.to_string()))
}

pub extend SharedFlow with @debug.Debug::{to_repr}

pub(open) trait IsSharedFlow {
  as_shared_flow(Self) -> SharedFlow[@JniRuntime.JObject]
}

pub impl[T] IsSharedFlow for SharedFlow[T] with as_shared_flow(self) {
  SharedFlow::from_jobject(self.0)
}

pub extend SharedFlow with IsSharedFlow::{as_shared_flow}

pub impl[T] IsFlow for SharedFlow[T] with as_flow(self) {
  Flow::from_jobject(self.0)
}

pub extend SharedFlow with IsFlow::{as_flow}

