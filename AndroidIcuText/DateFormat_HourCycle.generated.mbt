///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/DateFormat$HourCycle;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.HourCycle>
/// java: android.icu.text.DateFormat$HourCycle
pub struct DateFormat_HourCycle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateFormat_HourCycle with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateFormat_HourCycle with fn from_jobject(
  obj,
) {
  DateFormat_HourCycle(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateFormat_HourCycle with fn static_class_name() {
  Some(b"android/icu/text/DateFormat$HourCycle")
}

///|
pub impl Eq for DateFormat_HourCycle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateFormat_HourCycle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateFormat_HourCycle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateFormat_HourCycle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateFormat_HourCycle with Eq::{equal, not_equal}

///|
pub extend DateFormat_HourCycle with Hash::{hash_combine, hash}

///|
pub extend DateFormat_HourCycle with Show::{output, to_string}

///|
pub impl @debug.Debug for DateFormat_HourCycle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DateFormat_HourCycle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DateFormat_HourCycle with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateFormat_HourCycle {
  fn as_date_format_hour_cycle(Self) -> DateFormat_HourCycle
}

///|
pub impl IsDateFormat_HourCycle for DateFormat_HourCycle with fn as_date_format_hour_cycle(
  self,
) {
  self
}

///|
pub extend DateFormat_HourCycle with IsDateFormat_HourCycle::{
  as_date_format_hour_cycle,
}

///|
pub impl @JavaIo.IsSerializable for DateFormat_HourCycle with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DateFormat_HourCycle with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsComparable for DateFormat_HourCycle with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DateFormat_HourCycle with @JavaLang.IsComparable::{as_comparable}

///|
pub impl @JavaLang.IsEnum for DateFormat_HourCycle with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DateFormat_HourCycle with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for DateFormat_HourCycle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateFormat_HourCycle with @JavaLang.IsObject::{as_object}

///|
let f_date_format_hour_cycle__hour_cycle_11 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$HourCycle", b"HOUR_CYCLE_11", b"Landroid/icu/text/DateFormat$HourCycle;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.HourCycle#HOUR_CYCLE_11>
pub fn DateFormat_HourCycle::get_hour_cycle_11() -> DateFormat_HourCycle raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_date_format_hour_cycle__hour_cycle_11.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DateFormat_HourCycle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DateFormat_HourCycle::from_jobject(obj)
  }
}

///|
pub fn DateFormat_HourCycle::hour_cycle_11_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_date_format_hour_cycle__hour_cycle_12 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$HourCycle", b"HOUR_CYCLE_12", b"Landroid/icu/text/DateFormat$HourCycle;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.HourCycle#HOUR_CYCLE_12>
pub fn DateFormat_HourCycle::get_hour_cycle_12() -> DateFormat_HourCycle raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_date_format_hour_cycle__hour_cycle_12.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DateFormat_HourCycle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DateFormat_HourCycle::from_jobject(obj)
  }
}

///|
pub fn DateFormat_HourCycle::hour_cycle_12_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_date_format_hour_cycle__hour_cycle_23 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$HourCycle", b"HOUR_CYCLE_23", b"Landroid/icu/text/DateFormat$HourCycle;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.HourCycle#HOUR_CYCLE_23>
pub fn DateFormat_HourCycle::get_hour_cycle_23() -> DateFormat_HourCycle raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_date_format_hour_cycle__hour_cycle_23.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DateFormat_HourCycle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DateFormat_HourCycle::from_jobject(obj)
  }
}

///|
pub fn DateFormat_HourCycle::hour_cycle_23_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let f_date_format_hour_cycle__hour_cycle_24 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$HourCycle", b"HOUR_CYCLE_24", b"Landroid/icu/text/DateFormat$HourCycle;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.HourCycle#HOUR_CYCLE_24>
pub fn DateFormat_HourCycle::get_hour_cycle_24() -> DateFormat_HourCycle raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_date_format_hour_cycle__hour_cycle_24.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DateFormat_HourCycle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DateFormat_HourCycle::from_jobject(obj)
  }
}

///|
pub fn DateFormat_HourCycle::hour_cycle_24_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_date_format_hour_cycle__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat$HourCycle", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/DateFormat$HourCycle;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.HourCycle#valueOf(java.lang.String)>
pub fn DateFormat_HourCycle::value_of(
  name : String,
) -> DateFormat_HourCycle? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_date_format_hour_cycle__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_date_format_hour_cycle__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_date_format_hour_cycle__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DateFormat_HourCycle::from_jobject(obj))
  }
}

///|
pub fn DateFormat_HourCycle::value_of_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_date_format_hour_cycle__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat$HourCycle", b"values", b"()[Landroid/icu/text/DateFormat$HourCycle;",
  true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.HourCycle#values()>
pub fn DateFormat_HourCycle::values() -> @JniRuntime.JObjectArray[
  DateFormat_HourCycle,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_date_format_hour_cycle__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn DateFormat_HourCycle::values_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] DateFormat_HourCycle::cast(
  obj : T,
) -> DateFormat_HourCycle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DateFormat_HourCycle::name(self : DateFormat_HourCycle) -> String {
  let super_ : @JavaLang.Enum[DateFormat_HourCycle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DateFormat_HourCycle::ordinal(self : DateFormat_HourCycle) -> Int32 {
  let super_ : @JavaLang.Enum[DateFormat_HourCycle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn DateFormat_HourCycle::to_string_(self : DateFormat_HourCycle) -> String {
  let super_ : @JavaLang.Enum[DateFormat_HourCycle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DateFormat_HourCycle::equals(
  self : DateFormat_HourCycle,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DateFormat_HourCycle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DateFormat_HourCycle::hash_code(self : DateFormat_HourCycle) -> Int32 {
  let super_ : @JavaLang.Enum[DateFormat_HourCycle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DateFormat_HourCycle::clone(
  self : DateFormat_HourCycle,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DateFormat_HourCycle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDateFormat_HourCycle] DateFormat_HourCycle::compare_to(
  self : DateFormat_HourCycle,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DateFormat_HourCycle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_date_format_hour_cycle())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DateFormat_HourCycle::declaring_class(
  self : DateFormat_HourCycle,
) -> @JavaLang.Class[DateFormat_HourCycle] {
  let super_ : @JavaLang.Enum[DateFormat_HourCycle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DateFormat_HourCycle::finalize(self : DateFormat_HourCycle) -> Unit {
  let super_ : @JavaLang.Enum[DateFormat_HourCycle] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
