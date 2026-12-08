///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat>
/// java: android.icu.text.MeasureFormat
pub struct MeasureFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MeasureFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MeasureFormat with fn from_jobject(obj) {
  MeasureFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for MeasureFormat with fn static_class_name() {
  Some(b"android/icu/text/MeasureFormat")
}

///|
pub impl Eq for MeasureFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MeasureFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MeasureFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MeasureFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MeasureFormat with Eq::{equal, not_equal}

///|
pub extend MeasureFormat with Hash::{hash_combine, hash}

///|
pub extend MeasureFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for MeasureFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MeasureFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MeasureFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsMeasureFormat {
  fn as_measure_format(Self) -> MeasureFormat
}

///|
pub impl IsMeasureFormat for MeasureFormat with fn as_measure_format(self) {
  self
}

///|
pub extend MeasureFormat with IsMeasureFormat::{as_measure_format}

///|
pub impl IsUFormat for MeasureFormat with fn as_u_format(self) {
  UFormat::from_jobject(self.0)
}

///|
pub extend MeasureFormat with IsUFormat::{as_u_format}

///|
pub impl @JavaIo.IsSerializable for MeasureFormat with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MeasureFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for MeasureFormat with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend MeasureFormat with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for MeasureFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MeasureFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsFormat for MeasureFormat with fn as_format(self) {
  @JavaText.Format::from_jobject(self.0)
}

///|
pub extend MeasureFormat with @JavaText.IsFormat::{as_format}

///|
let m_measure_format__currency_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"getCurrencyFormat", b"()Landroid/icu/text/MeasureFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#getCurrencyFormat()>
pub fn MeasureFormat::currency_format() -> MeasureFormat? {
  let value = m_measure_format__currency_format.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(MeasureFormat::from_jobject(obj))
  }
}

///|
let m_measure_format__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MeasureFormat::equals(
  self : MeasureFormat,
  other : T,
) -> Bool {
  let value = m_measure_format__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
let m_measure_format__format_measure_per_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"formatMeasurePerUnit", b"(Landroid/icu/util/Measure;Landroid/icu/util/MeasureUnit;Ljava/lang/StringBuilder;Ljava/text/FieldPosition;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#formatMeasurePerUnit(android.icu.util.Measure,%20android.icu.util.MeasureUnit,%20java.lang.StringBuilder,%20java.text.FieldPosition)>
pub fn[
  T0 : @AndroidIcuUtil.IsMeasure,
  T1 : @AndroidIcuUtil.IsMeasureUnit,
  T2 : @JavaLang.IsStringBuilder,
  T3 : @JavaText.IsFieldPosition,
] MeasureFormat::format_measure_per_unit(
  self : MeasureFormat,
  measure : T0,
  per_unit : T1,
  append_to : T2,
  pos : T3,
) -> @JavaLang.StringBuilder? {
  let args = m_measure_format__format_measure_per_unit.borrow_args(4)
  let held0 = measure.as_measure().as_jobject()
  args.set_obj(0, held0)
  let held1 = per_unit.as_measure_unit().as_jobject()
  args.set_obj(1, held1)
  let held2 = append_to.as_string_builder().as_jobject()
  args.set_obj(2, held2)
  let held3 = pos.as_field_position().as_jobject()
  args.set_obj(3, held3)
  let value = m_measure_format__format_measure_per_unit.invoke_obj(self.0, args)
  m_measure_format__format_measure_per_unit.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuilder::from_jobject(obj))
  }
}

///|
let m_measure_format__format_measures : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"formatMeasures", b"([Landroid/icu/util/Measure;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#formatMeasures(android.icu.util.Measure[])>
pub fn MeasureFormat::format_measures(
  self : MeasureFormat,
  measures : @JniRuntime.JObjectArray[@AndroidIcuUtil.Measure],
) -> String? {
  let value = m_measure_format__format_measures.invoke_string_obj(
    self.0,
    measures.as_jobject(),
  )
  value
}

