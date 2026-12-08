///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat>
/// java: android.icu.text.DateIntervalFormat
pub struct DateIntervalFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateIntervalFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateIntervalFormat with fn from_jobject(obj) {
  DateIntervalFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateIntervalFormat with fn static_class_name() {
  Some(b"android/icu/text/DateIntervalFormat")
}

///|
pub impl Eq for DateIntervalFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateIntervalFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateIntervalFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateIntervalFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateIntervalFormat with Eq::{equal, not_equal}

///|
pub extend DateIntervalFormat with Hash::{hash_combine, hash}

///|
pub extend DateIntervalFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for DateIntervalFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DateIntervalFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DateIntervalFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateIntervalFormat {
  fn as_date_interval_format(Self) -> DateIntervalFormat
}

///|
pub impl IsDateIntervalFormat for DateIntervalFormat with fn as_date_interval_format(
  self,
) {
  self
}

///|
pub extend DateIntervalFormat with IsDateIntervalFormat::{
  as_date_interval_format,
}

///|
pub impl IsUFormat for DateIntervalFormat with fn as_u_format(self) {
  UFormat::from_jobject(self.0)
}

///|
pub extend DateIntervalFormat with IsUFormat::{as_u_format}

///|
pub impl @JavaIo.IsSerializable for DateIntervalFormat with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DateIntervalFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for DateIntervalFormat with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend DateIntervalFormat with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for DateIntervalFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateIntervalFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsFormat for DateIntervalFormat with fn as_format(self) {
  @JavaText.Format::from_jobject(self.0)
}

///|
pub extend DateIntervalFormat with @JavaText.IsFormat::{as_format}

///|
let m_date_interval_format__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#clone()>
pub fn DateIntervalFormat::clone(
  self : DateIntervalFormat,
) -> @JavaLang.Object? {
  let value = m_date_interval_format__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_date_interval_format__date_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"getDateFormat", b"()Landroid/icu/text/DateFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#getDateFormat()>
pub fn DateIntervalFormat::date_format(
  self : DateIntervalFormat,
) -> DateFormat? {
  let value = m_date_interval_format__date_format.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_interval_format__date_interval_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"getDateIntervalInfo", b"()Landroid/icu/text/DateIntervalInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#getDateIntervalInfo()>
pub fn DateIntervalFormat::date_interval_info(
  self : DateIntervalFormat,
) -> DateIntervalInfo? {
  let value = m_date_interval_format__date_interval_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DateIntervalInfo::from_jobject(obj))
  }
}

///|
let m_date_interval_format__format_calendar_calendar_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"format", b"(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#format(android.icu.util.Calendar,%20android.icu.util.Calendar,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @AndroidIcuUtil.IsCalendar,
  T1 : @AndroidIcuUtil.IsCalendar,
  T2 : @JavaLang.IsStringBuffer,
  T3 : @JavaText.IsFieldPosition,
] DateIntervalFormat::format_calendar_calendar_string_buffer_field_position(
  self : DateIntervalFormat,
  from_calendar : T0,
  to_calendar : T1,
  append_to : T2,
  pos : T3,
) -> @JavaLang.StringBuffer? {
  let args = m_date_interval_format__format_calendar_calendar_string_buffer_field_position.borrow_args(
    4,
  )
  let held0 = from_calendar.as_calendar().as_jobject()
  args.set_obj(0, held0)
  let held1 = to_calendar.as_calendar().as_jobject()
  args.set_obj(1, held1)
  let held2 = append_to.as_string_buffer().as_jobject()
  args.set_obj(2, held2)
  let held3 = pos.as_field_position().as_jobject()
  args.set_obj(3, held3)
  let value = m_date_interval_format__format_calendar_calendar_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_date_interval_format__format_calendar_calendar_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_date_interval_format__format_date_interval_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"format", b"(Landroid/icu/util/DateInterval;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#format(android.icu.util.DateInterval,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @AndroidIcuUtil.IsDateInterval,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] DateIntervalFormat::format_date_interval_string_buffer_field_position(
  self : DateIntervalFormat,
  dt_interval : T0,
  append_to : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_date_interval_format__format_date_interval_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = dt_interval.as_date_interval().as_jobject()
  args.set_obj(0, held0)
  let held1 = append_to.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = field_position.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_interval_format__format_date_interval_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_date_interval_format__format_date_interval_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_date_interval_format__format_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"format", b"(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#format(java.lang.Object,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] DateIntervalFormat::format_string_buffer_field_position(
  self : DateIntervalFormat,
  obj : T0,
  append_to : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_date_interval_format__format_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = append_to.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = field_position.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_interval_format__format_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_date_interval_format__format_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_date_interval_format__format_to_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"formatToValue", b"(Landroid/icu/util/DateInterval;)Landroid/icu/text/DateIntervalFormat$FormattedDateInterval;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#formatToValue(android.icu.util.DateInterval)>
pub fn[T : @AndroidIcuUtil.IsDateInterval] DateIntervalFormat::format_to_value(
  self : DateIntervalFormat,
  dt_interval : T,
) -> DateIntervalFormat_FormattedDateInterval? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_date_interval_format__format_to_value.invoke_obj_obj(
    self.0,
    dt_interval.as_date_interval().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(DateIntervalFormat_FormattedDateInterval::from_jobject(obj))
  }
}

