/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleRegistryKt>
/// java: androidx.lifecycle.LifecycleRegistryKt
pub struct LifecycleRegistryKt(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LifecycleRegistryKt with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LifecycleRegistryKt with from_jobject(obj) {
  LifecycleRegistryKt(obj)
}

pub impl @JniRuntime.JavaObject for LifecycleRegistryKt with static_class_name() {
  Some(b"androidx/lifecycle/LifecycleRegistryKt")
}

pub impl Eq for LifecycleRegistryKt with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LifecycleRegistryKt with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LifecycleRegistryKt with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LifecycleRegistryKt with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LifecycleRegistryKt with Eq::{equal, not_equal}

pub extend LifecycleRegistryKt with Hash::{hash_combine, hash}

pub extend LifecycleRegistryKt with Show::{output, to_string}

pub impl @debug.Debug for LifecycleRegistryKt with to_repr(self) {
  @debug.Repr::opaque_("LifecycleRegistryKt", @debug.Repr::literal(self.0.to_string()))
}

pub extend LifecycleRegistryKt with @debug.Debug::{to_repr}

pub(open) trait IsLifecycleRegistryKt {
  as_lifecycle_registry_kt(Self) -> LifecycleRegistryKt
}

pub impl IsLifecycleRegistryKt for LifecycleRegistryKt with as_lifecycle_registry_kt(self) {
  self
}

pub extend LifecycleRegistryKt with IsLifecycleRegistryKt::{as_lifecycle_registry_kt}

pub impl @JavaLang.IsObject for LifecycleRegistryKt with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend LifecycleRegistryKt with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] LifecycleRegistryKt::cast(obj : T) -> LifecycleRegistryKt? {
  @JniRuntime.cast(obj.as_jobject())
}

