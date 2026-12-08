///|
/// java: kotlinx.coroutines.Deferred
/// shell: name only
pub struct Deferred[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Deferred[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Deferred[T] with fn from_jobject(obj) {
  Deferred(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Deferred[T] with fn static_class_name() {
  Some(b"kotlinx/coroutines/Deferred")
}

///|
pub impl[T] Eq for Deferred[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Deferred[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Deferred[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Deferred with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Deferred with Eq::{equal, not_equal}

///|
pub extend Deferred with Hash::{hash_combine, hash}

///|
pub extend Deferred with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Deferred[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Deferred", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Deferred with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeferred {
  fn as_deferred(Self) -> Deferred[@JniRuntime.JObject]
}

///|
pub impl[T] IsDeferred for Deferred[T] with fn as_deferred(self) {
  Deferred::from_jobject(self.0)
}

///|
pub extend Deferred with IsDeferred::{as_deferred}

///|
pub impl[T] IsJob for Deferred[T] with fn as_job(self) {
  Job::from_jobject(self.0)
}

///|
pub extend Deferred with IsJob::{as_job}
