///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit>
/// java: android.icu.text.RelativeDateTimeFormatter$RelativeDateTimeUnit
pub struct RelativeDateTimeFormatter_RelativeDateTimeUnit(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_RelativeDateTimeUnit with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_RelativeDateTimeUnit with fn from_jobject(
  obj,
) {
  RelativeDateTimeFormatter_RelativeDateTimeUnit(obj)
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_RelativeDateTimeUnit with fn static_class_name() {
  Some(b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit")
}

///|
pub impl Eq for RelativeDateTimeFormatter_RelativeDateTimeUnit with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RelativeDateTimeFormatter_RelativeDateTimeUnit with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RelativeDateTimeFormatter_RelativeDateTimeUnit with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RelativeDateTimeFormatter_RelativeDateTimeUnit with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RelativeDateTimeFormatter_RelativeDateTimeUnit with Eq::{
  equal,
  not_equal,
}

///|
pub extend RelativeDateTimeFormatter_RelativeDateTimeUnit with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RelativeDateTimeFormatter_RelativeDateTimeUnit with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RelativeDateTimeFormatter_RelativeDateTimeUnit with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RelativeDateTimeFormatter_RelativeDateTimeUnit",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RelativeDateTimeFormatter_RelativeDateTimeUnit with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRelativeDateTimeFormatter_RelativeDateTimeUnit {
  fn as_relative_date_time_formatter_relative_date_time_unit(Self) -> RelativeDateTimeFormatter_RelativeDateTimeUnit
}

///|
pub impl IsRelativeDateTimeFormatter_RelativeDateTimeUnit for RelativeDateTimeFormatter_RelativeDateTimeUnit with fn as_relative_date_time_formatter_relative_date_time_unit(
  self,
) {
  self
}

///|
pub extend RelativeDateTimeFormatter_RelativeDateTimeUnit with IsRelativeDateTimeFormatter_RelativeDateTimeUnit::{
  as_relative_date_time_formatter_relative_date_time_unit,
}

///|
pub impl @JavaIo.IsSerializable for RelativeDateTimeFormatter_RelativeDateTimeUnit with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_RelativeDateTimeUnit with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for RelativeDateTimeFormatter_RelativeDateTimeUnit with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_RelativeDateTimeUnit with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for RelativeDateTimeFormatter_RelativeDateTimeUnit with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_RelativeDateTimeUnit with @JavaLang.IsEnum::{
  as_enum,
}

///|
pub impl @JavaLang.IsObject for RelativeDateTimeFormatter_RelativeDateTimeUnit with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_RelativeDateTimeUnit with @JavaLang.IsObject::{
  as_object,
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__day : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"DAY", b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#DAY>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_day() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__day.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::day_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__friday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"FRIDAY",
  b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#FRIDAY>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_friday() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__friday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::friday_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__hour : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"HOUR", b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#HOUR>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_hour() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__hour.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::hour_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__minute : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"MINUTE",
  b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#MINUTE>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_minute() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__minute.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::minute_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__monday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"MONDAY",
  b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#MONDAY>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_monday() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__monday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::monday_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__month : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"MONTH", b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#MONTH>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_month() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__month.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::month_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__quarter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"QUARTER",
  b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#QUARTER>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_quarter() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__quarter.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::quarter_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__saturday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"SATURDAY",
  b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#SATURDAY>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_saturday() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__saturday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::saturday_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__second : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"SECOND",
  b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#SECOND>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_second() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__second.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::second_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__sunday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"SUNDAY",
  b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#SUNDAY>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_sunday() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__sunday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::sunday_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__thursday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"THURSDAY",
  b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#THURSDAY>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_thursday() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__thursday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::thursday_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__tuesday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"TUESDAY",
  b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#TUESDAY>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_tuesday() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__tuesday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::tuesday_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__wednesday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"WEDNESDAY",
  b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#WEDNESDAY>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_wednesday() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__wednesday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::wednesday_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__week : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"WEEK", b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#WEEK>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_week() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__week.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::week_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_relative_date_time_unit__year : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"YEAR", b"Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#YEAR>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::get_year() -> RelativeDateTimeFormatter_RelativeDateTimeUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match
    f_relative_date_time_formatter_relative_date_time_unit__year.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::year_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_relative_date_time_formatter_relative_date_time_unit__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"valueOf",
  b"(Ljava/lang/String;)Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#valueOf(java.lang.String)>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::value_of(
  name : String,
) -> RelativeDateTimeFormatter_RelativeDateTimeUnit? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_relative_date_time_formatter_relative_date_time_unit__value_of.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_relative_date_time_formatter_relative_date_time_unit__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_relative_date_time_formatter_relative_date_time_unit__value_of.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(RelativeDateTimeFormatter_RelativeDateTimeUnit::from_jobject(obj))
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::value_of_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_relative_date_time_formatter_relative_date_time_unit__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit", b"values",
  b"()[Landroid/icu/text/RelativeDateTimeFormatter$RelativeDateTimeUnit;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.RelativeDateTimeUnit#values()>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::values() -> @JniRuntime.JObjectArray[
  RelativeDateTimeFormatter_RelativeDateTimeUnit,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_relative_date_time_formatter_relative_date_time_unit__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::values_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] RelativeDateTimeFormatter_RelativeDateTimeUnit::cast(
  obj : T,
) -> RelativeDateTimeFormatter_RelativeDateTimeUnit? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::name(
  self : RelativeDateTimeFormatter_RelativeDateTimeUnit,
) -> String {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeDateTimeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::ordinal(
  self : RelativeDateTimeFormatter_RelativeDateTimeUnit,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeDateTimeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::to_string_(
  self : RelativeDateTimeFormatter_RelativeDateTimeUnit,
) -> String {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeDateTimeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RelativeDateTimeFormatter_RelativeDateTimeUnit::equals(
  self : RelativeDateTimeFormatter_RelativeDateTimeUnit,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeDateTimeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::hash_code(
  self : RelativeDateTimeFormatter_RelativeDateTimeUnit,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeDateTimeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::clone(
  self : RelativeDateTimeFormatter_RelativeDateTimeUnit,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeDateTimeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsRelativeDateTimeFormatter_RelativeDateTimeUnit] RelativeDateTimeFormatter_RelativeDateTimeUnit::compare_to(
  self : RelativeDateTimeFormatter_RelativeDateTimeUnit,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeDateTimeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_relative_date_time_formatter_relative_date_time_unit())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::declaring_class(
  self : RelativeDateTimeFormatter_RelativeDateTimeUnit,
) -> @JavaLang.Class[RelativeDateTimeFormatter_RelativeDateTimeUnit] {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeDateTimeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn RelativeDateTimeFormatter_RelativeDateTimeUnit::finalize(
  self : RelativeDateTimeFormatter_RelativeDateTimeUnit,
) -> Unit {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_RelativeDateTimeUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
