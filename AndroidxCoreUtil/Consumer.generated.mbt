///|
/// java: androidx.core.util.Consumer
/// shell: name only
pub struct Consumer[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Consumer[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Consumer[T] with fn from_jobject(obj) {
  Consumer(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Consumer[T] with fn static_class_name() {
  Some(b"androidx/core/util/Consumer")
}

///|
pub impl[T] Eq for Consumer[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Consumer[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Consumer[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Consumer with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Consumer with Eq::{equal, not_equal}

///|
pub extend Consumer with Hash::{hash_combine, hash}

///|
pub extend Consumer with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Consumer[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Consumer", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Consumer with @debug.Debug::{to_repr}

///|
pub(open) trait IsConsumer {
  fn as_consumer(Self) -> Consumer[@JniRuntime.JObject]
}

///|
pub impl[T] IsConsumer for Consumer[T] with fn as_consumer(self) {
  Consumer::from_jobject(self.0)
}

///|
pub extend Consumer with IsConsumer::{as_consumer}
