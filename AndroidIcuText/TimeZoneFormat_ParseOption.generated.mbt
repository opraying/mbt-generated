///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/TimeZoneFormat$ParseOption;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.ParseOption>
/// java: android.icu.text.TimeZoneFormat$ParseOption
pub struct TimeZoneFormat_ParseOption(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat_ParseOption with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat_ParseOption with fn from_jobject(
  obj,
) {
  TimeZoneFormat_ParseOption(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat_ParseOption with fn static_class_name() {
  Some(b"android/icu/text/TimeZoneFormat$ParseOption")
}

///|
pub impl Eq for TimeZoneFormat_ParseOption with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeZoneFormat_ParseOption with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeZoneFormat_ParseOption with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeZoneFormat_ParseOption with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeZoneFormat_ParseOption with Eq::{equal, not_equal}

///|
pub extend TimeZoneFormat_ParseOption with Hash::{hash_combine, hash}

///|
pub extend TimeZoneFormat_ParseOption with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeZoneFormat_ParseOption with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeZoneFormat_ParseOption",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeZoneFormat_ParseOption with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeZoneFormat_ParseOption {
  fn as_time_zone_format_parse_option(Self) -> TimeZoneFormat_ParseOption
}

///|
pub impl IsTimeZoneFormat_ParseOption for TimeZoneFormat_ParseOption with fn as_time_zone_format_parse_option(
  self,
) {
  self
}

///|
pub extend TimeZoneFormat_ParseOption with IsTimeZoneFormat_ParseOption::{
  as_time_zone_format_parse_option,
}

///|
pub impl @JavaIo.IsSerializable for TimeZoneFormat_ParseOption with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_ParseOption with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for TimeZoneFormat_ParseOption with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_ParseOption with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for TimeZoneFormat_ParseOption with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_ParseOption with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for TimeZoneFormat_ParseOption with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_ParseOption with @JavaLang.IsObject::{as_object}

///|
let f_time_zone_format_parse_option__all_styles : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$ParseOption", b"ALL_STYLES", b"Landroid/icu/text/TimeZoneFormat$ParseOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.ParseOption#ALL_STYLES>
pub fn TimeZoneFormat_ParseOption::get_all_styles() -> TimeZoneFormat_ParseOption {
  match f_time_zone_format_parse_option__all_styles.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_ParseOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_ParseOption::from_jobject(obj)
  }
}

///|
let f_time_zone_format_parse_option__tz_database_abbreviations : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$ParseOption", b"TZ_DATABASE_ABBREVIATIONS", b"Landroid/icu/text/TimeZoneFormat$ParseOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.ParseOption#TZ_DATABASE_ABBREVIATIONS>
pub fn TimeZoneFormat_ParseOption::get_tz_database_abbreviations() -> TimeZoneFormat_ParseOption {
  match
    f_time_zone_format_parse_option__tz_database_abbreviations.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_ParseOption::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_ParseOption::from_jobject(obj)
  }
}

///|
let m_time_zone_format_parse_option__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat$ParseOption", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/TimeZoneFormat$ParseOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.ParseOption#valueOf(java.lang.String)>
pub fn TimeZoneFormat_ParseOption::value_of(
  name : String,
) -> TimeZoneFormat_ParseOption? {
  let args = m_time_zone_format_parse_option__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_time_zone_format_parse_option__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_time_zone_format_parse_option__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat_ParseOption::from_jobject(obj))
  }
}

///|
let m_time_zone_format_parse_option__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat$ParseOption", b"values", b"()[Landroid/icu/text/TimeZoneFormat$ParseOption;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.ParseOption#values()>
pub fn TimeZoneFormat_ParseOption::values() -> @JniRuntime.JObjectArray[
  TimeZoneFormat_ParseOption,
]? {
  let value = m_time_zone_format_parse_option__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeZoneFormat_ParseOption::cast(
  obj : T,
) -> TimeZoneFormat_ParseOption? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn TimeZoneFormat_ParseOption::name(
  self : TimeZoneFormat_ParseOption,
) -> String {
  let super_ : @JavaLang.Enum[TimeZoneFormat_ParseOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn TimeZoneFormat_ParseOption::ordinal(
  self : TimeZoneFormat_ParseOption,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneFormat_ParseOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn TimeZoneFormat_ParseOption::to_string_(
  self : TimeZoneFormat_ParseOption,
) -> String {
  let super_ : @JavaLang.Enum[TimeZoneFormat_ParseOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimeZoneFormat_ParseOption::equals(
  self : TimeZoneFormat_ParseOption,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[TimeZoneFormat_ParseOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn TimeZoneFormat_ParseOption::hash_code(
  self : TimeZoneFormat_ParseOption,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneFormat_ParseOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn TimeZoneFormat_ParseOption::clone(
  self : TimeZoneFormat_ParseOption,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[TimeZoneFormat_ParseOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsTimeZoneFormat_ParseOption] TimeZoneFormat_ParseOption::compare_to(
  self : TimeZoneFormat_ParseOption,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneFormat_ParseOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_time_zone_format_parse_option())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn TimeZoneFormat_ParseOption::declaring_class(
  self : TimeZoneFormat_ParseOption,
) -> @JavaLang.Class[TimeZoneFormat_ParseOption] {
  let super_ : @JavaLang.Enum[TimeZoneFormat_ParseOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn TimeZoneFormat_ParseOption::finalize(
  self : TimeZoneFormat_ParseOption,
) -> Unit {
  let super_ : @JavaLang.Enum[TimeZoneFormat_ParseOption] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
