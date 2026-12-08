///|
/// java: androidx.collection.SimpleArrayMap
/// shell: name only
pub struct SimpleArrayMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for SimpleArrayMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for SimpleArrayMap[K, V] with fn from_jobject(
  obj,
) {
  SimpleArrayMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for SimpleArrayMap[K, V] with fn static_class_name() {
  Some(b"androidx/collection/SimpleArrayMap")
}

///|
pub impl[K, V] Eq for SimpleArrayMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for SimpleArrayMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for SimpleArrayMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SimpleArrayMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SimpleArrayMap with Eq::{equal, not_equal}

///|
pub extend SimpleArrayMap with Hash::{hash_combine, hash}

///|
pub extend SimpleArrayMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for SimpleArrayMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SimpleArrayMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SimpleArrayMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsSimpleArrayMap {
  fn as_simple_array_map(Self) -> SimpleArrayMap[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[K, V] IsSimpleArrayMap for SimpleArrayMap[K, V] with fn as_simple_array_map(
  self,
) {
  SimpleArrayMap::from_jobject(self.0)
}

///|
pub extend SimpleArrayMap with IsSimpleArrayMap::{as_simple_array_map}