///|
let m_measure_format__format_measures_string_builder_field_position_array_measure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"formatMeasures", b"(Ljava/lang/StringBuilder;Ljava/text/FieldPosition;[Landroid/icu/util/Measure;)Ljava/lang/StringBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#formatMeasures(java.lang.StringBuilder,%20java.text.FieldPosition,%20android.icu.util.Measure[])>
pub fn[T0 : @JavaLang.IsStringBuilder, T1 : @JavaText.IsFieldPosition] MeasureFormat::format_measures_string_builder_field_position_array_measure(
  self : MeasureFormat,
  append_to : T0,
  fpos : T1,
  measures : @JniRuntime.JObjectArray[@AndroidIcuUtil.Measure],
) -> @JavaLang.StringBuilder? {
  let args = m_measure_format__format_measures_string_builder_field_position_array_measure.borrow_args(
    3,
  )
  let held0 = append_to.as_string_builder().as_jobject()
  args.set_obj(0, held0)
  let held1 = fpos.as_field_position().as_jobject()
  args.set_obj(1, held1)
  let held2 = measures.as_jobject()
  args.set_obj(2, held2)
  let value = m_measure_format__format_measures_string_builder_field_position_array_measure.invoke_obj(
    self.0,
    args,
  )
  m_measure_format__format_measures_string_builder_field_position_array_measure.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuilder::from_jobject(obj))
  }
}

///|
let m_measure_format__format_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"format", b"(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#format(java.lang.Object,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] MeasureFormat::format_string_buffer_field_position(
  self : MeasureFormat,
  obj : T0,
  to_append_to : T1,
  fpos : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_measure_format__format_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = to_append_to.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = fpos.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_measure_format__format_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_measure_format__format_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_measure_format__get_currency_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"getCurrencyFormat", b"(Landroid/icu/util/ULocale;)Landroid/icu/text/MeasureFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#getCurrencyFormat(android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] MeasureFormat::get_currency_format(
  locale : T,
) -> MeasureFormat? {
  let value = m_measure_format__get_currency_format.invoke_static_obj_obj(
    locale.as_u_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(MeasureFormat::from_jobject(obj))
  }
}

///|
let m_measure_format__get_currency_format_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"getCurrencyFormat", b"(Ljava/util/Locale;)Landroid/icu/text/MeasureFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#getCurrencyFormat(java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] MeasureFormat::get_currency_format_locale(
  locale : T,
) -> MeasureFormat? {
  let value = m_measure_format__get_currency_format_locale.invoke_static_obj_obj(
    locale.as_locale().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(MeasureFormat::from_jobject(obj))
  }
}

///|
let m_measure_format__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"getInstance", b"(Landroid/icu/util/ULocale;Landroid/icu/text/MeasureFormat$FormatWidth;)Landroid/icu/text/MeasureFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#getInstance(android.icu.util.ULocale,%20android.icu.text.MeasureFormat.FormatWidth)>
pub fn[T0 : @AndroidIcuUtil.IsULocale, T1 : IsMeasureFormat_FormatWidth] MeasureFormat::get_instance(
  locale : T0,
  format_width : T1,
) -> MeasureFormat? {
  let args = m_measure_format__get_instance.borrow_args(2)
  let held0 = locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = format_width.as_measure_format_format_width().as_jobject()
  args.set_obj(1, held1)
  let value = m_measure_format__get_instance.invoke_static_obj(args)
  m_measure_format__get_instance.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(MeasureFormat::from_jobject(obj))
  }
}

///|
let m_measure_format__get_instance_locale_format_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"getInstance", b"(Ljava/util/Locale;Landroid/icu/text/MeasureFormat$FormatWidth;)Landroid/icu/text/MeasureFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#getInstance(java.util.Locale,%20android.icu.text.MeasureFormat.FormatWidth)>
pub fn[T0 : @JavaUtil.IsLocale, T1 : IsMeasureFormat_FormatWidth] MeasureFormat::get_instance_locale_format_width(
  locale : T0,
  format_width : T1,
) -> MeasureFormat? {
  let args = m_measure_format__get_instance_locale_format_width.borrow_args(2)
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = format_width.as_measure_format_format_width().as_jobject()
  args.set_obj(1, held1)
  let value = m_measure_format__get_instance_locale_format_width.invoke_static_obj(
    args,
  )
  m_measure_format__get_instance_locale_format_width.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(MeasureFormat::from_jobject(obj))
  }
}

