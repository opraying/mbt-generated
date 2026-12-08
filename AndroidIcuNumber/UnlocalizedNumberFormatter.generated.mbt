///|
/// signature: Landroid/icu/number/NumberFormatterSettings<Landroid/icu/number/UnlocalizedNumberFormatter;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/UnlocalizedNumberFormatter>
/// java: android.icu.number.UnlocalizedNumberFormatter
pub struct UnlocalizedNumberFormatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnlocalizedNumberFormatter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnlocalizedNumberFormatter with fn from_jobject(
  obj,
) {
  UnlocalizedNumberFormatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnlocalizedNumberFormatter with fn static_class_name() {
  Some(b"android/icu/number/UnlocalizedNumberFormatter")
}

///|
pub impl Eq for UnlocalizedNumberFormatter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnlocalizedNumberFormatter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnlocalizedNumberFormatter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnlocalizedNumberFormatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnlocalizedNumberFormatter with Eq::{equal, not_equal}

///|
pub extend UnlocalizedNumberFormatter with Hash::{hash_combine, hash}

///|
pub extend UnlocalizedNumberFormatter with Show::{output, to_string}

///|
pub impl @debug.Debug for UnlocalizedNumberFormatter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnlocalizedNumberFormatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnlocalizedNumberFormatter with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnlocalizedNumberFormatter {
  fn as_unlocalized_number_formatter(Self) -> UnlocalizedNumberFormatter
}

///|
pub impl IsUnlocalizedNumberFormatter for UnlocalizedNumberFormatter with fn as_unlocalized_number_formatter(
  self,
) {
  self
}

///|
pub extend UnlocalizedNumberFormatter with IsUnlocalizedNumberFormatter::{
  as_unlocalized_number_formatter,
}

///|
pub impl IsNumberFormatterSettings for UnlocalizedNumberFormatter with fn as_number_formatter_settings(
  self,
) {
  NumberFormatterSettings::from_jobject(self.0)
}

///|
pub extend UnlocalizedNumberFormatter with IsNumberFormatterSettings::{
  as_number_formatter_settings,
}

///|
pub impl @JavaLang.IsObject for UnlocalizedNumberFormatter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnlocalizedNumberFormatter with @JavaLang.IsObject::{as_object}

///|
let m_unlocalized_number_formatter__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/UnlocalizedNumberFormatter", b"locale", b"(Landroid/icu/util/ULocale;)Landroid/icu/number/LocalizedNumberFormatter;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/UnlocalizedNumberFormatter#locale(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] UnlocalizedNumberFormatter::locale(
  self : UnlocalizedNumberFormatter,
  locale : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_unlocalized_number_formatter__locale.invoke_obj_obj(
    self.0,
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LocalizedNumberFormatter::from_jobject(obj))
  }
}

///|
pub fn UnlocalizedNumberFormatter::locale_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_unlocalized_number_formatter__locale_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/UnlocalizedNumberFormatter", b"locale", b"(Ljava/util/Locale;)Landroid/icu/number/LocalizedNumberFormatter;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/UnlocalizedNumberFormatter#locale(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] UnlocalizedNumberFormatter::locale_locale(
  self : UnlocalizedNumberFormatter,
  locale : T,
) -> LocalizedNumberFormatter? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_unlocalized_number_formatter__locale_locale.invoke_obj_obj(
    self.0,
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LocalizedNumberFormatter::from_jobject(obj))
  }
}

///|
pub fn UnlocalizedNumberFormatter::locale_locale_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] UnlocalizedNumberFormatter::cast(
  obj : T,
) -> UnlocalizedNumberFormatter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Landroid/icu/number/Notation;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#notation(android.icu.number.Notation)>
pub fn[T : IsNotation] UnlocalizedNumberFormatter::notation(
  self : UnlocalizedNumberFormatter,
  notation : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.notation(notation)
}

///|
/// signature: (Landroid/icu/util/MeasureUnit;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#unit(android.icu.util.MeasureUnit)>
pub fn[T : @AndroidIcuUtil.IsMeasureUnit] UnlocalizedNumberFormatter::unit(
  self : UnlocalizedNumberFormatter,
  unit : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.unit(unit)
}

///|
/// signature: (Landroid/icu/util/MeasureUnit;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#perUnit(android.icu.util.MeasureUnit)>
pub fn[T : @AndroidIcuUtil.IsMeasureUnit] UnlocalizedNumberFormatter::per_unit(
  self : UnlocalizedNumberFormatter,
  per_unit : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.per_unit(per_unit)
}

