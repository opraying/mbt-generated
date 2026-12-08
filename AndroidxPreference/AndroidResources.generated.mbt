///|
/// Utility class for attributes unavailable on older APIs
/// Docs: <https://developer.android.com/reference/androidx/preference/AndroidResources>
/// java: androidx.preference.AndroidResources
pub struct AndroidResources(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AndroidResources with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AndroidResources with fn from_jobject(obj) {
  AndroidResources(obj)
}

///|
pub impl @JniRuntime.JavaObject for AndroidResources with fn static_class_name() {
  Some(b"androidx/preference/AndroidResources")
}

///|
pub impl Eq for AndroidResources with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AndroidResources with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AndroidResources with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AndroidResources with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AndroidResources with Eq::{equal, not_equal}

///|
pub extend AndroidResources with Hash::{hash_combine, hash}

///|
pub extend AndroidResources with Show::{output, to_string}

///|
pub impl @debug.Debug for AndroidResources with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AndroidResources",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AndroidResources with @debug.Debug::{to_repr}

///|
pub(open) trait IsAndroidResources {
  fn as_android_resources(Self) -> AndroidResources
}

///|
pub impl IsAndroidResources for AndroidResources with fn as_android_resources(
  self,
) {
  self
}

///|
pub extend AndroidResources with IsAndroidResources::{as_android_resources}

///|
pub impl @JavaLang.IsObject for AndroidResources with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AndroidResources with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/preference/AndroidResources#ANDROID_R_ICON_FRAME>
pub const AndroidResources_ANDROID_R_ICON_FRAME : Int32 = 16908350

///|
pub fn[T : @JniRuntime.JavaObject] AndroidResources::cast(
  obj : T,
) -> AndroidResources? {
  @JniRuntime.cast(obj.as_jobject())
}
