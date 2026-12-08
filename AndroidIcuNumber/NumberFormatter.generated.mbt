///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter>
/// java: android.icu.number.NumberFormatter
pub struct NumberFormatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberFormatter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter with fn from_jobject(obj) {
  NumberFormatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter with fn static_class_name() {
  Some(b"android/icu/number/NumberFormatter")
}

///|
pub impl Eq for NumberFormatter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberFormatter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberFormatter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberFormatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberFormatter with Eq::{equal, not_equal}

///|
pub extend NumberFormatter with Hash::{hash_combine, hash}

///|
pub extend NumberFormatter with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberFormatter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NumberFormatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberFormatter with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberFormatter {
  fn as_number_formatter(Self) -> NumberFormatter
}

///|
pub impl IsNumberFormatter for NumberFormatter with fn as_number_formatter(self) {
  self
}

///|
pub extend NumberFormatter with IsNumberFormatter::{as_number_formatter}

///|
pub impl @JavaLang.IsObject for NumberFormatter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberFormatter with @JavaLang.IsObject::{as_object}

///|
let m_number_formatter__with_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter", b"with", b"()Landroid/icu/number/UnlocalizedNumberFormatter;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter#with()>
pub fn NumberFormatter::with_() -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter__with_.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UnlocalizedNumberFormatter::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter::with__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter__with_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter", b"withLocale", b"(Landroid/icu/util/ULocale;)Landroid/icu/number/LocalizedNumberFormatter;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter#withLocale(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] NumberFormatter::with_locale(
  locale : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter__with_locale.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LocalizedNumberFormatter::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter::with_locale_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter__with_locale_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter", b"withLocale", b"(Ljava/util/Locale;)Landroid/icu/number/LocalizedNumberFormatter;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter#withLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] NumberFormatter::with_locale_locale(
  locale : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter__with_locale_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LocalizedNumberFormatter::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter::with_locale_locale_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberFormatter::cast(
  obj : T,
) -> NumberFormatter? {
  @JniRuntime.cast(obj.as_jobject())
}
