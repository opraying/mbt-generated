///|
/// java: androidx.collection.LongSparseArray
/// shell: name only
pub struct LongSparseArray[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for LongSparseArray[E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for LongSparseArray[E] with fn from_jobject(
  obj,
) {
  LongSparseArray(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for LongSparseArray[E] with fn static_class_name() {
  Some(b"androidx/collection/LongSparseArray")
}

///|
pub impl[E] Eq for LongSparseArray[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for LongSparseArray[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for LongSparseArray[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LongSparseArray with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LongSparseArray with Eq::{equal, not_equal}

///|
pub extend LongSparseArray with Hash::{hash_combine, hash}

///|
pub extend LongSparseArray with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for LongSparseArray[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LongSparseArray",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LongSparseArray with @debug.Debug::{to_repr}

///|
pub(open) trait IsLongSparseArray {
  fn as_long_sparse_array(Self) -> LongSparseArray[@JniRuntime.JObject]
}

///|
pub impl[E] IsLongSparseArray for LongSparseArray[E] with fn as_long_sparse_array(
  self,
) {
  LongSparseArray::from_jobject(self.0)
}

///|
pub extend LongSparseArray with IsLongSparseArray::{as_long_sparse_array}
