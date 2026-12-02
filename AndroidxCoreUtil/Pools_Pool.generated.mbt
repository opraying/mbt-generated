/// java: androidx.core.util.Pools$Pool
/// shell: name only
pub struct Pools_Pool[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for Pools_Pool[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for Pools_Pool[T] with from_jobject(obj) {
  Pools_Pool(obj)
}

pub impl[T] @JniRuntime.JavaObject for Pools_Pool[T] with static_class_name() {
  Some(b"androidx/core/util/Pools$Pool")
}

pub impl[T] Eq for Pools_Pool[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for Pools_Pool[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for Pools_Pool[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Pools_Pool with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Pools_Pool with Eq::{equal, not_equal}

pub extend Pools_Pool with Hash::{hash_combine, hash}

pub extend Pools_Pool with Show::{output, to_string}

pub impl[T] @debug.Debug for Pools_Pool[T] with to_repr(self) {
  @debug.Repr::opaque_("Pools_Pool", @debug.Repr::literal(self.0.to_string()))
}

pub extend Pools_Pool with @debug.Debug::{to_repr}

pub(open) trait IsPools_Pool {
  as_pools_pool(Self) -> Pools_Pool[@JniRuntime.JObject]
}

pub impl[T] IsPools_Pool for Pools_Pool[T] with as_pools_pool(self) {
  Pools_Pool::from_jobject(self.0)
}

pub extend Pools_Pool with IsPools_Pool::{as_pools_pool}