///|
pub fn DateIntervalFormat::format_to_value_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_date_interval_format__format_to_value_calendar_calendar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"formatToValue", b"(Landroid/icu/util/Calendar;Landroid/icu/util/Calendar;)Landroid/icu/text/DateIntervalFormat$FormattedDateInterval;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#formatToValue(android.icu.util.Calendar,%20android.icu.util.Calendar)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T1 : @AndroidIcuUtil.IsCalendar] DateIntervalFormat::format_to_value_calendar_calendar(
  self : DateIntervalFormat,
  from_calendar : T0,
  to_calendar : T1,
) -> DateIntervalFormat_FormattedDateInterval? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_date_interval_format__format_to_value_calendar_calendar.invoke_obj_obj_obj(
    self.0,
    from_calendar.as_calendar().as_jobject(),
    to_calendar.as_calendar().as_jobject(),
  )
  match value {
    None => None
    Some(obj) =>
      Some(DateIntervalFormat_FormattedDateInterval::from_jobject(obj))
  }
}

///|
pub fn DateIntervalFormat::format_to_value_calendar_calendar_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_date_interval_format__get_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"getContext", b"(Landroid/icu/text/DisplayContext$Type;)Landroid/icu/text/DisplayContext;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#getContext(android.icu.text.DisplayContext.Type)>
pub fn[T : IsDisplayContext_Type] DateIntervalFormat::get_context(
  self : DateIntervalFormat,
  type_ : T,
) -> DisplayContext? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_date_interval_format__get_context.invoke_obj_obj(
    self.0,
    type_.as_display_context_type().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DisplayContext::from_jobject(obj))
  }
}

///|
pub fn DateIntervalFormat::get_context_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_date_interval_format__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"getInstance", b"(Ljava/lang/String;)Landroid/icu/text/DateIntervalFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#getInstance(java.lang.String)>
pub fn DateIntervalFormat::get_instance(
  skeleton : String,
) -> DateIntervalFormat? {
  let args = m_date_interval_format__get_instance.borrow_args(1)
  args.set_string(0, skeleton)
  let value = m_date_interval_format__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_date_interval_format__get_instance.release_args()
  match value {
    None => None
    Some(obj) => Some(DateIntervalFormat::from_jobject(obj))
  }
}

///|
let m_date_interval_format__get_instance_date_interval_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"getInstance", b"(Ljava/lang/String;Landroid/icu/text/DateIntervalInfo;)Landroid/icu/text/DateIntervalFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#getInstance(java.lang.String,%20android.icu.text.DateIntervalInfo)>
pub fn[T : IsDateIntervalInfo] DateIntervalFormat::get_instance_date_interval_info(
  skeleton : String,
  dtitvinf : T,
) -> DateIntervalFormat? {
  let args = m_date_interval_format__get_instance_date_interval_info.borrow_args(
    2,
  )
  args.set_string(0, skeleton)
  let held1 = dtitvinf.as_date_interval_info().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_interval_format__get_instance_date_interval_info.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_interval_format__get_instance_date_interval_info.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateIntervalFormat::from_jobject(obj))
  }
}

///|
let m_date_interval_format__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"getInstance", b"(Ljava/lang/String;Ljava/util/Locale;)Landroid/icu/text/DateIntervalFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#getInstance(java.lang.String,%20java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DateIntervalFormat::get_instance_locale(
  skeleton : String,
  locale : T,
) -> DateIntervalFormat? {
  let args = m_date_interval_format__get_instance_locale.borrow_args(2)
  args.set_string(0, skeleton)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_interval_format__get_instance_locale.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_interval_format__get_instance_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateIntervalFormat::from_jobject(obj))
  }
}

