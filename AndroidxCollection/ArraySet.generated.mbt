///|
/// java: androidx.collection.ArraySet
/// shell: name only
pub struct ArraySet[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for ArraySet[E] with fn as_jobject(self) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for ArraySet[E] with fn from_jobject(obj) {
  ArraySet(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for ArraySet[E] with fn static_class_name() {
  Some(b"androidx/collection/ArraySet")
}

///|
pub impl[E] Eq for ArraySet[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for ArraySet[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for ArraySet[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArraySet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArraySet with Eq::{equal, not_equal}

///|
pub extend ArraySet with Hash::{hash_combine, hash}

///|
pub extend ArraySet with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for ArraySet[E] with fn to_repr(self) {
  @debug.Repr::opaque_("ArraySet", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ArraySet with @debug.Debug::{to_repr}

///|
pub(open) trait IsArraySet {
  fn as_array_set(Self) -> ArraySet[@JniRuntime.JObject]
}

///|
pub impl[E] IsArraySet for ArraySet[E] with fn as_array_set(self) {
  ArraySet::from_jobject(self.0)
}

///|
pub extend ArraySet with IsArraySet::{as_array_set}
