///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/TimeZoneFormat$GMTOffsetPatternType;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.GMTOffsetPatternType>
/// java: android.icu.text.TimeZoneFormat$GMTOffsetPatternType
pub struct TimeZoneFormat_GMTOffsetPatternType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat_GMTOffsetPatternType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat_GMTOffsetPatternType with fn from_jobject(
  obj,
) {
  TimeZoneFormat_GMTOffsetPatternType(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimeZoneFormat_GMTOffsetPatternType with fn static_class_name() {
  Some(b"android/icu/text/TimeZoneFormat$GMTOffsetPatternType")
}

///|
pub impl Eq for TimeZoneFormat_GMTOffsetPatternType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimeZoneFormat_GMTOffsetPatternType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimeZoneFormat_GMTOffsetPatternType with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimeZoneFormat_GMTOffsetPatternType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimeZoneFormat_GMTOffsetPatternType with Eq::{equal, not_equal}

///|
pub extend TimeZoneFormat_GMTOffsetPatternType with Hash::{hash_combine, hash}

///|
pub extend TimeZoneFormat_GMTOffsetPatternType with Show::{output, to_string}

///|
pub impl @debug.Debug for TimeZoneFormat_GMTOffsetPatternType with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "TimeZoneFormat_GMTOffsetPatternType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TimeZoneFormat_GMTOffsetPatternType with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimeZoneFormat_GMTOffsetPatternType {
  fn as_time_zone_format_gmt_offset_pattern_type(Self) -> TimeZoneFormat_GMTOffsetPatternType
}

///|
pub impl IsTimeZoneFormat_GMTOffsetPatternType for TimeZoneFormat_GMTOffsetPatternType with fn as_time_zone_format_gmt_offset_pattern_type(
  self,
) {
  self
}

///|
pub extend TimeZoneFormat_GMTOffsetPatternType with IsTimeZoneFormat_GMTOffsetPatternType::{
  as_time_zone_format_gmt_offset_pattern_type,
}

///|
pub impl @JavaIo.IsSerializable for TimeZoneFormat_GMTOffsetPatternType with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_GMTOffsetPatternType with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for TimeZoneFormat_GMTOffsetPatternType with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_GMTOffsetPatternType with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for TimeZoneFormat_GMTOffsetPatternType with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_GMTOffsetPatternType with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for TimeZoneFormat_GMTOffsetPatternType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimeZoneFormat_GMTOffsetPatternType with @JavaLang.IsObject::{
  as_object,
}

///|
let f_time_zone_format_gmt_offset_pattern_type__negative_h : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$GMTOffsetPatternType", b"NEGATIVE_H", b"Landroid/icu/text/TimeZoneFormat$GMTOffsetPatternType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.GMTOffsetPatternType#NEGATIVE_H>
pub fn TimeZoneFormat_GMTOffsetPatternType::get_negative_h() -> TimeZoneFormat_GMTOffsetPatternType {
  match
    f_time_zone_format_gmt_offset_pattern_type__negative_h.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_GMTOffsetPatternType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimeZoneFormat_GMTOffsetPatternType::from_jobject(obj)
  }
}

///|
let f_time_zone_format_gmt_offset_pattern_type__negative_hm : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$GMTOffsetPatternType", b"NEGATIVE_HM", b"Landroid/icu/text/TimeZoneFormat$GMTOffsetPatternType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.GMTOffsetPatternType#NEGATIVE_HM>
pub fn TimeZoneFormat_GMTOffsetPatternType::get_negative_hm() -> TimeZoneFormat_GMTOffsetPatternType {
  match
    f_time_zone_format_gmt_offset_pattern_type__negative_hm.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_GMTOffsetPatternType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimeZoneFormat_GMTOffsetPatternType::from_jobject(obj)
  }
}

///|
let f_time_zone_format_gmt_offset_pattern_type__negative_hms : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$GMTOffsetPatternType", b"NEGATIVE_HMS", b"Landroid/icu/text/TimeZoneFormat$GMTOffsetPatternType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.GMTOffsetPatternType#NEGATIVE_HMS>
pub fn TimeZoneFormat_GMTOffsetPatternType::get_negative_hms() -> TimeZoneFormat_GMTOffsetPatternType {
  match
    f_time_zone_format_gmt_offset_pattern_type__negative_hms.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_GMTOffsetPatternType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimeZoneFormat_GMTOffsetPatternType::from_jobject(obj)
  }
}

///|
let f_time_zone_format_gmt_offset_pattern_type__positive_h : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$GMTOffsetPatternType", b"POSITIVE_H", b"Landroid/icu/text/TimeZoneFormat$GMTOffsetPatternType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.GMTOffsetPatternType#POSITIVE_H>
pub fn TimeZoneFormat_GMTOffsetPatternType::get_positive_h() -> TimeZoneFormat_GMTOffsetPatternType {
  match
    f_time_zone_format_gmt_offset_pattern_type__positive_h.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_GMTOffsetPatternType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimeZoneFormat_GMTOffsetPatternType::from_jobject(obj)
  }
}

