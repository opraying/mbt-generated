///|
/// Docs: <https://developer.android.com/reference/android/util/Config>
/// java: android.util.Config
pub struct Config(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Config with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Config with fn from_jobject(obj) {
  Config(obj)
}

///|
pub impl @JniRuntime.JavaObject for Config with fn static_class_name() {
  Some(b"android/util/Config")
}

///|
pub impl Eq for Config with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Config with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Config with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Config with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Config with Eq::{equal, not_equal}

///|
pub extend Config with Hash::{hash_combine, hash}

///|
pub extend Config with Show::{output, to_string}

///|
pub impl @debug.Debug for Config with fn to_repr(self) {
  @debug.Repr::opaque_("Config", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Config with @debug.Debug::{to_repr}

///|
pub(open) trait IsConfig {
  fn as_config(Self) -> Config
}

///|
pub impl IsConfig for Config with fn as_config(self) {
  self
}

///|
pub extend Config with IsConfig::{as_config}

///|
pub impl @JavaLang.IsObject for Config with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Config with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/util/Config#DEBUG>
pub const Config_DEBUG : Bool = false

///|
/// Docs: <https://developer.android.com/reference/android/util/Config#LOGD>
pub const Config_LOGD : Bool = true

///|
/// Docs: <https://developer.android.com/reference/android/util/Config#LOGV>
pub const Config_LOGV : Bool = false

///|
/// Docs: <https://developer.android.com/reference/android/util/Config#PROFILE>
pub const Config_PROFILE : Bool = false

///|
/// Docs: <https://developer.android.com/reference/android/util/Config#RELEASE>
pub const Config_RELEASE : Bool = true

///|
pub fn[T : @JniRuntime.JavaObject] Config::cast(obj : T) -> Config? {
  @JniRuntime.cast(obj.as_jobject())
}