///|
let m_date_interval_format__get_instance_locale_date_interval_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"getInstance", b"(Ljava/lang/String;Ljava/util/Locale;Landroid/icu/text/DateIntervalInfo;)Landroid/icu/text/DateIntervalFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#getInstance(java.lang.String,%20java.util.Locale,%20android.icu.text.DateIntervalInfo)>
pub fn[T1 : @JavaUtil.IsLocale, T2 : IsDateIntervalInfo] DateIntervalFormat::get_instance_locale_date_interval_info(
  skeleton : String,
  locale : T1,
  dtitvinf : T2,
) -> DateIntervalFormat? {
  let args = m_date_interval_format__get_instance_locale_date_interval_info.borrow_args(
    3,
  )
  args.set_string(0, skeleton)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let held2 = dtitvinf.as_date_interval_info().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_interval_format__get_instance_locale_date_interval_info.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_interval_format__get_instance_locale_date_interval_info.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateIntervalFormat::from_jobject(obj))
  }
}

///|
let m_date_interval_format__get_instance_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"getInstance", b"(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/text/DateIntervalFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#getInstance(java.lang.String,%20android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] DateIntervalFormat::get_instance_u_locale(
  skeleton : String,
  locale : T,
) -> DateIntervalFormat? {
  let args = m_date_interval_format__get_instance_u_locale.borrow_args(2)
  args.set_string(0, skeleton)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_interval_format__get_instance_u_locale.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_interval_format__get_instance_u_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateIntervalFormat::from_jobject(obj))
  }
}

///|
let m_date_interval_format__get_instance_u_locale_date_interval_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"getInstance", b"(Ljava/lang/String;Landroid/icu/util/ULocale;Landroid/icu/text/DateIntervalInfo;)Landroid/icu/text/DateIntervalFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#getInstance(java.lang.String,%20android.icu.util.ULocale,%20android.icu.text.DateIntervalInfo)>
pub fn[T1 : @AndroidIcuUtil.IsULocale, T2 : IsDateIntervalInfo] DateIntervalFormat::get_instance_u_locale_date_interval_info(
  skeleton : String,
  locale : T1,
  dtitvinf : T2,
) -> DateIntervalFormat? {
  let args = m_date_interval_format__get_instance_u_locale_date_interval_info.borrow_args(
    3,
  )
  args.set_string(0, skeleton)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let held2 = dtitvinf.as_date_interval_info().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_interval_format__get_instance_u_locale_date_interval_info.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_interval_format__get_instance_u_locale_date_interval_info.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateIntervalFormat::from_jobject(obj))
  }
}

///|
let m_date_interval_format__parse_object_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"parseObject", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#parseObject(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] DateIntervalFormat::parse_object_parse_position(
  self : DateIntervalFormat,
  source : String,
  parse_pos : T,
) -> @JavaLang.Object? {
  let args = m_date_interval_format__parse_object_parse_position.borrow_args(2)
  args.set_string(0, source)
  let held1 = parse_pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_interval_format__parse_object_parse_position.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_date_interval_format__parse_object_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_date_interval_format__set_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"setContext", b"(Landroid/icu/text/DisplayContext;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#setContext(android.icu.text.DisplayContext)>
pub fn[T : IsDisplayContext] DateIntervalFormat::set_context(
  self : DateIntervalFormat,
  context : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_date_interval_format__set_context.invoke_void_obj(
    self.0,
    context.as_display_context().as_jobject(),
  )
}

///|
pub fn DateIntervalFormat::set_context_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_date_interval_format__set_date_interval_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"setDateIntervalInfo", b"(Landroid/icu/text/DateIntervalInfo;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#setDateIntervalInfo(android.icu.text.DateIntervalInfo)>
pub fn[T : IsDateIntervalInfo] DateIntervalFormat::set_date_interval_info(
  self : DateIntervalFormat,
  new_itv_pattern : T,
) -> Unit {
  m_date_interval_format__set_date_interval_info.invoke_void_obj(
    self.0,
    new_itv_pattern.as_date_interval_info().as_jobject(),
  )
}

///|
let m_date_interval_format__set_time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"setTimeZone", b"(Landroid/icu/util/TimeZone;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#setTimeZone(android.icu.util.TimeZone)>
pub fn[T : @AndroidIcuUtil.IsTimeZone] DateIntervalFormat::set_time_zone(
  self : DateIntervalFormat,
  zone : T,
) -> Unit {
  m_date_interval_format__set_time_zone.invoke_void_obj(
    self.0,
    zone.as_time_zone().as_jobject(),
  )
}

///|
let m_date_interval_format__time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat", b"getTimeZone", b"()Landroid/icu/util/TimeZone;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat#getTimeZone()>
pub fn DateIntervalFormat::time_zone(
  self : DateIntervalFormat,
) -> @AndroidIcuUtil.TimeZone? {
  let value = m_date_interval_format__time_zone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.TimeZone::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DateIntervalFormat::cast(
  obj : T,
) -> DateIntervalFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
