///|
/// java: kotlin.coroutines.Continuation
/// shell: name only
pub struct Continuation[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Continuation[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Continuation[T] with fn from_jobject(obj) {
  Continuation(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Continuation[T] with fn static_class_name() {
  Some(b"kotlin/coroutines/Continuation")
}

///|
pub impl[T] Eq for Continuation[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Continuation[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Continuation[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Continuation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Continuation with Eq::{equal, not_equal}

///|
pub extend Continuation with Hash::{hash_combine, hash}

///|
pub extend Continuation with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Continuation[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Continuation", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Continuation with @debug.Debug::{to_repr}

///|
pub(open) trait IsContinuation {
  fn as_continuation(Self) -> Continuation[@JniRuntime.JObject]
}

///|
pub impl[T] IsContinuation for Continuation[T] with fn as_continuation(self) {
  Continuation::from_jobject(self.0)
}

///|
pub extend Continuation with IsContinuation::{as_continuation}
