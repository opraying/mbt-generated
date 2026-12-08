///|
/// java: androidx.collection.SparseArrayCompat
/// shell: name only
pub struct SparseArrayCompat[E](@JniRuntime.JObject)

///|
pub impl[E] @JniRuntime.JavaObject for SparseArrayCompat[E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[E] @JniRuntime.JavaObject for SparseArrayCompat[E] with fn from_jobject(
  obj,
) {
  SparseArrayCompat(obj)
}

///|
pub impl[E] @JniRuntime.JavaObject for SparseArrayCompat[E] with fn static_class_name() {
  Some(b"androidx/collection/SparseArrayCompat")
}

///|
pub impl[E] Eq for SparseArrayCompat[E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[E] Hash for SparseArrayCompat[E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[E] Show for SparseArrayCompat[E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SparseArrayCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SparseArrayCompat with Eq::{equal, not_equal}

///|
pub extend SparseArrayCompat with Hash::{hash_combine, hash}

///|
pub extend SparseArrayCompat with Show::{output, to_string}

///|
pub impl[E] @debug.Debug for SparseArrayCompat[E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SparseArrayCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SparseArrayCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsSparseArrayCompat {
  fn as_sparse_array_compat(Self) -> SparseArrayCompat[@JniRuntime.JObject]
}

///|
pub impl[E] IsSparseArrayCompat for SparseArrayCompat[E] with fn as_sparse_array_compat(
  self,
) {
  SparseArrayCompat::from_jobject(self.0)
}

///|
pub extend SparseArrayCompat with IsSparseArrayCompat::{as_sparse_array_compat}
