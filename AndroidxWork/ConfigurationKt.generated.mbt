///|
/// Docs: <https://developer.android.com/reference/androidx/work/ConfigurationKt>
/// java: androidx.work.ConfigurationKt
pub struct ConfigurationKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConfigurationKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConfigurationKt with fn from_jobject(obj) {
  ConfigurationKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConfigurationKt with fn static_class_name() {
  Some(b"androidx/work/ConfigurationKt")
}

///|
pub impl Eq for ConfigurationKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConfigurationKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConfigurationKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConfigurationKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConfigurationKt with Eq::{equal, not_equal}

///|
pub extend ConfigurationKt with Hash::{hash_combine, hash}

///|
pub extend ConfigurationKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ConfigurationKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConfigurationKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConfigurationKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsConfigurationKt {
  fn as_configuration_kt(Self) -> ConfigurationKt
}

///|
pub impl IsConfigurationKt for ConfigurationKt with fn as_configuration_kt(self) {
  self
}

///|
pub extend ConfigurationKt with IsConfigurationKt::{as_configuration_kt}

///|
pub impl @JavaLang.IsObject for ConfigurationKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConfigurationKt with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ConfigurationKt#DEFAULT_CONTENT_URI_TRIGGERS_WORKERS_LIMIT>
pub const ConfigurationKt_DEFAULT_CONTENT_URI_TRIGGERS_WORKERS_LIMIT : Int32 = 8

///|
pub fn[T : @JniRuntime.JavaObject] ConfigurationKt::cast(
  obj : T,
) -> ConfigurationKt? {
  @JniRuntime.cast(obj.as_jobject())
}
