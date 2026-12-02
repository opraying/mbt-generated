/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequestKt>
/// java: androidx.work.PeriodicWorkRequestKt
pub struct PeriodicWorkRequestKt(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for PeriodicWorkRequestKt with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for PeriodicWorkRequestKt with from_jobject(obj) {
  PeriodicWorkRequestKt(obj)
}

pub impl @JniRuntime.JavaObject for PeriodicWorkRequestKt with static_class_name() {
  Some(b"androidx/work/PeriodicWorkRequestKt")
}

pub impl Eq for PeriodicWorkRequestKt with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for PeriodicWorkRequestKt with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for PeriodicWorkRequestKt with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend PeriodicWorkRequestKt with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend PeriodicWorkRequestKt with Eq::{equal, not_equal}

pub extend PeriodicWorkRequestKt with Hash::{hash_combine, hash}

pub extend PeriodicWorkRequestKt with Show::{output, to_string}

pub impl @debug.Debug for PeriodicWorkRequestKt with to_repr(self) {
  @debug.Repr::opaque_("PeriodicWorkRequestKt", @debug.Repr::literal(self.0.to_string()))
}

pub extend PeriodicWorkRequestKt with @debug.Debug::{to_repr}

pub(open) trait IsPeriodicWorkRequestKt {
  as_periodic_work_request_kt(Self) -> PeriodicWorkRequestKt
}

pub impl IsPeriodicWorkRequestKt for PeriodicWorkRequestKt with as_periodic_work_request_kt(self) {
  self
}

pub extend PeriodicWorkRequestKt with IsPeriodicWorkRequestKt::{as_periodic_work_request_kt}

pub impl @JavaLang.IsObject for PeriodicWorkRequestKt with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend PeriodicWorkRequestKt with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] PeriodicWorkRequestKt::cast(obj : T) -> PeriodicWorkRequestKt? {
  @JniRuntime.cast(obj.as_jobject())
}

