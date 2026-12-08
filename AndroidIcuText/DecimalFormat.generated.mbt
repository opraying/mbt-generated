///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat>
/// java: android.icu.text.DecimalFormat
pub struct DecimalFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DecimalFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DecimalFormat with fn from_jobject(obj) {
  DecimalFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DecimalFormat with fn static_class_name() {
  Some(b"android/icu/text/DecimalFormat")
}

///|
pub impl Eq for DecimalFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DecimalFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DecimalFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DecimalFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DecimalFormat with Eq::{equal, not_equal}

///|
pub extend DecimalFormat with Hash::{hash_combine, hash}

///|
pub extend DecimalFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for DecimalFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DecimalFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DecimalFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDecimalFormat {
  fn as_decimal_format(Self) -> DecimalFormat
}

///|
pub impl IsDecimalFormat for DecimalFormat with fn as_decimal_format(self) {
  self
}

///|
pub extend DecimalFormat with IsDecimalFormat::{as_decimal_format}

///|
pub impl IsNumberFormat for DecimalFormat with fn as_number_format(self) {
  NumberFormat::from_jobject(self.0)
}

///|
pub extend DecimalFormat with IsNumberFormat::{as_number_format}

///|
pub impl IsUFormat for DecimalFormat with fn as_u_format(self) {
  UFormat::from_jobject(self.0)
}

///|
pub extend DecimalFormat with IsUFormat::{as_u_format}

///|
pub impl @JavaIo.IsSerializable for DecimalFormat with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DecimalFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for DecimalFormat with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend DecimalFormat with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for DecimalFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DecimalFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsFormat for DecimalFormat with fn as_format(self) {
  @JavaText.Format::from_jobject(self.0)
}

///|
pub extend DecimalFormat with @JavaText.IsFormat::{as_format}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#MINIMUM_GROUPING_DIGITS_AUTO>
pub const DecimalFormat_MINIMUM_GROUPING_DIGITS_AUTO : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#MINIMUM_GROUPING_DIGITS_MIN2>
pub const DecimalFormat_MINIMUM_GROUPING_DIGITS_MIN2 : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#PAD_AFTER_PREFIX>
pub const DecimalFormat_PAD_AFTER_PREFIX : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#PAD_AFTER_SUFFIX>
pub const DecimalFormat_PAD_AFTER_SUFFIX : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#PAD_BEFORE_PREFIX>
pub const DecimalFormat_PAD_BEFORE_PREFIX : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#PAD_BEFORE_SUFFIX>
pub const DecimalFormat_PAD_BEFORE_SUFFIX : Int32 = 2

///|
let m_decimal_format__apply_localized_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"applyLocalizedPattern", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#applyLocalizedPattern(java.lang.String)>
pub fn DecimalFormat::apply_localized_pattern(
  self : DecimalFormat,
  localized_pattern : String,
) -> Unit {
  let args = m_decimal_format__apply_localized_pattern.borrow_args(1)
  args.set_string(0, localized_pattern)
  m_decimal_format__apply_localized_pattern.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format__apply_localized_pattern.release_args()
}

///|
let m_decimal_format__apply_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"applyPattern", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#applyPattern(java.lang.String)>
pub fn DecimalFormat::apply_pattern(
  self : DecimalFormat,
  pattern : String,
) -> Unit {
  let args = m_decimal_format__apply_pattern.borrow_args(1)
  args.set_string(0, pattern)
  m_decimal_format__apply_pattern.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format__apply_pattern.release_args()
}

///|
let m_decimal_format__are_significant_digits_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"areSignificantDigitsUsed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#areSignificantDigitsUsed()>
pub fn DecimalFormat::are_significant_digits_used(self : DecimalFormat) -> Bool {
  let value = m_decimal_format__are_significant_digits_used.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_decimal_format__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#clone()>
pub fn DecimalFormat::clone(self : DecimalFormat) -> @JavaLang.Object? {
  let value = m_decimal_format__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_decimal_format__currency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getCurrency", b"()Landroid/icu/util/Currency;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getCurrency()>
pub fn DecimalFormat::currency(
  self : DecimalFormat,
) -> @AndroidIcuUtil.Currency? {
  let value = m_decimal_format__currency.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.Currency::from_jobject(obj))
  }
}

///|
let m_decimal_format__currency_plural_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getCurrencyPluralInfo", b"()Landroid/icu/text/CurrencyPluralInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getCurrencyPluralInfo()>
pub fn DecimalFormat::currency_plural_info(
  self : DecimalFormat,
) -> CurrencyPluralInfo? {
  let value = m_decimal_format__currency_plural_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CurrencyPluralInfo::from_jobject(obj))
  }
}

///|
let m_decimal_format__currency_usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getCurrencyUsage", b"()Landroid/icu/util/Currency$CurrencyUsage;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getCurrencyUsage()>
pub fn DecimalFormat::currency_usage(
  self : DecimalFormat,
) -> @AndroidIcuUtil.Currency_CurrencyUsage? {
  let value = m_decimal_format__currency_usage.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.Currency_CurrencyUsage::from_jobject(obj))
  }
}

///|
let m_decimal_format__decimal_format_symbols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getDecimalFormatSymbols", b"()Landroid/icu/text/DecimalFormatSymbols;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getDecimalFormatSymbols()>
pub fn DecimalFormat::decimal_format_symbols(
  self : DecimalFormat,
) -> DecimalFormatSymbols? {
  let value = m_decimal_format__decimal_format_symbols.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DecimalFormatSymbols::from_jobject(obj))
  }
}

