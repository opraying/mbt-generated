///|
/// java: kotlin.jvm.internal.markers.KMutableIterator
/// shell: name only
pub struct KMutableIterator {
  priv obj : @JniRuntime.JObject
}

///|
pub impl @JniRuntime.JavaObject for KMutableIterator with fn as_jobject(self) {
  self.obj
}

///|
pub impl @JniRuntime.JavaObject for KMutableIterator with fn from_jobject(obj) {
  { obj, }
}

///|
pub impl @JniRuntime.JavaObject for KMutableIterator with fn static_class_name() {
  Some(b"kotlin/jvm/internal/markers/KMutableIterator")
}

///|
pub impl Eq for KMutableIterator with fn equal(self, other) {
  self.obj == other.obj
}

///|
pub impl Hash for KMutableIterator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

///|
pub impl Show for KMutableIterator with fn output(self, logger) {
  logger.write_string(self.obj.to_string())
}

///|
pub extend KMutableIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
}

///|
pub extend KMutableIterator with Eq::{equal, not_equal}

///|
pub extend KMutableIterator with Hash::{hash_combine, hash}

///|
pub extend KMutableIterator with Show::{output, to_string}

///|
pub impl @debug.Debug for KMutableIterator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KMutableIterator",
    @debug.Repr::literal(self.obj.to_string()),
  )
}

///|
pub extend KMutableIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsKMutableIterator {
  fn as_k_mutable_iterator(Self) -> KMutableIterator
}

///|
pub impl IsKMutableIterator for KMutableIterator with fn as_k_mutable_iterator(
  self,
) {
  self
}

///|
pub extend KMutableIterator with IsKMutableIterator::{as_k_mutable_iterator}

///|
pub impl IsKMappedMarker for KMutableIterator with fn as_k_mapped_marker(self) {
  KMappedMarker::from_jobject(self.obj)
}

///|
pub extend KMutableIterator with IsKMappedMarker::{as_k_mapped_marker}
