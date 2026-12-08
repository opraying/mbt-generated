///|
/// java: java.util.concurrent.Callable
/// shell: name only
pub struct Callable[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for Callable[V] with fn as_jobject(self) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for Callable[V] with fn from_jobject(obj) {
  Callable(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for Callable[V] with fn static_class_name() {
  Some(b"java/util/concurrent/Callable")
}

///|
pub impl[V] Eq for Callable[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for Callable[V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for Callable[V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Callable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Callable with Eq::{equal, not_equal}

///|
pub extend Callable with Hash::{hash_combine, hash}

///|
pub extend Callable with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for Callable[V] with fn to_repr(self) {
  @debug.Repr::opaque_("Callable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Callable with @debug.Debug::{to_repr}

///|
pub(open) trait IsCallable {
  fn as_callable(Self) -> Callable[@JniRuntime.JObject]
}

///|
pub impl[V] IsCallable for Callable[V] with fn as_callable(self) {
  Callable::from_jobject(self.0)
}

///|
pub extend Callable with IsCallable::{as_callable}
