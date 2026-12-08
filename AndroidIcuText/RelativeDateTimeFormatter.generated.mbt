///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter>
/// java: android.icu.text.RelativeDateTimeFormatter
pub struct RelativeDateTimeFormatter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter with fn from_jobject(
  obj,
) {
  RelativeDateTimeFormatter(obj)
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter with fn static_class_name() {
  Some(b"android/icu/text/RelativeDateTimeFormatter")
}

///|
pub impl Eq for RelativeDateTimeFormatter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RelativeDateTimeFormatter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RelativeDateTimeFormatter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RelativeDateTimeFormatter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RelativeDateTimeFormatter with Eq::{equal, not_equal}

///|
pub extend RelativeDateTimeFormatter with Hash::{hash_combine, hash}

///|
pub extend RelativeDateTimeFormatter with Show::{output, to_string}

///|
pub impl @debug.Debug for RelativeDateTimeFormatter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RelativeDateTimeFormatter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RelativeDateTimeFormatter with @debug.Debug::{to_repr}

///|
pub(open) trait IsRelativeDateTimeFormatter {
  fn as_relative_date_time_formatter(Self) -> RelativeDateTimeFormatter
}

///|
pub impl IsRelativeDateTimeFormatter for RelativeDateTimeFormatter with fn as_relative_date_time_formatter(
  self,
) {
  self
}

///|
pub extend RelativeDateTimeFormatter with IsRelativeDateTimeFormatter::{
  as_relative_date_time_formatter,
}

///|
pub impl @JavaLang.IsObject for RelativeDateTimeFormatter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter with @JavaLang.IsObject::{as_object}

///|
let m_relative_date_time_formatter__capitalization_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"getCapitalizationContext", b"()Landroid/icu/text/DisplayContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#getCapitalizationContext()>
pub fn RelativeDateTimeFormatter::capitalization_context(
  self : RelativeDateTimeFormatter,
) -> DisplayContext? {
  let value = m_relative_date_time_formatter__capitalization_context.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(DisplayContext::from_jobject(obj))
  }
}

///|
let m_relative_date_time_formatter__combine_date_and_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"combineDateAndTime", b"(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#combineDateAndTime(java.lang.String,%20java.lang.String)>
pub fn RelativeDateTimeFormatter::combine_date_and_time(
  self : RelativeDateTimeFormatter,
  relative_date_string : String,
  time_string : String,
) -> String? {
  let args = m_relative_date_time_formatter__combine_date_and_time.borrow_args(
    2,
  )
  args.set_string(0, relative_date_string)
  args.set_string(1, time_string)
  let value = m_relative_date_time_formatter__combine_date_and_time.invoke_string(
    self.0,
    args,
  )
  args.drop_locals()
  m_relative_date_time_formatter__combine_date_and_time.release_args()
  value
}

///|
let m_relative_date_time_formatter__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"format", b"(Landroid/icu/text/RelativeDateTimeFormatter$Direction;Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#format(android.icu.text.RelativeDateTimeFormatter.Direction,%20android.icu.text.RelativeDateTimeFormatter.AbsoluteUnit)>
pub fn[
  T0 : IsRelativeDateTimeFormatter_Direction,
  T1 : IsRelativeDateTimeFormatter_AbsoluteUnit,
] RelativeDateTimeFormatter::format(
  self : RelativeDateTimeFormatter,
  direction : T0,
  unit : T1,
) -> String? {
  let value = m_relative_date_time_formatter__format.invoke_string_obj_obj(
    self.0,
    direction.as_relative_date_time_formatter_direction().as_jobject(),
    unit.as_relative_date_time_formatter_absolute_unit().as_jobject(),
  )
  value
}

