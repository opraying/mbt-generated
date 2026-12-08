///|
/// signature: <T:Landroid/icu/number/NumberFormatterSettings<*>;>Ljava/lang/Object;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings>
/// java: android.icu.number.NumberFormatterSettings
pub struct NumberFormatterSettings[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for NumberFormatterSettings[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for NumberFormatterSettings[T] with fn from_jobject(
  obj,
) {
  NumberFormatterSettings(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for NumberFormatterSettings[T] with fn static_class_name() {
  Some(b"android/icu/number/NumberFormatterSettings")
}

///|
pub impl[T] Eq for NumberFormatterSettings[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for NumberFormatterSettings[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for NumberFormatterSettings[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberFormatterSettings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberFormatterSettings with Eq::{equal, not_equal}

///|
pub extend NumberFormatterSettings with Hash::{hash_combine, hash}

///|
pub extend NumberFormatterSettings with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for NumberFormatterSettings[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NumberFormatterSettings",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberFormatterSettings with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberFormatterSettings {
  fn as_number_formatter_settings(Self) -> NumberFormatterSettings[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsNumberFormatterSettings for NumberFormatterSettings[T] with fn as_number_formatter_settings(
  self,
) {
  NumberFormatterSettings::from_jobject(self.0)
}

///|
pub extend NumberFormatterSettings with IsNumberFormatterSettings::{
  as_number_formatter_settings,
}

///|
pub impl[T] @JavaLang.IsObject for NumberFormatterSettings[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberFormatterSettings with @JavaLang.IsObject::{as_object}

///|
let m_number_formatter_settings__decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"decimal", b"(Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/NumberFormatter$DecimalSeparatorDisplay;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#decimal(android.icu.number.NumberFormatter.DecimalSeparatorDisplay)>
pub fn[
  T : @JniRuntime.JavaObject,
  W : IsNumberFormatter_DecimalSeparatorDisplay,
] NumberFormatterSettings::decimal(
  self : NumberFormatterSettings[T],
  style : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__decimal.invoke_obj_obj(
    self.0,
    style.as_number_formatter_decimal_separator_display().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::decimal_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__display_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"displayOptions", b"(Landroid/icu/text/DisplayOptions;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/text/DisplayOptions;)TT;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#displayOptions(android.icu.text.DisplayOptions)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidIcuText.IsDisplayOptions] NumberFormatterSettings::display_options(
  self : NumberFormatterSettings[T],
  display_options : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_number_formatter_settings__display_options.invoke_obj_obj(
    self.0,
    display_options.as_display_options().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::display_options_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_number_formatter_settings__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#equals(java.lang.Object)>
pub fn[T, W : @JavaLang.IsObject] NumberFormatterSettings::equals(
  self : NumberFormatterSettings[T],
  other : W,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
pub fn NumberFormatterSettings::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__grouping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"grouping", b"(Landroid/icu/number/NumberFormatter$GroupingStrategy;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/NumberFormatter$GroupingStrategy;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#grouping(android.icu.number.NumberFormatter.GroupingStrategy)>
pub fn[T : @JniRuntime.JavaObject, W : IsNumberFormatter_GroupingStrategy] NumberFormatterSettings::grouping(
  self : NumberFormatterSettings[T],
  strategy : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__grouping.invoke_obj_obj(
    self.0,
    strategy.as_number_formatter_grouping_strategy().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::grouping_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#hashCode()>
pub fn[T] NumberFormatterSettings::hash_code(
  self : NumberFormatterSettings[T],
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn NumberFormatterSettings::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__integer_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"integerWidth", b"(Landroid/icu/number/IntegerWidth;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/IntegerWidth;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#integerWidth(android.icu.number.IntegerWidth)>
pub fn[T : @JniRuntime.JavaObject, W : IsIntegerWidth] NumberFormatterSettings::integer_width(
  self : NumberFormatterSettings[T],
  style : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__integer_width.invoke_obj_obj(
    self.0,
    style.as_integer_width().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::integer_width_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__notation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"notation", b"(Landroid/icu/number/Notation;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/Notation;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#notation(android.icu.number.Notation)>
pub fn[T : @JniRuntime.JavaObject, W : IsNotation] NumberFormatterSettings::notation(
  self : NumberFormatterSettings[T],
  notation : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__notation.invoke_obj_obj(
    self.0,
    notation.as_notation().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::notation_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__per_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"perUnit", b"(Landroid/icu/util/MeasureUnit;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/util/MeasureUnit;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#perUnit(android.icu.util.MeasureUnit)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidIcuUtil.IsMeasureUnit] NumberFormatterSettings::per_unit(
  self : NumberFormatterSettings[T],
  per_unit : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__per_unit.invoke_obj_obj(
    self.0,
    per_unit.as_measure_unit().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::per_unit_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__precision : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"precision", b"(Landroid/icu/number/Precision;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/Precision;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#precision(android.icu.number.Precision)>
pub fn[T : @JniRuntime.JavaObject, W : IsPrecision] NumberFormatterSettings::precision(
  self : NumberFormatterSettings[T],
  precision : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__precision.invoke_obj_obj(
    self.0,
    precision.as_precision().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::precision_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__rounding_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"roundingMode", b"(Ljava/math/RoundingMode;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Ljava/math/RoundingMode;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#roundingMode(java.math.RoundingMode)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaMath.IsRoundingMode] NumberFormatterSettings::rounding_mode(
  self : NumberFormatterSettings[T],
  rounding_mode : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__rounding_mode.invoke_obj_obj(
    self.0,
    rounding_mode.as_rounding_mode().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::rounding_mode_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__scale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"scale", b"(Landroid/icu/number/Scale;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/Scale;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#scale(android.icu.number.Scale)>
pub fn[T : @JniRuntime.JavaObject, W : IsScale] NumberFormatterSettings::scale(
  self : NumberFormatterSettings[T],
  scale : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__scale.invoke_obj_obj(
    self.0,
    scale.as_scale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::scale_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__sign : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"sign", b"(Landroid/icu/number/NumberFormatter$SignDisplay;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/NumberFormatter$SignDisplay;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#sign(android.icu.number.NumberFormatter.SignDisplay)>
pub fn[T : @JniRuntime.JavaObject, W : IsNumberFormatter_SignDisplay] NumberFormatterSettings::sign(
  self : NumberFormatterSettings[T],
  style : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__sign.invoke_obj_obj(
    self.0,
    style.as_number_formatter_sign_display().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::sign_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__symbols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"symbols", b"(Landroid/icu/text/DecimalFormatSymbols;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/text/DecimalFormatSymbols;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#symbols(android.icu.text.DecimalFormatSymbols)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidIcuText.IsDecimalFormatSymbols] NumberFormatterSettings::symbols(
  self : NumberFormatterSettings[T],
  symbols : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__symbols.invoke_obj_obj(
    self.0,
    symbols.as_decimal_format_symbols().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::symbols_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__symbols_numbering_system : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"symbols", b"(Landroid/icu/text/NumberingSystem;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/text/NumberingSystem;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#symbols(android.icu.text.NumberingSystem)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidIcuText.IsNumberingSystem] NumberFormatterSettings::symbols_numbering_system(
  self : NumberFormatterSettings[T],
  ns : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__symbols_numbering_system.invoke_obj_obj(
    self.0,
    ns.as_numbering_system().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::symbols_numbering_system_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"unit", b"(Landroid/icu/util/MeasureUnit;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/util/MeasureUnit;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#unit(android.icu.util.MeasureUnit)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidIcuUtil.IsMeasureUnit] NumberFormatterSettings::unit(
  self : NumberFormatterSettings[T],
  unit : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__unit.invoke_obj_obj(
    self.0,
    unit.as_measure_unit().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::unit_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__unit_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"unitWidth", b"(Landroid/icu/number/NumberFormatter$UnitWidth;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Landroid/icu/number/NumberFormatter$UnitWidth;)TT;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#unitWidth(android.icu.number.NumberFormatter.UnitWidth)>
pub fn[T : @JniRuntime.JavaObject, W : IsNumberFormatter_UnitWidth] NumberFormatterSettings::unit_width(
  self : NumberFormatterSettings[T],
  style : W,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_formatter_settings__unit_width.invoke_obj_obj(
    self.0,
    style.as_number_formatter_unit_width().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::unit_width_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_formatter_settings__usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatterSettings", b"usage", b"(Ljava/lang/String;)Landroid/icu/number/NumberFormatterSettings;",
  false,
)

///|
/// signature: (Ljava/lang/String;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatterSettings#usage(java.lang.String)>
pub fn[T : @JniRuntime.JavaObject] NumberFormatterSettings::usage(
  self : NumberFormatterSettings[T],
  usage : String,
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_number_formatter_settings__usage.borrow_args(1)
  args.set_string(0, usage)
  let value = m_number_formatter_settings__usage.invoke_obj(self.0, args)
  args.drop_locals()
  m_number_formatter_settings__usage.release_args()
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn NumberFormatterSettings::usage_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[W : @JniRuntime.JavaObject, T] NumberFormatterSettings::cast(
  obj : W,
) -> NumberFormatterSettings[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
