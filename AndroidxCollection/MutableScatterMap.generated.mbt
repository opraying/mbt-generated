/// java: androidx.collection.MutableScatterMap
/// shell: name only
pub struct MutableScatterMap[K, V](@JniRuntime.JObject)

pub impl[K, V] @JniRuntime.JavaObject for MutableScatterMap[K, V] with as_jobject(self) {
  self.0
}

pub impl[K, V] @JniRuntime.JavaObject for MutableScatterMap[K, V] with from_jobject(obj) {
  MutableScatterMap(obj)
}

pub impl[K, V] @JniRuntime.JavaObject for MutableScatterMap[K, V] with static_class_name() {
  Some(b"androidx/collection/MutableScatterMap")
}

pub impl[K, V] Eq for MutableScatterMap[K, V] with equal(self, other) {
  self.0 == other.0
}

pub impl[K, V] Hash for MutableScatterMap[K, V] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[K, V] Show for MutableScatterMap[K, V] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MutableScatterMap with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MutableScatterMap with Eq::{equal, not_equal}

pub extend MutableScatterMap with Hash::{hash_combine, hash}

pub extend MutableScatterMap with Show::{output, to_string}

pub impl[K, V] @debug.Debug for MutableScatterMap[K, V] with to_repr(self) {
  @debug.Repr::opaque_("MutableScatterMap", @debug.Repr::literal(self.0.to_string()))
}

pub extend MutableScatterMap with @debug.Debug::{to_repr}

pub(open) trait IsMutableScatterMap {
  as_mutable_scatter_map(Self) -> MutableScatterMap[@JniRuntime.JObject, @JniRuntime.JObject]
}

pub impl[K, V] IsMutableScatterMap for MutableScatterMap[K, V] with as_mutable_scatter_map(self) {
  MutableScatterMap::from_jobject(self.0)
}

pub extend MutableScatterMap with IsMutableScatterMap::{as_mutable_scatter_map}

pub impl[K, V] IsScatterMap for MutableScatterMap[K, V] with as_scatter_map(self) {
  ScatterMap::from_jobject(self.0)
}

pub extend MutableScatterMap with IsScatterMap::{as_scatter_map}

