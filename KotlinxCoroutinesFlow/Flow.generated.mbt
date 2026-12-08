///|
/// java: kotlinx.coroutines.flow.Flow
/// shell: name only
pub struct Flow[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Flow[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Flow[T] with fn from_jobject(obj) {
  Flow(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Flow[T] with fn static_class_name() {
  Some(b"kotlinx/coroutines/flow/Flow")
}

///|
pub impl[T] Eq for Flow[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Flow[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Flow[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Flow with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Flow with Eq::{equal, not_equal}

///|
pub extend Flow with Hash::{hash_combine, hash}

///|
pub extend Flow with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Flow[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Flow", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Flow with @debug.Debug::{to_repr}

///|
pub(open) trait IsFlow {
  fn as_flow(Self) -> Flow[@JniRuntime.JObject]
}

///|
pub impl[T] IsFlow for Flow[T] with fn as_flow(self) {
  Flow::from_jobject(self.0)
}

///|
pub extend Flow with IsFlow::{as_flow}
