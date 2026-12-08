///|
/// This class gives access to system locale services.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleManager>
/// java: android.app.LocaleManager
pub struct LocaleManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocaleManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocaleManager with fn from_jobject(obj) {
  LocaleManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocaleManager with fn static_class_name() {
  Some(b"android/app/LocaleManager")
}

///|
pub impl Eq for LocaleManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocaleManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocaleManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocaleManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocaleManager with Eq::{equal, not_equal}

///|
pub extend LocaleManager with Hash::{hash_combine, hash}

///|
pub extend LocaleManager with Show::{output, to_string}

///|
pub impl @debug.Debug for LocaleManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocaleManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocaleManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocaleManager {
  fn as_locale_manager(Self) -> LocaleManager
}

///|
pub impl IsLocaleManager for LocaleManager with fn as_locale_manager(self) {
  self
}

///|
pub extend LocaleManager with IsLocaleManager::{as_locale_manager}

///|
pub impl @JavaLang.IsObject for LocaleManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocaleManager with @JavaLang.IsObject::{as_object}

///|
let m_locale_manager__application_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleManager", b"getApplicationLocales", b"()Landroid/os/LocaleList;",
  false,
)

///|
/// Returns the UI locales for the calling app.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleManager#getApplicationLocales()>
pub fn LocaleManager::application_locales(
  self : LocaleManager,
) -> @AndroidOs.LocaleList raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_locale_manager__application_locales.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.LocaleList::from_jobject(obj)
  }
}

///|
pub fn LocaleManager::application_locales_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_locale_manager__get_application_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleManager", b"getApplicationLocales", b"(Ljava/lang/String;)Landroid/os/LocaleList;",
  false,
)

///|
/// Returns the current UI locales for a specified app (described by package name).
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleManager#getApplicationLocales(java.lang.String)>
pub fn LocaleManager::get_application_locales(
  self : LocaleManager,
  app_package_name : String,
) -> @AndroidOs.LocaleList raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_locale_manager__get_application_locales.borrow_args(1)
  args.set_string(0, app_package_name)
  let value = m_locale_manager__get_application_locales.invoke_obj(self.0, args)
  args.drop_locals()
  m_locale_manager__get_application_locales.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.LocaleList::from_jobject(obj)
  }
}

///|
pub fn LocaleManager::get_application_locales_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_locale_manager__override_locale_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleManager", b"getOverrideLocaleConfig", b"()Landroid/app/LocaleConfig;",
  false,
)

///|
/// Returns the override LocaleConfig for the calling app.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleManager#getOverrideLocaleConfig()>
pub fn LocaleManager::override_locale_config(
  self : LocaleManager,
) -> LocaleConfig? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_locale_manager__override_locale_config.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LocaleConfig::from_jobject(obj))
  }
}

///|
pub fn LocaleManager::override_locale_config_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_locale_manager__set_application_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleManager", b"setApplicationLocales", b"(Landroid/os/LocaleList;)V",
  false,
)

///|
/// Sets the UI locales for the calling app.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleManager#setApplicationLocales(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] LocaleManager::set_application_locales(
  self : LocaleManager,
  locales : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_locale_manager__set_application_locales.invoke_void_obj(
    self.0,
    locales.as_locale_list().as_jobject(),
  )
}

///|
pub fn LocaleManager::set_application_locales_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_locale_manager__set_override_locale_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleManager", b"setOverrideLocaleConfig", b"(Landroid/app/LocaleConfig;)V",
  false,
)

///|
/// Sets the override LocaleConfig for the calling app.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleManager#setOverrideLocaleConfig(android.app.LocaleConfig)>
pub fn[T : IsLocaleConfig] LocaleManager::set_override_locale_config(
  self : LocaleManager,
  locale_config : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let held0 = match locale_config {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_locale_config().as_jobject()
  }
  m_locale_manager__set_override_locale_config.invoke_void_obj(self.0, held0)
}

///|
pub fn LocaleManager::set_override_locale_config_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_locale_manager__system_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleManager", b"getSystemLocales", b"()Landroid/os/LocaleList;",
  false,
)

///|
/// Returns the current system locales, ignoring app-specific overrides.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleManager#getSystemLocales()>
pub fn LocaleManager::system_locales(
  self : LocaleManager,
) -> @AndroidOs.LocaleList raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_locale_manager__system_locales.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.LocaleList::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.LocaleList::from_jobject(obj)
  }
}

///|
pub fn LocaleManager::system_locales_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] LocaleManager::cast(
  obj : T,
) -> LocaleManager? {
  @JniRuntime.cast(obj.as_jobject())
}
