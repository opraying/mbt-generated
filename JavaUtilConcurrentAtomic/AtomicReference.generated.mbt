///|
/// java: java.util.concurrent.atomic.AtomicReference
/// shell: name only
pub struct AtomicReference[V](@JniRuntime.JObject)

///|
pub impl[V] @JniRuntime.JavaObject for AtomicReference[V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[V] @JniRuntime.JavaObject for AtomicReference[V] with fn from_jobject(
  obj,
) {
  AtomicReference(obj)
}

///|
pub impl[V] @JniRuntime.JavaObject for AtomicReference[V] with fn static_class_name() {
  Some(b"java/util/concurrent/atomic/AtomicReference")
}

///|
pub impl[V] Eq for AtomicReference[V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[V] Hash for AtomicReference[V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[V] Show for AtomicReference[V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AtomicReference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AtomicReference with Eq::{equal, not_equal}

///|
pub extend AtomicReference with Hash::{hash_combine, hash}

///|
pub extend AtomicReference with Show::{output, to_string}

///|
pub impl[V] @debug.Debug for AtomicReference[V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AtomicReference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AtomicReference with @debug.Debug::{to_repr}

///|
pub(open) trait IsAtomicReference {
  fn as_atomic_reference(Self) -> AtomicReference[@JniRuntime.JObject]
}

///|
pub impl[V] IsAtomicReference for AtomicReference[V] with fn as_atomic_reference(
  self,
) {
  AtomicReference::from_jobject(self.0)
}

///|
pub extend AtomicReference with IsAtomicReference::{as_atomic_reference}
