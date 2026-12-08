///|
/// java: java.util.concurrent.CancellationException
/// shell: name only
pub struct CancellationException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CancellationException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CancellationException with fn from_jobject(
  obj,
) {
  CancellationException(obj)
}

///|
pub impl @JniRuntime.JavaObject for CancellationException with fn static_class_name() {
  Some(b"java/util/concurrent/CancellationException")
}

///|
pub impl Eq for CancellationException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CancellationException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CancellationException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CancellationException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CancellationException with Eq::{equal, not_equal}

///|
pub extend CancellationException with Hash::{hash_combine, hash}

///|
pub extend CancellationException with Show::{output, to_string}

///|
pub impl @debug.Debug for CancellationException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CancellationException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CancellationException with @debug.Debug::{to_repr}

///|
pub(open) trait IsCancellationException {
  fn as_cancellation_exception(Self) -> CancellationException
}

///|
pub impl IsCancellationException for CancellationException with fn as_cancellation_exception(
  self,
) {
  self
}

///|
pub extend CancellationException with IsCancellationException::{
  as_cancellation_exception,
}
