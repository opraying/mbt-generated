///|
/// signature: Landroid/icu/number/NumberFormatterSettings<Landroid/icu/number/LocalizedNumberFormatter;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/LocalizedNumberFormatter>
/// java: android.icu.number.LocalizedNumberFormatter
pub struct LocalizedNumberFormatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocalizedNumberFormatter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocalizedNumberFormatter with fn from_jobject(
  obj,
) {
  LocalizedNumberFormatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocalizedNumberFormatter with fn static_class_name() {
  Some(b"android/icu/number/LocalizedNumberFormatter")
}

///|
pub impl Eq for LocalizedNumberFormatter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocalizedNumberFormatter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocalizedNumberFormatter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocalizedNumberFormatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocalizedNumberFormatter with Eq::{equal, not_equal}

///|
pub extend LocalizedNumberFormatter with Hash::{hash_combine, hash}

///|
pub extend LocalizedNumberFormatter with Show::{output, to_string}

///|
pub impl @debug.Debug for LocalizedNumberFormatter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocalizedNumberFormatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocalizedNumberFormatter with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocalizedNumberFormatter {
  fn as_localized_number_formatter(Self) -> LocalizedNumberFormatter
}

///|
pub impl IsLocalizedNumberFormatter for LocalizedNumberFormatter with fn as_localized_number_formatter(
  self,
) {
  self
}

///|
pub extend LocalizedNumberFormatter with IsLocalizedNumberFormatter::{
  as_localized_number_formatter,
}

///|
pub impl IsNumberFormatterSettings for LocalizedNumberFormatter with fn as_number_formatter_settings(
  self,
) {
  NumberFormatterSettings::from_jobject(self.0)
}

///|
pub extend LocalizedNumberFormatter with IsNumberFormatterSettings::{
  as_number_formatter_settings,
}

///|
pub impl @JavaLang.IsObject for LocalizedNumberFormatter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocalizedNumberFormatter with @JavaLang.IsObject::{as_object}

///|
let m_localized_number_formatter__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/LocalizedNumberFormatter", b"format", b"(Landroid/icu/util/Measure;)Landroid/icu/number/FormattedNumber;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/LocalizedNumberFormatter#format(android.icu.util.Measure)>
pub fn[T : @AndroidIcuUtil.IsMeasure] LocalizedNumberFormatter::format(
  self : LocalizedNumberFormatter,
  input : T,
) -> FormattedNumber? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_localized_number_formatter__format.invoke_obj_obj(
    self.0,
    input.as_measure().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FormattedNumber::from_jobject(obj))
  }
}

///|
pub fn LocalizedNumberFormatter::format_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_localized_number_formatter__format_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/LocalizedNumberFormatter", b"format", b"(D)Landroid/icu/number/FormattedNumber;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/LocalizedNumberFormatter#format(double)>
pub fn LocalizedNumberFormatter::format_double(
  self : LocalizedNumberFormatter,
  input : Double,
) -> FormattedNumber? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_localized_number_formatter__format_double.borrow_args(1)
  args.set_f64(0, input)
  let value = m_localized_number_formatter__format_double.invoke_obj(
    self.0,
    args,
  )
  m_localized_number_formatter__format_double.release_args()
  match value {
    None => None
    Some(obj) => Some(FormattedNumber::from_jobject(obj))
  }
}

///|
pub fn LocalizedNumberFormatter::format_double_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_localized_number_formatter__format_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/LocalizedNumberFormatter", b"format", b"(J)Landroid/icu/number/FormattedNumber;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/LocalizedNumberFormatter#format(long)>
pub fn LocalizedNumberFormatter::format_long(
  self : LocalizedNumberFormatter,
  input : Int64,
) -> FormattedNumber? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_localized_number_formatter__format_long.invoke_obj_i64(
    self.0,
    input,
  )
  match value {
    None => None
    Some(obj) => Some(FormattedNumber::from_jobject(obj))
  }
}

///|
pub fn LocalizedNumberFormatter::format_long_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_localized_number_formatter__format_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/LocalizedNumberFormatter", b"format", b"(Ljava/lang/Number;)Landroid/icu/number/FormattedNumber;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/LocalizedNumberFormatter#format(java.lang.Number)>
pub fn[T : @JavaLang.IsNumber] LocalizedNumberFormatter::format_number(
  self : LocalizedNumberFormatter,
  input : T,
) -> FormattedNumber? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_localized_number_formatter__format_number.invoke_obj_obj(
    self.0,
    input.as_number().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(FormattedNumber::from_jobject(obj))
  }
}

///|
pub fn LocalizedNumberFormatter::format_number_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_localized_number_formatter__to_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/LocalizedNumberFormatter", b"toFormat", b"()Ljava/text/Format;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/LocalizedNumberFormatter#toFormat()>
pub fn LocalizedNumberFormatter::to_format(
  self : LocalizedNumberFormatter,
) -> @JavaText.Format? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_localized_number_formatter__to_format.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaText.Format::from_jobject(obj))
  }
}

