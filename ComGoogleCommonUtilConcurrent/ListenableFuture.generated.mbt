///|
/// java: com.google.common.util.concurrent.ListenableFuture
/// shell: name only
pub struct ListenableFuture[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for ListenableFuture[V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for ListenableFuture[V] with fn from_jobject(
  obj,
) {
  ListenableFuture(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for ListenableFuture[V] with fn static_class_name() {
  Some(b"com/google/common/util/concurrent/ListenableFuture")
}

///|
pub impl[V] Eq for ListenableFuture[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for ListenableFuture[V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for ListenableFuture[V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListenableFuture with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListenableFuture with Eq::{equal, not_equal}

///|
pub extend ListenableFuture with Hash::{hash_combine, hash}

///|
pub extend ListenableFuture with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for ListenableFuture[V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListenableFuture",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListenableFuture with @debug.Debug::{to_repr}

///|
pub(open) trait IsListenableFuture {
  fn as_listenable_future(Self) -> ListenableFuture[@JniRuntime.JObject]
}

///|
pub impl[V] IsListenableFuture for ListenableFuture[V] with fn as_listenable_future(
  self,
) {
  ListenableFuture::from_jobject(self.0)
}

///|
pub extend ListenableFuture with IsListenableFuture::{as_listenable_future}
