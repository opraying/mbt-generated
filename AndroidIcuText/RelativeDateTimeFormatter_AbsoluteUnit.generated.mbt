///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit>
/// java: android.icu.text.RelativeDateTimeFormatter$AbsoluteUnit
pub struct RelativeDateTimeFormatter_AbsoluteUnit(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_AbsoluteUnit with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_AbsoluteUnit with fn from_jobject(
  obj,
) {
  RelativeDateTimeFormatter_AbsoluteUnit(obj)
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_AbsoluteUnit with fn static_class_name() {
  Some(b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit")
}

///|
pub impl Eq for RelativeDateTimeFormatter_AbsoluteUnit with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RelativeDateTimeFormatter_AbsoluteUnit with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RelativeDateTimeFormatter_AbsoluteUnit with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RelativeDateTimeFormatter_AbsoluteUnit with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RelativeDateTimeFormatter_AbsoluteUnit with Eq::{equal, not_equal}

///|
pub extend RelativeDateTimeFormatter_AbsoluteUnit with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RelativeDateTimeFormatter_AbsoluteUnit with Show::{output, to_string}

///|
pub impl @debug.Debug for RelativeDateTimeFormatter_AbsoluteUnit with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RelativeDateTimeFormatter_AbsoluteUnit",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RelativeDateTimeFormatter_AbsoluteUnit with @debug.Debug::{to_repr}

///|
pub(open) trait IsRelativeDateTimeFormatter_AbsoluteUnit {
  fn as_relative_date_time_formatter_absolute_unit(Self) -> RelativeDateTimeFormatter_AbsoluteUnit
}

///|
pub impl IsRelativeDateTimeFormatter_AbsoluteUnit for RelativeDateTimeFormatter_AbsoluteUnit with fn as_relative_date_time_formatter_absolute_unit(
  self,
) {
  self
}

///|
pub extend RelativeDateTimeFormatter_AbsoluteUnit with IsRelativeDateTimeFormatter_AbsoluteUnit::{
  as_relative_date_time_formatter_absolute_unit,
}

///|
pub impl @JavaIo.IsSerializable for RelativeDateTimeFormatter_AbsoluteUnit with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_AbsoluteUnit with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for RelativeDateTimeFormatter_AbsoluteUnit with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_AbsoluteUnit with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for RelativeDateTimeFormatter_AbsoluteUnit with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_AbsoluteUnit with @JavaLang.IsEnum::{
  as_enum,
}

///|
pub impl @JavaLang.IsObject for RelativeDateTimeFormatter_AbsoluteUnit with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_AbsoluteUnit with @JavaLang.IsObject::{
  as_object,
}

///|
let f_relative_date_time_formatter_absolute_unit__day : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"DAY", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#DAY>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_day() -> RelativeDateTimeFormatter_AbsoluteUnit {
  match f_relative_date_time_formatter_absolute_unit__day.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_absolute_unit__friday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"FRIDAY", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#FRIDAY>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_friday() -> RelativeDateTimeFormatter_AbsoluteUnit {
  match f_relative_date_time_formatter_absolute_unit__friday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_absolute_unit__hour : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"HOUR", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#HOUR>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_hour() -> RelativeDateTimeFormatter_AbsoluteUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_relative_date_time_formatter_absolute_unit__hour.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_AbsoluteUnit::hour_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_relative_date_time_formatter_absolute_unit__minute : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"MINUTE", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#MINUTE>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_minute() -> RelativeDateTimeFormatter_AbsoluteUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_relative_date_time_formatter_absolute_unit__minute.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_AbsoluteUnit::minute_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let f_relative_date_time_formatter_absolute_unit__monday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"MONDAY", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#MONDAY>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_monday() -> RelativeDateTimeFormatter_AbsoluteUnit {
  match f_relative_date_time_formatter_absolute_unit__monday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_absolute_unit__month : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"MONTH", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#MONTH>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_month() -> RelativeDateTimeFormatter_AbsoluteUnit {
  match f_relative_date_time_formatter_absolute_unit__month.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_absolute_unit__now : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"NOW", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#NOW>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_now() -> RelativeDateTimeFormatter_AbsoluteUnit {
  match f_relative_date_time_formatter_absolute_unit__now.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_absolute_unit__quarter : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"QUARTER", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#QUARTER>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_quarter() -> RelativeDateTimeFormatter_AbsoluteUnit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_relative_date_time_formatter_absolute_unit__quarter.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
pub fn RelativeDateTimeFormatter_AbsoluteUnit::quarter_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_relative_date_time_formatter_absolute_unit__saturday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"SATURDAY", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#SATURDAY>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_saturday() -> RelativeDateTimeFormatter_AbsoluteUnit {
  match
    f_relative_date_time_formatter_absolute_unit__saturday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_absolute_unit__sunday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"SUNDAY", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#SUNDAY>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_sunday() -> RelativeDateTimeFormatter_AbsoluteUnit {
  match f_relative_date_time_formatter_absolute_unit__sunday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_absolute_unit__thursday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"THURSDAY", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#THURSDAY>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_thursday() -> RelativeDateTimeFormatter_AbsoluteUnit {
  match
    f_relative_date_time_formatter_absolute_unit__thursday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_absolute_unit__tuesday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"TUESDAY", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#TUESDAY>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_tuesday() -> RelativeDateTimeFormatter_AbsoluteUnit {
  match f_relative_date_time_formatter_absolute_unit__tuesday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_absolute_unit__wednesday : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"WEDNESDAY", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#WEDNESDAY>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_wednesday() -> RelativeDateTimeFormatter_AbsoluteUnit {
  match
    f_relative_date_time_formatter_absolute_unit__wednesday.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_absolute_unit__week : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"WEEK", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#WEEK>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_week() -> RelativeDateTimeFormatter_AbsoluteUnit {
  match f_relative_date_time_formatter_absolute_unit__week.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
let f_relative_date_time_formatter_absolute_unit__year : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"YEAR", b"Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#YEAR>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::get_year() -> RelativeDateTimeFormatter_AbsoluteUnit {
  match f_relative_date_time_formatter_absolute_unit__year.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj)
  }
}