///|
let m_measure_format__get_instance_locale_format_width_number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"getInstance", b"(Ljava/util/Locale;Landroid/icu/text/MeasureFormat$FormatWidth;Landroid/icu/text/NumberFormat;)Landroid/icu/text/MeasureFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#getInstance(java.util.Locale,%20android.icu.text.MeasureFormat.FormatWidth,%20android.icu.text.NumberFormat)>
pub fn[
  T0 : @JavaUtil.IsLocale,
  T1 : IsMeasureFormat_FormatWidth,
  T2 : IsNumberFormat,
] MeasureFormat::get_instance_locale_format_width_number_format(
  locale : T0,
  format_width : T1,
  format : T2,
) -> MeasureFormat? {
  let args = m_measure_format__get_instance_locale_format_width_number_format.borrow_args(
    3,
  )
  let held0 = locale.as_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = format_width.as_measure_format_format_width().as_jobject()
  args.set_obj(1, held1)
  let held2 = format.as_number_format().as_jobject()
  args.set_obj(2, held2)
  let value = m_measure_format__get_instance_locale_format_width_number_format.invoke_static_obj(
    args,
  )
  m_measure_format__get_instance_locale_format_width_number_format.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(MeasureFormat::from_jobject(obj))
  }
}

///|
let m_measure_format__get_instance_number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"getInstance", b"(Landroid/icu/util/ULocale;Landroid/icu/text/MeasureFormat$FormatWidth;Landroid/icu/text/NumberFormat;)Landroid/icu/text/MeasureFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#getInstance(android.icu.util.ULocale,%20android.icu.text.MeasureFormat.FormatWidth,%20android.icu.text.NumberFormat)>
pub fn[
  T0 : @AndroidIcuUtil.IsULocale,
  T1 : IsMeasureFormat_FormatWidth,
  T2 : IsNumberFormat,
] MeasureFormat::get_instance_number_format(
  locale : T0,
  format_width : T1,
  format : T2,
) -> MeasureFormat? {
  let args = m_measure_format__get_instance_number_format.borrow_args(3)
  let held0 = locale.as_u_locale().as_jobject()
  args.set_obj(0, held0)
  let held1 = format_width.as_measure_format_format_width().as_jobject()
  args.set_obj(1, held1)
  let held2 = format.as_number_format().as_jobject()
  args.set_obj(2, held2)
  let value = m_measure_format__get_instance_number_format.invoke_static_obj(
    args,
  )
  m_measure_format__get_instance_number_format.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(MeasureFormat::from_jobject(obj))
  }
}

///|
let m_measure_format__get_unit_display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"getUnitDisplayName", b"(Landroid/icu/util/MeasureUnit;)Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#getUnitDisplayName(android.icu.util.MeasureUnit)>
pub fn[T : @AndroidIcuUtil.IsMeasureUnit] MeasureFormat::get_unit_display_name(
  self : MeasureFormat,
  unit : T,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_measure_format__get_unit_display_name.invoke_string_obj(
    self.0,
    unit.as_measure_unit().as_jobject(),
  )
  value
}

///|
pub fn MeasureFormat::get_unit_display_name_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_measure_format__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#hashCode()>
pub fn MeasureFormat::hash_code(self : MeasureFormat) -> Int32 {
  let value = m_measure_format__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_measure_format__locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"getLocale", b"()Landroid/icu/util/ULocale;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#getLocale()>
pub fn MeasureFormat::locale(self : MeasureFormat) -> @AndroidIcuUtil.ULocale? {
  let value = m_measure_format__locale.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.ULocale::from_jobject(obj))
  }
}

///|
let m_measure_format__number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"getNumberFormat", b"()Landroid/icu/text/NumberFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#getNumberFormat()>
pub fn MeasureFormat::number_format(self : MeasureFormat) -> NumberFormat? {
  let value = m_measure_format__number_format.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_measure_format__parse_object_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"parseObject", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Landroid/icu/util/Measure;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#parseObject(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] MeasureFormat::parse_object_parse_position(
  self : MeasureFormat,
  source : String,
  pos : T,
) -> @AndroidIcuUtil.Measure? {
  let args = m_measure_format__parse_object_parse_position.borrow_args(2)
  args.set_string(0, source)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_measure_format__parse_object_parse_position.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_measure_format__parse_object_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.Measure::from_jobject(obj))
  }
}

///|
let m_measure_format__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/MeasureFormat", b"getWidth", b"()Landroid/icu/text/MeasureFormat$FormatWidth;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/MeasureFormat#getWidth()>
pub fn MeasureFormat::width(self : MeasureFormat) -> MeasureFormat_FormatWidth? {
  let value = m_measure_format__width.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(MeasureFormat_FormatWidth::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MeasureFormat::cast(
  obj : T,
) -> MeasureFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
