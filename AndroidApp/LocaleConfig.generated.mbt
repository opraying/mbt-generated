///|
/// The LocaleConfig of an application.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig>
/// java: android.app.LocaleConfig
pub struct LocaleConfig(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocaleConfig with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocaleConfig with fn from_jobject(obj) {
  LocaleConfig(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocaleConfig with fn static_class_name() {
  Some(b"android/app/LocaleConfig")
}

///|
pub impl Eq for LocaleConfig with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocaleConfig with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocaleConfig with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocaleConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocaleConfig with Eq::{equal, not_equal}

///|
pub extend LocaleConfig with Hash::{hash_combine, hash}

///|
pub extend LocaleConfig with Show::{output, to_string}

///|
pub impl @debug.Debug for LocaleConfig with fn to_repr(self) {
  @debug.Repr::opaque_("LocaleConfig", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LocaleConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocaleConfig {
  fn as_locale_config(Self) -> LocaleConfig
}

///|
pub impl IsLocaleConfig for LocaleConfig with fn as_locale_config(self) {
  self
}

///|
pub extend LocaleConfig with IsLocaleConfig::{as_locale_config}

///|
pub impl @AndroidOs.IsParcelable for LocaleConfig with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend LocaleConfig with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for LocaleConfig with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocaleConfig with @JavaLang.IsObject::{as_object}

///|
let f_locale_config__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/LocaleConfig", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/LocaleConfig;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#CREATOR>
pub fn LocaleConfig::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_locale_config__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn LocaleConfig::creator_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#STATUS_NOT_SPECIFIED>
pub const LocaleConfig_STATUS_NOT_SPECIFIED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#STATUS_PARSING_FAILED>
pub const LocaleConfig_STATUS_PARSING_FAILED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#STATUS_SUCCESS>
pub const LocaleConfig_STATUS_SUCCESS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#TAG_LOCALE>
pub const LocaleConfig_TAG_LOCALE : String = "locale"

///|
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#TAG_LOCALE_CONFIG>
pub const LocaleConfig_TAG_LOCALE_CONFIG : String = "locale-config"

///|
let m_locale_config__default_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleConfig", b"getDefaultLocale", b"()Ljava/util/Locale;", false,
)

///|
/// Returns the locale the strings in values/strings.xml (the default strings in the directory with no locale qualifier) are in if specified, otherwise null
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#getDefaultLocale()>
pub fn LocaleConfig::default_locale(
  self : LocaleConfig,
) -> @JavaUtil.Locale? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_locale_config__default_locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
pub fn LocaleConfig::default_locale_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_locale_config__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleConfig", b"describeContents", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#describeContents()>
pub fn LocaleConfig::describe_contents(
  self : LocaleConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_locale_config__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn LocaleConfig::describe_contents_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_locale_config__from_context_ignoring_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleConfig", b"fromContextIgnoringOverride", b"(Landroid/content/Context;)Landroid/app/LocaleConfig;",
  true,
)

///|
/// Returns a LocaleConfig from the application resources regardless of whether any LocaleConfig is overridden via `LocaleManager#setOverrideLocaleConfig(LocaleConfig)`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#fromContextIgnoringOverride(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LocaleConfig::from_context_ignoring_override(
  context : T,
) -> LocaleConfig raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_locale_config__from_context_ignoring_override.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LocaleConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocaleConfig::from_jobject(obj)
  }
}

///|
pub fn LocaleConfig::from_context_ignoring_override_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_locale_config__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleConfig", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Returns an override LocaleConfig if it has been set via `LocaleManager#setOverrideLocaleConfig(LocaleConfig)`.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#LocaleConfig(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LocaleConfig::new(
  context : T,
) -> LocaleConfig raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_locale_config__new.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => LocaleConfig::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocaleConfig::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LocaleConfig::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_locale_config__new_locale_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleConfig", b"<init>", b"(Landroid/os/LocaleList;)V", false,
)

///|
/// Return the LocaleConfig with any sequence of locales combined into a `LocaleList`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#LocaleConfig(android.os.LocaleList)>
pub fn[T : @AndroidOs.IsLocaleList] LocaleConfig::new_locale_list(
  locales : T,
) -> LocaleConfig raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_locale_config__new_locale_list.invoke_new_obj(
    locales.as_locale_list().as_jobject(),
  )
  match made {
    Some(obj) => LocaleConfig::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocaleConfig::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LocaleConfig::new_locale_list_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_locale_config__status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleConfig", b"getStatus", b"()I", false,
)

///|
/// Get the status of reading the resource file where the LocaleConfig was stored.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#getStatus()>
pub fn LocaleConfig::status(
  self : LocaleConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_locale_config__status.invoke_i32_0(self.0)
  value
}

///|
pub fn LocaleConfig::status_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_locale_config__supported_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleConfig", b"getSupportedLocales", b"()Landroid/os/LocaleList;",
  false,
)

///|
/// Returns the locales supported by the specified application.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#getSupportedLocales()>
pub fn LocaleConfig::supported_locales(
  self : LocaleConfig,
) -> @AndroidOs.LocaleList? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_locale_config__supported_locales.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.LocaleList::from_jobject(obj))
  }
}

///|
pub fn LocaleConfig::supported_locales_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_locale_config__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/LocaleConfig", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/LocaleConfig#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LocaleConfig::write_to_parcel(
  self : LocaleConfig,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_locale_config__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn LocaleConfig::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] LocaleConfig::cast(obj : T) -> LocaleConfig? {
  @JniRuntime.cast(obj.as_jobject())
}
