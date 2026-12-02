/// java: android.icu.util.Freezable
/// shell: name only
pub struct Freezable[T](@JniRuntime.JObject)

pub impl[T] @JniRuntime.JavaObject for Freezable[T] with as_jobject(self) {
  self.0
}

pub impl[T] @JniRuntime.JavaObject for Freezable[T] with from_jobject(obj) {
  Freezable(obj)
}

pub impl[T] @JniRuntime.JavaObject for Freezable[T] with static_class_name() {
  Some(b"android/icu/util/Freezable")
}

pub impl[T] Eq for Freezable[T] with equal(self, other) {
  self.0 == other.0
}

pub impl[T] Hash for Freezable[T] with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl[T] Show for Freezable[T] with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Freezable with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Freezable with Eq::{equal, not_equal}

pub extend Freezable with Hash::{hash_combine, hash}

pub extend Freezable with Show::{output, to_string}

pub impl[T] @debug.Debug for Freezable[T] with to_repr(self) {
  @debug.Repr::opaque_("Freezable", @debug.Repr::literal(self.0.to_string()))
}

pub extend Freezable with @debug.Debug::{to_repr}

pub(open) trait IsFreezable {
  as_freezable(Self) -> Freezable[@JniRuntime.JObject]
}

pub impl[T] IsFreezable for Freezable[T] with as_freezable(self) {
  Freezable::from_jobject(self.0)
}

pub extend Freezable with IsFreezable::{as_freezable}

