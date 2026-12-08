///|
/// Helper for accessing features in `android.app.LocaleManager` in a backwards compatible fashion.
/// Docs: <https://developer.android.com/reference/androidx/core/app/LocaleManagerCompat>
/// java: androidx.core.app.LocaleManagerCompat
pub struct LocaleManagerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocaleManagerCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocaleManagerCompat with fn from_jobject(
  obj,
) {
  LocaleManagerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocaleManagerCompat with fn static_class_name() {
  Some(b"androidx/core/app/LocaleManagerCompat")
}

///|
pub impl Eq for LocaleManagerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocaleManagerCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocaleManagerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocaleManagerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocaleManagerCompat with Eq::{equal, not_equal}

///|
pub extend LocaleManagerCompat with Hash::{hash_combine, hash}

///|
pub extend LocaleManagerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for LocaleManagerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocaleManagerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocaleManagerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocaleManagerCompat {
  fn as_locale_manager_compat(Self) -> LocaleManagerCompat
}

///|
pub impl IsLocaleManagerCompat for LocaleManagerCompat with fn as_locale_manager_compat(
  self,
) {
  self
}

///|
pub extend LocaleManagerCompat with IsLocaleManagerCompat::{
  as_locale_manager_compat,
}

///|
pub impl @JavaLang.IsObject for LocaleManagerCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocaleManagerCompat with @JavaLang.IsObject::{as_object}

///|
let m_locale_manager_compat__get_application_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/LocaleManagerCompat", b"getApplicationLocales", b"(Landroid/content/Context;)Landroidx/core/os/LocaleListCompat;",
  true,
)

///|
/// Returns application locales for the calling app as a `LocaleListCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/LocaleManagerCompat#getApplicationLocales(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LocaleManagerCompat::get_application_locales(
  context : T,
) -> @AndroidxCoreOs.LocaleListCompat {
  let value = m_locale_manager_compat__get_application_locales.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreOs.LocaleListCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreOs.LocaleListCompat::from_jobject(obj)
  }
}

///|
let m_locale_manager_compat__get_system_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/LocaleManagerCompat", b"getSystemLocales", b"(Landroid/content/Context;)Landroidx/core/os/LocaleListCompat;",
  true,
)

///|
/// Returns the current system locales, ignoring app-specific overrides.
/// Docs: <https://developer.android.com/reference/androidx/core/app/LocaleManagerCompat#getSystemLocales(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] LocaleManagerCompat::get_system_locales(
  context : T,
) -> @AndroidxCoreOs.LocaleListCompat {
  let value = m_locale_manager_compat__get_system_locales.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxCoreOs.LocaleListCompat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxCoreOs.LocaleListCompat::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LocaleManagerCompat::cast(
  obj : T,
) -> LocaleManagerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
