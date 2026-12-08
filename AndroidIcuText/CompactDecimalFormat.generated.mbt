///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CompactDecimalFormat>
/// java: android.icu.text.CompactDecimalFormat
pub struct CompactDecimalFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CompactDecimalFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CompactDecimalFormat with fn from_jobject(
  obj,
) {
  CompactDecimalFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for CompactDecimalFormat with fn static_class_name() {
  Some(b"android/icu/text/CompactDecimalFormat")
}

///|
pub impl Eq for CompactDecimalFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CompactDecimalFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CompactDecimalFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CompactDecimalFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CompactDecimalFormat with Eq::{equal, not_equal}

///|
pub extend CompactDecimalFormat with Hash::{hash_combine, hash}

///|
pub extend CompactDecimalFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for CompactDecimalFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CompactDecimalFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CompactDecimalFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsCompactDecimalFormat {
  fn as_compact_decimal_format(Self) -> CompactDecimalFormat
}

///|
pub impl IsCompactDecimalFormat for CompactDecimalFormat with fn as_compact_decimal_format(
  self,
) {
  self
}

///|
pub extend CompactDecimalFormat with IsCompactDecimalFormat::{
  as_compact_decimal_format,
}

///|
pub impl IsDecimalFormat for CompactDecimalFormat with fn as_decimal_format(
  self,
) {
  DecimalFormat::from_jobject(self.0)
}

///|
pub extend CompactDecimalFormat with IsDecimalFormat::{as_decimal_format}

///|
pub impl IsNumberFormat for CompactDecimalFormat with fn as_number_format(self) {
  NumberFormat::from_jobject(self.0)
}

///|
pub extend CompactDecimalFormat with IsNumberFormat::{as_number_format}

///|
pub impl IsUFormat for CompactDecimalFormat with fn as_u_format(self) {
  UFormat::from_jobject(self.0)
}

///|
pub extend CompactDecimalFormat with IsUFormat::{as_u_format}

///|
pub impl @JavaIo.IsSerializable for CompactDecimalFormat with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend CompactDecimalFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for CompactDecimalFormat with fn as_cloneable(
  self,
) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend CompactDecimalFormat with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for CompactDecimalFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CompactDecimalFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsFormat for CompactDecimalFormat with fn as_format(self) {
  @JavaText.Format::from_jobject(self.0)
}

///|
pub extend CompactDecimalFormat with @JavaText.IsFormat::{as_format}

///|
let m_compact_decimal_format__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CompactDecimalFormat", b"getInstance", b"(Landroid/icu/util/ULocale;Landroid/icu/text/CompactDecimalFormat$CompactStyle;)Landroid/icu/text/CompactDecimalFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CompactDecimalFormat#getInstance(android.icu.util.ULocale,%20android.icu.text.CompactDecimalFormat.CompactStyle)>
pub fn[T0 : @AndroidIcuUtil.IsULocale, T1 : IsCompactDecimalFormat_CompactStyle] CompactDecimalFormat::get_instance(
  locale : T0,
  style : T1,
) -> CompactDecimalFormat? {
  let args = m_compact_decimal_format__get_instance.borrow_args(2)
  let held0 = locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = style.as_compact_decimal_format_compact_style().as_jobject()
  args.set_obj(1, held1)
  let value = m_compact_decimal_format__get_instance.invoke_static_obj(args)
  m_compact_decimal_format__get_instance.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(CompactDecimalFormat::from_jobject(obj))
  }
}

