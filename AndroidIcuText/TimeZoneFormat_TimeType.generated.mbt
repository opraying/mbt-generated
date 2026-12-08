///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/TimeZoneFormat$TimeType;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.TimeType>
/// java: android.icu.text.TimeZoneFormat$TimeType
pub struct TimeZoneFormat_TimeType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat_TimeType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat_TimeType with fn from_jobject(
  obj,
) {
  TimeZoneFormat_TimeType(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat_TimeType with fn static_class_name() {
  Some(b"android/icu/text/TimeZoneFormat$TimeType")
}

///|
pub impl Eq for TimeZoneFormat_TimeType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeZoneFormat_TimeType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeZoneFormat_TimeType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeZoneFormat_TimeType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeZoneFormat_TimeType with Eq::{equal, not_equal}

///|
pub extend TimeZoneFormat_TimeType with Hash::{hash_combine, hash}

///|
pub extend TimeZoneFormat_TimeType with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeZoneFormat_TimeType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeZoneFormat_TimeType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeZoneFormat_TimeType with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeZoneFormat_TimeType {
  fn as_time_zone_format_time_type(Self) -> TimeZoneFormat_TimeType
}

///|
pub impl IsTimeZoneFormat_TimeType for TimeZoneFormat_TimeType with fn as_time_zone_format_time_type(
  self,
) {
  self
}

///|
pub extend TimeZoneFormat_TimeType with IsTimeZoneFormat_TimeType::{
  as_time_zone_format_time_type,
}

///|
pub impl @JavaIo.IsSerializable for TimeZoneFormat_TimeType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_TimeType with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for TimeZoneFormat_TimeType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_TimeType with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for TimeZoneFormat_TimeType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_TimeType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for TimeZoneFormat_TimeType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_TimeType with @JavaLang.IsObject::{as_object}

///|
let f_time_zone_format_time_type__daylight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$TimeType", b"DAYLIGHT", b"Landroid/icu/text/TimeZoneFormat$TimeType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.TimeType#DAYLIGHT>
pub fn TimeZoneFormat_TimeType::get_daylight() -> TimeZoneFormat_TimeType {
  match f_time_zone_format_time_type__daylight.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_TimeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_TimeType::from_jobject(obj)
  }
}

///|
let f_time_zone_format_time_type__standard : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$TimeType", b"STANDARD", b"Landroid/icu/text/TimeZoneFormat$TimeType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.TimeType#STANDARD>
pub fn TimeZoneFormat_TimeType::get_standard() -> TimeZoneFormat_TimeType {
  match f_time_zone_format_time_type__standard.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_TimeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_TimeType::from_jobject(obj)
  }
}

///|
let f_time_zone_format_time_type__unknown : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$TimeType", b"UNKNOWN", b"Landroid/icu/text/TimeZoneFormat$TimeType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.TimeType#UNKNOWN>
pub fn TimeZoneFormat_TimeType::get_unknown() -> TimeZoneFormat_TimeType {
  match f_time_zone_format_time_type__unknown.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_TimeType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneFormat_TimeType::from_jobject(obj)
  }
}

///|
let m_time_zone_format_time_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat$TimeType", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/TimeZoneFormat$TimeType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.TimeType#valueOf(java.lang.String)>
pub fn TimeZoneFormat_TimeType::value_of(
  name : String,
) -> TimeZoneFormat_TimeType? {
  let args = m_time_zone_format_time_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_time_zone_format_time_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_time_zone_format_time_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat_TimeType::from_jobject(obj))
  }
}

///|
let m_time_zone_format_time_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat$TimeType", b"values", b"()[Landroid/icu/text/TimeZoneFormat$TimeType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.TimeType#values()>
pub fn TimeZoneFormat_TimeType::values() -> @JniRuntime.JObjectArray[
  TimeZoneFormat_TimeType,
]? {
  let value = m_time_zone_format_time_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeZoneFormat_TimeType::cast(
  obj : T,
) -> TimeZoneFormat_TimeType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn TimeZoneFormat_TimeType::name(self : TimeZoneFormat_TimeType) -> String {
  let super_ : @JavaLang.Enum[TimeZoneFormat_TimeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn TimeZoneFormat_TimeType::ordinal(
  self : TimeZoneFormat_TimeType,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneFormat_TimeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn TimeZoneFormat_TimeType::to_string_(
  self : TimeZoneFormat_TimeType,
) -> String {
  let super_ : @JavaLang.Enum[TimeZoneFormat_TimeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimeZoneFormat_TimeType::equals(
  self : TimeZoneFormat_TimeType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[TimeZoneFormat_TimeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn TimeZoneFormat_TimeType::hash_code(
  self : TimeZoneFormat_TimeType,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneFormat_TimeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn TimeZoneFormat_TimeType::clone(
  self : TimeZoneFormat_TimeType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[TimeZoneFormat_TimeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsTimeZoneFormat_TimeType] TimeZoneFormat_TimeType::compare_to(
  self : TimeZoneFormat_TimeType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneFormat_TimeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_time_zone_format_time_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn TimeZoneFormat_TimeType::declaring_class(
  self : TimeZoneFormat_TimeType,
) -> @JavaLang.Class[TimeZoneFormat_TimeType] {
  let super_ : @JavaLang.Enum[TimeZoneFormat_TimeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn TimeZoneFormat_TimeType::finalize(
  self : TimeZoneFormat_TimeType,
) -> Unit {
  let super_ : @JavaLang.Enum[TimeZoneFormat_TimeType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