///|
let m_relative_date_time_formatter_absolute_unit__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#valueOf(java.lang.String)>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::value_of(
  name : String,
) -> RelativeDateTimeFormatter_AbsoluteUnit? {
  let args = m_relative_date_time_formatter_absolute_unit__value_of.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_relative_date_time_formatter_absolute_unit__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_relative_date_time_formatter_absolute_unit__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(RelativeDateTimeFormatter_AbsoluteUnit::from_jobject(obj))
  }
}

///|
let m_relative_date_time_formatter_absolute_unit__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$AbsoluteUnit", b"values", b"()[Landroid/icu/text/RelativeDateTimeFormatter$AbsoluteUnit;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.AbsoluteUnit#values()>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::values() -> @JniRuntime.JObjectArray[
  RelativeDateTimeFormatter_AbsoluteUnit,
]? {
  let value = m_relative_date_time_formatter_absolute_unit__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RelativeDateTimeFormatter_AbsoluteUnit::cast(
  obj : T,
) -> RelativeDateTimeFormatter_AbsoluteUnit? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::name(
  self : RelativeDateTimeFormatter_AbsoluteUnit,
) -> String {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_AbsoluteUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::ordinal(
  self : RelativeDateTimeFormatter_AbsoluteUnit,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_AbsoluteUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::to_string_(
  self : RelativeDateTimeFormatter_AbsoluteUnit,
) -> String {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_AbsoluteUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RelativeDateTimeFormatter_AbsoluteUnit::equals(
  self : RelativeDateTimeFormatter_AbsoluteUnit,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_AbsoluteUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::hash_code(
  self : RelativeDateTimeFormatter_AbsoluteUnit,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_AbsoluteUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::clone(
  self : RelativeDateTimeFormatter_AbsoluteUnit,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_AbsoluteUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsRelativeDateTimeFormatter_AbsoluteUnit] RelativeDateTimeFormatter_AbsoluteUnit::compare_to(
  self : RelativeDateTimeFormatter_AbsoluteUnit,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_AbsoluteUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_relative_date_time_formatter_absolute_unit())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::declaring_class(
  self : RelativeDateTimeFormatter_AbsoluteUnit,
) -> @JavaLang.Class[RelativeDateTimeFormatter_AbsoluteUnit] {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_AbsoluteUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn RelativeDateTimeFormatter_AbsoluteUnit::finalize(
  self : RelativeDateTimeFormatter_AbsoluteUnit,
) -> Unit {
  let super_ : @JavaLang.Enum[RelativeDateTimeFormatter_AbsoluteUnit] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
