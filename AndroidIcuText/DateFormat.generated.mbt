///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat>
/// java: android.icu.text.DateFormat
pub struct DateFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateFormat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateFormat with fn from_jobject(obj) {
  DateFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateFormat with fn static_class_name() {
  Some(b"android/icu/text/DateFormat")
}

///|
pub impl Eq for DateFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateFormat with Eq::{equal, not_equal}

///|
pub extend DateFormat with Hash::{hash_combine, hash}

///|
pub extend DateFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for DateFormat with fn to_repr(self) {
  @debug.Repr::opaque_("DateFormat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DateFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateFormat {
  fn as_date_format(Self) -> DateFormat
}

///|
pub impl IsDateFormat for DateFormat with fn as_date_format(self) {
  self
}

///|
pub extend DateFormat with IsDateFormat::{as_date_format}

///|
pub impl IsUFormat for DateFormat with fn as_u_format(self) {
  UFormat::from_jobject(self.0)
}

///|
pub extend DateFormat with IsUFormat::{as_u_format}

///|
pub impl @JavaIo.IsSerializable for DateFormat with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DateFormat with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsCloneable for DateFormat with fn as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

///|
pub extend DateFormat with @JavaLang.IsCloneable::{as_cloneable}

///|
pub impl @JavaLang.IsObject for DateFormat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateFormat with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsFormat for DateFormat with fn as_format(self) {
  @JavaText.Format::from_jobject(self.0)
}

///|
pub extend DateFormat with @JavaText.IsFormat::{as_format}

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#ABBR_GENERIC_TZ>
pub const DateFormat_ABBR_GENERIC_TZ : String = "v"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#ABBR_MONTH>
pub const DateFormat_ABBR_MONTH : String = "MMM"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#ABBR_MONTH_DAY>
pub const DateFormat_ABBR_MONTH_DAY : String = "MMMd"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#ABBR_MONTH_WEEKDAY_DAY>
pub const DateFormat_ABBR_MONTH_WEEKDAY_DAY : String = "MMMEd"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#ABBR_QUARTER>
pub const DateFormat_ABBR_QUARTER : String = "QQQ"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#ABBR_SPECIFIC_TZ>
pub const DateFormat_ABBR_SPECIFIC_TZ : String = "z"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#ABBR_UTC_TZ>
pub const DateFormat_ABBR_UTC_TZ : String = "ZZZZ"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#ABBR_WEEKDAY>
pub const DateFormat_ABBR_WEEKDAY : String = "E"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#AM_PM_FIELD>
pub const DateFormat_AM_PM_FIELD : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#AM_PM_MIDNIGHT_NOON_FIELD>
pub const DateFormat_AM_PM_MIDNIGHT_NOON_FIELD : Int32 = 35

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#DATE_FIELD>
pub const DateFormat_DATE_FIELD : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#DAY>
pub const DateFormat_DAY : String = "d"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#DAY_OF_WEEK_FIELD>
pub const DateFormat_DAY_OF_WEEK_FIELD : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#DAY_OF_WEEK_IN_MONTH_FIELD>
pub const DateFormat_DAY_OF_WEEK_IN_MONTH_FIELD : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#DAY_OF_YEAR_FIELD>
pub const DateFormat_DAY_OF_YEAR_FIELD : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#DEFAULT>
pub const DateFormat_DEFAULT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#DOW_LOCAL_FIELD>
pub const DateFormat_DOW_LOCAL_FIELD : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#ERA_FIELD>
pub const DateFormat_ERA_FIELD : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#EXTENDED_YEAR_FIELD>
pub const DateFormat_EXTENDED_YEAR_FIELD : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#FLEXIBLE_DAY_PERIOD_FIELD>
pub const DateFormat_FLEXIBLE_DAY_PERIOD_FIELD : Int32 = 36

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#FRACTIONAL_SECOND_FIELD>
pub const DateFormat_FRACTIONAL_SECOND_FIELD : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#FULL>
pub const DateFormat_FULL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#GENERIC_TZ>
pub const DateFormat_GENERIC_TZ : String = "vvvv"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#HOUR>
pub const DateFormat_HOUR : String = "j"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#HOUR0_FIELD>
pub const DateFormat_HOUR0_FIELD : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#HOUR1_FIELD>
pub const DateFormat_HOUR1_FIELD : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#HOUR24>
pub const DateFormat_HOUR24 : String = "H"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#HOUR24_MINUTE>
pub const DateFormat_HOUR24_MINUTE : String = "Hm"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#HOUR24_MINUTE_SECOND>
pub const DateFormat_HOUR24_MINUTE_SECOND : String = "Hms"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#HOUR_MINUTE>
pub const DateFormat_HOUR_MINUTE : String = "jm"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#HOUR_MINUTE_SECOND>
pub const DateFormat_HOUR_MINUTE_SECOND : String = "jms"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#HOUR_OF_DAY0_FIELD>
pub const DateFormat_HOUR_OF_DAY0_FIELD : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#HOUR_OF_DAY1_FIELD>
pub const DateFormat_HOUR_OF_DAY1_FIELD : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#JULIAN_DAY_FIELD>
pub const DateFormat_JULIAN_DAY_FIELD : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#LOCATION_TZ>
pub const DateFormat_LOCATION_TZ : String = "VVVV"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#LONG>
pub const DateFormat_LONG : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#MEDIUM>
pub const DateFormat_MEDIUM : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#MILLISECONDS_IN_DAY_FIELD>
pub const DateFormat_MILLISECONDS_IN_DAY_FIELD : Int32 = 22

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#MILLISECOND_FIELD>
pub const DateFormat_MILLISECOND_FIELD : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#MINUTE>
pub const DateFormat_MINUTE : String = "m"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#MINUTE_FIELD>
pub const DateFormat_MINUTE_FIELD : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#MINUTE_SECOND>
pub const DateFormat_MINUTE_SECOND : String = "ms"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#MONTH>
pub const DateFormat_MONTH : String = "MMMM"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#MONTH_DAY>
pub const DateFormat_MONTH_DAY : String = "MMMMd"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#MONTH_FIELD>
pub const DateFormat_MONTH_FIELD : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#MONTH_WEEKDAY_DAY>
pub const DateFormat_MONTH_WEEKDAY_DAY : String = "MMMMEEEEd"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#NONE>
pub const DateFormat_NONE : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#NUM_MONTH>
pub const DateFormat_NUM_MONTH : String = "M"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#NUM_MONTH_DAY>
pub const DateFormat_NUM_MONTH_DAY : String = "Md"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#NUM_MONTH_WEEKDAY_DAY>
pub const DateFormat_NUM_MONTH_WEEKDAY_DAY : String = "MEd"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#QUARTER>
pub const DateFormat_QUARTER : String = "QQQQ"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#QUARTER_FIELD>
pub const DateFormat_QUARTER_FIELD : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#RELATIVE>
pub const DateFormat_RELATIVE : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#RELATIVE_DEFAULT>
pub const DateFormat_RELATIVE_DEFAULT : Int32 = 130

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#RELATIVE_FULL>
pub const DateFormat_RELATIVE_FULL : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#RELATIVE_LONG>
pub const DateFormat_RELATIVE_LONG : Int32 = 129

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#RELATIVE_MEDIUM>
pub const DateFormat_RELATIVE_MEDIUM : Int32 = 130

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#RELATIVE_SHORT>
pub const DateFormat_RELATIVE_SHORT : Int32 = 131

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#SECOND>
pub const DateFormat_SECOND : String = "s"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#SECOND_FIELD>
pub const DateFormat_SECOND_FIELD : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#SHORT>
pub const DateFormat_SHORT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#SPECIFIC_TZ>
pub const DateFormat_SPECIFIC_TZ : String = "zzzz"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#STANDALONE_DAY_FIELD>
pub const DateFormat_STANDALONE_DAY_FIELD : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#STANDALONE_MONTH_FIELD>
pub const DateFormat_STANDALONE_MONTH_FIELD : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#STANDALONE_QUARTER_FIELD>
pub const DateFormat_STANDALONE_QUARTER_FIELD : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#TIMEZONE_FIELD>
pub const DateFormat_TIMEZONE_FIELD : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#TIMEZONE_GENERIC_FIELD>
pub const DateFormat_TIMEZONE_GENERIC_FIELD : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#TIMEZONE_ISO_FIELD>
pub const DateFormat_TIMEZONE_ISO_FIELD : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#TIMEZONE_ISO_LOCAL_FIELD>
pub const DateFormat_TIMEZONE_ISO_LOCAL_FIELD : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#TIMEZONE_LOCALIZED_GMT_OFFSET_FIELD>
pub const DateFormat_TIMEZONE_LOCALIZED_GMT_OFFSET_FIELD : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#TIMEZONE_RFC_FIELD>
pub const DateFormat_TIMEZONE_RFC_FIELD : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#TIMEZONE_SPECIAL_FIELD>
pub const DateFormat_TIMEZONE_SPECIAL_FIELD : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#WEEKDAY>
pub const DateFormat_WEEKDAY : String = "EEEE"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#WEEK_OF_MONTH_FIELD>
pub const DateFormat_WEEK_OF_MONTH_FIELD : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#WEEK_OF_YEAR_FIELD>
pub const DateFormat_WEEK_OF_YEAR_FIELD : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR>
pub const DateFormat_YEAR : String = "y"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_ABBR_MONTH>
pub const DateFormat_YEAR_ABBR_MONTH : String = "yMMM"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_ABBR_MONTH_DAY>
pub const DateFormat_YEAR_ABBR_MONTH_DAY : String = "yMMMd"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_ABBR_MONTH_WEEKDAY_DAY>
pub const DateFormat_YEAR_ABBR_MONTH_WEEKDAY_DAY : String = "yMMMEd"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_ABBR_QUARTER>
pub const DateFormat_YEAR_ABBR_QUARTER : String = "yQQQ"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_FIELD>
pub const DateFormat_YEAR_FIELD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_MONTH>
pub const DateFormat_YEAR_MONTH : String = "yMMMM"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_MONTH_DAY>
pub const DateFormat_YEAR_MONTH_DAY : String = "yMMMMd"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_MONTH_WEEKDAY_DAY>
pub const DateFormat_YEAR_MONTH_WEEKDAY_DAY : String = "yMMMMEEEEd"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_NAME_FIELD>
pub const DateFormat_YEAR_NAME_FIELD : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_NUM_MONTH>
pub const DateFormat_YEAR_NUM_MONTH : String = "yM"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_NUM_MONTH_DAY>
pub const DateFormat_YEAR_NUM_MONTH_DAY : String = "yMd"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_NUM_MONTH_WEEKDAY_DAY>
pub const DateFormat_YEAR_NUM_MONTH_WEEKDAY_DAY : String = "yMEd"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_QUARTER>
pub const DateFormat_YEAR_QUARTER : String = "yQQQQ"

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#YEAR_WOY_FIELD>
pub const DateFormat_YEAR_WOY_FIELD : Int32 = 18

///|
let f_date_format__calendar : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat", b"calendar", b"Landroid/icu/util/Calendar;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#calendar>
pub fn DateFormat::get_calendar(self : DateFormat) -> @AndroidIcuUtil.Calendar? {
  match f_date_format__calendar.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.Calendar::from_jobject(obj))
  }
}

