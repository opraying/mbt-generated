///|
/// Docs: <https://developer.android.com/reference/android/text/style/UpdateAppearance>
/// java: android.text.style.UpdateAppearance
pub struct UpdateAppearance(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UpdateAppearance with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UpdateAppearance with fn from_jobject(obj) {
  UpdateAppearance(obj)
}

///|
pub impl @JniRuntime.JavaObject for UpdateAppearance with fn static_class_name() {
  Some(b"android/text/style/UpdateAppearance")
}

///|
pub impl Eq for UpdateAppearance with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UpdateAppearance with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UpdateAppearance with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UpdateAppearance with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UpdateAppearance with Eq::{equal, not_equal}

///|
pub extend UpdateAppearance with Hash::{hash_combine, hash}

///|
pub extend UpdateAppearance with Show::{output, to_string}

///|
pub impl @debug.Debug for UpdateAppearance with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UpdateAppearance",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UpdateAppearance with @debug.Debug::{to_repr}

///|
pub(open) trait IsUpdateAppearance {
  fn as_update_appearance(Self) -> UpdateAppearance
}

///|
pub impl IsUpdateAppearance for UpdateAppearance with fn as_update_appearance(
  self,
) {
  self
}

///|
pub extend UpdateAppearance with IsUpdateAppearance::{as_update_appearance}

///|
pub impl @JavaLang.IsObject for UpdateAppearance with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UpdateAppearance with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] UpdateAppearance::cast(
  obj : T,
) -> UpdateAppearance? {
  @JniRuntime.cast(obj.as_jobject())
}
