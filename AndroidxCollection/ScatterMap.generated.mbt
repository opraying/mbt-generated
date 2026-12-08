///|
/// java: androidx.collection.ScatterMap
/// shell: name only
pub struct ScatterMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for ScatterMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for ScatterMap[K, V] with fn from_jobject(
  obj,
) {
  ScatterMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for ScatterMap[K, V] with fn static_class_name() {
  Some(b"androidx/collection/ScatterMap")
}

///|
pub impl[K, V] Eq for ScatterMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for ScatterMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for ScatterMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScatterMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScatterMap with Eq::{equal, not_equal}

///|
pub extend ScatterMap with Hash::{hash_combine, hash}

///|
pub extend ScatterMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for ScatterMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("ScatterMap", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ScatterMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsScatterMap {
  fn as_scatter_map(Self) -> ScatterMap[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[K, V] IsScatterMap for ScatterMap[K, V] with fn as_scatter_map(self) {
  ScatterMap::from_jobject(self.0)
}

///|
pub extend ScatterMap with IsScatterMap::{as_scatter_map}
