///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkInfo.Companion>
/// java: androidx.work.WorkInfo$Companion
pub struct WorkInfo_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkInfo_Companion with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkInfo_Companion with fn from_jobject(obj) {
  WorkInfo_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkInfo_Companion with fn static_class_name() {
  Some(b"androidx/work/WorkInfo$Companion")
}

///|
pub impl Eq for WorkInfo_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkInfo_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkInfo_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkInfo_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkInfo_Companion with Eq::{equal, not_equal}

///|
pub extend WorkInfo_Companion with Hash::{hash_combine, hash}

///|
pub extend WorkInfo_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkInfo_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkInfo_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkInfo_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkInfo_Companion {
  fn as_work_info_companion(Self) -> WorkInfo_Companion
}

///|
pub impl IsWorkInfo_Companion for WorkInfo_Companion with fn as_work_info_companion(
  self,
) {
  self
}

///|
pub extend WorkInfo_Companion with IsWorkInfo_Companion::{
  as_work_info_companion,
}

///|
pub impl @JavaLang.IsObject for WorkInfo_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkInfo_Companion with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] WorkInfo_Companion::cast(
  obj : T,
) -> WorkInfo_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
