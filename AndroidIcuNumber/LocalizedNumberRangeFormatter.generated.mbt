///|
/// signature: Landroid/icu/number/NumberRangeFormatterSettings<Landroid/icu/number/LocalizedNumberRangeFormatter;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/LocalizedNumberRangeFormatter>
/// java: android.icu.number.LocalizedNumberRangeFormatter
pub struct LocalizedNumberRangeFormatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocalizedNumberRangeFormatter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocalizedNumberRangeFormatter with fn from_jobject(
  obj,
) {
  LocalizedNumberRangeFormatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocalizedNumberRangeFormatter with fn static_class_name() {
  Some(b"android/icu/number/LocalizedNumberRangeFormatter")
}

///|
pub impl Eq for LocalizedNumberRangeFormatter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocalizedNumberRangeFormatter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocalizedNumberRangeFormatter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocalizedNumberRangeFormatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocalizedNumberRangeFormatter with Eq::{equal, not_equal}

///|
pub extend LocalizedNumberRangeFormatter with Hash::{hash_combine, hash}

///|
pub extend LocalizedNumberRangeFormatter with Show::{output, to_string}

///|
pub impl @debug.Debug for LocalizedNumberRangeFormatter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocalizedNumberRangeFormatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocalizedNumberRangeFormatter with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocalizedNumberRangeFormatter {
  fn as_localized_number_range_formatter(Self) -> LocalizedNumberRangeFormatter
}

///|
pub impl IsLocalizedNumberRangeFormatter for LocalizedNumberRangeFormatter with fn as_localized_number_range_formatter(
  self,
) {
  self
}

///|
pub extend LocalizedNumberRangeFormatter with IsLocalizedNumberRangeFormatter::{
  as_localized_number_range_formatter,
}

///|
pub impl IsNumberRangeFormatterSettings for LocalizedNumberRangeFormatter with fn as_number_range_formatter_settings(
  self,
) {
  NumberRangeFormatterSettings::from_jobject(self.0)
}

///|
pub extend LocalizedNumberRangeFormatter with IsNumberRangeFormatterSettings::{
  as_number_range_formatter_settings,
}

///|
pub impl @JavaLang.IsObject for LocalizedNumberRangeFormatter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocalizedNumberRangeFormatter with @JavaLang.IsObject::{as_object}

///|
let m_localized_number_range_formatter__format_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/LocalizedNumberRangeFormatter", b"formatRange", b"(Ljava/lang/Number;Ljava/lang/Number;)Landroid/icu/number/FormattedNumberRange;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/LocalizedNumberRangeFormatter#formatRange(java.lang.Number,%20java.lang.Number)>
pub fn[T0 : @JavaLang.IsNumber, T1 : @JavaLang.IsNumber] LocalizedNumberRangeFormatter::format_range(
  self : LocalizedNumberRangeFormatter,
  first : T0,
  second : T1,
) -> FormattedNumberRange? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_localized_number_range_formatter__format_range.invoke_obj_obj_obj(
    self.0,
    first.as_number().as_jobject(),
    second.as_number().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FormattedNumberRange::from_jobject(obj))
  }
}

///|
pub fn LocalizedNumberRangeFormatter::format_range_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_localized_number_range_formatter__format_range_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/LocalizedNumberRangeFormatter", b"formatRange", b"(DD)Landroid/icu/number/FormattedNumberRange;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/LocalizedNumberRangeFormatter#formatRange(double,%20double)>
pub fn LocalizedNumberRangeFormatter::format_range_double_double(
  self : LocalizedNumberRangeFormatter,
  first : Double,
  second : Double,
) -> FormattedNumberRange? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_localized_number_range_formatter__format_range_double_double.borrow_args(
    2,
  )
  args.set_f64(0, first)
  args.set_f64(1, second)
  let value = m_localized_number_range_formatter__format_range_double_double.invoke_obj(
    self.0,
    args,
  )
  m_localized_number_range_formatter__format_range_double_double.release_args()
  match value {
    None => None
    Some(obj) => Some(FormattedNumberRange::from_jobject(obj))
  }
}

