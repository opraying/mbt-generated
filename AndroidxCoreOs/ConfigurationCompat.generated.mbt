///|
/// Helper class which allows access to properties of `Configuration` in a backward compatible fashion.
/// Docs: <https://developer.android.com/reference/androidx/core/os/ConfigurationCompat>
/// java: androidx.core.os.ConfigurationCompat
pub struct ConfigurationCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConfigurationCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConfigurationCompat with fn from_jobject(
  obj,
) {
  ConfigurationCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConfigurationCompat with fn static_class_name() {
  Some(b"androidx/core/os/ConfigurationCompat")
}

///|
pub impl Eq for ConfigurationCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConfigurationCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConfigurationCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConfigurationCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConfigurationCompat with Eq::{equal, not_equal}

///|
pub extend ConfigurationCompat with Hash::{hash_combine, hash}

///|
pub extend ConfigurationCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ConfigurationCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConfigurationCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConfigurationCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsConfigurationCompat {
  fn as_configuration_compat(Self) -> ConfigurationCompat
}

///|
pub impl IsConfigurationCompat for ConfigurationCompat with fn as_configuration_compat(
  self,
) {
  self
}

///|
pub extend ConfigurationCompat with IsConfigurationCompat::{
  as_configuration_compat,
}

///|
pub impl @JavaLang.IsObject for ConfigurationCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConfigurationCompat with @JavaLang.IsObject::{as_object}

///|
let m_configuration_compat__get_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ConfigurationCompat", b"getLocales", b"(Landroid/content/res/Configuration;)Landroidx/core/os/LocaleListCompat;",
  true,
)

///|
/// Get the `LocaleListCompat` from the `Configuration`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/ConfigurationCompat#getLocales(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] ConfigurationCompat::get_locales(
  configuration : T,
) -> LocaleListCompat {
  let value = m_configuration_compat__get_locales.invoke_static_obj_obj(
    configuration.as_configuration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LocaleListCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocaleListCompat::from_jobject(obj)
  }
}

///|
let m_configuration_compat__set_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ConfigurationCompat", b"setLocales", b"(Landroid/content/res/Configuration;Landroidx/core/os/LocaleListCompat;)V",
  true,
)

///|
/// Set the `Locale` into `Configuration`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/ConfigurationCompat#setLocales(android.content.res.Configuration,%20androidx.core.os.LocaleListCompat)>
pub fn[T0 : @AndroidContentRes.IsConfiguration, T1 : IsLocaleListCompat] ConfigurationCompat::set_locales(
  configuration : T0,
  locales : T1,
) -> Unit {
  let args = m_configuration_compat__set_locales.borrow_args(2)
  let held0 = configuration.as_configuration().as_jobject()
  args.set_obj(0, held0)
  let held1 = locales.as_locale_list_compat().as_jobject()
  args.set_obj(1, held1)
  m_configuration_compat__set_locales.invoke_static_void(args)
  m_configuration_compat__set_locales.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ConfigurationCompat::cast(
  obj : T,
) -> ConfigurationCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
