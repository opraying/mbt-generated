///|
/// java: androidx.concurrent.futures.ResolvableFuture
/// shell: name only
pub struct ResolvableFuture[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for ResolvableFuture[V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for ResolvableFuture[V] with fn from_jobject(
  obj,
) {
  ResolvableFuture(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for ResolvableFuture[V] with fn static_class_name() {
  Some(b"androidx/concurrent/futures/ResolvableFuture")
}

///|
pub impl[V] Eq for ResolvableFuture[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for ResolvableFuture[V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for ResolvableFuture[V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ResolvableFuture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ResolvableFuture with Eq::{equal, not_equal}

///|
pub extend ResolvableFuture with Hash::{hash_combine, hash}

///|
pub extend ResolvableFuture with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for ResolvableFuture[V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ResolvableFuture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ResolvableFuture with @debug.Debug::{to_repr}

///|
pub(open) trait IsResolvableFuture {
  fn as_resolvable_future(Self) -> ResolvableFuture[@JniRuntime.JObject]
}

///|
pub impl[V] IsResolvableFuture for ResolvableFuture[V] with fn as_resolvable_future(
  self,
) {
  ResolvableFuture::from_jobject(self.0)
}

///|
pub extend ResolvableFuture with IsResolvableFuture::{as_resolvable_future}

///|
pub impl[V] IsAbstractResolvableFuture for ResolvableFuture[V] with fn as_abstract_resolvable_future(
  self,
) {
  AbstractResolvableFuture::from_jobject(self.0)
}

///|
pub extend ResolvableFuture with IsAbstractResolvableFuture::{
  as_abstract_resolvable_future,
}
