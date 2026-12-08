///|
/// java: androidx.collection.ArrayMap
/// shell: name only
pub struct ArrayMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for ArrayMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for ArrayMap[K, V] with fn from_jobject(
  obj,
) {
  ArrayMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for ArrayMap[K, V] with fn static_class_name() {
  Some(b"androidx/collection/ArrayMap")
}

///|
pub impl[K, V] Eq for ArrayMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for ArrayMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for ArrayMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArrayMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArrayMap with Eq::{equal, not_equal}

///|
pub extend ArrayMap with Hash::{hash_combine, hash}

///|
pub extend ArrayMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for ArrayMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("ArrayMap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ArrayMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsArrayMap {
  fn as_array_map(Self) -> ArrayMap[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[K, V] IsArrayMap for ArrayMap[K, V] with fn as_array_map(self) {
  ArrayMap::from_jobject(self.0)
}

///|
pub extend ArrayMap with IsArrayMap::{as_array_map}

///|
pub impl[K, V] IsSimpleArrayMap for ArrayMap[K, V] with fn as_simple_array_map(
  self,
) {
  SimpleArrayMap::from_jobject(self.0)
}

///|
pub extend ArrayMap with IsSimpleArrayMap::{as_simple_array_map}
