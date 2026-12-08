///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/SharedPreferencesCompat>
/// java: androidx.core.content.SharedPreferencesCompat
pub struct SharedPreferencesCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SharedPreferencesCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SharedPreferencesCompat with fn from_jobject(
  obj,
) {
  SharedPreferencesCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for SharedPreferencesCompat with fn static_class_name() {
  Some(b"androidx/core/content/SharedPreferencesCompat")
}

///|
pub impl Eq for SharedPreferencesCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SharedPreferencesCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SharedPreferencesCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SharedPreferencesCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SharedPreferencesCompat with Eq::{equal, not_equal}

///|
pub extend SharedPreferencesCompat with Hash::{hash_combine, hash}

///|
pub extend SharedPreferencesCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for SharedPreferencesCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SharedPreferencesCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SharedPreferencesCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsSharedPreferencesCompat {
  fn as_shared_preferences_compat(Self) -> SharedPreferencesCompat
}

///|
pub impl IsSharedPreferencesCompat for SharedPreferencesCompat with fn as_shared_preferences_compat(
  self,
) {
  self
}

///|
pub extend SharedPreferencesCompat with IsSharedPreferencesCompat::{
  as_shared_preferences_compat,
}

///|
pub impl @JavaLang.IsObject for SharedPreferencesCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SharedPreferencesCompat with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] SharedPreferencesCompat::cast(
  obj : T,
) -> SharedPreferencesCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
