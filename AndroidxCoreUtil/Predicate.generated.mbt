///|
/// java: androidx.core.util.Predicate
/// shell: name only
pub struct Predicate[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for Predicate[T] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for Predicate[T] with fn from_jobject(obj) {
  Predicate(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for Predicate[T] with fn static_class_name() {
  Some(b"androidx/core/util/Predicate")
}

///|
pub impl[T] Eq for Predicate[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for Predicate[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for Predicate[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Predicate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Predicate with Eq::{equal, not_equal}

///|
pub extend Predicate with Hash::{hash_combine, hash}

///|
pub extend Predicate with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for Predicate[T] with fn to_repr(self) {
  @debug.Repr::opaque_("Predicate", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Predicate with @debug.Debug::{to_repr}

///|
pub(open) trait IsPredicate {
  fn as_predicate(Self) -> Predicate[@JniRuntime.JObject]
}

///|
pub impl[T] IsPredicate for Predicate[T] with fn as_predicate(self) {
  Predicate::from_jobject(self.0)
}

///|
pub extend Predicate with IsPredicate::{as_predicate}