///|
let m_relative_date_time_formatter__format_double_direction_relative_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"format", b"(DLandroid/icu/text/RelativeDateTimeFormatter$Direction;Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#format(double,%20android.icu.text.RelativeDateTimeFormatter.Direction,%20android.icu.text.RelativeDateTimeFormatter.RelativeUnit)>
pub fn[
  T1 : IsRelativeDateTimeFormatter_Direction,
  T2 : IsRelativeDateTimeFormatter_RelativeUnit,
] RelativeDateTimeFormatter::format_double_direction_relative_unit(
  self : RelativeDateTimeFormatter,
  quantity : Double,
  direction : T1,
  unit : T2,
) -> String? {
  let args = m_relative_date_time_formatter__format_double_direction_relative_unit.borrow_args(
    3,
  )
  args.set_f64(0, quantity)
  let held1 = direction.as_relative_date_time_formatter_direction().as_jobject()
  args.set_obj(1, held1)
  let held2 = unit.as_relative_date_time_formatter_relative_unit().as_jobject()
  args.set_obj(2, held2)
  let value = m_relative_date_time_formatter__format_double_direction_relative_unit.invoke_string(
    self.0,
    args,
  )
  m_relative_date_time_formatter__format_double_direction_relative_unit.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_relative_date_time_formatter__format_double_relative_date_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"format", b"(DLandroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#format(double,%20android.icu.text.RelativeDateTimeFormatter.RelativeDateTimeUnit)>
pub fn[T : IsRelativeDateTimeFormatter_RelativeDateTimeUnit] RelativeDateTimeFormatter::format_double_relative_date_time_unit(
  self : RelativeDateTimeFormatter,
  offset : Double,
  unit : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_relative_date_time_formatter__format_double_relative_date_time_unit.borrow_args(
    2,
  )
  args.set_f64(0, offset)
  let held1 = unit
    .as_relative_date_time_formatter_relative_date_time_unit()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_relative_date_time_formatter__format_double_relative_date_time_unit.invoke_string(
    self.0,
    args,
  )
  m_relative_date_time_formatter__format_double_relative_date_time_unit.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn RelativeDateTimeFormatter::format_double_relative_date_time_unit_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_relative_date_time_formatter__format_numeric : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"formatNumeric", b"(DLandroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#formatNumeric(double,%20android.icu.text.RelativeDateTimeFormatter.RelativeDateTimeUnit)>
pub fn[T : IsRelativeDateTimeFormatter_RelativeDateTimeUnit] RelativeDateTimeFormatter::format_numeric(
  self : RelativeDateTimeFormatter,
  offset : Double,
  unit : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_relative_date_time_formatter__format_numeric.borrow_args(2)
  args.set_f64(0, offset)
  let held1 = unit
    .as_relative_date_time_formatter_relative_date_time_unit()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_relative_date_time_formatter__format_numeric.invoke_string(
    self.0,
    args,
  )
  m_relative_date_time_formatter__format_numeric.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn RelativeDateTimeFormatter::format_numeric_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_relative_date_time_formatter__format_numeric_to_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"formatNumericToValue", b"(DLandroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;)Landroid/icu/text/RelativeDateTimeFormatter$FormattedRelativeDateTime;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#formatNumericToValue(double,%20android.icu.text.RelativeDateTimeFormatter.RelativeDateTimeUnit)>
pub fn[T : IsRelativeDateTimeFormatter_RelativeDateTimeUnit] RelativeDateTimeFormatter::format_numeric_to_value(
  self : RelativeDateTimeFormatter,
  offset : Double,
  unit : T,
) -> RelativeDateTimeFormatter_FormattedRelativeDateTime? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_relative_date_time_formatter__format_numeric_to_value.borrow_args(
    2,
  )
  args.set_f64(0, offset)
  let held1 = unit
    .as_relative_date_time_formatter_relative_date_time_unit()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_relative_date_time_formatter__format_numeric_to_value.invoke_obj(
    self.0,
    args,
  )
  m_relative_date_time_formatter__format_numeric_to_value.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) =>
      Some(
        RelativeDateTimeFormatter_FormattedRelativeDateTime::from_jobject(obj),
      )
  }
}

///|
pub fn RelativeDateTimeFormatter::format_numeric_to_value_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_relative_date_time_formatter__format_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"getFormatStyle", b"()Landroid/icu/text/RelativeDateTimeFormatter$Style;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#getFormatStyle()>
pub fn RelativeDateTimeFormatter::format_style(
  self : RelativeDateTimeFormatter,
) -> RelativeDateTimeFormatter_Style? {
  let value = m_relative_date_time_formatter__format_style.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(RelativeDateTimeFormatter_Style::from_jobject(obj))
  }
}

///|
let m_relative_date_time_formatter__format_to_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"formatToValue", b"(Landroid/icu/text/RelativeDateTimeFormatter$Direction;Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;)Landroid/icu/text/RelativeDateTimeFormatter$FormattedRelativeDateTime;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#formatToValue(android.icu.text.RelativeDateTimeFormatter.Direction,%20android.icu.text.RelativeDateTimeFormatter.AbsoluteUnit)>
pub fn[
  T0 : IsRelativeDateTimeFormatter_Direction,
  T1 : IsRelativeDateTimeFormatter_AbsoluteUnit,
] RelativeDateTimeFormatter::format_to_value(
  self : RelativeDateTimeFormatter,
  direction : T0,
  unit : T1,
) -> RelativeDateTimeFormatter_FormattedRelativeDateTime? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_relative_date_time_formatter__format_to_value.invoke_obj_obj_obj(
    self.0,
    direction.as_relative_date_time_formatter_direction().as_jobject(),
    unit.as_relative_date_time_formatter_absolute_unit().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        RelativeDateTimeFormatter_FormattedRelativeDateTime::from_jobject(obj),
      )
  }
}

