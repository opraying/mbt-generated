///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/ManagerFactoryParameters>
/// java: javax.net.ssl.ManagerFactoryParameters
pub struct ManagerFactoryParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ManagerFactoryParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ManagerFactoryParameters with fn from_jobject(
  obj,
) {
  ManagerFactoryParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for ManagerFactoryParameters with fn static_class_name() {
  Some(b"javax/net/ssl/ManagerFactoryParameters")
}

///|
pub impl Eq for ManagerFactoryParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ManagerFactoryParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ManagerFactoryParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ManagerFactoryParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ManagerFactoryParameters with Eq::{equal, not_equal}

///|
pub extend ManagerFactoryParameters with Hash::{hash_combine, hash}

///|
pub extend ManagerFactoryParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for ManagerFactoryParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ManagerFactoryParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ManagerFactoryParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsManagerFactoryParameters {
  fn as_manager_factory_parameters(Self) -> ManagerFactoryParameters
}

///|
pub impl IsManagerFactoryParameters for ManagerFactoryParameters with fn as_manager_factory_parameters(
  self,
) {
  self
}

///|
pub extend ManagerFactoryParameters with IsManagerFactoryParameters::{
  as_manager_factory_parameters,
}

///|
pub impl @JavaLang.IsObject for ManagerFactoryParameters with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ManagerFactoryParameters with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ManagerFactoryParameters::cast(
  obj : T,
) -> ManagerFactoryParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