///|
/// signature: (Landroid/icu/number/Precision;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#precision(android.icu.number.Precision)>
pub fn[T : IsPrecision] UnlocalizedNumberFormatter::precision(
  self : UnlocalizedNumberFormatter,
  precision : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.precision(precision)
}

///|
/// signature: (Ljava/math/RoundingMode;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#roundingMode(java.math.RoundingMode)>
pub fn[T : @JavaMath.IsRoundingMode] UnlocalizedNumberFormatter::rounding_mode(
  self : UnlocalizedNumberFormatter,
  rounding_mode : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.rounding_mode(rounding_mode)
}

///|
/// signature: (Landroid/icu/number/NumberFormatter$GroupingStrategy;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#grouping(android.icu.number.NumberFormatter.GroupingStrategy)>
pub fn[T : IsNumberFormatter_GroupingStrategy] UnlocalizedNumberFormatter::grouping(
  self : UnlocalizedNumberFormatter,
  strategy : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.grouping(strategy)
}

///|
/// signature: (Landroid/icu/number/IntegerWidth;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#integerWidth(android.icu.number.IntegerWidth)>
pub fn[T : IsIntegerWidth] UnlocalizedNumberFormatter::integer_width(
  self : UnlocalizedNumberFormatter,
  style : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.integer_width(style)
}

///|
/// signature: (Landroid/icu/text/DecimalFormatSymbols;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#symbols(android.icu.text.DecimalFormatSymbols)>
pub fn[T : @AndroidIcuText.IsDecimalFormatSymbols] UnlocalizedNumberFormatter::symbols(
  self : UnlocalizedNumberFormatter,
  symbols : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.symbols(symbols)
}

///|
/// signature: (Landroid/icu/text/NumberingSystem;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#symbols(android.icu.text.NumberingSystem)>
pub fn[T : @AndroidIcuText.IsNumberingSystem] UnlocalizedNumberFormatter::symbols_numbering_system(
  self : UnlocalizedNumberFormatter,
  ns : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.symbols_numbering_system(ns)
}

///|
/// signature: (Landroid/icu/number/NumberFormatter$UnitWidth;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#unitWidth(android.icu.number.NumberFormatter.UnitWidth)>
pub fn[T : IsNumberFormatter_UnitWidth] UnlocalizedNumberFormatter::unit_width(
  self : UnlocalizedNumberFormatter,
  style : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.unit_width(style)
}

///|
/// signature: (Landroid/icu/number/NumberFormatter$SignDisplay;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#sign(android.icu.number.NumberFormatter.SignDisplay)>
pub fn[T : IsNumberFormatter_SignDisplay] UnlocalizedNumberFormatter::sign(
  self : UnlocalizedNumberFormatter,
  style : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.sign(style)
}

///|
/// signature: (Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#decimal(android.icu.number.NumberFormatter.DecimalSeparatorDisplay)>
pub fn[T : IsNumberFormatter_DecimalSeparatorDisplay] UnlocalizedNumberFormatter::decimal(
  self : UnlocalizedNumberFormatter,
  style : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.decimal(style)
}

///|
/// signature: (Landroid/icu/number/Scale;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#scale(android.icu.number.Scale)>
pub fn[T : IsScale] UnlocalizedNumberFormatter::scale(
  self : UnlocalizedNumberFormatter,
  scale : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.scale(scale)
}

///|
/// signature: (Ljava/lang/String;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#usage(java.lang.String)>
pub fn UnlocalizedNumberFormatter::usage(
  self : UnlocalizedNumberFormatter,
  usage : String,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.usage(usage)
}

///|
/// signature: (Landroid/icu/text/DisplayOptions;)TT;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#displayOptions(android.icu.text.DisplayOptions)>
pub fn[T : @AndroidIcuText.IsDisplayOptions] UnlocalizedNumberFormatter::display_options(
  self : UnlocalizedNumberFormatter,
  display_options : T,
) -> UnlocalizedNumberFormatter? raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.display_options(display_options)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#hashCode()>
pub fn UnlocalizedNumberFormatter::hash_code(
  self : UnlocalizedNumberFormatter,
) -> Int32 raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UnlocalizedNumberFormatter::equals(
  self : UnlocalizedNumberFormatter,
  other : T,
) -> Bool raise @JniRuntime.JniError {
  let super_ : NumberFormatterSettings[UnlocalizedNumberFormatter] = NumberFormatterSettings::from_jobject(
    self.0,
  )
  super_.equals(other)
}