///|
let f_time_zone_format_gmt_offset_pattern_type__positive_hm : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$GMTOffsetPatternType", b"POSITIVE_HM", b"Landroid/icu/text/TimeZoneFormat$GMTOffsetPatternType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.GMTOffsetPatternType#POSITIVE_HM>
pub fn TimeZoneFormat_GMTOffsetPatternType::get_positive_hm() -> TimeZoneFormat_GMTOffsetPatternType {
  match
    f_time_zone_format_gmt_offset_pattern_type__positive_hm.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_GMTOffsetPatternType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimeZoneFormat_GMTOffsetPatternType::from_jobject(obj)
  }
}

///|
let f_time_zone_format_gmt_offset_pattern_type__positive_hms : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/TimeZoneFormat$GMTOffsetPatternType", b"POSITIVE_HMS", b"Landroid/icu/text/TimeZoneFormat$GMTOffsetPatternType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.GMTOffsetPatternType#POSITIVE_HMS>
pub fn TimeZoneFormat_GMTOffsetPatternType::get_positive_hms() -> TimeZoneFormat_GMTOffsetPatternType {
  match
    f_time_zone_format_gmt_offset_pattern_type__positive_hms.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TimeZoneFormat_GMTOffsetPatternType::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => TimeZoneFormat_GMTOffsetPatternType::from_jobject(obj)
  }
}

///|
let m_time_zone_format_gmt_offset_pattern_type__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat$GMTOffsetPatternType", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/TimeZoneFormat$GMTOffsetPatternType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.GMTOffsetPatternType#valueOf(java.lang.String)>
pub fn TimeZoneFormat_GMTOffsetPatternType::value_of(
  name : String,
) -> TimeZoneFormat_GMTOffsetPatternType? {
  let args = m_time_zone_format_gmt_offset_pattern_type__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_time_zone_format_gmt_offset_pattern_type__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_time_zone_format_gmt_offset_pattern_type__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(TimeZoneFormat_GMTOffsetPatternType::from_jobject(obj))
  }
}

///|
let m_time_zone_format_gmt_offset_pattern_type__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/TimeZoneFormat$GMTOffsetPatternType", b"values", b"()[Landroid/icu/text/TimeZoneFormat$GMTOffsetPatternType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/TimeZoneFormat.GMTOffsetPatternType#values()>
pub fn TimeZoneFormat_GMTOffsetPatternType::values() -> @JniRuntime.JObjectArray[
  TimeZoneFormat_GMTOffsetPatternType,
]? {
  let value = m_time_zone_format_gmt_offset_pattern_type__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TimeZoneFormat_GMTOffsetPatternType::cast(
  obj : T,
) -> TimeZoneFormat_GMTOffsetPatternType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn TimeZoneFormat_GMTOffsetPatternType::name(
  self : TimeZoneFormat_GMTOffsetPatternType,
) -> String {
  let super_ : @JavaLang.Enum[TimeZoneFormat_GMTOffsetPatternType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn TimeZoneFormat_GMTOffsetPatternType::ordinal(
  self : TimeZoneFormat_GMTOffsetPatternType,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneFormat_GMTOffsetPatternType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn TimeZoneFormat_GMTOffsetPatternType::to_string_(
  self : TimeZoneFormat_GMTOffsetPatternType,
) -> String {
  let super_ : @JavaLang.Enum[TimeZoneFormat_GMTOffsetPatternType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TimeZoneFormat_GMTOffsetPatternType::equals(
  self : TimeZoneFormat_GMTOffsetPatternType,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[TimeZoneFormat_GMTOffsetPatternType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn TimeZoneFormat_GMTOffsetPatternType::hash_code(
  self : TimeZoneFormat_GMTOffsetPatternType,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneFormat_GMTOffsetPatternType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn TimeZoneFormat_GMTOffsetPatternType::clone(
  self : TimeZoneFormat_GMTOffsetPatternType,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[TimeZoneFormat_GMTOffsetPatternType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsTimeZoneFormat_GMTOffsetPatternType] TimeZoneFormat_GMTOffsetPatternType::compare_to(
  self : TimeZoneFormat_GMTOffsetPatternType,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[TimeZoneFormat_GMTOffsetPatternType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_time_zone_format_gmt_offset_pattern_type())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn TimeZoneFormat_GMTOffsetPatternType::declaring_class(
  self : TimeZoneFormat_GMTOffsetPatternType,
) -> @JavaLang.Class[TimeZoneFormat_GMTOffsetPatternType] {
  let super_ : @JavaLang.Enum[TimeZoneFormat_GMTOffsetPatternType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn TimeZoneFormat_GMTOffsetPatternType::finalize(
  self : TimeZoneFormat_GMTOffsetPatternType,
) -> Unit {
  let super_ : @JavaLang.Enum[TimeZoneFormat_GMTOffsetPatternType] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
