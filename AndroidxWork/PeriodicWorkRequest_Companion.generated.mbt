/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest.Companion>
/// java: androidx.work.PeriodicWorkRequest$Companion
pub struct PeriodicWorkRequest_Companion(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for PeriodicWorkRequest_Companion with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for PeriodicWorkRequest_Companion with from_jobject(obj) {
  PeriodicWorkRequest_Companion(obj)
}

pub impl @JniRuntime.JavaObject for PeriodicWorkRequest_Companion with static_class_name() {
  Some(b"androidx/work/PeriodicWorkRequest$Companion")
}

pub impl Eq for PeriodicWorkRequest_Companion with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for PeriodicWorkRequest_Companion with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for PeriodicWorkRequest_Companion with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend PeriodicWorkRequest_Companion with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend PeriodicWorkRequest_Companion with Eq::{equal, not_equal}

pub extend PeriodicWorkRequest_Companion with Hash::{hash_combine, hash}

pub extend PeriodicWorkRequest_Companion with Show::{output, to_string}

pub impl @debug.Debug for PeriodicWorkRequest_Companion with to_repr(self) {
  @debug.Repr::opaque_("PeriodicWorkRequest_Companion", @debug.Repr::literal(self.0.to_string()))
}

pub extend PeriodicWorkRequest_Companion with @debug.Debug::{to_repr}

pub(open) trait IsPeriodicWorkRequest_Companion {
  as_periodic_work_request_companion(Self) -> PeriodicWorkRequest_Companion
}

pub impl IsPeriodicWorkRequest_Companion for PeriodicWorkRequest_Companion with as_periodic_work_request_companion(self) {
  self
}

pub extend PeriodicWorkRequest_Companion with IsPeriodicWorkRequest_Companion::{as_periodic_work_request_companion}

pub impl @JavaLang.IsObject for PeriodicWorkRequest_Companion with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend PeriodicWorkRequest_Companion with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] PeriodicWorkRequest_Companion::cast(obj : T) -> PeriodicWorkRequest_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}

