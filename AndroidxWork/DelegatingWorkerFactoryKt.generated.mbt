/// Docs: <https://developer.android.com/reference/androidx/work/DelegatingWorkerFactoryKt>
/// java: androidx.work.DelegatingWorkerFactoryKt
pub struct DelegatingWorkerFactoryKt(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for DelegatingWorkerFactoryKt with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for DelegatingWorkerFactoryKt with from_jobject(obj) {
  DelegatingWorkerFactoryKt(obj)
}

pub impl @JniRuntime.JavaObject for DelegatingWorkerFactoryKt with static_class_name() {
  Some(b"androidx/work/DelegatingWorkerFactoryKt")
}

pub impl Eq for DelegatingWorkerFactoryKt with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for DelegatingWorkerFactoryKt with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for DelegatingWorkerFactoryKt with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend DelegatingWorkerFactoryKt with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend DelegatingWorkerFactoryKt with Eq::{equal, not_equal}

pub extend DelegatingWorkerFactoryKt with Hash::{hash_combine, hash}

pub extend DelegatingWorkerFactoryKt with Show::{output, to_string}

pub impl @debug.Debug for DelegatingWorkerFactoryKt with to_repr(self) {
  @debug.Repr::opaque_("DelegatingWorkerFactoryKt", @debug.Repr::literal(self.0.to_string()))
}

pub extend DelegatingWorkerFactoryKt with @debug.Debug::{to_repr}

pub(open) trait IsDelegatingWorkerFactoryKt {
  as_delegating_worker_factory_kt(Self) -> DelegatingWorkerFactoryKt
}

pub impl IsDelegatingWorkerFactoryKt for DelegatingWorkerFactoryKt with as_delegating_worker_factory_kt(self) {
  self
}

pub extend DelegatingWorkerFactoryKt with IsDelegatingWorkerFactoryKt::{as_delegating_worker_factory_kt}

pub impl @JavaLang.IsObject for DelegatingWorkerFactoryKt with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend DelegatingWorkerFactoryKt with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] DelegatingWorkerFactoryKt::cast(obj : T) -> DelegatingWorkerFactoryKt? {
  @JniRuntime.cast(obj.as_jobject())
}

