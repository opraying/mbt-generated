///|
/// java: java.util.concurrent.atomic.AtomicBoolean
/// shell: name only
pub struct AtomicBoolean(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AtomicBoolean with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AtomicBoolean with fn from_jobject(obj) {
  AtomicBoolean(obj)
}

///|
pub impl @JniRuntime.JavaObject for AtomicBoolean with fn static_class_name() {
  Some(b"java/util/concurrent/atomic/AtomicBoolean")
}

///|
pub impl Eq for AtomicBoolean with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AtomicBoolean with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AtomicBoolean with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AtomicBoolean with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AtomicBoolean with Eq::{equal, not_equal}

///|
pub extend AtomicBoolean with Hash::{hash_combine, hash}

///|
pub extend AtomicBoolean with Show::{output, to_string}

///|
pub impl @debug.Debug for AtomicBoolean with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AtomicBoolean",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AtomicBoolean with @debug.Debug::{to_repr}

///|
pub(open) trait IsAtomicBoolean {
  fn as_atomic_boolean(Self) -> AtomicBoolean
}

///|
pub impl IsAtomicBoolean for AtomicBoolean with fn as_atomic_boolean(self) {
  self
}

///|
pub extend AtomicBoolean with IsAtomicBoolean::{as_atomic_boolean}