///|
let m_decimal_format__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DecimalFormat::equals(
  self : DecimalFormat,
  obj : T,
) -> Bool {
  let value = m_decimal_format__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_decimal_format__format_big_decimal_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"format", b"(Landroid/icu/math/BigDecimal;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#format(android.icu.math.BigDecimal,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @AndroidIcuMath.IsBigDecimal,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] DecimalFormat::format_big_decimal_string_buffer_field_position(
  self : DecimalFormat,
  number : T0,
  result : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_decimal_format__format_big_decimal_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = number.as_big_decimal().as_jobject()
  args.set_obj(0, held0)
  let held1 = result.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = field_position.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_decimal_format__format_big_decimal_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_decimal_format__format_big_decimal_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_decimal_format__format_big_decimal_string_buffer_field_position_string_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"format", b"(Ljava/math/BigDecimal;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#format(java.math.BigDecimal,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaMath.IsBigDecimal,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] DecimalFormat::format_big_decimal_string_buffer_field_position_string_buffer(
  self : DecimalFormat,
  number : T0,
  result : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_decimal_format__format_big_decimal_string_buffer_field_position_string_buffer.borrow_args(
    3,
  )
  let held0 = number.as_big_decimal().as_jobject()
  args.set_obj(0, held0)
  let held1 = result.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = field_position.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_decimal_format__format_big_decimal_string_buffer_field_position_string_buffer.invoke_obj(
    self.0,
    args,
  )
  m_decimal_format__format_big_decimal_string_buffer_field_position_string_buffer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_decimal_format__format_big_integer_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"format", b"(Ljava/math/BigInteger;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#format(java.math.BigInteger,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaMath.IsBigInteger,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] DecimalFormat::format_big_integer_string_buffer_field_position(
  self : DecimalFormat,
  number : T0,
  result : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_decimal_format__format_big_integer_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = number.as_big_integer().as_jobject()
  args.set_obj(0, held0)
  let held1 = result.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = field_position.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_decimal_format__format_big_integer_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_decimal_format__format_big_integer_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_decimal_format__format_currency_amount_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"format", b"(Landroid/icu/util/CurrencyAmount;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#format(android.icu.util.CurrencyAmount,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @AndroidIcuUtil.IsCurrencyAmount,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] DecimalFormat::format_currency_amount_string_buffer_field_position(
  self : DecimalFormat,
  curr_amt : T0,
  result : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_decimal_format__format_currency_amount_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = curr_amt.as_currency_amount().as_jobject()
  args.set_obj(0, held0)
  let held1 = result.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = field_position.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_decimal_format__format_currency_amount_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_decimal_format__format_currency_amount_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_decimal_format__format_double_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"format", b"(DLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#format(double,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[T1 : @JavaLang.IsStringBuffer, T2 : @JavaText.IsFieldPosition] DecimalFormat::format_double_string_buffer_field_position(
  self : DecimalFormat,
  number : Double,
  result : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_decimal_format__format_double_string_buffer_field_position.borrow_args(
    3,
  )
  args.set_f64(0, number)
  let held1 = result.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = field_position.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_decimal_format__format_double_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_decimal_format__format_double_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_decimal_format__format_long_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"format", b"(JLjava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#format(long,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[T1 : @JavaLang.IsStringBuffer, T2 : @JavaText.IsFieldPosition] DecimalFormat::format_long_string_buffer_field_position(
  self : DecimalFormat,
  number : Int64,
  result : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_decimal_format__format_long_string_buffer_field_position.borrow_args(
    3,
  )
  args.set_i64(0, number)
  let held1 = result.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = field_position.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_decimal_format__format_long_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_decimal_format__format_long_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_decimal_format__format_to_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"formatToCharacterIterator", b"(Ljava/lang/Object;)Ljava/text/AttributedCharacterIterator;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#formatToCharacterIterator(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DecimalFormat::format_to_character_iterator(
  self : DecimalFormat,
  obj : T,
) -> @JavaText.AttributedCharacterIterator? {
  let value = m_decimal_format__format_to_character_iterator.invoke_obj_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaText.AttributedCharacterIterator::from_jobject(obj))
  }
}

