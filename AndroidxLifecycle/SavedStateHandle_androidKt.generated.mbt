///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/SavedStateHandle_androidKt>
/// java: androidx.lifecycle.SavedStateHandle_androidKt
pub struct SavedStateHandle_androidKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateHandle_androidKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandle_androidKt with fn from_jobject(
  obj,
) {
  SavedStateHandle_androidKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandle_androidKt with fn static_class_name() {
  Some(b"androidx/lifecycle/SavedStateHandle_androidKt")
}

///|
pub impl Eq for SavedStateHandle_androidKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateHandle_androidKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateHandle_androidKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateHandle_androidKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateHandle_androidKt with Eq::{equal, not_equal}

///|
pub extend SavedStateHandle_androidKt with Hash::{hash_combine, hash}

///|
pub extend SavedStateHandle_androidKt with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateHandle_androidKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SavedStateHandle_androidKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateHandle_androidKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateHandle_androidKt {
  fn as_saved_state_handle_android_kt(Self) -> SavedStateHandle_androidKt
}

///|
pub impl IsSavedStateHandle_androidKt for SavedStateHandle_androidKt with fn as_saved_state_handle_android_kt(
  self,
) {
  self
}

///|
pub extend SavedStateHandle_androidKt with IsSavedStateHandle_androidKt::{
  as_saved_state_handle_android_kt,
}

///|
pub impl @JavaLang.IsObject for SavedStateHandle_androidKt with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SavedStateHandle_androidKt with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] SavedStateHandle_androidKt::cast(
  obj : T,
) -> SavedStateHandle_androidKt? {
  @JniRuntime.cast(obj.as_jobject())
}