///|
pub fn DateFormat::set_calendar_field(
  self : DateFormat,
  value : @AndroidIcuUtil.Calendar,
) -> Unit {
  f_date_format__calendar.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_date_format__number_format : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat", b"numberFormat", b"Landroid/icu/text/NumberFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#numberFormat>
pub fn DateFormat::get_number_format(self : DateFormat) -> NumberFormat? {
  match f_date_format__number_format.get_obj(self.0) {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
pub fn DateFormat::set_number_format_field(
  self : DateFormat,
  value : NumberFormat,
) -> Unit {
  f_date_format__number_format.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_date_format__available_locales : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getAvailableLocales", b"()[Ljava/util/Locale;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getAvailableLocales()>
pub fn DateFormat::available_locales() -> @JniRuntime.JObjectArray[
  @JavaUtil.Locale,
]? {
  let value = m_date_format__available_locales.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_date_format__calendar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getCalendar", b"()Landroid/icu/util/Calendar;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getCalendar()>
pub fn DateFormat::calendar(self : DateFormat) -> @AndroidIcuUtil.Calendar? {
  let value = m_date_format__calendar.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.Calendar::from_jobject(obj))
  }
}

///|
let m_date_format__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#clone()>
pub fn DateFormat::clone(self : DateFormat) -> @JavaLang.Object? {
  let value = m_date_format__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_date_format__date_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateInstance", b"()Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateInstance()>
pub fn DateFormat::date_instance() -> DateFormat? {
  let value = m_date_format__date_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__date_time_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateTimeInstance", b"()Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateTimeInstance()>
pub fn DateFormat::date_time_instance() -> DateFormat? {
  let value = m_date_format__date_time_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DateFormat::equals(
  self : DateFormat,
  obj : T,
) -> Bool {
  let value = m_date_format__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_date_format__format_calendar_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"format", b"(Landroid/icu/util/Calendar;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#format(android.icu.util.Calendar,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @AndroidIcuUtil.IsCalendar,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] DateFormat::format_calendar_string_buffer_field_position(
  self : DateFormat,
  arg0 : T0,
  arg1 : T1,
  arg2 : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_date_format__format_calendar_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = arg0.as_calendar().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__format_calendar_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_date_format__format_calendar_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_date_format__format_date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"format", b"(Ljava/util/Date;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#format(java.util.Date)>
pub fn[T : @JavaUtil.IsDate] DateFormat::format_date(
  self : DateFormat,
  date : T,
) -> String? {
  let value = m_date_format__format_date.invoke_string_obj(
    self.0,
    date.as_date().as_jobject(),
  )
  value
}

///|
let m_date_format__format_date_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"format", b"(Ljava/util/Date;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#format(java.util.Date,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaUtil.IsDate,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] DateFormat::format_date_string_buffer_field_position(
  self : DateFormat,
  date : T0,
  to_append_to : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_date_format__format_date_string_buffer_field_position.borrow_args(
    3,
  )
  let held0 = date.as_date().as_jobject()
  args.set_obj(0, held0)
  let held1 = to_append_to.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = field_position.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__format_date_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_date_format__format_date_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_date_format__format_string_buffer_field_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"format", b"(Ljava/lang/Object;Ljava/lang/StringBuffer;Ljava/text/FieldPosition;)Ljava/lang/StringBuffer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#format(java.lang.Object,%20java.lang.StringBuffer,%20java.text.FieldPosition)>
pub fn[
  T0 : @JavaLang.IsObject,
  T1 : @JavaLang.IsStringBuffer,
  T2 : @JavaText.IsFieldPosition,
] DateFormat::format_string_buffer_field_position(
  self : DateFormat,
  obj : T0,
  to_append_to : T1,
  field_position : T2,
) -> @JavaLang.StringBuffer? {
  let args = m_date_format__format_string_buffer_field_position.borrow_args(3)
  let held0 = obj.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = to_append_to.as_string_buffer().as_jobject()
  args.set_obj(1, held1)
  let held2 = field_position.as_field_position().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__format_string_buffer_field_position.invoke_obj(
    self.0,
    args,
  )
  m_date_format__format_string_buffer_field_position.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_date_format__get_boolean_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getBooleanAttribute", b"(Landroid/icu/text/DateFormat$BooleanAttribute;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getBooleanAttribute(android.icu.text.DateFormat.BooleanAttribute)>
pub fn[T : IsDateFormat_BooleanAttribute] DateFormat::get_boolean_attribute(
  self : DateFormat,
  key : T,
) -> Bool {
  let value = m_date_format__get_boolean_attribute.invoke_bool_obj(
    self.0,
    key.as_date_format_boolean_attribute().as_jobject(),
  )
  value
}

///|
let m_date_format__get_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getContext", b"(Landroid/icu/text/DisplayContext$Type;)Landroid/icu/text/DisplayContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getContext(android.icu.text.DisplayContext.Type)>
pub fn[T : IsDisplayContext_Type] DateFormat::get_context(
  self : DateFormat,
  type_ : T,
) -> DisplayContext? {
  let value = m_date_format__get_context.invoke_obj_obj(
    self.0,
    type_.as_display_context_type().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DisplayContext::from_jobject(obj))
  }
}

///|
let m_date_format__get_date_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateInstance", b"(I)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateInstance(int)>
pub fn DateFormat::get_date_instance(style : Int32) -> DateFormat? {
  let value = m_date_format__get_date_instance.invoke_static_obj_i32(style)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_date_instance_calendar_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateInstance", b"(Landroid/icu/util/Calendar;I)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateInstance(android.icu.util.Calendar,%20int)>
pub fn[T : @AndroidIcuUtil.IsCalendar] DateFormat::get_date_instance_calendar_int(
  cal : T,
  date_style : Int32,
) -> DateFormat? {
  let args = m_date_format__get_date_instance_calendar_int.borrow_args(2)
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, date_style)
  let value = m_date_format__get_date_instance_calendar_int.invoke_static_obj(
    args,
  )
  m_date_format__get_date_instance_calendar_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_date_instance_calendar_int_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateInstance", b"(Landroid/icu/util/Calendar;ILjava/util/Locale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateInstance(android.icu.util.Calendar,%20int,%20java.util.Locale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T2 : @JavaUtil.IsLocale] DateFormat::get_date_instance_calendar_int_locale(
  cal : T0,
  date_style : Int32,
  locale : T2,
) -> DateFormat? {
  let args = m_date_format__get_date_instance_calendar_int_locale.borrow_args(3)
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, date_style)
  let held2 = locale.as_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__get_date_instance_calendar_int_locale.invoke_static_obj(
    args,
  )
  m_date_format__get_date_instance_calendar_int_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_date_instance_calendar_int_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateInstance", b"(Landroid/icu/util/Calendar;ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateInstance(android.icu.util.Calendar,%20int,%20android.icu.util.ULocale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T2 : @AndroidIcuUtil.IsULocale] DateFormat::get_date_instance_calendar_int_u_locale(
  cal : T0,
  date_style : Int32,
  locale : T2,
) -> DateFormat? {
  let args = m_date_format__get_date_instance_calendar_int_u_locale.borrow_args(
    3,
  )
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, date_style)
  let held2 = locale.as_u_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__get_date_instance_calendar_int_u_locale.invoke_static_obj(
    args,
  )
  m_date_format__get_date_instance_calendar_int_u_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_date_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateInstance", b"(ILjava/util/Locale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateInstance(int,%20java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DateFormat::get_date_instance_locale(
  style : Int32,
  a_locale : T,
) -> DateFormat? {
  let args = m_date_format__get_date_instance_locale.borrow_args(2)
  args.set_i32(0, style)
  let held1 = a_locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_format__get_date_instance_locale.invoke_static_obj(args)
  m_date_format__get_date_instance_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_date_instance_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateInstance", b"(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateInstance(int,%20android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] DateFormat::get_date_instance_u_locale(
  style : Int32,
  locale : T,
) -> DateFormat? {
  let args = m_date_format__get_date_instance_u_locale.borrow_args(2)
  args.set_i32(0, style)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_format__get_date_instance_u_locale.invoke_static_obj(args)
  m_date_format__get_date_instance_u_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_date_time_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateTimeInstance", b"(II)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateTimeInstance(int,%20int)>
pub fn DateFormat::get_date_time_instance(
  date_style : Int32,
  time_style : Int32,
) -> DateFormat? {
  let args = m_date_format__get_date_time_instance.borrow_args(2)
  args.set_i32(0, date_style)
  args.set_i32(1, time_style)
  let value = m_date_format__get_date_time_instance.invoke_static_obj(args)
  m_date_format__get_date_time_instance.release_args()
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_date_time_instance_calendar_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateTimeInstance", b"(Landroid/icu/util/Calendar;II)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateTimeInstance(android.icu.util.Calendar,%20int,%20int)>
pub fn[T : @AndroidIcuUtil.IsCalendar] DateFormat::get_date_time_instance_calendar_int_int(
  cal : T,
  date_style : Int32,
  time_style : Int32,
) -> DateFormat? {
  let args = m_date_format__get_date_time_instance_calendar_int_int.borrow_args(
    3,
  )
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, date_style)
  args.set_i32(2, time_style)
  let value = m_date_format__get_date_time_instance_calendar_int_int.invoke_static_obj(
    args,
  )
  m_date_format__get_date_time_instance_calendar_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_date_time_instance_calendar_int_int_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateTimeInstance", b"(Landroid/icu/util/Calendar;IILjava/util/Locale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateTimeInstance(android.icu.util.Calendar,%20int,%20int,%20java.util.Locale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T3 : @JavaUtil.IsLocale] DateFormat::get_date_time_instance_calendar_int_int_locale(
  cal : T0,
  date_style : Int32,
  time_style : Int32,
  locale : T3,
) -> DateFormat? {
  let args = m_date_format__get_date_time_instance_calendar_int_int_locale.borrow_args(
    4,
  )
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, date_style)
  args.set_i32(2, time_style)
  let held3 = locale.as_locale().as_jobject()
  args.set_obj(3, held3)
  let value = m_date_format__get_date_time_instance_calendar_int_int_locale.invoke_static_obj(
    args,
  )
  m_date_format__get_date_time_instance_calendar_int_int_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_date_time_instance_calendar_int_int_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateTimeInstance", b"(Landroid/icu/util/Calendar;IILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateTimeInstance(android.icu.util.Calendar,%20int,%20int,%20android.icu.util.ULocale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T3 : @AndroidIcuUtil.IsULocale] DateFormat::get_date_time_instance_calendar_int_int_u_locale(
  cal : T0,
  date_style : Int32,
  time_style : Int32,
  locale : T3,
) -> DateFormat? {
  let args = m_date_format__get_date_time_instance_calendar_int_int_u_locale.borrow_args(
    4,
  )
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, date_style)
  args.set_i32(2, time_style)
  let held3 = locale.as_u_locale().as_jobject()
  args.set_obj(3, held3)
  let value = m_date_format__get_date_time_instance_calendar_int_int_u_locale.invoke_static_obj(
    args,
  )
  m_date_format__get_date_time_instance_calendar_int_int_u_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_date_time_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateTimeInstance", b"(IILjava/util/Locale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateTimeInstance(int,%20int,%20java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DateFormat::get_date_time_instance_locale(
  date_style : Int32,
  time_style : Int32,
  a_locale : T,
) -> DateFormat? {
  let args = m_date_format__get_date_time_instance_locale.borrow_args(3)
  args.set_i32(0, date_style)
  args.set_i32(1, time_style)
  let held2 = a_locale.as_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__get_date_time_instance_locale.invoke_static_obj(
    args,
  )
  m_date_format__get_date_time_instance_locale.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_date_time_instance_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getDateTimeInstance", b"(IILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getDateTimeInstance(int,%20int,%20android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] DateFormat::get_date_time_instance_u_locale(
  date_style : Int32,
  time_style : Int32,
  locale : T,
) -> DateFormat? {
  let args = m_date_format__get_date_time_instance_u_locale.borrow_args(3)
  args.set_i32(0, date_style)
  args.set_i32(1, time_style)
  let held2 = locale.as_u_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__get_date_time_instance_u_locale.invoke_static_obj(
    args,
  )
  m_date_format__get_date_time_instance_u_locale.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getInstance", b"(Landroid/icu/util/Calendar;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getInstance(android.icu.util.Calendar)>
pub fn[T : @AndroidIcuUtil.IsCalendar] DateFormat::get_instance(
  cal : T,
) -> DateFormat? {
  let value = m_date_format__get_instance.invoke_static_obj_obj(
    cal.as_calendar().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_instance_for_skeleton : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getInstanceForSkeleton", b"(Ljava/lang/String;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getInstanceForSkeleton(java.lang.String)>
pub fn DateFormat::get_instance_for_skeleton(skeleton : String) -> DateFormat? {
  let args = m_date_format__get_instance_for_skeleton.borrow_args(1)
  args.set_string(0, skeleton)
  let value = m_date_format__get_instance_for_skeleton.invoke_static_obj(args)
  args.drop_locals()
  m_date_format__get_instance_for_skeleton.release_args()
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_instance_for_skeleton_calendar_string_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getInstanceForSkeleton", b"(Landroid/icu/util/Calendar;Ljava/lang/String;Ljava/util/Locale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getInstanceForSkeleton(android.icu.util.Calendar,%20java.lang.String,%20java.util.Locale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T2 : @JavaUtil.IsLocale] DateFormat::get_instance_for_skeleton_calendar_string_locale(
  cal : T0,
  skeleton : String,
  locale : T2,
) -> DateFormat? {
  let args = m_date_format__get_instance_for_skeleton_calendar_string_locale.borrow_args(
    3,
  )
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, skeleton)
  let held2 = locale.as_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__get_instance_for_skeleton_calendar_string_locale.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_format__get_instance_for_skeleton_calendar_string_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_instance_for_skeleton_calendar_string_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getInstanceForSkeleton", b"(Landroid/icu/util/Calendar;Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getInstanceForSkeleton(android.icu.util.Calendar,%20java.lang.String,%20android.icu.util.ULocale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T2 : @AndroidIcuUtil.IsULocale] DateFormat::get_instance_for_skeleton_calendar_string_u_locale(
  cal : T0,
  skeleton : String,
  locale : T2,
) -> DateFormat? {
  let args = m_date_format__get_instance_for_skeleton_calendar_string_u_locale.borrow_args(
    3,
  )
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, skeleton)
  let held2 = locale.as_u_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__get_instance_for_skeleton_calendar_string_u_locale.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_format__get_instance_for_skeleton_calendar_string_u_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_instance_for_skeleton_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getInstanceForSkeleton", b"(Ljava/lang/String;Ljava/util/Locale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getInstanceForSkeleton(java.lang.String,%20java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DateFormat::get_instance_for_skeleton_locale(
  skeleton : String,
  locale : T,
) -> DateFormat? {
  let args = m_date_format__get_instance_for_skeleton_locale.borrow_args(2)
  args.set_string(0, skeleton)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_format__get_instance_for_skeleton_locale.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_format__get_instance_for_skeleton_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_instance_for_skeleton_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getInstanceForSkeleton", b"(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getInstanceForSkeleton(java.lang.String,%20android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] DateFormat::get_instance_for_skeleton_u_locale(
  skeleton : String,
  locale : T,
) -> DateFormat? {
  let args = m_date_format__get_instance_for_skeleton_u_locale.borrow_args(2)
  args.set_string(0, skeleton)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_format__get_instance_for_skeleton_u_locale.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_format__get_instance_for_skeleton_u_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getInstance", b"(Landroid/icu/util/Calendar;Ljava/util/Locale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getInstance(android.icu.util.Calendar,%20java.util.Locale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T1 : @JavaUtil.IsLocale] DateFormat::get_instance_locale(
  cal : T0,
  locale : T1,
) -> DateFormat? {
  let args = m_date_format__get_instance_locale.borrow_args(2)
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_format__get_instance_locale.invoke_static_obj(args)
  m_date_format__get_instance_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_instance_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getInstance", b"(Landroid/icu/util/Calendar;Landroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getInstance(android.icu.util.Calendar,%20android.icu.util.ULocale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T1 : @AndroidIcuUtil.IsULocale] DateFormat::get_instance_u_locale(
  cal : T0,
  locale : T1,
) -> DateFormat? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_date_format__get_instance_u_locale.borrow_args(2)
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_format__get_instance_u_locale.invoke_static_obj(args)
  m_date_format__get_instance_u_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
pub fn DateFormat::get_instance_u_locale_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_date_format__get_pattern_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getPatternInstance", b"(Ljava/lang/String;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getPatternInstance(java.lang.String)>
pub fn DateFormat::get_pattern_instance(skeleton : String) -> DateFormat? {
  let args = m_date_format__get_pattern_instance.borrow_args(1)
  args.set_string(0, skeleton)
  let value = m_date_format__get_pattern_instance.invoke_static_obj(args)
  args.drop_locals()
  m_date_format__get_pattern_instance.release_args()
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_pattern_instance_calendar_string_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getPatternInstance", b"(Landroid/icu/util/Calendar;Ljava/lang/String;Ljava/util/Locale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getPatternInstance(android.icu.util.Calendar,%20java.lang.String,%20java.util.Locale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T2 : @JavaUtil.IsLocale] DateFormat::get_pattern_instance_calendar_string_locale(
  cal : T0,
  skeleton : String,
  locale : T2,
) -> DateFormat? {
  let args = m_date_format__get_pattern_instance_calendar_string_locale.borrow_args(
    3,
  )
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, skeleton)
  let held2 = locale.as_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__get_pattern_instance_calendar_string_locale.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_format__get_pattern_instance_calendar_string_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_pattern_instance_calendar_string_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getPatternInstance", b"(Landroid/icu/util/Calendar;Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getPatternInstance(android.icu.util.Calendar,%20java.lang.String,%20android.icu.util.ULocale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T2 : @AndroidIcuUtil.IsULocale] DateFormat::get_pattern_instance_calendar_string_u_locale(
  cal : T0,
  skeleton : String,
  locale : T2,
) -> DateFormat? {
  let args = m_date_format__get_pattern_instance_calendar_string_u_locale.borrow_args(
    3,
  )
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, skeleton)
  let held2 = locale.as_u_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__get_pattern_instance_calendar_string_u_locale.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_format__get_pattern_instance_calendar_string_u_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_pattern_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getPatternInstance", b"(Ljava/lang/String;Ljava/util/Locale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getPatternInstance(java.lang.String,%20java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DateFormat::get_pattern_instance_locale(
  skeleton : String,
  locale : T,
) -> DateFormat? {
  let args = m_date_format__get_pattern_instance_locale.borrow_args(2)
  args.set_string(0, skeleton)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_format__get_pattern_instance_locale.invoke_static_obj(args)
  args.drop_locals()
  m_date_format__get_pattern_instance_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_pattern_instance_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getPatternInstance", b"(Ljava/lang/String;Landroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getPatternInstance(java.lang.String,%20android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] DateFormat::get_pattern_instance_u_locale(
  skeleton : String,
  locale : T,
) -> DateFormat? {
  let args = m_date_format__get_pattern_instance_u_locale.borrow_args(2)
  args.set_string(0, skeleton)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_format__get_pattern_instance_u_locale.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_format__get_pattern_instance_u_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_time_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getTimeInstance", b"(I)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getTimeInstance(int)>
pub fn DateFormat::get_time_instance(style : Int32) -> DateFormat? {
  let value = m_date_format__get_time_instance.invoke_static_obj_i32(style)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_time_instance_calendar_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getTimeInstance", b"(Landroid/icu/util/Calendar;I)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getTimeInstance(android.icu.util.Calendar,%20int)>
pub fn[T : @AndroidIcuUtil.IsCalendar] DateFormat::get_time_instance_calendar_int(
  cal : T,
  time_style : Int32,
) -> DateFormat? {
  let args = m_date_format__get_time_instance_calendar_int.borrow_args(2)
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, time_style)
  let value = m_date_format__get_time_instance_calendar_int.invoke_static_obj(
    args,
  )
  m_date_format__get_time_instance_calendar_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_time_instance_calendar_int_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getTimeInstance", b"(Landroid/icu/util/Calendar;ILjava/util/Locale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getTimeInstance(android.icu.util.Calendar,%20int,%20java.util.Locale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T2 : @JavaUtil.IsLocale] DateFormat::get_time_instance_calendar_int_locale(
  cal : T0,
  time_style : Int32,
  locale : T2,
) -> DateFormat? {
  let args = m_date_format__get_time_instance_calendar_int_locale.borrow_args(3)
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, time_style)
  let held2 = locale.as_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__get_time_instance_calendar_int_locale.invoke_static_obj(
    args,
  )
  m_date_format__get_time_instance_calendar_int_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_time_instance_calendar_int_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getTimeInstance", b"(Landroid/icu/util/Calendar;ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getTimeInstance(android.icu.util.Calendar,%20int,%20android.icu.util.ULocale)>
pub fn[T0 : @AndroidIcuUtil.IsCalendar, T2 : @AndroidIcuUtil.IsULocale] DateFormat::get_time_instance_calendar_int_u_locale(
  cal : T0,
  time_style : Int32,
  locale : T2,
) -> DateFormat? {
  let args = m_date_format__get_time_instance_calendar_int_u_locale.borrow_args(
    3,
  )
  let held0 = cal.as_calendar().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, time_style)
  let held2 = locale.as_u_locale().as_jobject()
  args.set_obj(2, held2)
  let value = m_date_format__get_time_instance_calendar_int_u_locale.invoke_static_obj(
    args,
  )
  m_date_format__get_time_instance_calendar_int_u_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_time_instance_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getTimeInstance", b"(ILjava/util/Locale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getTimeInstance(int,%20java.util.Locale)>
pub fn[T : @JavaUtil.IsLocale] DateFormat::get_time_instance_locale(
  style : Int32,
  a_locale : T,
) -> DateFormat? {
  let args = m_date_format__get_time_instance_locale.borrow_args(2)
  args.set_i32(0, style)
  let held1 = a_locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_format__get_time_instance_locale.invoke_static_obj(args)
  m_date_format__get_time_instance_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__get_time_instance_u_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getTimeInstance", b"(ILandroid/icu/util/ULocale;)Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getTimeInstance(int,%20android.icu.util.ULocale)>
pub fn[T : @AndroidIcuUtil.IsULocale] DateFormat::get_time_instance_u_locale(
  style : Int32,
  locale : T,
) -> DateFormat? {
  let args = m_date_format__get_time_instance_u_locale.borrow_args(2)
  args.set_i32(0, style)
  let held1 = locale.as_u_locale().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_format__get_time_instance_u_locale.invoke_static_obj(args)
  m_date_format__get_time_instance_u_locale.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#hashCode()>
pub fn DateFormat::hash_code(self : DateFormat) -> Int32 {
  let value = m_date_format__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_date_format__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getInstance", b"()Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getInstance()>
pub fn DateFormat::instance() -> DateFormat? {
  let value = m_date_format__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__is_calendar_lenient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"isCalendarLenient", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#isCalendarLenient()>
pub fn DateFormat::is_calendar_lenient(self : DateFormat) -> Bool {
  let value = m_date_format__is_calendar_lenient.invoke_bool_0(self.0)
  value
}

///|
let m_date_format__is_lenient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"isLenient", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#isLenient()>
pub fn DateFormat::is_lenient(self : DateFormat) -> Bool {
  let value = m_date_format__is_lenient.invoke_bool_0(self.0)
  value
}

///|
let m_date_format__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#DateFormat()>
pub fn DateFormat::new() -> DateFormat {
  let made = m_date_format__new.invoke_new_0()
  match made {
    Some(obj) => DateFormat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateFormat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date_format__number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getNumberFormat", b"()Landroid/icu/text/NumberFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getNumberFormat()>
pub fn DateFormat::number_format(self : DateFormat) -> NumberFormat? {
  let value = m_date_format__number_format.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NumberFormat::from_jobject(obj))
  }
}

///|
let m_date_format__parse : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"parse", b"(Ljava/lang/String;)Ljava/util/Date;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#parse(java.lang.String)>
pub fn DateFormat::parse(
  self : DateFormat,
  text : String,
) -> @JavaUtil.Date? raise @JniRuntime.JniError {
  let args = m_date_format__parse.borrow_args(1)
  args.set_string(0, text)
  let value = m_date_format__parse.invoke_obj(self.0, args)
  args.drop_locals()
  m_date_format__parse.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Date::from_jobject(obj))
  }
}

///|
let m_date_format__parse_calendar_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"parse", b"(Ljava/lang/String;Landroid/icu/util/Calendar;Ljava/text/ParsePosition;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#parse(java.lang.String,%20android.icu.util.Calendar,%20java.text.ParsePosition)>
pub fn[T1 : @AndroidIcuUtil.IsCalendar, T2 : @JavaText.IsParsePosition] DateFormat::parse_calendar_parse_position(
  self : DateFormat,
  arg0 : String,
  arg1 : T1,
  arg2 : T2,
) -> Unit {
  let args = m_date_format__parse_calendar_parse_position.borrow_args(3)
  args.set_string(0, arg0)
  let held1 = arg1.as_calendar().as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_parse_position().as_jobject()
  args.set_obj(2, held2)
  m_date_format__parse_calendar_parse_position.invoke_void(self.0, args)
  args.drop_locals()
  m_date_format__parse_calendar_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_date_format__parse_object_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"parseObject", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#parseObject(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] DateFormat::parse_object_parse_position(
  self : DateFormat,
  source : String,
  pos : T,
) -> @JavaLang.Object? {
  let args = m_date_format__parse_object_parse_position.borrow_args(2)
  args.set_string(0, source)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_format__parse_object_parse_position.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_date_format__parse_object_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_date_format__parse_parse_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"parse", b"(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Date;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#parse(java.lang.String,%20java.text.ParsePosition)>
pub fn[T : @JavaText.IsParsePosition] DateFormat::parse_parse_position(
  self : DateFormat,
  text : String,
  pos : T,
) -> @JavaUtil.Date? {
  let args = m_date_format__parse_parse_position.borrow_args(2)
  args.set_string(0, text)
  let held1 = pos.as_parse_position().as_jobject()
  args.set_obj(1, held1)
  let value = m_date_format__parse_parse_position.invoke_obj(self.0, args)
  args.drop_locals()
  m_date_format__parse_parse_position.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Date::from_jobject(obj))
  }
}

///|
let m_date_format__set_boolean_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"setBooleanAttribute", b"(Landroid/icu/text/DateFormat$BooleanAttribute;Z)Landroid/icu/text/DateFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#setBooleanAttribute(android.icu.text.DateFormat.BooleanAttribute,%20boolean)>
pub fn[T : IsDateFormat_BooleanAttribute] DateFormat::set_boolean_attribute(
  self : DateFormat,
  key : T,
  value : Bool,
) -> DateFormat? {
  let args = m_date_format__set_boolean_attribute.borrow_args(2)
  let held0 = key.as_date_format_boolean_attribute().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, value)
  let value = m_date_format__set_boolean_attribute.invoke_obj(self.0, args)
  m_date_format__set_boolean_attribute.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__set_calendar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"setCalendar", b"(Landroid/icu/util/Calendar;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#setCalendar(android.icu.util.Calendar)>
pub fn[T : @AndroidIcuUtil.IsCalendar] DateFormat::set_calendar(
  self : DateFormat,
  new_calendar : T,
) -> Unit {
  m_date_format__set_calendar.invoke_void_obj(
    self.0,
    new_calendar.as_calendar().as_jobject(),
  )
}

///|
let m_date_format__set_calendar_lenient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"setCalendarLenient", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#setCalendarLenient(boolean)>
pub fn DateFormat::set_calendar_lenient(
  self : DateFormat,
  lenient : Bool,
) -> Unit {
  m_date_format__set_calendar_lenient.invoke_void_bool(self.0, lenient)
}

///|
let m_date_format__set_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"setContext", b"(Landroid/icu/text/DisplayContext;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#setContext(android.icu.text.DisplayContext)>
pub fn[T : IsDisplayContext] DateFormat::set_context(
  self : DateFormat,
  context : T,
) -> Unit {
  m_date_format__set_context.invoke_void_obj(
    self.0,
    context.as_display_context().as_jobject(),
  )
}

///|
let m_date_format__set_lenient : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"setLenient", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#setLenient(boolean)>
pub fn DateFormat::set_lenient(self : DateFormat, lenient : Bool) -> Unit {
  m_date_format__set_lenient.invoke_void_bool(self.0, lenient)
}

///|
let m_date_format__set_number_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"setNumberFormat", b"(Landroid/icu/text/NumberFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#setNumberFormat(android.icu.text.NumberFormat)>
pub fn[T : IsNumberFormat] DateFormat::set_number_format(
  self : DateFormat,
  new_number_format : T,
) -> Unit {
  m_date_format__set_number_format.invoke_void_obj(
    self.0,
    new_number_format.as_number_format().as_jobject(),
  )
}

///|
let m_date_format__set_time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"setTimeZone", b"(Landroid/icu/util/TimeZone;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#setTimeZone(android.icu.util.TimeZone)>
pub fn[T : @AndroidIcuUtil.IsTimeZone] DateFormat::set_time_zone(
  self : DateFormat,
  zone : T,
) -> Unit {
  m_date_format__set_time_zone.invoke_void_obj(
    self.0,
    zone.as_time_zone().as_jobject(),
  )
}

///|
let m_date_format__time_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getTimeInstance", b"()Landroid/icu/text/DateFormat;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getTimeInstance()>
pub fn DateFormat::time_instance() -> DateFormat? {
  let value = m_date_format__time_instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(DateFormat::from_jobject(obj))
  }
}

///|
let m_date_format__time_zone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat", b"getTimeZone", b"()Landroid/icu/util/TimeZone;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat#getTimeZone()>
pub fn DateFormat::time_zone(self : DateFormat) -> @AndroidIcuUtil.TimeZone? {
  let value = m_date_format__time_zone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.TimeZone::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DateFormat::cast(obj : T) -> DateFormat? {
  @JniRuntime.cast(obj.as_jobject())
}
