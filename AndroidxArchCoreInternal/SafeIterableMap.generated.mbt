///|
/// java: androidx.arch.core.internal.SafeIterableMap
/// shell: name only
pub struct SafeIterableMap[K, V](@JniRuntime.JObject)

///|
pub impl[K, V] @JniRuntime.JavaObject for SafeIterableMap[K, V] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[K, V] @JniRuntime.JavaObject for SafeIterableMap[K, V] with fn from_jobject(
  obj,
) {
  SafeIterableMap(obj)
}

///|
pub impl[K, V] @JniRuntime.JavaObject for SafeIterableMap[K, V] with fn static_class_name() {
  Some(b"androidx/arch/core/internal/SafeIterableMap")
}

///|
pub impl[K, V] Eq for SafeIterableMap[K, V] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[K, V] Hash for SafeIterableMap[K, V] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[K, V] Show for SafeIterableMap[K, V] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SafeIterableMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SafeIterableMap with Eq::{equal, not_equal}

///|
pub extend SafeIterableMap with Hash::{hash_combine, hash}

///|
pub extend SafeIterableMap with Show::{output, to_string}

///|
pub impl[K, V] @debug.Debug for SafeIterableMap[K, V] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SafeIterableMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SafeIterableMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsSafeIterableMap {
  fn as_safe_iterable_map(Self) -> SafeIterableMap[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[K, V] IsSafeIterableMap for SafeIterableMap[K, V] with fn as_safe_iterable_map(
  self,
) {
  SafeIterableMap::from_jobject(self.0)
}

///|
pub extend SafeIterableMap with IsSafeIterableMap::{as_safe_iterable_map}