///|
pub fn LocalizedNumberFormatter::to_format_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] LocalizedNumberFormatter::cast(
  obj : T,
) -> LocalizedNumberFormatter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Landroid/icu/number/Notation;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#notation(android.icu.number.Notation)>
pub fn[T : IsNotation] LocalizedNumberFormatter::notation(
  self : LocalizedNumberFormatter,
  notation : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.notation(notation)
}

///|
/// signature: (Landroid/icu/util/MeasureUnit;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#unit(android.icu.util.MeasureUnit)>
pub fn[T : @AndroidIcuUtil.IsMeasureUnit] LocalizedNumberFormatter::unit(
  self : LocalizedNumberFormatter,
  unit : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.unit(unit)
}

///|
/// signature: (Landroid/icu/util/MeasureUnit;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#perUnit(android.icu.util.MeasureUnit)>
pub fn[T : @AndroidIcuUtil.IsMeasureUnit] LocalizedNumberFormatter::per_unit(
  self : LocalizedNumberFormatter,
  per_unit : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.per_unit(per_unit)
}

///|
/// signature: (Landroid/icu/number/Precision;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#precision(android.icu.number.Precision)>
pub fn[T : IsPrecision] LocalizedNumberFormatter::precision(
  self : LocalizedNumberFormatter,
  precision : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.precision(precision)
}

///|
/// signature: (Ljava/math/RoundingMode;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#roundingMode(java.math.RoundingMode)>
pub fn[T : @JavaMath.IsRoundingMode] LocalizedNumberFormatter::rounding_mode(
  self : LocalizedNumberFormatter,
  rounding_mode : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.rounding_mode(rounding_mode)
}

///|
/// signature: (Landroid/icu/number/NumberFormatter$GroupingStrategy;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#grouping(android.icu.number.NumberFormatter.GroupingStrategy)>
pub fn[T : IsNumberFormatter_GroupingStrategy] LocalizedNumberFormatter::grouping(
  self : LocalizedNumberFormatter,
  strategy : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.grouping(strategy)
}

///|
/// signature: (Landroid/icu/number/IntegerWidth;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#integerWidth(android.icu.number.IntegerWidth)>
pub fn[T : IsIntegerWidth] LocalizedNumberFormatter::integer_width(
  self : LocalizedNumberFormatter,
  style : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.integer_width(style)
}

///|
/// signature: (Landroid/icu/text/DecimalFormatSymbols;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#symbols(android.icu.text.DecimalFormatSymbols)>
pub fn[T : @AndroidIcuText.IsDecimalFormatSymbols] LocalizedNumberFormatter::symbols(
  self : LocalizedNumberFormatter,
  symbols : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.symbols(symbols)
}

///|
/// signature: (Landroid/icu/text/NumberingSystem;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#symbols(android.icu.text.NumberingSystem)>
pub fn[T : @AndroidIcuText.IsNumberingSystem] LocalizedNumberFormatter::symbols_numbering_system(
  self : LocalizedNumberFormatter,
  ns : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.symbols_numbering_system(ns)
}

///|
/// signature: (Landroid/icu/number/NumberFormatter$UnitWidth;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#unitWidth(android.icu.number.NumberFormatter.UnitWidth)>
pub fn[T : IsNumberFormatter_UnitWidth] LocalizedNumberFormatter::unit_width(
  self : LocalizedNumberFormatter,
  style : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.unit_width(style)
}

///|
/// signature: (Landroid/icu/number/NumberFormatter$SignDisplay;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#sign(android.icu.number.NumberFormatter.SignDisplay)>
pub fn[T : IsNumberFormatter_SignDisplay] LocalizedNumberFormatter::sign(
  self : LocalizedNumberFormatter,
  style : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.sign(style)
}

///|
/// signature: (Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#decimal(android.icu.number.NumberFormatter.DecimalSeparatorDisplay)>
pub fn[T : IsNumberFormatter_DecimalSeparatorDisplay] LocalizedNumberFormatter::decimal(
  self : LocalizedNumberFormatter,
  style : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.decimal(style)
}

///|
/// signature: (Landroid/icu/number/Scale;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#scale(android.icu.number.Scale)>
pub fn[T : IsScale] LocalizedNumberFormatter::scale(
  self : LocalizedNumberFormatter,
  scale : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.scale(scale)
}

///|
/// signature: (Ljava/lang/String;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#usage(java.lang.String)>
pub fn LocalizedNumberFormatter::usage(
  self : LocalizedNumberFormatter,
  usage : String,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.usage(usage)
}

///|
/// signature: (Landroid/icu/text/DisplayOptions;)TT;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#displayOptions(android.icu.text.DisplayOptions)>
pub fn[T : @AndroidIcuText.IsDisplayOptions] LocalizedNumberFormatter::display_options(
  self : LocalizedNumberFormatter,
  display_options : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.display_options(display_options)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#hashCode()>
pub fn LocalizedNumberFormatter::hash_code(
  self : LocalizedNumberFormatter,
) -> Int32 raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LocalizedNumberFormatter::equals(
  self : LocalizedNumberFormatter,
  other : T,
) -> Bool raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[LocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.equals(other)
}
