///|
/// java: java.util.concurrent.atomic.AtomicInteger
/// shell: name only
pub struct AtomicInteger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AtomicInteger with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AtomicInteger with fn from_jobject(obj) {
  AtomicInteger(obj)
}

///|
pub impl @JniRuntime.JavaObject for AtomicInteger with fn static_class_name() {
  Some(b"java/util/concurrent/atomic/AtomicInteger")
}

///|
pub impl Eq for AtomicInteger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AtomicInteger with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AtomicInteger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AtomicInteger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AtomicInteger with Eq::{equal, not_equal}

///|
pub extend AtomicInteger with Hash::{hash_combine, hash}

///|
pub extend AtomicInteger with Show::{output, to_string}

///|
pub impl @debug.Debug for AtomicInteger with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AtomicInteger",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AtomicInteger with @debug.Debug::{to_repr}

///|
pub(open) trait IsAtomicInteger {
  fn as_atomic_integer(Self) -> AtomicInteger
}

///|
pub impl IsAtomicInteger for AtomicInteger with fn as_atomic_integer(self) {
  self
}

///|
pub extend AtomicInteger with IsAtomicInteger::{as_atomic_integer}
