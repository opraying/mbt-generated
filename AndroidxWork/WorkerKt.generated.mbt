///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerKt>
/// java: androidx.work.WorkerKt
pub struct WorkerKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkerKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkerKt with fn from_jobject(obj) {
  WorkerKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkerKt with fn static_class_name() {
  Some(b"androidx/work/WorkerKt")
}

///|
pub impl Eq for WorkerKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkerKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkerKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkerKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkerKt with Eq::{equal, not_equal}

///|
pub extend WorkerKt with Hash::{hash_combine, hash}

///|
pub extend WorkerKt with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkerKt with fn to_repr(self) {
  @debug.Repr::opaque_("WorkerKt", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WorkerKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkerKt {
  fn as_worker_kt(Self) -> WorkerKt
}

///|
pub impl IsWorkerKt for WorkerKt with fn as_worker_kt(self) {
  self
}

///|
pub extend WorkerKt with IsWorkerKt::{as_worker_kt}

///|
pub impl @JavaLang.IsObject for WorkerKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkerKt with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] WorkerKt::cast(obj : T) -> WorkerKt? {
  @JniRuntime.cast(obj.as_jobject())
}