///|
let m_compact_decimal_format__get_instance_locale_compact_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CompactDecimalFormat", b"getInstance", b"(Ljava/util/Locale;Landroid/icu/text/CompactDecimalFormat$CompactStyle;)Landroid/icu/text/CompactDecimalFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CompactDecimalFormat#getInstance(java.util.Locale,%20android.icu.text.CompactDecimalFormat.CompactStyle)>
pub fn[T0 : @JavaUtil.IsLocale, T1 : IsCompactDecimalFormat_CompactStyle] CompactDecimalFormat::get_instance_locale_compact_style(
  locale : T0,
  style : T1,
) -> CompactDecimalFormat? {
  let args = m_compact_decimal_format__get_instance_locale_compact_style.borrow_args(
    2,
  )
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = style.as_compact_decimal_format_compact_style().as_jobject()
  args.set_obj(1, held1)
  let value = m_compact_decimal_format__get_instance_locale_compact_style.invoke_static_obj(
    args,
  )
  m_compact_decimal_format__get_instance_locale_compact_style.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(CompactDecimalFormat::from_jobject(obj))
  }
}

///|
let m_compact_decimal_format__parse_currency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CompactDecimalFormat", b"parseCurrency", b"(Ljava/lang/CharSequence;Ljava/text/ParsePosition;)Landroid/icu/util/CurrencyAmount;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CompactDecimalFormat#parseCurrency(java.lang.CharSequence,%20java.text.ParsePosition)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaText.IsParsePosition] CompactDecimalFormat::parse_currency(
  self : CompactDecimalFormat,
  text : T0,
  parse_position : T1,
) -> @AndroidIcuUtil.CurrencyAmount? {
  let value = m_compact_decimal_format__parse_currency.invoke_obj_obj_obj(
    self.0,
    text.to_char_sequence(),
    parse_position.as_parse_position().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.CurrencyAmount::from_jobject(obj))
  }
}

