///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field>
/// java: android.icu.text.DateFormat$Field
pub struct DateFormat_Field(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateFormat_Field with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateFormat_Field with fn from_jobject(obj) {
  DateFormat_Field(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateFormat_Field with fn static_class_name() {
  Some(b"android/icu/text/DateFormat$Field")
}

///|
pub impl Eq for DateFormat_Field with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateFormat_Field with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateFormat_Field with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateFormat_Field with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateFormat_Field with Eq::{equal, not_equal}

///|
pub extend DateFormat_Field with Hash::{hash_combine, hash}

///|
pub extend DateFormat_Field with Show::{output, to_string}

///|
pub impl @debug.Debug for DateFormat_Field with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DateFormat_Field",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DateFormat_Field with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateFormat_Field {
  fn as_date_format_field(Self) -> DateFormat_Field
}

///|
pub impl IsDateFormat_Field for DateFormat_Field with fn as_date_format_field(
  self,
) {
  self
}

///|
pub extend DateFormat_Field with IsDateFormat_Field::{as_date_format_field}

///|
pub impl @JavaIo.IsSerializable for DateFormat_Field with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DateFormat_Field with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for DateFormat_Field with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateFormat_Field with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaText.IsAttributedCharacterIterator_Attribute for DateFormat_Field with fn as_attributed_character_iterator_attribute(
  self,
) {
  @JavaText.AttributedCharacterIterator_Attribute::from_jobject(self.0)
}

///|
pub extend DateFormat_Field with @JavaText.IsAttributedCharacterIterator_Attribute::{
  as_attributed_character_iterator_attribute,
}

///|
pub impl @JavaText.IsFormat_Field for DateFormat_Field with fn as_format_field(
  self,
) {
  @JavaText.Format_Field::from_jobject(self.0)
}

///|
pub extend DateFormat_Field with @JavaText.IsFormat_Field::{as_format_field}

///|
let f_date_format_field__am_pm : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"AM_PM", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#AM_PM>
pub fn DateFormat_Field::get_am_pm() -> DateFormat_Field? {
  match f_date_format_field__am_pm.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__am_pm_midnight_noon : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"AM_PM_MIDNIGHT_NOON", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#AM_PM_MIDNIGHT_NOON>
pub fn DateFormat_Field::get_am_pm_midnight_noon() -> DateFormat_Field? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_date_format_field__am_pm_midnight_noon.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
pub fn DateFormat_Field::am_pm_midnight_noon_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_date_format_field__day_of_month : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"DAY_OF_MONTH", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#DAY_OF_MONTH>
pub fn DateFormat_Field::get_day_of_month() -> DateFormat_Field? {
  match f_date_format_field__day_of_month.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__day_of_week : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"DAY_OF_WEEK", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#DAY_OF_WEEK>
pub fn DateFormat_Field::get_day_of_week() -> DateFormat_Field? {
  match f_date_format_field__day_of_week.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__day_of_week_in_month : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"DAY_OF_WEEK_IN_MONTH", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#DAY_OF_WEEK_IN_MONTH>
pub fn DateFormat_Field::get_day_of_week_in_month() -> DateFormat_Field? {
  match f_date_format_field__day_of_week_in_month.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__day_of_year : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"DAY_OF_YEAR", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#DAY_OF_YEAR>
pub fn DateFormat_Field::get_day_of_year() -> DateFormat_Field? {
  match f_date_format_field__day_of_year.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__dow_local : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"DOW_LOCAL", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#DOW_LOCAL>
pub fn DateFormat_Field::get_dow_local() -> DateFormat_Field? {
  match f_date_format_field__dow_local.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__era : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"ERA", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#ERA>
pub fn DateFormat_Field::get_era() -> DateFormat_Field? {
  match f_date_format_field__era.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__extended_year : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"EXTENDED_YEAR", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#EXTENDED_YEAR>
pub fn DateFormat_Field::get_extended_year() -> DateFormat_Field? {
  match f_date_format_field__extended_year.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__flexible_day_period : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"FLEXIBLE_DAY_PERIOD", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#FLEXIBLE_DAY_PERIOD>
pub fn DateFormat_Field::get_flexible_day_period() -> DateFormat_Field? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_date_format_field__flexible_day_period.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
pub fn DateFormat_Field::flexible_day_period_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_date_format_field__hour0 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"HOUR0", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#HOUR0>
pub fn DateFormat_Field::get_hour0() -> DateFormat_Field? {
  match f_date_format_field__hour0.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__hour1 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"HOUR1", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#HOUR1>
pub fn DateFormat_Field::get_hour1() -> DateFormat_Field? {
  match f_date_format_field__hour1.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__hour_of_day0 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"HOUR_OF_DAY0", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#HOUR_OF_DAY0>
pub fn DateFormat_Field::get_hour_of_day0() -> DateFormat_Field? {
  match f_date_format_field__hour_of_day0.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__hour_of_day1 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"HOUR_OF_DAY1", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#HOUR_OF_DAY1>
pub fn DateFormat_Field::get_hour_of_day1() -> DateFormat_Field? {
  match f_date_format_field__hour_of_day1.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__julian_day : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"JULIAN_DAY", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#JULIAN_DAY>
pub fn DateFormat_Field::get_julian_day() -> DateFormat_Field? {
  match f_date_format_field__julian_day.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__millisecond : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"MILLISECOND", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#MILLISECOND>
pub fn DateFormat_Field::get_millisecond() -> DateFormat_Field? {
  match f_date_format_field__millisecond.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__milliseconds_in_day : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"MILLISECONDS_IN_DAY", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#MILLISECONDS_IN_DAY>
pub fn DateFormat_Field::get_milliseconds_in_day() -> DateFormat_Field? {
  match f_date_format_field__milliseconds_in_day.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__minute : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"MINUTE", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#MINUTE>
pub fn DateFormat_Field::get_minute() -> DateFormat_Field? {
  match f_date_format_field__minute.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__month : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"MONTH", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#MONTH>
pub fn DateFormat_Field::get_month() -> DateFormat_Field? {
  match f_date_format_field__month.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__quarter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"QUARTER", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#QUARTER>
pub fn DateFormat_Field::get_quarter() -> DateFormat_Field? {
  match f_date_format_field__quarter.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__second : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"SECOND", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#SECOND>
pub fn DateFormat_Field::get_second() -> DateFormat_Field? {
  match f_date_format_field__second.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__time_zone : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"TIME_ZONE", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#TIME_ZONE>
pub fn DateFormat_Field::get_time_zone() -> DateFormat_Field? {
  match f_date_format_field__time_zone.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__week_of_month : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"WEEK_OF_MONTH", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#WEEK_OF_MONTH>
pub fn DateFormat_Field::get_week_of_month() -> DateFormat_Field? {
  match f_date_format_field__week_of_month.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__week_of_year : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"WEEK_OF_YEAR", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#WEEK_OF_YEAR>
pub fn DateFormat_Field::get_week_of_year() -> DateFormat_Field? {
  match f_date_format_field__week_of_year.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__year : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"YEAR", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#YEAR>
pub fn DateFormat_Field::get_year() -> DateFormat_Field? {
  match f_date_format_field__year.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let f_date_format_field__year_woy : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$Field", b"YEAR_WOY", b"Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#YEAR_WOY>
pub fn DateFormat_Field::get_year_woy() -> DateFormat_Field? {
  match f_date_format_field__year_woy.get_static_obj() {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let m_date_format_field__calendar_field : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat$Field", b"getCalendarField", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#getCalendarField()>
pub fn DateFormat_Field::calendar_field(self : DateFormat_Field) -> Int32 {
  let value = m_date_format_field__calendar_field.invoke_i32_0(self.0)
  value
}

///|
let m_date_format_field__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat$Field", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#Field(java.lang.String,%20int)>
pub fn DateFormat_Field::new(
  name : String,
  calendar_field : Int32,
) -> DateFormat_Field {
  let args = m_date_format_field__new.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, calendar_field)
  let made = m_date_format_field__new.invoke_new(args)
  args.drop_locals()
  m_date_format_field__new.release_args()
  match made {
    Some(obj) => DateFormat_Field::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DateFormat_Field::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_date_format_field__of_calendar_field : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat$Field", b"ofCalendarField", b"(I)Landroid/icu/text/DateFormat$Field;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#ofCalendarField(int)>
pub fn DateFormat_Field::of_calendar_field(
  calendar_field : Int32,
) -> DateFormat_Field? {
  let value = m_date_format_field__of_calendar_field.invoke_static_obj_i32(
    calendar_field,
  )
  match value {
    None => None
    Some(obj) => Some(DateFormat_Field::from_jobject(obj))
  }
}

///|
let m_date_format_field__read_resolve : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat$Field", b"readResolve", b"()Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.Field#readResolve()>
pub fn DateFormat_Field::read_resolve(
  self : DateFormat_Field,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_date_format_field__read_resolve.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DateFormat_Field::cast(
  obj : T,
) -> DateFormat_Field? {
  @JniRuntime.cast(obj.as_jobject())
}
