///|
/// java: java.util.concurrent.Future
/// shell: name only
pub struct Future[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for Future[V] with fn as_jobject(self) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for Future[V] with fn from_jobject(obj) {
  Future(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for Future[V] with fn static_class_name() {
  Some(b"java/util/concurrent/Future")
}

///|
pub impl[V] Eq for Future[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for Future[V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for Future[V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Future with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Future with Eq::{equal, not_equal}

///|
pub extend Future with Hash::{hash_combine, hash}

///|
pub extend Future with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for Future[V] with fn to_repr(self) {
  @debug.Repr::opaque_("Future", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Future with @debug.Debug::{to_repr}

///|
pub(open) trait IsFuture {
  fn as_future(Self) -> Future[@JniRuntime.JObject]
}

///|
pub impl[V] IsFuture for Future[V] with fn as_future(self) {
  Future::from_jobject(self.0)
}

///|
pub extend Future with IsFuture::{as_future}
