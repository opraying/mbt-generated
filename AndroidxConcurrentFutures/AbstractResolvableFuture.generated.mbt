///|
/// java: androidx.concurrent.futures.AbstractResolvableFuture
/// shell: name only
pub struct AbstractResolvableFuture[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for AbstractResolvableFuture[V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for AbstractResolvableFuture[V] with fn from_jobject(
  obj,
) {
  AbstractResolvableFuture(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for AbstractResolvableFuture[V] with fn static_class_name() {
  Some(b"androidx/concurrent/futures/AbstractResolvableFuture")
}

///|
pub impl[V] Eq for AbstractResolvableFuture[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for AbstractResolvableFuture[V] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for AbstractResolvableFuture[V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbstractResolvableFuture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbstractResolvableFuture with Eq::{equal, not_equal}

///|
pub extend AbstractResolvableFuture with Hash::{hash_combine, hash}

///|
pub extend AbstractResolvableFuture with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for AbstractResolvableFuture[V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbstractResolvableFuture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbstractResolvableFuture with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbstractResolvableFuture {
  fn as_abstract_resolvable_future(Self) -> AbstractResolvableFuture[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[V] IsAbstractResolvableFuture for AbstractResolvableFuture[V] with fn as_abstract_resolvable_future(
  self,
) {
  AbstractResolvableFuture::from_jobject(self.0)
}

///|
pub extend AbstractResolvableFuture with IsAbstractResolvableFuture::{
  as_abstract_resolvable_future,
}