///|
pub fn LocalizedNumberRangeFormatter::format_range_double_double_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_localized_number_range_formatter__format_range_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/LocalizedNumberRangeFormatter", b"formatRange", b"(II)Landroid/icu/number/FormattedNumberRange;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/LocalizedNumberRangeFormatter#formatRange(int,%20int)>
pub fn LocalizedNumberRangeFormatter::format_range_int_int(
  self : LocalizedNumberRangeFormatter,
  first : Int32,
  second : Int32,
) -> FormattedNumberRange? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_localized_number_range_formatter__format_range_int_int.invoke_obj_i32_i32(
    self.0,
    first,
    second,
  )
  match value {
    None => None
    Some(obj) => Some(FormattedNumberRange::from_jobject(obj))
  }
}

///|
pub fn LocalizedNumberRangeFormatter::format_range_int_int_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] LocalizedNumberRangeFormatter::cast(
  obj : T,
) -> LocalizedNumberRangeFormatter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Landroid/icu/number/UnlocalizedNumberFormatter;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#numberFormatterBoth(android.icu.number.UnlocalizedNumberFormatter)>
pub fn[T : IsUnlocalizedNumberFormatter] LocalizedNumberRangeFormatter::number_formatter_both(
  self : LocalizedNumberRangeFormatter,
  formatter : T,
) -> LocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[LocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.number_formatter_both(formatter)
}

///|
/// signature: (Landroid/icu/number/UnlocalizedNumberFormatter;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#numberFormatterFirst(android.icu.number.UnlocalizedNumberFormatter)>
pub fn[T : IsUnlocalizedNumberFormatter] LocalizedNumberRangeFormatter::number_formatter_first(
  self : LocalizedNumberRangeFormatter,
  formatter_first : T,
) -> LocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[LocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.number_formatter_first(formatter_first)
}

///|
/// signature: (Landroid/icu/number/UnlocalizedNumberFormatter;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#numberFormatterSecond(android.icu.number.UnlocalizedNumberFormatter)>
pub fn[T : IsUnlocalizedNumberFormatter] LocalizedNumberRangeFormatter::number_formatter_second(
  self : LocalizedNumberRangeFormatter,
  formatter_second : T,
) -> LocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[LocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.number_formatter_second(formatter_second)
}

///|
/// signature: (Landroid/icu/number/NumberRangeFormatter$RangeCollapse;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#collapse(android.icu.number.NumberRangeFormatter.RangeCollapse)>
pub fn[T : IsNumberRangeFormatter_RangeCollapse] LocalizedNumberRangeFormatter::collapse(
  self : LocalizedNumberRangeFormatter,
  collapse : T,
) -> LocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[LocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.collapse(collapse)
}

///|
/// signature: (Landroid/icu/number/NumberRangeFormatter$RangeIdentityFallback;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#identityFallback(android.icu.number.NumberRangeFormatter.RangeIdentityFallback)>
pub fn[T : IsNumberRangeFormatter_RangeIdentityFallback] LocalizedNumberRangeFormatter::identity_fallback(
  self : LocalizedNumberRangeFormatter,
  identity_fallback : T,
) -> LocalizedNumberRangeFormatter? raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[LocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.identity_fallback(identity_fallback)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#hashCode()>
pub fn LocalizedNumberRangeFormatter::hash_code(
  self : LocalizedNumberRangeFormatter,
) -> Int32 raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[LocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatterSettings#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LocalizedNumberRangeFormatter::equals(
  self : LocalizedNumberRangeFormatter,
  other : T,
) -> Bool raise @JniRuntime.JniError {
  let super_ : NumberRangeFormatterSettings[LocalizedNumberRangeFormatter] = NumberRangeFormatterSettings::from_jobject(
    self.0,
  )
  super_.equals(other)
}
