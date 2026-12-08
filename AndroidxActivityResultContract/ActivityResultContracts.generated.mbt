///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContracts>
/// java: androidx.activity.result.contract.ActivityResultContracts
pub struct ActivityResultContracts(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts with fn from_jobject(
  obj,
) {
  ActivityResultContracts(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultContracts with fn static_class_name() {
  Some(b"androidx/activity/result/contract/ActivityResultContracts")
}

///|
pub impl Eq for ActivityResultContracts with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultContracts with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultContracts with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContracts with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContracts with Eq::{equal, not_equal}

///|
pub extend ActivityResultContracts with Hash::{hash_combine, hash}

///|
pub extend ActivityResultContracts with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityResultContracts with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityResultContracts",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContracts with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultContracts {
  fn as_activity_result_contracts(Self) -> ActivityResultContracts
}

///|
pub impl IsActivityResultContracts for ActivityResultContracts with fn as_activity_result_contracts(
  self,
) {
  self
}

///|
pub extend ActivityResultContracts with IsActivityResultContracts::{
  as_activity_result_contracts,
}

///|
pub impl @JavaLang.IsObject for ActivityResultContracts with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContracts with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultContracts::cast(
  obj : T,
) -> ActivityResultContracts? {
  @JniRuntime.cast(obj.as_jobject())
}
