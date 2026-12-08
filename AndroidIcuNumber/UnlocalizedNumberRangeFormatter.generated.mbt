///|
/// signature: Landroid/icu/number/NumberRangeFormatterSettings<Landroid/icu/number/UnlocalizedNumberRangeFormatter;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/UnlocalizedNumberRangeFormatter>
/// java: android.icu.number.UnlocalizedNumberRangeFormatter
pub struct UnlocalizedNumberRangeFormatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnlocalizedNumberRangeFormatter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnlocalizedNumberRangeFormatter with fn from_jobject(
  obj,
) {
  UnlocalizedNumberRangeFormatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnlocalizedNumberRangeFormatter with fn static_class_name() {
  Some(b"android/icu/number/UnlocalizedNumberRangeFormatter")
}

///|
pub impl Eq for UnlocalizedNumberRangeFormatter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnlocalizedNumberRangeFormatter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnlocalizedNumberRangeFormatter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnlocalizedNumberRangeFormatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnlocalizedNumberRangeFormatter with Eq::{equal, not_equal}

///|
pub extend UnlocalizedNumberRangeFormatter with Hash::{hash_combine, hash}

///|
pub extend UnlocalizedNumberRangeFormatter with Show::{output, to_string}

///|
pub impl @debug.Debug for UnlocalizedNumberRangeFormatter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnlocalizedNumberRangeFormatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnlocalizedNumberRangeFormatter with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnlocalizedNumberRangeFormatter {
  fn as_unlocalized_number_range_formatter(Self) -> UnlocalizedNumberRangeFormatter
}

///|
pub impl IsUnlocalizedNumberRangeFormatter for UnlocalizedNumberRangeFormatter with fn as_unlocalized_number_range_formatter(
  self,
) {
  self
}

///|
pub extend UnlocalizedNumberRangeFormatter with IsUnlocalizedNumberRangeFormatter::{
  as_unlocalized_number_range_formatter,
}

///|
pub impl IsNumberRangeFormatterSettings for UnlocalizedNumberRangeFormatter with fn as_number_range_formatter_settings(
  self,
) {
  NumberRangeFormatterSettings::from_jobject(self.0)
}

///|
pub extend UnlocalizedNumberRangeFormatter with IsNumberRangeFormatterSettings::{
  as_number_range_formatter_settings,
}

///|
pub impl @JavaLang.IsObject for UnlocalizedNumberRangeFormatter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnlocalizedNumberRangeFormatter with @JavaLang.IsObject::{as_object}

///|
let m_unlocalized_number_range_formatter__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/UnlocalizedNumberRangeFormatter", b"locale", b"(Landroid/icu/util/ULocale;)Landroid/icu/number/LocalizedNumberRangeFormatter;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/UnlocalizedNumberRangeFormatter#locale(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] UnlocalizedNumberRangeFormatter::locale(
  self : UnlocalizedNumberRangeFormatter,
  locale : T,
) -> LocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_unlocalized_number_range_formatter__locale.invoke_obj_obj(
    self.0,
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LocalizedNumberRangeFormatter::from_jobject(obj))
  }
}

///|
pub fn UnlocalizedNumberRangeFormatter::locale_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_unlocalized_number_range_formatter__locale_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/UnlocalizedNumberRangeFormatter", b"locale", b"(Ljava/util/Locale;)Landroid/icu/number/LocalizedNumberRangeFormatter;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/UnlocalizedNumberRangeFormatter#locale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] UnlocalizedNumberRangeFormatter::locale_locale(
  self : UnlocalizedNumberRangeFormatter,
  locale : T,
) -> LocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_unlocalized_number_range_formatter__locale_locale.invoke_obj_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LocalizedNumberRangeFormatter::from_jobject(obj))
  }
}

///|
pub fn UnlocalizedNumberRangeFormatter::locale_locale_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] UnlocalizedNumberRangeFormatter::cast(
  obj : T,
) -> UnlocalizedNumberRangeFormatter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Landroid/icu/number/UnlocalizedNumberFormatter;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#numberFormatterBoth(android.icu.number.UnlocalizedNumberFormatter)>
pub fn[T : IsUnlocalizedNumberFormatter] UnlocalizedNumberRangeFormatter::number_formatter_both(
  self : UnlocalizedNumberRangeFormatter,
  formatter : T,
) -> UnlocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[UnlocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.number_formatter_both(formatter)
}

///|
/// signature: (Landroid/icu/number/UnlocalizedNumberFormatter;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#numberFormatterFirst(android.icu.number.UnlocalizedNumberFormatter)>
pub fn[T : IsUnlocalizedNumberFormatter] UnlocalizedNumberRangeFormatter::number_formatter_first(
  self : UnlocalizedNumberRangeFormatter,
  formatter_first : T,
) -> UnlocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[UnlocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.number_formatter_first(formatter_first)
}

///|
/// signature: (Landroid/icu/number/UnlocalizedNumberFormatter;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#numberFormatterSecond(android.icu.number.UnlocalizedNumberFormatter)>
pub fn[T : IsUnlocalizedNumberFormatter] UnlocalizedNumberRangeFormatter::number_formatter_second(
  self : UnlocalizedNumberRangeFormatter,
  formatter_second : T,
) -> UnlocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[UnlocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.number_formatter_second(formatter_second)
}

///|
/// signature: (Landroid/icu/number/NumberRangeFormatter$RangeCollapse;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#collapse(android.icu.number.NumberRangeFormatter.RangeCollapse)>
pub fn[T : IsNumberRangeFormatter_RangeCollapse] UnlocalizedNumberRangeFormatter::collapse(
  self : UnlocalizedNumberRangeFormatter,
  collapse : T,
) -> UnlocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[UnlocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.collapse(collapse)
}

///|
/// signature: (Landroid/icu/number/NumberRangeFormatter$RangeIdentityFallback;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#identityFallback(android.icu.number.NumberRangeFormatter.RangeIdentityFallback)>
pub fn[T : IsNumberRangeFormatter_RangeIdentityFallback] UnlocalizedNumberRangeFormatter::identity_fallback(
  self : UnlocalizedNumberRangeFormatter,
  identity_fallback : T,
) -> UnlocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[UnlocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.identity_fallback(identity_fallback)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#hashCode()>
pub fn UnlocalizedNumberRangeFormatter::hash_code(
  self : UnlocalizedNumberRangeFormatter,
) -> Int32 raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[UnlocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UnlocalizedNumberRangeFormatter::equals(
  self : UnlocalizedNumberRangeFormatter,
  other : T,
) -> Bool raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[UnlocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.equals(other)
}
