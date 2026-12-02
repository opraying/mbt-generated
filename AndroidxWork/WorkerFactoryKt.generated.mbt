/// Docs: <https://developer.android.com/reference/androidx/work/WorkerFactoryKt>
/// java: androidx.work.WorkerFactoryKt
pub struct WorkerFactoryKt(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WorkerFactoryKt with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WorkerFactoryKt with from_jobject(obj) {
  WorkerFactoryKt(obj)
}

pub impl @JniRuntime.JavaObject for WorkerFactoryKt with static_class_name() {
  Some(b"androidx/work/WorkerFactoryKt")
}

pub impl Eq for WorkerFactoryKt with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WorkerFactoryKt with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WorkerFactoryKt with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WorkerFactoryKt with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WorkerFactoryKt with Eq::{equal, not_equal}

pub extend WorkerFactoryKt with Hash::{hash_combine, hash}

pub extend WorkerFactoryKt with Show::{output, to_string}

pub impl @debug.Debug for WorkerFactoryKt with to_repr(self) {
  @debug.Repr::opaque_("WorkerFactoryKt", @debug.Repr::literal(self.0.to_string()))
}

pub extend WorkerFactoryKt with @debug.Debug::{to_repr}

pub(open) trait IsWorkerFactoryKt {
  as_worker_factory_kt(Self) -> WorkerFactoryKt
}

pub impl IsWorkerFactoryKt for WorkerFactoryKt with as_worker_factory_kt(self) {
  self
}

pub extend WorkerFactoryKt with IsWorkerFactoryKt::{as_worker_factory_kt}

pub impl @JavaLang.IsObject for WorkerFactoryKt with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WorkerFactoryKt with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] WorkerFactoryKt::cast(obj : T) -> WorkerFactoryKt? {
  @JniRuntime.cast(obj.as_jobject())
}