///|
pub fn RelativeDateTimeFormatter::format_to_value_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_relative_date_time_formatter__format_to_value_double_direction_relative_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"formatToValue", b"(DLandroid/icu/text/RelativeDateTimeFormatter$Direction;Landroid/icu/text/RelativeDateTimeFormatter$RelativeUnit;)Landroid/icu/text/RelativeDateTimeFormatter$FormattedRelativeDateTime;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#formatToValue(double,%20android.icu.text.RelativeDateTimeFormatter.Direction,%20android.icu.text.RelativeDateTimeFormatter.RelativeUnit)>
pub fn[
  T1 : IsRelativeDateTimeFormatter_Direction,
  T2 : IsRelativeDateTimeFormatter_RelativeUnit,
] RelativeDateTimeFormatter::format_to_value_double_direction_relative_unit(
  self : RelativeDateTimeFormatter,
  quantity : Double,
  direction : T1,
  unit : T2,
) -> RelativeDateTimeFormatter_FormattedRelativeDateTime? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_relative_date_time_formatter__format_to_value_double_direction_relative_unit.borrow_args(
    3,
  )
  args.set_f64(0, quantity)
  let held1 = direction.as_relative_date_time_formatter_direction().as_jobject()
  args.set_obj(1, held1)
  let held2 = unit.as_relative_date_time_formatter_relative_unit().as_jobject()
  args.set_obj(2, held2)
  let value = m_relative_date_time_formatter__format_to_value_double_direction_relative_unit.invoke_obj(
    self.0,
    args,
  )
  m_relative_date_time_formatter__format_to_value_double_direction_relative_unit.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) =>
      Some(
        RelativeDateTimeFormatter_FormattedRelativeDateTime::from_jobject(obj),
      )
  }
}

///|
pub fn RelativeDateTimeFormatter::format_to_value_double_direction_relative_unit_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_relative_date_time_formatter__format_to_value_double_relative_date_time_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"formatToValue", b"(DLandroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;)Landroid/icu/text/RelativeDateTimeFormatter$FormattedRelativeDateTime;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#formatToValue(double,%20android.icu.text.RelativeDateTimeFormatter.RelativeDateTimeUnit)>
pub fn[T : IsRelativeDateTimeFormatter_RelativeDateTimeUnit] RelativeDateTimeFormatter::format_to_value_double_relative_date_time_unit(
  self : RelativeDateTimeFormatter,
  offset : Double,
  unit : T,
) -> RelativeDateTimeFormatter_FormattedRelativeDateTime? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_relative_date_time_formatter__format_to_value_double_relative_date_time_unit.borrow_args(
    2,
  )
  args.set_f64(0, offset)
  let held1 = unit
    .as_relative_date_time_formatter_relative_date_time_unit()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_relative_date_time_formatter__format_to_value_double_relative_date_time_unit.invoke_obj(
    self.0,
    args,
  )
  m_relative_date_time_formatter__format_to_value_double_relative_date_time_unit.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) =>
      Some(
        RelativeDateTimeFormatter_FormattedRelativeDateTime::from_jobject(obj),
      )
  }
}

///|
pub fn RelativeDateTimeFormatter::format_to_value_double_relative_date_time_unit_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_relative_date_time_formatter__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"getInstance", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/RelativeDateTimeFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#getInstance(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] RelativeDateTimeFormatter::get_instance(
  locale : T,
) -> RelativeDateTimeFormatter? {
  let value = m_relative_date_time_formatter__get_instance.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(RelativeDateTimeFormatter::from_jobject(obj))
  }
}

///|
let m_relative_date_time_formatter__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"getInstance", b"(Ljava/util/Locale;)Landroid/icu/text/RelativeDateTimeFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#getInstance(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] RelativeDateTimeFormatter::get_instance_locale(
  locale : T,
) -> RelativeDateTimeFormatter? {
  let value = m_relative_date_time_formatter__get_instance_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(RelativeDateTimeFormatter::from_jobject(obj))
  }
}

