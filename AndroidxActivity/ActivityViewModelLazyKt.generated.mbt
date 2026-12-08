///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ActivityViewModelLazyKt>
/// java: androidx.activity.ActivityViewModelLazyKt
pub struct ActivityViewModelLazyKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityViewModelLazyKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityViewModelLazyKt with fn from_jobject(
  obj,
) {
  ActivityViewModelLazyKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityViewModelLazyKt with fn static_class_name() {
  Some(b"androidx/activity/ActivityViewModelLazyKt")
}

///|
pub impl Eq for ActivityViewModelLazyKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityViewModelLazyKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityViewModelLazyKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityViewModelLazyKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityViewModelLazyKt with Eq::{equal, not_equal}

///|
pub extend ActivityViewModelLazyKt with Hash::{hash_combine, hash}

///|
pub extend ActivityViewModelLazyKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityViewModelLazyKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityViewModelLazyKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityViewModelLazyKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityViewModelLazyKt {
  fn as_activity_view_model_lazy_kt(Self) -> ActivityViewModelLazyKt
}

///|
pub impl IsActivityViewModelLazyKt for ActivityViewModelLazyKt with fn as_activity_view_model_lazy_kt(
  self,
) {
  self
}

///|
pub extend ActivityViewModelLazyKt with IsActivityViewModelLazyKt::{
  as_activity_view_model_lazy_kt,
}

///|
pub impl @JavaLang.IsObject for ActivityViewModelLazyKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityViewModelLazyKt with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityViewModelLazyKt::cast(
  obj : T,
) -> ActivityViewModelLazyKt? {
  @JniRuntime.cast(obj.as_jobject())
}