///|
let m_compact_decimal_format__parse_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/CompactDecimalFormat", b"parse", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/CompactDecimalFormat#parse(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] CompactDecimalFormat::parse_parse_position(
  self : CompactDecimalFormat,
  text : String,
  parse_position : T,
) -> @JavaLang.Number? {
  let args = m_compact_decimal_format__parse_parse_position.borrow_args(2)
  args.set_string(0, text)
  let held1 = parse_position.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_compact_decimal_format__parse_parse_position.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_compact_decimal_format__parse_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Number::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CompactDecimalFormat::cast(
  obj : T,
) -> CompactDecimalFormat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#applyPattern(java.lang.String)>
pub fn CompactDecimalFormat::apply_pattern(
  self : CompactDecimalFormat,
  pattern : String,
) -> Unit {
  self.as_decimal_format().apply_pattern(pattern)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#applyLocalizedPattern(java.lang.String)>
pub fn CompactDecimalFormat::apply_localized_pattern(
  self : CompactDecimalFormat,
  localized_pattern : String,
) -> Unit {
  self.as_decimal_format().apply_localized_pattern(localized_pattern)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#clone()>
pub fn CompactDecimalFormat::clone(
  self : CompactDecimalFormat,
) -> @JavaLang.Object? {
  self.as_decimal_format().clone()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#format(double,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[T1 : @JavaLang.IsStringBuffer, T2 : @JavaText.IsFieldPosition] CompactDecimalFormat::format_double_string_buffer_field_position(
  self : CompactDecimalFormat,
  number : Double,
  result : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  self
  .as_decimal_format()
  .format_double_string_buffer_field_position(number, result, field_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#format(long,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[T1 : @JavaLang.IsStringBuffer, T2 : @JavaText.IsFieldPosition] CompactDecimalFormat::format_long_string_buffer_field_position(
  self : CompactDecimalFormat,
  number : Int64,
  result : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  self
  .as_decimal_format()
  .format_long_string_buffer_field_position(number, result, field_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#format(java.math.BigInteger,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaMath.IsBigInteger,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] CompactDecimalFormat::format_big_integer_string_buffer_field_position(
  self : CompactDecimalFormat,
  number : T0,
  result : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  self
  .as_decimal_format()
  .format_big_integer_string_buffer_field_position(
    number, result, field_position,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#format(java.math.BigDecimal,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaMath.IsBigDecimal,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] CompactDecimalFormat::format_big_decimal_string_buffer_field_position_string_buffer(
  self : CompactDecimalFormat,
  number : T0,
  result : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  self
  .as_decimal_format()
  .format_big_decimal_string_buffer_field_position_string_buffer(
    number, result, field_position,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#format(android.icu.math.BigDecimal,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @AndroidIcuMath.IsBigDecimal,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] CompactDecimalFormat::format_big_decimal_string_buffer_field_position(
  self : CompactDecimalFormat,
  number : T0,
  result : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  self
  .as_decimal_format()
  .format_big_decimal_string_buffer_field_position(
    number, result, field_position,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#formatToCharacterIterator(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CompactDecimalFormat::format_to_character_iterator(
  self : CompactDecimalFormat,
  obj : T,
) -> @JavaText.AttributedCharacterIterator? {
  self.as_decimal_format().format_to_character_iterator(obj)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#format(android.icu.util.CurrencyAmount,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @AndroidIcuUtil.IsCurrencyAmount,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] CompactDecimalFormat::format_currency_amount_string_buffer_field_position(
  self : CompactDecimalFormat,
  curr_amt : T0,
  result : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  self
  .as_decimal_format()
  .format_currency_amount_string_buffer_field_position(
    curr_amt, result, field_position,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getDecimalFormatSymbols()>
pub fn CompactDecimalFormat::decimal_format_symbols(
  self : CompactDecimalFormat,
) -> DecimalFormatSymbols? {
  self.as_decimal_format().decimal_format_symbols()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setDecimalFormatSymbols(android.icu.text.DecimalFormatSymbols)>
pub fn[T : IsDecimalFormatSymbols] CompactDecimalFormat::set_decimal_format_symbols(
  self : CompactDecimalFormat,
  new_symbols : T,
) -> Unit {
  self.as_decimal_format().set_decimal_format_symbols(new_symbols)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getPositivePrefix()>
pub fn CompactDecimalFormat::positive_prefix(
  self : CompactDecimalFormat,
) -> String? {
  self.as_decimal_format().positive_prefix()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setPositivePrefix(java.lang.String)>
pub fn CompactDecimalFormat::set_positive_prefix(
  self : CompactDecimalFormat,
  prefix : String,
) -> Unit {
  self.as_decimal_format().set_positive_prefix(prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getNegativePrefix()>
pub fn CompactDecimalFormat::negative_prefix(
  self : CompactDecimalFormat,
) -> String? {
  self.as_decimal_format().negative_prefix()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setNegativePrefix(java.lang.String)>
pub fn CompactDecimalFormat::set_negative_prefix(
  self : CompactDecimalFormat,
  prefix : String,
) -> Unit {
  self.as_decimal_format().set_negative_prefix(prefix)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getPositiveSuffix()>
pub fn CompactDecimalFormat::positive_suffix(
  self : CompactDecimalFormat,
) -> String? {
  self.as_decimal_format().positive_suffix()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setPositiveSuffix(java.lang.String)>
pub fn CompactDecimalFormat::set_positive_suffix(
  self : CompactDecimalFormat,
  suffix : String,
) -> Unit {
  self.as_decimal_format().set_positive_suffix(suffix)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getNegativeSuffix()>
pub fn CompactDecimalFormat::negative_suffix(
  self : CompactDecimalFormat,
) -> String? {
  self.as_decimal_format().negative_suffix()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setNegativeSuffix(java.lang.String)>
pub fn CompactDecimalFormat::set_negative_suffix(
  self : CompactDecimalFormat,
  suffix : String,
) -> Unit {
  self.as_decimal_format().set_negative_suffix(suffix)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isSignAlwaysShown()>
pub fn CompactDecimalFormat::is_sign_always_shown(
  self : CompactDecimalFormat,
) -> Bool raise @JniRuntime.JniError {
  self.as_decimal_format().is_sign_always_shown()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setSignAlwaysShown(boolean)>
pub fn CompactDecimalFormat::set_sign_always_shown(
  self : CompactDecimalFormat,
  value : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_decimal_format().set_sign_always_shown(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMultiplier()>
pub fn CompactDecimalFormat::multiplier(self : CompactDecimalFormat) -> Int32 {
  self.as_decimal_format().multiplier()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMultiplier(int)>
pub fn CompactDecimalFormat::set_multiplier(
  self : CompactDecimalFormat,
  multiplier : Int32,
) -> Unit {
  self.as_decimal_format().set_multiplier(multiplier)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getRoundingIncrement()>
pub fn CompactDecimalFormat::rounding_increment(
  self : CompactDecimalFormat,
) -> @JavaMath.BigDecimal? {
  self.as_decimal_format().rounding_increment()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setRoundingIncrement(java.math.BigDecimal)>
pub fn[T : @JavaMath.IsBigDecimal] CompactDecimalFormat::set_rounding_increment_big_decimal(
  self : CompactDecimalFormat,
  increment : T,
) -> Unit {
  self.as_decimal_format().set_rounding_increment_big_decimal(increment)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setRoundingIncrement(android.icu.math.BigDecimal)>
pub fn[T : @AndroidIcuMath.IsBigDecimal] CompactDecimalFormat::set_rounding_increment(
  self : CompactDecimalFormat,
  increment : T,
) -> Unit {
  self.as_decimal_format().set_rounding_increment(increment)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setRoundingIncrement(double)>
pub fn CompactDecimalFormat::set_rounding_increment_double(
  self : CompactDecimalFormat,
  increment : Double,
) -> Unit {
  self.as_decimal_format().set_rounding_increment_double(increment)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getRoundingMode()>
pub fn CompactDecimalFormat::rounding_mode(
  self : CompactDecimalFormat,
) -> Int32 {
  self.as_decimal_format().rounding_mode()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setRoundingMode(int)>
pub fn CompactDecimalFormat::set_rounding_mode(
  self : CompactDecimalFormat,
  rounding_mode : Int32,
) -> Unit {
  self.as_decimal_format().set_rounding_mode(rounding_mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMathContext()>
pub fn CompactDecimalFormat::math_context(
  self : CompactDecimalFormat,
) -> @JavaMath.MathContext? {
  self.as_decimal_format().math_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMathContext(java.math.MathContext)>
pub fn[T : @JavaMath.IsMathContext] CompactDecimalFormat::set_math_context(
  self : CompactDecimalFormat,
  math_context : T,
) -> Unit {
  self.as_decimal_format().set_math_context(math_context)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMathContextICU()>
pub fn CompactDecimalFormat::math_context_icu(
  self : CompactDecimalFormat,
) -> @AndroidIcuMath.MathContext? {
  self.as_decimal_format().math_context_icu()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMathContextICU(android.icu.math.MathContext)>
pub fn[T : @AndroidIcuMath.IsMathContext] CompactDecimalFormat::set_math_context_icu(
  self : CompactDecimalFormat,
  math_context_icu : T,
) -> Unit {
  self.as_decimal_format().set_math_context_icu(math_context_icu)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMinimumIntegerDigits()>
pub fn CompactDecimalFormat::minimum_integer_digits(
  self : CompactDecimalFormat,
) -> Int32 {
  self.as_decimal_format().minimum_integer_digits()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMinimumIntegerDigits(int)>
pub fn CompactDecimalFormat::set_minimum_integer_digits(
  self : CompactDecimalFormat,
  value : Int32,
) -> Unit {
  self.as_decimal_format().set_minimum_integer_digits(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMaximumIntegerDigits()>
pub fn CompactDecimalFormat::maximum_integer_digits(
  self : CompactDecimalFormat,
) -> Int32 {
  self.as_decimal_format().maximum_integer_digits()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMaximumIntegerDigits(int)>
pub fn CompactDecimalFormat::set_maximum_integer_digits(
  self : CompactDecimalFormat,
  value : Int32,
) -> Unit {
  self.as_decimal_format().set_maximum_integer_digits(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMinimumFractionDigits()>
pub fn CompactDecimalFormat::minimum_fraction_digits(
  self : CompactDecimalFormat,
) -> Int32 {
  self.as_decimal_format().minimum_fraction_digits()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMinimumFractionDigits(int)>
pub fn CompactDecimalFormat::set_minimum_fraction_digits(
  self : CompactDecimalFormat,
  value : Int32,
) -> Unit {
  self.as_decimal_format().set_minimum_fraction_digits(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMaximumFractionDigits()>
pub fn CompactDecimalFormat::maximum_fraction_digits(
  self : CompactDecimalFormat,
) -> Int32 {
  self.as_decimal_format().maximum_fraction_digits()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMaximumFractionDigits(int)>
pub fn CompactDecimalFormat::set_maximum_fraction_digits(
  self : CompactDecimalFormat,
  value : Int32,
) -> Unit {
  self.as_decimal_format().set_maximum_fraction_digits(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#areSignificantDigitsUsed()>
pub fn CompactDecimalFormat::are_significant_digits_used(
  self : CompactDecimalFormat,
) -> Bool {
  self.as_decimal_format().are_significant_digits_used()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setSignificantDigitsUsed(boolean)>
pub fn CompactDecimalFormat::set_significant_digits_used(
  self : CompactDecimalFormat,
  use_significant_digits : Bool,
) -> Unit {
  self.as_decimal_format().set_significant_digits_used(use_significant_digits)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMinimumSignificantDigits()>
pub fn CompactDecimalFormat::minimum_significant_digits(
  self : CompactDecimalFormat,
) -> Int32 {
  self.as_decimal_format().minimum_significant_digits()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMinimumSignificantDigits(int)>
pub fn CompactDecimalFormat::set_minimum_significant_digits(
  self : CompactDecimalFormat,
  value : Int32,
) -> Unit {
  self.as_decimal_format().set_minimum_significant_digits(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMaximumSignificantDigits()>
pub fn CompactDecimalFormat::maximum_significant_digits(
  self : CompactDecimalFormat,
) -> Int32 {
  self.as_decimal_format().maximum_significant_digits()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMaximumSignificantDigits(int)>
pub fn CompactDecimalFormat::set_maximum_significant_digits(
  self : CompactDecimalFormat,
  value : Int32,
) -> Unit {
  self.as_decimal_format().set_maximum_significant_digits(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getFormatWidth()>
pub fn CompactDecimalFormat::format_width(self : CompactDecimalFormat) -> Int32 {
  self.as_decimal_format().format_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setFormatWidth(int)>
pub fn CompactDecimalFormat::set_format_width(
  self : CompactDecimalFormat,
  width : Int32,
) -> Unit {
  self.as_decimal_format().set_format_width(width)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getPadCharacter()>
pub fn CompactDecimalFormat::pad_character(
  self : CompactDecimalFormat,
) -> UInt16 {
  self.as_decimal_format().pad_character()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setPadCharacter(char)>
pub fn CompactDecimalFormat::set_pad_character(
  self : CompactDecimalFormat,
  pad_char : UInt16,
) -> Unit {
  self.as_decimal_format().set_pad_character(pad_char)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getPadPosition()>
pub fn CompactDecimalFormat::pad_position(self : CompactDecimalFormat) -> Int32 {
  self.as_decimal_format().pad_position()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setPadPosition(int)>
pub fn CompactDecimalFormat::set_pad_position(
  self : CompactDecimalFormat,
  pad_pos : Int32,
) -> Unit {
  self.as_decimal_format().set_pad_position(pad_pos)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isScientificNotation()>
pub fn CompactDecimalFormat::is_scientific_notation(
  self : CompactDecimalFormat,
) -> Bool {
  self.as_decimal_format().is_scientific_notation()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setScientificNotation(boolean)>
pub fn CompactDecimalFormat::set_scientific_notation(
  self : CompactDecimalFormat,
  use_scientific : Bool,
) -> Unit {
  self.as_decimal_format().set_scientific_notation(use_scientific)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMinimumExponentDigits()>
pub fn CompactDecimalFormat::minimum_exponent_digits(
  self : CompactDecimalFormat,
) -> Byte {
  self.as_decimal_format().minimum_exponent_digits()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMinimumExponentDigits(byte)>
pub fn CompactDecimalFormat::set_minimum_exponent_digits(
  self : CompactDecimalFormat,
  min_exp_dig : Byte,
) -> Unit {
  self.as_decimal_format().set_minimum_exponent_digits(min_exp_dig)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isExponentSignAlwaysShown()>
pub fn CompactDecimalFormat::is_exponent_sign_always_shown(
  self : CompactDecimalFormat,
) -> Bool {
  self.as_decimal_format().is_exponent_sign_always_shown()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setExponentSignAlwaysShown(boolean)>
pub fn CompactDecimalFormat::set_exponent_sign_always_shown(
  self : CompactDecimalFormat,
  exp_sign_always : Bool,
) -> Unit {
  self.as_decimal_format().set_exponent_sign_always_shown(exp_sign_always)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isGroupingUsed()>
pub fn CompactDecimalFormat::is_grouping_used(
  self : CompactDecimalFormat,
) -> Bool {
  self.as_decimal_format().is_grouping_used()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setGroupingUsed(boolean)>
pub fn CompactDecimalFormat::set_grouping_used(
  self : CompactDecimalFormat,
  enabled : Bool,
) -> Unit {
  self.as_decimal_format().set_grouping_used(enabled)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getGroupingSize()>
pub fn CompactDecimalFormat::grouping_size(
  self : CompactDecimalFormat,
) -> Int32 {
  self.as_decimal_format().grouping_size()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setGroupingSize(int)>
pub fn CompactDecimalFormat::set_grouping_size(
  self : CompactDecimalFormat,
  width : Int32,
) -> Unit {
  self.as_decimal_format().set_grouping_size(width)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getSecondaryGroupingSize()>
pub fn CompactDecimalFormat::secondary_grouping_size(
  self : CompactDecimalFormat,
) -> Int32 {
  self.as_decimal_format().secondary_grouping_size()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setSecondaryGroupingSize(int)>
pub fn CompactDecimalFormat::set_secondary_grouping_size(
  self : CompactDecimalFormat,
  width : Int32,
) -> Unit {
  self.as_decimal_format().set_secondary_grouping_size(width)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMinimumGroupingDigits()>
pub fn CompactDecimalFormat::minimum_grouping_digits(
  self : CompactDecimalFormat,
) -> Int32 raise @JniRuntime.JniError {
  self.as_decimal_format().minimum_grouping_digits()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMinimumGroupingDigits(int)>
pub fn CompactDecimalFormat::set_minimum_grouping_digits(
  self : CompactDecimalFormat,
  number : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_decimal_format().set_minimum_grouping_digits(number)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isDecimalSeparatorAlwaysShown()>
pub fn CompactDecimalFormat::is_decimal_separator_always_shown(
  self : CompactDecimalFormat,
) -> Bool {
  self.as_decimal_format().is_decimal_separator_always_shown()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setDecimalSeparatorAlwaysShown(boolean)>
pub fn CompactDecimalFormat::set_decimal_separator_always_shown(
  self : CompactDecimalFormat,
  value : Bool,
) -> Unit {
  self.as_decimal_format().set_decimal_separator_always_shown(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getCurrency()>
pub fn CompactDecimalFormat::currency(
  self : CompactDecimalFormat,
) -> @AndroidIcuUtil.Currency? {
  self.as_decimal_format().currency()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setCurrency(android.icu.util.Currency)>
pub fn[T : @AndroidIcuUtil.IsCurrency] CompactDecimalFormat::set_currency(
  self : CompactDecimalFormat,
  currency : T,
) -> Unit {
  self.as_decimal_format().set_currency(currency)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getCurrencyUsage()>
pub fn CompactDecimalFormat::currency_usage(
  self : CompactDecimalFormat,
) -> @AndroidIcuUtil.Currency_CurrencyUsage? {
  self.as_decimal_format().currency_usage()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setCurrencyUsage(android.icu.util.Currency.CurrencyUsage)>
pub fn[T : @AndroidIcuUtil.IsCurrency_CurrencyUsage] CompactDecimalFormat::set_currency_usage(
  self : CompactDecimalFormat,
  usage : T,
) -> Unit {
  self.as_decimal_format().set_currency_usage(usage)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getCurrencyPluralInfo()>
pub fn CompactDecimalFormat::currency_plural_info(
  self : CompactDecimalFormat,
) -> CurrencyPluralInfo? {
  self.as_decimal_format().currency_plural_info()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setCurrencyPluralInfo(android.icu.text.CurrencyPluralInfo)>
pub fn[T : IsCurrencyPluralInfo] CompactDecimalFormat::set_currency_plural_info(
  self : CompactDecimalFormat,
  new_info : T,
) -> Unit {
  self.as_decimal_format().set_currency_plural_info(new_info)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isParseBigDecimal()>
pub fn CompactDecimalFormat::is_parse_big_decimal(
  self : CompactDecimalFormat,
) -> Bool {
  self.as_decimal_format().is_parse_big_decimal()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setParseBigDecimal(boolean)>
pub fn CompactDecimalFormat::set_parse_big_decimal(
  self : CompactDecimalFormat,
  value : Bool,
) -> Unit {
  self.as_decimal_format().set_parse_big_decimal(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getParseMaxDigits()>
pub fn CompactDecimalFormat::parse_max_digits(
  self : CompactDecimalFormat,
) -> Int32 {
  self.as_decimal_format().parse_max_digits()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setParseMaxDigits(int)>
pub fn CompactDecimalFormat::set_parse_max_digits(
  self : CompactDecimalFormat,
  max_digits : Int32,
) -> Unit {
  self.as_decimal_format().set_parse_max_digits(max_digits)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isParseStrict()>
pub fn CompactDecimalFormat::is_parse_strict(
  self : CompactDecimalFormat,
) -> Bool {
  self.as_decimal_format().is_parse_strict()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setParseStrict(boolean)>
pub fn CompactDecimalFormat::set_parse_strict(
  self : CompactDecimalFormat,
  parse_strict : Bool,
) -> Unit {
  self.as_decimal_format().set_parse_strict(parse_strict)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isParseIntegerOnly()>
pub fn CompactDecimalFormat::is_parse_integer_only(
  self : CompactDecimalFormat,
) -> Bool {
  self.as_decimal_format().is_parse_integer_only()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setParseIntegerOnly(boolean)>
pub fn CompactDecimalFormat::set_parse_integer_only(
  self : CompactDecimalFormat,
  parse_integer_only : Bool,
) -> Unit {
  self.as_decimal_format().set_parse_integer_only(parse_integer_only)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isDecimalPatternMatchRequired()>
pub fn CompactDecimalFormat::is_decimal_pattern_match_required(
  self : CompactDecimalFormat,
) -> Bool {
  self.as_decimal_format().is_decimal_pattern_match_required()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setDecimalPatternMatchRequired(boolean)>
pub fn CompactDecimalFormat::set_decimal_pattern_match_required(
  self : CompactDecimalFormat,
  value : Bool,
) -> Unit {
  self.as_decimal_format().set_decimal_pattern_match_required(value)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isParseNoExponent()>
pub fn CompactDecimalFormat::is_parse_no_exponent(
  self : CompactDecimalFormat,
) -> Bool raise @JniRuntime.JniError {
  self.as_decimal_format().is_parse_no_exponent()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setParseNoExponent(boolean)>
pub fn CompactDecimalFormat::set_parse_no_exponent(
  self : CompactDecimalFormat,
  value : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_decimal_format().set_parse_no_exponent(value)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isParseCaseSensitive()>
pub fn CompactDecimalFormat::is_parse_case_sensitive(
  self : CompactDecimalFormat,
) -> Bool raise @JniRuntime.JniError {
  self.as_decimal_format().is_parse_case_sensitive()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setParseCaseSensitive(boolean)>
pub fn CompactDecimalFormat::set_parse_case_sensitive(
  self : CompactDecimalFormat,
  value : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_decimal_format().set_parse_case_sensitive(value)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] CompactDecimalFormat::equals(
  self : CompactDecimalFormat,
  obj : T,
) -> Bool {
  self.as_decimal_format().equals(obj)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#hashCode()>
pub fn CompactDecimalFormat::hash_code(self : CompactDecimalFormat) -> Int32 {
  self.as_decimal_format().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#toString()>
pub fn CompactDecimalFormat::to_string_(self : CompactDecimalFormat) -> String? {
  self.as_decimal_format().to_string_()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#toPattern()>
pub fn CompactDecimalFormat::to_pattern(self : CompactDecimalFormat) -> String? {
  self.as_decimal_format().to_pattern()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#toLocalizedPattern()>
pub fn CompactDecimalFormat::to_localized_pattern(
  self : CompactDecimalFormat,
) -> String? {
  self.as_decimal_format().to_localized_pattern()
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(java.lang.Object,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] CompactDecimalFormat::format_string_buffer_field_position(
  self : CompactDecimalFormat,
  number : T0,
  to_append_to : T1,
  pos : T2,
) -> @JavaLang.StringBuffer? {
  self
  .as_number_format()
  .format_string_buffer_field_position(number, to_append_to, pos)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#parseObject(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] CompactDecimalFormat::parse_object_parse_position(
  self : CompactDecimalFormat,
  source : String,
  parse_position : T,
) -> @JavaLang.Object? {
  self.as_number_format().parse_object_parse_position(source, parse_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(double)>
pub fn CompactDecimalFormat::format_double(
  self : CompactDecimalFormat,
  number : Double,
) -> String? {
  self.as_number_format().format_double(number)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(long)>
pub fn CompactDecimalFormat::format_long(
  self : CompactDecimalFormat,
  number : Int64,
) -> String? {
  self.as_number_format().format_long(number)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(java.math.BigInteger)>
pub fn[T : @JavaMath.IsBigInteger] CompactDecimalFormat::format_big_integer(
  self : CompactDecimalFormat,
  number : T,
) -> String? {
  self.as_number_format().format_big_integer(number)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(java.math.BigDecimal)>
pub fn[T : @JavaMath.IsBigDecimal] CompactDecimalFormat::format_big_decimal_string(
  self : CompactDecimalFormat,
  number : T,
) -> String? {
  self.as_number_format().format_big_decimal_string(number)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(android.icu.math.BigDecimal)>
pub fn[T : @AndroidIcuMath.IsBigDecimal] CompactDecimalFormat::format_big_decimal(
  self : CompactDecimalFormat,
  number : T,
) -> String? {
  self.as_number_format().format_big_decimal(number)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(android.icu.util.CurrencyAmount)>
pub fn[T : @AndroidIcuUtil.IsCurrencyAmount] CompactDecimalFormat::format_currency_amount(
  self : CompactDecimalFormat,
  curr_amt : T,
) -> String? {
  self.as_number_format().format_currency_amount(curr_amt)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#parse(java.lang.String)>
pub fn CompactDecimalFormat::parse(
  self : CompactDecimalFormat,
  text : String,
) -> @JavaLang.Number? raise @JniRuntime.JniError {
  self.as_number_format().parse(text)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#setContext(android.icu.text.DisplayContext)>
pub fn[T : IsDisplayContext] CompactDecimalFormat::set_context(
  self : CompactDecimalFormat,
  context : T,
) -> Unit {
  self.as_number_format().set_context(context)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getContext(android.icu.text.DisplayContext.Type)>
pub fn[T : IsDisplayContext_Type] CompactDecimalFormat::get_context(
  self : CompactDecimalFormat,
  type_ : T,
) -> DisplayContext? {
  self.as_number_format().get_context(type_)
}