///|
let m_relative_date_time_formatter__get_instance_locale_number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"getInstance", b"(Ljava/util/Locale;Landroid/icu/text/NumberFormat;)Landroid/icu/text/RelativeDateTimeFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#getInstance(java.util.Locale,%20android.icu.text.NumberFormat)>
pub fn[T0 : @JavaUtil.IsLocale, T1 : IsNumberFormat] RelativeDateTimeFormatter::get_instance_locale_number_format(
  locale : T0,
  nf : T1,
) -> RelativeDateTimeFormatter? {
  let args = m_relative_date_time_formatter__get_instance_locale_number_format.borrow_args(
    2,
  )
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = nf.as_number_format().as_jobject()
  args.set_obj(1, held1)
  let value = m_relative_date_time_formatter__get_instance_locale_number_format.invoke_static_obj(
    args,
  )
  m_relative_date_time_formatter__get_instance_locale_number_format.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(RelativeDateTimeFormatter::from_jobject(obj))
  }
}

///|
let m_relative_date_time_formatter__get_instance_number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"getInstance", b"(Landroid/icu/util/ULocale;Landroid/icu/text/NumberFormat;)Landroid/icu/text/RelativeDateTimeFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#getInstance(android.icu.util.ULocale,%20android.icu.text.NumberFormat)>
pub fn[T0 : @AndroidIcuUtil.IsULocale, T1 : IsNumberFormat] RelativeDateTimeFormatter::get_instance_number_format(
  locale : T0,
  nf : T1,
) -> RelativeDateTimeFormatter? {
  let args = m_relative_date_time_formatter__get_instance_number_format.borrow_args(
    2,
  )
  let held0 = locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = nf.as_number_format().as_jobject()
  args.set_obj(1, held1)
  let value = m_relative_date_time_formatter__get_instance_number_format.invoke_static_obj(
    args,
  )
  m_relative_date_time_formatter__get_instance_number_format.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(RelativeDateTimeFormatter::from_jobject(obj))
  }
}

///|
let m_relative_date_time_formatter__get_instance_number_format_style_display_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"getInstance", b"(Landroid/icu/util/ULocale;Landroid/icu/text/NumberFormat;Landroid/icu/text/RelativeDateTimeFormatter$Style;Landroid/icu/text/DisplayContext;)Landroid/icu/text/RelativeDateTimeFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#getInstance(android.icu.util.ULocale,%20android.icu.text.NumberFormat,%20android.icu.text.RelativeDateTimeFormatter.Style,%20android.icu.text.DisplayContext)>
pub fn[
  T0 : @AndroidIcuUtil.IsULocale,
  T1 : IsNumberFormat,
  T2 : IsRelativeDateTimeFormatter_Style,
  T3 : IsDisplayContext,
] RelativeDateTimeFormatter::get_instance_number_format_style_display_context(
  locale : T0,
  nf : T1,
  style : T2,
  capitalization_context : T3,
) -> RelativeDateTimeFormatter? {
  let args = m_relative_date_time_formatter__get_instance_number_format_style_display_context.borrow_args(
    4,
  )
  let held0 = locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = nf.as_number_format().as_jobject()
  args.set_obj(1, held1)
  let held2 = style.as_relative_date_time_formatter_style().as_jobject()
  args.set_obj(2, held2)
  let held3 = capitalization_context.as_display_context().as_jobject()
  args.set_obj(3, held3)
  let value = m_relative_date_time_formatter__get_instance_number_format_style_display_context.invoke_static_obj(
    args,
  )
  m_relative_date_time_formatter__get_instance_number_format_style_display_context.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(RelativeDateTimeFormatter::from_jobject(obj))
  }
}

///|
let m_relative_date_time_formatter__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"getInstance", b"()Landroid/icu/text/RelativeDateTimeFormatter;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#getInstance()>
pub fn RelativeDateTimeFormatter::instance() -> RelativeDateTimeFormatter? {
  let value = m_relative_date_time_formatter__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(RelativeDateTimeFormatter::from_jobject(obj))
  }
}

///|
let m_relative_date_time_formatter__number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter", b"getNumberFormat", b"()Landroid/icu/text/NumberFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter#getNumberFormat()>
pub fn RelativeDateTimeFormatter::number_format(
  self : RelativeDateTimeFormatter,
) -> NumberFormat? {
  let value = m_relative_date_time_formatter__number_format.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RelativeDateTimeFormatter::cast(
  obj : T,
) -> RelativeDateTimeFormatter? {
  @JniRuntime.cast(obj.as_jobject())
}
