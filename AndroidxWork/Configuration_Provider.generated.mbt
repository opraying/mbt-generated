///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Provider>
/// java: androidx.work.Configuration$Provider
pub struct Configuration_Provider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Configuration_Provider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Configuration_Provider with fn from_jobject(
  obj,
) {
  Configuration_Provider(obj)
}

///|
pub impl @JniRuntime.JavaObject for Configuration_Provider with fn static_class_name() {
  Some(b"androidx/work/Configuration$Provider")
}

///|
pub impl Eq for Configuration_Provider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Configuration_Provider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Configuration_Provider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Configuration_Provider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Configuration_Provider with Eq::{equal, not_equal}

///|
pub extend Configuration_Provider with Hash::{hash_combine, hash}

///|
pub extend Configuration_Provider with Show::{output, to_string}

///|
pub impl @debug.Debug for Configuration_Provider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Configuration_Provider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Configuration_Provider with @debug.Debug::{to_repr}

///|
pub(open) trait IsConfiguration_Provider {
  fn as_configuration_provider(Self) -> Configuration_Provider
}

///|
pub impl IsConfiguration_Provider for Configuration_Provider with fn as_configuration_provider(
  self,
) {
  self
}

///|
pub extend Configuration_Provider with IsConfiguration_Provider::{
  as_configuration_provider,
}

///|
pub impl @JavaLang.IsObject for Configuration_Provider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Configuration_Provider with @JavaLang.IsObject::{as_object}

///|
let m_configuration_provider__work_manager_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Configuration$Provider", b"getWorkManagerConfiguration", b"()Landroidx/work/Configuration;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Configuration.Provider#getWorkManagerConfiguration()>
pub fn Configuration_Provider::work_manager_configuration(
  self : Configuration_Provider,
) -> Configuration {
  let value = m_configuration_provider__work_manager_configuration.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Configuration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Configuration::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Configuration_Provider::cast(
  obj : T,
) -> Configuration_Provider? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.work.Configuration$Provider.getWorkManagerConfiguration`.
pub fn Configuration_Provider::implement(
  work_manager_configuration : () -> Configuration raise?,
) -> Configuration_Provider raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/work/Configuration$Provider"],
    (__sig, _args) => {
      if __sig == "getWorkManagerConfiguration()Landroidx/work/Configuration;" {
        Some(work_manager_configuration().as_jobject())
      } else {
        None
      }
    },
  )
  Configuration_Provider::from_jobject(__proxy)
}
