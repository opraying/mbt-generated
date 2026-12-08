///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/TimeZoneNames$NameType;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames.NameType>
/// java: android.icu.text.TimeZoneNames$NameType
pub struct TimeZoneNames_NameType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeZoneNames_NameType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneNames_NameType with fn from_jobject(
  obj,
) {
  TimeZoneNames_NameType(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneNames_NameType with fn static_class_name() {
  Some(b"android/icu/text/TimeZoneNames$NameType")
}

///|
pub impl Eq for TimeZoneNames_NameType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeZoneNames_NameType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeZoneNames_NameType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeZoneNames_NameType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeZoneNames_NameType with Eq::{equal, not_equal}

///|
pub extend TimeZoneNames_NameType with Hash::{hash_combine, hash}

///|
pub extend TimeZoneNames_NameType with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeZoneNames_NameType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TimeZoneNames_NameType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeZoneNames_NameType with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeZoneNames_NameType {
  fn as_time_zone_names_name_type(Self) -> TimeZoneNames_NameType
}

///|
pub impl IsTimeZoneNames_NameType for TimeZoneNames_NameType with fn as_time_zone_names_name_type(
  self,
) {
  self
}

///|
pub extend TimeZoneNames_NameType with IsTimeZoneNames_NameType::{
  as_time_zone_names_name_type,
}

///|
pub impl @JavaIo.IsSerializable for TimeZoneNames_NameType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TimeZoneNames_NameType with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for TimeZoneNames_NameType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend TimeZoneNames_NameType with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for TimeZoneNames_NameType with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend TimeZoneNames_NameType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for TimeZoneNames_NameType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeZoneNames_NameType with @JavaLang.IsObject::{as_object}

///|
let f_time_zone_names_name_type__exemplar_location : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneNames$NameType", b"EXEMPLAR_LOCATION", b"Landroid/icu/text/TimeZoneNames$NameType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames.NameType#EXEMPLAR_LOCATION>
pub fn TimeZoneNames_NameType::get_exemplar_location() -> TimeZoneNames_NameType {
  match f_time_zone_names_name_type__exemplar_location.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneNames_NameType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneNames_NameType::from_jobject(obj)
  }
}

///|
let f_time_zone_names_name_type__long_daylight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneNames$NameType", b"LONG_DAYLIGHT", b"Landroid/icu/text/TimeZoneNames$NameType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames.NameType#LONG_DAYLIGHT>
pub fn TimeZoneNames_NameType::get_long_daylight() -> TimeZoneNames_NameType {
  match f_time_zone_names_name_type__long_daylight.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneNames_NameType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneNames_NameType::from_jobject(obj)
  }
}

///|
let f_time_zone_names_name_type__long_generic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneNames$NameType", b"LONG_GENERIC", b"Landroid/icu/text/TimeZoneNames$NameType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames.NameType#LONG_GENERIC>
pub fn TimeZoneNames_NameType::get_long_generic() -> TimeZoneNames_NameType {
  match f_time_zone_names_name_type__long_generic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneNames_NameType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneNames_NameType::from_jobject(obj)
  }
}

///|
let f_time_zone_names_name_type__long_standard : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneNames$NameType", b"LONG_STANDARD", b"Landroid/icu/text/TimeZoneNames$NameType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames.NameType#LONG_STANDARD>
pub fn TimeZoneNames_NameType::get_long_standard() -> TimeZoneNames_NameType {
  match f_time_zone_names_name_type__long_standard.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneNames_NameType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneNames_NameType::from_jobject(obj)
  }
}

///|
let f_time_zone_names_name_type__short_daylight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneNames$NameType", b"SHORT_DAYLIGHT", b"Landroid/icu/text/TimeZoneNames$NameType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames.NameType#SHORT_DAYLIGHT>
pub fn TimeZoneNames_NameType::get_short_daylight() -> TimeZoneNames_NameType {
  match f_time_zone_names_name_type__short_daylight.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneNames_NameType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneNames_NameType::from_jobject(obj)
  }
}

///|
let f_time_zone_names_name_type__short_generic : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneNames$NameType", b"SHORT_GENERIC", b"Landroid/icu/text/TimeZoneNames$NameType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames.NameType#SHORT_GENERIC>
pub fn TimeZoneNames_NameType::get_short_generic() -> TimeZoneNames_NameType {
  match f_time_zone_names_name_type__short_generic.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneNames_NameType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneNames_NameType::from_jobject(obj)
  }
}

///|
let f_time_zone_names_name_type__short_standard : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneNames$NameType", b"SHORT_STANDARD", b"Landroid/icu/text/TimeZoneNames$NameType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames.NameType#SHORT_STANDARD>
pub fn TimeZoneNames_NameType::get_short_standard() -> TimeZoneNames_NameType {
  match f_time_zone_names_name_type__short_standard.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneNames_NameType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TimeZoneNames_NameType::from_jobject(obj)
  }
}

///|
let m_time_zone_names_name_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames$NameType", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/TimeZoneNames$NameType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames.NameType#valueOf(java.lang.String)>
pub fn TimeZoneNames_NameType::value_of(
  name : String,
) -> TimeZoneNames_NameType? {
  let args = m_time_zone_names_name_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_time_zone_names_name_type__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_time_zone_names_name_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(TimeZoneNames_NameType::from_jobject(obj))
  }
}

///|
let m_time_zone_names_name_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneNames$NameType", b"values", b"()[Landroid/icu/text/TimeZoneNames$NameType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneNames.NameType#values()>
pub fn TimeZoneNames_NameType::values() -> @JniRuntime.JObjectArray[
  TimeZoneNames_NameType,
]? {
  let value = m_time_zone_names_name_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeZoneNames_NameType::cast(
  obj : T,
) -> TimeZoneNames_NameType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn TimeZoneNames_NameType::name(self : TimeZoneNames_NameType) -> String {
  let super_ : @JavaLang.Enum[TimeZoneNames_NameType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn TimeZoneNames_NameType::ordinal(self : TimeZoneNames_NameType) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneNames_NameType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn TimeZoneNames_NameType::to_string_(
  self : TimeZoneNames_NameType,
) -> String {
  let super_ : @JavaLang.Enum[TimeZoneNames_NameType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimeZoneNames_NameType::equals(
  self : TimeZoneNames_NameType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[TimeZoneNames_NameType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn TimeZoneNames_NameType::hash_code(
  self : TimeZoneNames_NameType,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneNames_NameType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn TimeZoneNames_NameType::clone(
  self : TimeZoneNames_NameType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[TimeZoneNames_NameType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsTimeZoneNames_NameType] TimeZoneNames_NameType::compare_to(
  self : TimeZoneNames_NameType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneNames_NameType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_time_zone_names_name_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn TimeZoneNames_NameType::declaring_class(
  self : TimeZoneNames_NameType,
) -> @JavaLang.Class[TimeZoneNames_NameType] {
  let super_ : @JavaLang.Enum[TimeZoneNames_NameType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn TimeZoneNames_NameType::finalize(self : TimeZoneNames_NameType) -> Unit {
  let super_ : @JavaLang.Enum[TimeZoneNames_NameType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
