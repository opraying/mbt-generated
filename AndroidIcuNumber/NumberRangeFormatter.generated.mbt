///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter>
/// java: android.icu.number.NumberRangeFormatter
pub struct NumberRangeFormatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberRangeFormatter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberRangeFormatter with fn from_jobject(
  obj,
) {
  NumberRangeFormatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberRangeFormatter with fn static_class_name() {
  Some(b"android/icu/number/NumberRangeFormatter")
}

///|
pub impl Eq for NumberRangeFormatter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberRangeFormatter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberRangeFormatter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberRangeFormatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberRangeFormatter with Eq::{equal, not_equal}

///|
pub extend NumberRangeFormatter with Hash::{hash_combine, hash}

///|
pub extend NumberRangeFormatter with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberRangeFormatter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NumberRangeFormatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberRangeFormatter with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberRangeFormatter {
  fn as_number_range_formatter(Self) -> NumberRangeFormatter
}

///|
pub impl IsNumberRangeFormatter for NumberRangeFormatter with fn as_number_range_formatter(
  self,
) {
  self
}

///|
pub extend NumberRangeFormatter with IsNumberRangeFormatter::{
  as_number_range_formatter,
}

///|
pub impl @JavaLang.IsObject for NumberRangeFormatter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter with @JavaLang.IsObject::{as_object}

///|
let m_number_range_formatter__with_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatter", b"with", b"()Landroid/icu/number/UnlocalizedNumberRangeFormatter;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter#with()>
pub fn NumberRangeFormatter::with_() -> UnlocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter__with_.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(UnlocalizedNumberRangeFormatter::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatter::with__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter__with_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatter", b"withLocale", b"(Landroid/icu/util/ULocale;)Landroid/icu/number/LocalizedNumberRangeFormatter;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter#withLocale(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] NumberRangeFormatter::with_locale(
  locale : T,
) -> LocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter__with_locale.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LocalizedNumberRangeFormatter::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatter::with_locale_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter__with_locale_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatter", b"withLocale", b"(Ljava/util/Locale;)Landroid/icu/number/LocalizedNumberRangeFormatter;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter#withLocale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] NumberRangeFormatter::with_locale_locale(
  locale : T,
) -> LocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter__with_locale_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LocalizedNumberRangeFormatter::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatter::with_locale_locale_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberRangeFormatter::cast(
  obj : T,
) -> NumberRangeFormatter? {
  @JniRuntime.cast(obj.as_jobject())
}
