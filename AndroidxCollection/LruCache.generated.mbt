///|
/// java: androidx.collection.LruCache
/// shell: name only
pub struct LruCache[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for LruCache[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for LruCache[K, V] with fn from_jobject(
  obj,
) {
  LruCache(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for LruCache[K, V] with fn static_class_name() {
  Some(b"androidx/collection/LruCache")
}

///|
pub impl[K, V] Eq for LruCache[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for LruCache[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for LruCache[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LruCache with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LruCache with Eq::{equal, not_equal}

///|
pub extend LruCache with Hash::{hash_combine, hash}

///|
pub extend LruCache with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for LruCache[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_("LruCache", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LruCache with @debug.Debug::{to_repr}

///|
pub(open) trait IsLruCache {
  fn as_lru_cache(Self) -> LruCache[@JniRuntime.JObject, @JniRuntime.JObject]
}

///|
pub impl[K, V] IsLruCache for LruCache[K, V] with fn as_lru_cache(self) {
  LruCache::from_jobject(self.0)
}

///|
pub extend LruCache with IsLruCache::{as_lru_cache}