///|
let m_decimal_format__format_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getFormatWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getFormatWidth()>
pub fn DecimalFormat::format_width(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__format_width.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__grouping_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getGroupingSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getGroupingSize()>
pub fn DecimalFormat::grouping_size(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__grouping_size.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#hashCode()>
pub fn DecimalFormat::hash_code(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__is_decimal_pattern_match_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"isDecimalPatternMatchRequired", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isDecimalPatternMatchRequired()>
pub fn DecimalFormat::is_decimal_pattern_match_required(
  self : DecimalFormat,
) -> Bool {
  let value = m_decimal_format__is_decimal_pattern_match_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_decimal_format__is_decimal_separator_always_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"isDecimalSeparatorAlwaysShown", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isDecimalSeparatorAlwaysShown()>
pub fn DecimalFormat::is_decimal_separator_always_shown(
  self : DecimalFormat,
) -> Bool {
  let value = m_decimal_format__is_decimal_separator_always_shown.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_decimal_format__is_exponent_sign_always_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"isExponentSignAlwaysShown", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isExponentSignAlwaysShown()>
pub fn DecimalFormat::is_exponent_sign_always_shown(
  self : DecimalFormat,
) -> Bool {
  let value = m_decimal_format__is_exponent_sign_always_shown.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_decimal_format__is_grouping_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"isGroupingUsed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isGroupingUsed()>
pub fn DecimalFormat::is_grouping_used(self : DecimalFormat) -> Bool {
  let value = m_decimal_format__is_grouping_used.invoke_bool_0(self.0)
  value
}

///|
let m_decimal_format__is_parse_big_decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"isParseBigDecimal", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isParseBigDecimal()>
pub fn DecimalFormat::is_parse_big_decimal(self : DecimalFormat) -> Bool {
  let value = m_decimal_format__is_parse_big_decimal.invoke_bool_0(self.0)
  value
}

///|
let m_decimal_format__is_parse_case_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"isParseCaseSensitive", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isParseCaseSensitive()>
pub fn DecimalFormat::is_parse_case_sensitive(
  self : DecimalFormat,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_decimal_format__is_parse_case_sensitive.invoke_bool_0(self.0)
  value
}

///|
pub fn DecimalFormat::is_parse_case_sensitive_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_decimal_format__is_parse_integer_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"isParseIntegerOnly", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isParseIntegerOnly()>
pub fn DecimalFormat::is_parse_integer_only(self : DecimalFormat) -> Bool {
  let value = m_decimal_format__is_parse_integer_only.invoke_bool_0(self.0)
  value
}

///|
let m_decimal_format__is_parse_no_exponent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"isParseNoExponent", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isParseNoExponent()>
pub fn DecimalFormat::is_parse_no_exponent(
  self : DecimalFormat,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_decimal_format__is_parse_no_exponent.invoke_bool_0(self.0)
  value
}

///|
pub fn DecimalFormat::is_parse_no_exponent_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_decimal_format__is_parse_strict : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"isParseStrict", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isParseStrict()>
pub fn DecimalFormat::is_parse_strict(self : DecimalFormat) -> Bool {
  let value = m_decimal_format__is_parse_strict.invoke_bool_0(self.0)
  value
}

///|
let m_decimal_format__is_scientific_notation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"isScientificNotation", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isScientificNotation()>
pub fn DecimalFormat::is_scientific_notation(self : DecimalFormat) -> Bool {
  let value = m_decimal_format__is_scientific_notation.invoke_bool_0(self.0)
  value
}

///|
let m_decimal_format__is_sign_always_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"isSignAlwaysShown", b"()Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#isSignAlwaysShown()>
pub fn DecimalFormat::is_sign_always_shown(
  self : DecimalFormat,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_decimal_format__is_sign_always_shown.invoke_bool_0(self.0)
  value
}

///|
pub fn DecimalFormat::is_sign_always_shown_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_decimal_format__math_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getMathContext", b"()Ljava/math/MathContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMathContext()>
pub fn DecimalFormat::math_context(
  self : DecimalFormat,
) -> @JavaMath.MathContext? {
  let value = m_decimal_format__math_context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.MathContext::from_jobject(obj))
  }
}

///|
let m_decimal_format__math_context_icu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getMathContextICU", b"()Landroid/icu/math/MathContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMathContextICU()>
pub fn DecimalFormat::math_context_icu(
  self : DecimalFormat,
) -> @AndroidIcuMath.MathContext? {
  let value = m_decimal_format__math_context_icu.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuMath.MathContext::from_jobject(obj))
  }
}

///|
let m_decimal_format__maximum_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getMaximumFractionDigits", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMaximumFractionDigits()>
pub fn DecimalFormat::maximum_fraction_digits(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__maximum_fraction_digits.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__maximum_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getMaximumIntegerDigits", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMaximumIntegerDigits()>
pub fn DecimalFormat::maximum_integer_digits(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__maximum_integer_digits.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__maximum_significant_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getMaximumSignificantDigits", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMaximumSignificantDigits()>
pub fn DecimalFormat::maximum_significant_digits(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__maximum_significant_digits.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__minimum_exponent_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getMinimumExponentDigits", b"()B", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMinimumExponentDigits()>
pub fn DecimalFormat::minimum_exponent_digits(self : DecimalFormat) -> Byte {
  let value = m_decimal_format__minimum_exponent_digits.invoke_byte_0(self.0)
  value
}

///|
let m_decimal_format__minimum_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getMinimumFractionDigits", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMinimumFractionDigits()>
pub fn DecimalFormat::minimum_fraction_digits(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__minimum_fraction_digits.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__minimum_grouping_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getMinimumGroupingDigits", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMinimumGroupingDigits()>
pub fn DecimalFormat::minimum_grouping_digits(
  self : DecimalFormat,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_decimal_format__minimum_grouping_digits.invoke_i32_0(self.0)
  value
}

///|
pub fn DecimalFormat::minimum_grouping_digits_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_decimal_format__minimum_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getMinimumIntegerDigits", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMinimumIntegerDigits()>
pub fn DecimalFormat::minimum_integer_digits(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__minimum_integer_digits.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__minimum_significant_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getMinimumSignificantDigits", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMinimumSignificantDigits()>
pub fn DecimalFormat::minimum_significant_digits(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__minimum_significant_digits.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__multiplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getMultiplier", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getMultiplier()>
pub fn DecimalFormat::multiplier(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__multiplier.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__negative_prefix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getNegativePrefix", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getNegativePrefix()>
pub fn DecimalFormat::negative_prefix(self : DecimalFormat) -> String? {
  let value = m_decimal_format__negative_prefix.invoke_string_0(self.0)
  value
}

///|
let m_decimal_format__negative_suffix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getNegativeSuffix", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getNegativeSuffix()>
pub fn DecimalFormat::negative_suffix(self : DecimalFormat) -> String? {
  let value = m_decimal_format__negative_suffix.invoke_string_0(self.0)
  value
}

///|
let m_decimal_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#DecimalFormat()>
pub fn DecimalFormat::new() -> DecimalFormat {
  let made = m_decimal_format__new.invoke_new_0()
  match made {
    Some(obj) => DecimalFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DecimalFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_decimal_format__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#DecimalFormat(java.lang.String)>
pub fn DecimalFormat::new_string(pattern : String) -> DecimalFormat {
  let args = m_decimal_format__new_string.borrow_args(1)
  args.set_string(0, pattern)
  let made = m_decimal_format__new_string.invoke_new(args)
  args.drop_locals()
  m_decimal_format__new_string.release_args()
  match made {
    Some(obj) => DecimalFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DecimalFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_decimal_format__new_string_decimal_format_symbols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"<init>", b"(Ljava/lang/String;Landroid/icu/text/DecimalFormatSymbols;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#DecimalFormat(java.lang.String,%20android.icu.text.DecimalFormatSymbols)>
pub fn[T : IsDecimalFormatSymbols] DecimalFormat::new_string_decimal_format_symbols(
  pattern : String,
  symbols : T,
) -> DecimalFormat {
  let args = m_decimal_format__new_string_decimal_format_symbols.borrow_args(2)
  args.set_string(0, pattern)
  let held1 = symbols.as_decimal_format_symbols().as_jobject()
  args.set_obj(1, held1)
  let made = m_decimal_format__new_string_decimal_format_symbols.invoke_new(
    args,
  )
  args.drop_locals()
  m_decimal_format__new_string_decimal_format_symbols.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DecimalFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DecimalFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_decimal_format__new_string_decimal_format_symbols_currency_plural_info_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"<init>", b"(Ljava/lang/String;Landroid/icu/text/DecimalFormatSymbols;Landroid/icu/text/CurrencyPluralInfo;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#DecimalFormat(java.lang.String,%20android.icu.text.DecimalFormatSymbols,%20android.icu.text.CurrencyPluralInfo,%20int)>
pub fn[T1 : IsDecimalFormatSymbols, T2 : IsCurrencyPluralInfo] DecimalFormat::new_string_decimal_format_symbols_currency_plural_info_int(
  pattern : String,
  symbols : T1,
  info_input : T2,
  style : Int32,
) -> DecimalFormat {
  let args = m_decimal_format__new_string_decimal_format_symbols_currency_plural_info_int.borrow_args(
    4,
  )
  args.set_string(0, pattern)
  let held1 = symbols.as_decimal_format_symbols().as_jobject()
  args.set_obj(1, held1)
  let held2 = info_input.as_currency_plural_info().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, style)
  let made = m_decimal_format__new_string_decimal_format_symbols_currency_plural_info_int.invoke_new(
    args,
  )
  args.drop_locals()
  m_decimal_format__new_string_decimal_format_symbols_currency_plural_info_int.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => DecimalFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DecimalFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_decimal_format__pad_character : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getPadCharacter", b"()C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getPadCharacter()>
pub fn DecimalFormat::pad_character(self : DecimalFormat) -> UInt16 {
  let value = m_decimal_format__pad_character.invoke_char_0(self.0)
  value
}

///|
let m_decimal_format__pad_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getPadPosition", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getPadPosition()>
pub fn DecimalFormat::pad_position(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__pad_position.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__parse_currency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"parseCurrency", b"(Ljava/lang/CharSequence;Ljava/text/ParsePosition;)Landroid/icu/util/CurrencyAmount;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#parseCurrency(java.lang.CharSequence,%20java.text.ParsePosition)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaText.IsParsePosition] DecimalFormat::parse_currency(
  self : DecimalFormat,
  text : T0,
  parse_position : T1,
) -> @AndroidIcuUtil.CurrencyAmount? {
  let value = m_decimal_format__parse_currency.invoke_obj_obj_obj(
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
let m_decimal_format__parse_max_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getParseMaxDigits", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getParseMaxDigits()>
pub fn DecimalFormat::parse_max_digits(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__parse_max_digits.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__parse_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"parse", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Number;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#parse(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] DecimalFormat::parse_parse_position(
  self : DecimalFormat,
  text : String,
  parse_position : T,
) -> @JavaLang.Number? {
  let args = m_decimal_format__parse_parse_position.borrow_args(2)
  args.set_string(0, text)
  let held1 = parse_position.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_decimal_format__parse_parse_position.invoke_obj(self.0, args)
  args.drop_locals()
  m_decimal_format__parse_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Number::from_jobject(obj))
  }
}

///|
let m_decimal_format__positive_prefix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getPositivePrefix", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getPositivePrefix()>
pub fn DecimalFormat::positive_prefix(self : DecimalFormat) -> String? {
  let value = m_decimal_format__positive_prefix.invoke_string_0(self.0)
  value
}

///|
let m_decimal_format__positive_suffix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getPositiveSuffix", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getPositiveSuffix()>
pub fn DecimalFormat::positive_suffix(self : DecimalFormat) -> String? {
  let value = m_decimal_format__positive_suffix.invoke_string_0(self.0)
  value
}

///|
let m_decimal_format__rounding_increment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getRoundingIncrement", b"()Ljava/math/BigDecimal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getRoundingIncrement()>
pub fn DecimalFormat::rounding_increment(
  self : DecimalFormat,
) -> @JavaMath.BigDecimal? {
  let value = m_decimal_format__rounding_increment.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigDecimal::from_jobject(obj))
  }
}

///|
let m_decimal_format__rounding_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getRoundingMode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getRoundingMode()>
pub fn DecimalFormat::rounding_mode(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__rounding_mode.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__secondary_grouping_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"getSecondaryGroupingSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#getSecondaryGroupingSize()>
pub fn DecimalFormat::secondary_grouping_size(self : DecimalFormat) -> Int32 {
  let value = m_decimal_format__secondary_grouping_size.invoke_i32_0(self.0)
  value
}

///|
let m_decimal_format__set_currency : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setCurrency", b"(Landroid/icu/util/Currency;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setCurrency(android.icu.util.Currency)>
pub fn[T : @AndroidIcuUtil.IsCurrency] DecimalFormat::set_currency(
  self : DecimalFormat,
  currency : T,
) -> Unit {
  m_decimal_format__set_currency.invoke_void_obj(
    self.0,
    currency.as_currency().as_jobject(),
  )
}

///|
let m_decimal_format__set_currency_plural_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setCurrencyPluralInfo", b"(Landroid/icu/text/CurrencyPluralInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setCurrencyPluralInfo(android.icu.text.CurrencyPluralInfo)>
pub fn[T : IsCurrencyPluralInfo] DecimalFormat::set_currency_plural_info(
  self : DecimalFormat,
  new_info : T,
) -> Unit {
  m_decimal_format__set_currency_plural_info.invoke_void_obj(
    self.0,
    new_info.as_currency_plural_info().as_jobject(),
  )
}

///|
let m_decimal_format__set_currency_usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setCurrencyUsage", b"(Landroid/icu/util/Currency$CurrencyUsage;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setCurrencyUsage(android.icu.util.Currency.CurrencyUsage)>
pub fn[T : @AndroidIcuUtil.IsCurrency_CurrencyUsage] DecimalFormat::set_currency_usage(
  self : DecimalFormat,
  usage : T,
) -> Unit {
  m_decimal_format__set_currency_usage.invoke_void_obj(
    self.0,
    usage.as_currency_currency_usage().as_jobject(),
  )
}

///|
let m_decimal_format__set_decimal_format_symbols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setDecimalFormatSymbols", b"(Landroid/icu/text/DecimalFormatSymbols;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setDecimalFormatSymbols(android.icu.text.DecimalFormatSymbols)>
pub fn[T : IsDecimalFormatSymbols] DecimalFormat::set_decimal_format_symbols(
  self : DecimalFormat,
  new_symbols : T,
) -> Unit {
  m_decimal_format__set_decimal_format_symbols.invoke_void_obj(
    self.0,
    new_symbols.as_decimal_format_symbols().as_jobject(),
  )
}

///|
let m_decimal_format__set_decimal_pattern_match_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setDecimalPatternMatchRequired", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setDecimalPatternMatchRequired(boolean)>
pub fn DecimalFormat::set_decimal_pattern_match_required(
  self : DecimalFormat,
  value : Bool,
) -> Unit {
  m_decimal_format__set_decimal_pattern_match_required.invoke_void_bool(
    self.0,
    value,
  )
}

///|
let m_decimal_format__set_decimal_separator_always_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setDecimalSeparatorAlwaysShown", b"(Z)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setDecimalSeparatorAlwaysShown(boolean)>
pub fn DecimalFormat::set_decimal_separator_always_shown(
  self : DecimalFormat,
  value : Bool,
) -> Unit {
  m_decimal_format__set_decimal_separator_always_shown.invoke_void_bool(
    self.0,
    value,
  )
}

///|
let m_decimal_format__set_exponent_sign_always_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setExponentSignAlwaysShown", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setExponentSignAlwaysShown(boolean)>
pub fn DecimalFormat::set_exponent_sign_always_shown(
  self : DecimalFormat,
  exp_sign_always : Bool,
) -> Unit {
  m_decimal_format__set_exponent_sign_always_shown.invoke_void_bool(
    self.0,
    exp_sign_always,
  )
}

///|
let m_decimal_format__set_format_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setFormatWidth", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setFormatWidth(int)>
pub fn DecimalFormat::set_format_width(
  self : DecimalFormat,
  width : Int32,
) -> Unit {
  m_decimal_format__set_format_width.invoke_void_i32(self.0, width)
}

///|
let m_decimal_format__set_grouping_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setGroupingSize", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setGroupingSize(int)>
pub fn DecimalFormat::set_grouping_size(
  self : DecimalFormat,
  width : Int32,
) -> Unit {
  m_decimal_format__set_grouping_size.invoke_void_i32(self.0, width)
}

///|
let m_decimal_format__set_grouping_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setGroupingUsed", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setGroupingUsed(boolean)>
pub fn DecimalFormat::set_grouping_used(
  self : DecimalFormat,
  enabled : Bool,
) -> Unit {
  m_decimal_format__set_grouping_used.invoke_void_bool(self.0, enabled)
}

///|
let m_decimal_format__set_math_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setMathContext", b"(Ljava/math/MathContext;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMathContext(java.math.MathContext)>
pub fn[T : @JavaMath.IsMathContext] DecimalFormat::set_math_context(
  self : DecimalFormat,
  math_context : T,
) -> Unit {
  m_decimal_format__set_math_context.invoke_void_obj(
    self.0,
    math_context.as_math_context().as_jobject(),
  )
}

///|
let m_decimal_format__set_math_context_icu : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setMathContextICU", b"(Landroid/icu/math/MathContext;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMathContextICU(android.icu.math.MathContext)>
pub fn[T : @AndroidIcuMath.IsMathContext] DecimalFormat::set_math_context_icu(
  self : DecimalFormat,
  math_context_icu : T,
) -> Unit {
  m_decimal_format__set_math_context_icu.invoke_void_obj(
    self.0,
    math_context_icu.as_math_context().as_jobject(),
  )
}

///|
let m_decimal_format__set_maximum_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setMaximumFractionDigits", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMaximumFractionDigits(int)>
pub fn DecimalFormat::set_maximum_fraction_digits(
  self : DecimalFormat,
  value : Int32,
) -> Unit {
  m_decimal_format__set_maximum_fraction_digits.invoke_void_i32(self.0, value)
}

///|
let m_decimal_format__set_maximum_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setMaximumIntegerDigits", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMaximumIntegerDigits(int)>
pub fn DecimalFormat::set_maximum_integer_digits(
  self : DecimalFormat,
  value : Int32,
) -> Unit {
  m_decimal_format__set_maximum_integer_digits.invoke_void_i32(self.0, value)
}

///|
let m_decimal_format__set_maximum_significant_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setMaximumSignificantDigits", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMaximumSignificantDigits(int)>
pub fn DecimalFormat::set_maximum_significant_digits(
  self : DecimalFormat,
  value : Int32,
) -> Unit {
  m_decimal_format__set_maximum_significant_digits.invoke_void_i32(
    self.0,
    value,
  )
}

///|
let m_decimal_format__set_minimum_exponent_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setMinimumExponentDigits", b"(B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMinimumExponentDigits(byte)>
pub fn DecimalFormat::set_minimum_exponent_digits(
  self : DecimalFormat,
  min_exp_dig : Byte,
) -> Unit {
  let args = m_decimal_format__set_minimum_exponent_digits.borrow_args(1)
  args.set_byte(0, min_exp_dig)
  m_decimal_format__set_minimum_exponent_digits.invoke_void(self.0, args)
  m_decimal_format__set_minimum_exponent_digits.release_args()
}

///|
let m_decimal_format__set_minimum_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setMinimumFractionDigits", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMinimumFractionDigits(int)>
pub fn DecimalFormat::set_minimum_fraction_digits(
  self : DecimalFormat,
  value : Int32,
) -> Unit {
  m_decimal_format__set_minimum_fraction_digits.invoke_void_i32(self.0, value)
}

///|
let m_decimal_format__set_minimum_grouping_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setMinimumGroupingDigits", b"(I)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMinimumGroupingDigits(int)>
pub fn DecimalFormat::set_minimum_grouping_digits(
  self : DecimalFormat,
  number : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_decimal_format__set_minimum_grouping_digits.invoke_void_i32(self.0, number)
}

///|
pub fn DecimalFormat::set_minimum_grouping_digits_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_decimal_format__set_minimum_integer_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setMinimumIntegerDigits", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMinimumIntegerDigits(int)>
pub fn DecimalFormat::set_minimum_integer_digits(
  self : DecimalFormat,
  value : Int32,
) -> Unit {
  m_decimal_format__set_minimum_integer_digits.invoke_void_i32(self.0, value)
}

///|
let m_decimal_format__set_minimum_significant_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setMinimumSignificantDigits", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMinimumSignificantDigits(int)>
pub fn DecimalFormat::set_minimum_significant_digits(
  self : DecimalFormat,
  value : Int32,
) -> Unit {
  m_decimal_format__set_minimum_significant_digits.invoke_void_i32(
    self.0,
    value,
  )
}

///|
let m_decimal_format__set_multiplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setMultiplier", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setMultiplier(int)>
pub fn DecimalFormat::set_multiplier(
  self : DecimalFormat,
  multiplier : Int32,
) -> Unit {
  m_decimal_format__set_multiplier.invoke_void_i32(self.0, multiplier)
}

///|
let m_decimal_format__set_negative_prefix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setNegativePrefix", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setNegativePrefix(java.lang.String)>
pub fn DecimalFormat::set_negative_prefix(
  self : DecimalFormat,
  prefix : String,
) -> Unit {
  let args = m_decimal_format__set_negative_prefix.borrow_args(1)
  args.set_string(0, prefix)
  m_decimal_format__set_negative_prefix.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format__set_negative_prefix.release_args()
}

///|
let m_decimal_format__set_negative_suffix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setNegativeSuffix", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setNegativeSuffix(java.lang.String)>
pub fn DecimalFormat::set_negative_suffix(
  self : DecimalFormat,
  suffix : String,
) -> Unit {
  let args = m_decimal_format__set_negative_suffix.borrow_args(1)
  args.set_string(0, suffix)
  m_decimal_format__set_negative_suffix.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format__set_negative_suffix.release_args()
}

///|
let m_decimal_format__set_pad_character : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setPadCharacter", b"(C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setPadCharacter(char)>
pub fn DecimalFormat::set_pad_character(
  self : DecimalFormat,
  pad_char : UInt16,
) -> Unit {
  let args = m_decimal_format__set_pad_character.borrow_args(1)
  args.set_u16(0, pad_char)
  m_decimal_format__set_pad_character.invoke_void(self.0, args)
  m_decimal_format__set_pad_character.release_args()
}

///|
let m_decimal_format__set_pad_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setPadPosition", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setPadPosition(int)>
pub fn DecimalFormat::set_pad_position(
  self : DecimalFormat,
  pad_pos : Int32,
) -> Unit {
  m_decimal_format__set_pad_position.invoke_void_i32(self.0, pad_pos)
}

///|
let m_decimal_format__set_parse_big_decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setParseBigDecimal", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setParseBigDecimal(boolean)>
pub fn DecimalFormat::set_parse_big_decimal(
  self : DecimalFormat,
  value : Bool,
) -> Unit {
  m_decimal_format__set_parse_big_decimal.invoke_void_bool(self.0, value)
}

///|
let m_decimal_format__set_parse_case_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setParseCaseSensitive", b"(Z)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setParseCaseSensitive(boolean)>
pub fn DecimalFormat::set_parse_case_sensitive(
  self : DecimalFormat,
  value : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_decimal_format__set_parse_case_sensitive.invoke_void_bool(self.0, value)
}

///|
pub fn DecimalFormat::set_parse_case_sensitive_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_decimal_format__set_parse_integer_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setParseIntegerOnly", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setParseIntegerOnly(boolean)>
pub fn DecimalFormat::set_parse_integer_only(
  self : DecimalFormat,
  parse_integer_only : Bool,
) -> Unit {
  m_decimal_format__set_parse_integer_only.invoke_void_bool(
    self.0,
    parse_integer_only,
  )
}

///|
let m_decimal_format__set_parse_max_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setParseMaxDigits", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setParseMaxDigits(int)>
pub fn DecimalFormat::set_parse_max_digits(
  self : DecimalFormat,
  max_digits : Int32,
) -> Unit {
  m_decimal_format__set_parse_max_digits.invoke_void_i32(self.0, max_digits)
}

///|
let m_decimal_format__set_parse_no_exponent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setParseNoExponent", b"(Z)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setParseNoExponent(boolean)>
pub fn DecimalFormat::set_parse_no_exponent(
  self : DecimalFormat,
  value : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_decimal_format__set_parse_no_exponent.invoke_void_bool(self.0, value)
}

///|
pub fn DecimalFormat::set_parse_no_exponent_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_decimal_format__set_parse_strict : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setParseStrict", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setParseStrict(boolean)>
pub fn DecimalFormat::set_parse_strict(
  self : DecimalFormat,
  parse_strict : Bool,
) -> Unit {
  m_decimal_format__set_parse_strict.invoke_void_bool(self.0, parse_strict)
}

///|
let m_decimal_format__set_positive_prefix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setPositivePrefix", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setPositivePrefix(java.lang.String)>
pub fn DecimalFormat::set_positive_prefix(
  self : DecimalFormat,
  prefix : String,
) -> Unit {
  let args = m_decimal_format__set_positive_prefix.borrow_args(1)
  args.set_string(0, prefix)
  m_decimal_format__set_positive_prefix.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format__set_positive_prefix.release_args()
}

///|
let m_decimal_format__set_positive_suffix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setPositiveSuffix", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setPositiveSuffix(java.lang.String)>
pub fn DecimalFormat::set_positive_suffix(
  self : DecimalFormat,
  suffix : String,
) -> Unit {
  let args = m_decimal_format__set_positive_suffix.borrow_args(1)
  args.set_string(0, suffix)
  m_decimal_format__set_positive_suffix.invoke_void(self.0, args)
  args.drop_locals()
  m_decimal_format__set_positive_suffix.release_args()
}

///|
let m_decimal_format__set_rounding_increment : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setRoundingIncrement", b"(Landroid/icu/math/BigDecimal;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setRoundingIncrement(android.icu.math.BigDecimal)>
pub fn[T : @AndroidIcuMath.IsBigDecimal] DecimalFormat::set_rounding_increment(
  self : DecimalFormat,
  increment : T,
) -> Unit {
  m_decimal_format__set_rounding_increment.invoke_void_obj(
    self.0,
    increment.as_big_decimal().as_jobject(),
  )
}

///|
let m_decimal_format__set_rounding_increment_big_decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setRoundingIncrement", b"(Ljava/math/BigDecimal;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setRoundingIncrement(java.math.BigDecimal)>
pub fn[T : @JavaMath.IsBigDecimal] DecimalFormat::set_rounding_increment_big_decimal(
  self : DecimalFormat,
  increment : T,
) -> Unit {
  m_decimal_format__set_rounding_increment_big_decimal.invoke_void_obj(
    self.0,
    increment.as_big_decimal().as_jobject(),
  )
}

///|
let m_decimal_format__set_rounding_increment_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setRoundingIncrement", b"(D)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setRoundingIncrement(double)>
pub fn DecimalFormat::set_rounding_increment_double(
  self : DecimalFormat,
  increment : Double,
) -> Unit {
  m_decimal_format__set_rounding_increment_double.invoke_void_f64(
    self.0,
    increment,
  )
}

///|
let m_decimal_format__set_rounding_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setRoundingMode", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setRoundingMode(int)>
pub fn DecimalFormat::set_rounding_mode(
  self : DecimalFormat,
  rounding_mode : Int32,
) -> Unit {
  m_decimal_format__set_rounding_mode.invoke_void_i32(self.0, rounding_mode)
}

///|
let m_decimal_format__set_scientific_notation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setScientificNotation", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setScientificNotation(boolean)>
pub fn DecimalFormat::set_scientific_notation(
  self : DecimalFormat,
  use_scientific : Bool,
) -> Unit {
  m_decimal_format__set_scientific_notation.invoke_void_bool(
    self.0,
    use_scientific,
  )
}

///|
let m_decimal_format__set_secondary_grouping_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setSecondaryGroupingSize", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setSecondaryGroupingSize(int)>
pub fn DecimalFormat::set_secondary_grouping_size(
  self : DecimalFormat,
  width : Int32,
) -> Unit {
  m_decimal_format__set_secondary_grouping_size.invoke_void_i32(self.0, width)
}

///|
let m_decimal_format__set_sign_always_shown : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setSignAlwaysShown", b"(Z)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setSignAlwaysShown(boolean)>
pub fn DecimalFormat::set_sign_always_shown(
  self : DecimalFormat,
  value : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_decimal_format__set_sign_always_shown.invoke_void_bool(self.0, value)
}

///|
pub fn DecimalFormat::set_sign_always_shown_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_decimal_format__set_significant_digits_used : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"setSignificantDigitsUsed", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#setSignificantDigitsUsed(boolean)>
pub fn DecimalFormat::set_significant_digits_used(
  self : DecimalFormat,
  use_significant_digits : Bool,
) -> Unit {
  m_decimal_format__set_significant_digits_used.invoke_void_bool(
    self.0,
    use_significant_digits,
  )
}

///|
let m_decimal_format__to_localized_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"toLocalizedPattern", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#toLocalizedPattern()>
pub fn DecimalFormat::to_localized_pattern(self : DecimalFormat) -> String? {
  let value = m_decimal_format__to_localized_pattern.invoke_string_0(self.0)
  value
}

///|
let m_decimal_format__to_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"toPattern", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#toPattern()>
pub fn DecimalFormat::to_pattern(self : DecimalFormat) -> String? {
  let value = m_decimal_format__to_pattern.invoke_string_0(self.0)
  value
}

///|
let m_decimal_format__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DecimalFormat", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DecimalFormat#toString()>
pub fn DecimalFormat::to_string_(self : DecimalFormat) -> String? {
  let value = m_decimal_format__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DecimalFormat::cast(
  obj : T,
) -> DecimalFormat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(java.lang.Object,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] DecimalFormat::format_string_buffer_field_position(
  self : DecimalFormat,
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
pub fn[T : @JavaText.IsParsePosition] DecimalFormat::parse_object_parse_position(
  self : DecimalFormat,
  source : String,
  parse_position : T,
) -> @JavaLang.Object? {
  self.as_number_format().parse_object_parse_position(source, parse_position)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(double)>
pub fn DecimalFormat::format_double(
  self : DecimalFormat,
  number : Double,
) -> String? {
  self.as_number_format().format_double(number)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(long)>
pub fn DecimalFormat::format_long(
  self : DecimalFormat,
  number : Int64,
) -> String? {
  self.as_number_format().format_long(number)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(java.math.BigInteger)>
pub fn[T : @JavaMath.IsBigInteger] DecimalFormat::format_big_integer(
  self : DecimalFormat,
  number : T,
) -> String? {
  self.as_number_format().format_big_integer(number)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(java.math.BigDecimal)>
pub fn[T : @JavaMath.IsBigDecimal] DecimalFormat::format_big_decimal_string(
  self : DecimalFormat,
  number : T,
) -> String? {
  self.as_number_format().format_big_decimal_string(number)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(android.icu.math.BigDecimal)>
pub fn[T : @AndroidIcuMath.IsBigDecimal] DecimalFormat::format_big_decimal(
  self : DecimalFormat,
  number : T,
) -> String? {
  self.as_number_format().format_big_decimal(number)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#format(android.icu.util.CurrencyAmount)>
pub fn[T : @AndroidIcuUtil.IsCurrencyAmount] DecimalFormat::format_currency_amount(
  self : DecimalFormat,
  curr_amt : T,
) -> String? {
  self.as_number_format().format_currency_amount(curr_amt)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#parse(java.lang.String)>
pub fn DecimalFormat::parse(
  self : DecimalFormat,
  text : String,
) -> @JavaLang.Number? raise @JniRuntime.JniError {
  self.as_number_format().parse(text)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#setContext(android.icu.text.DisplayContext)>
pub fn[T : IsDisplayContext] DecimalFormat::set_context(
  self : DecimalFormat,
  context : T,
) -> Unit {
  self.as_number_format().set_context(context)
}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/NumberFormat#getContext(android.icu.text.DisplayContext.Type)>
pub fn[T : IsDisplayContext_Type] DecimalFormat::get_context(
  self : DecimalFormat,
  type_ : T,
) -> DisplayContext? {
  self.as_number_format().get_context(type_)
}
