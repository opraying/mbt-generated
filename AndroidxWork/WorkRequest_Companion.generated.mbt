///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest.Companion>
/// java: androidx.work.WorkRequest$Companion
pub struct WorkRequest_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkRequest_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkRequest_Companion with fn from_jobject(
  obj,
) {
  WorkRequest_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkRequest_Companion with fn static_class_name() {
  Some(b"androidx/work/WorkRequest$Companion")
}

///|
pub impl Eq for WorkRequest_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkRequest_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkRequest_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkRequest_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkRequest_Companion with Eq::{equal, not_equal}

///|
pub extend WorkRequest_Companion with Hash::{hash_combine, hash}

///|
pub extend WorkRequest_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkRequest_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkRequest_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkRequest_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkRequest_Companion {
  fn as_work_request_companion(Self) -> WorkRequest_Companion
}

///|
pub impl IsWorkRequest_Companion for WorkRequest_Companion with fn as_work_request_companion(
  self,
) {
  self
}

///|
pub extend WorkRequest_Companion with IsWorkRequest_Companion::{
  as_work_request_companion,
}

///|
pub impl @JavaLang.IsObject for WorkRequest_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkRequest_Companion with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] WorkRequest_Companion::cast(
  obj : T,
) -> WorkRequest_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
