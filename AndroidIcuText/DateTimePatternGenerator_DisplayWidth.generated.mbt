///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.DisplayWidth>
/// java: android.icu.text.DateTimePatternGenerator$DisplayWidth
pub struct DateTimePatternGenerator_DisplayWidth(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateTimePatternGenerator_DisplayWidth with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateTimePatternGenerator_DisplayWidth with fn from_jobject(
  obj,
) {
  DateTimePatternGenerator_DisplayWidth(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateTimePatternGenerator_DisplayWidth with fn static_class_name() {
  Some(b"android/icu/text/DateTimePatternGenerator$DisplayWidth")
}

///|
pub impl Eq for DateTimePatternGenerator_DisplayWidth with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateTimePatternGenerator_DisplayWidth with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateTimePatternGenerator_DisplayWidth with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateTimePatternGenerator_DisplayWidth with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateTimePatternGenerator_DisplayWidth with Eq::{equal, not_equal}

///|
pub extend DateTimePatternGenerator_DisplayWidth with Hash::{hash_combine, hash}

///|
pub extend DateTimePatternGenerator_DisplayWidth with Show::{output, to_string}

///|
pub impl @debug.Debug for DateTimePatternGenerator_DisplayWidth with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DateTimePatternGenerator_DisplayWidth",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DateTimePatternGenerator_DisplayWidth with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateTimePatternGenerator_DisplayWidth {
  fn as_date_time_pattern_generator_display_width(Self) -> DateTimePatternGenerator_DisplayWidth
}

///|
pub impl IsDateTimePatternGenerator_DisplayWidth for DateTimePatternGenerator_DisplayWidth with fn as_date_time_pattern_generator_display_width(
  self,
) {
  self
}

///|
pub extend DateTimePatternGenerator_DisplayWidth with IsDateTimePatternGenerator_DisplayWidth::{
  as_date_time_pattern_generator_display_width,
}

///|
pub impl @JavaIo.IsSerializable for DateTimePatternGenerator_DisplayWidth with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DateTimePatternGenerator_DisplayWidth with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for DateTimePatternGenerator_DisplayWidth with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DateTimePatternGenerator_DisplayWidth with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for DateTimePatternGenerator_DisplayWidth with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DateTimePatternGenerator_DisplayWidth with @JavaLang.IsEnum::{
  as_enum,
}

///|
pub impl @JavaLang.IsObject for DateTimePatternGenerator_DisplayWidth with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateTimePatternGenerator_DisplayWidth with @JavaLang.IsObject::{
  as_object,
}

///|
let f_date_time_pattern_generator_display_width__abbreviated : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateTimePatternGenerator$DisplayWidth", b"ABBREVIATED", b"Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.DisplayWidth#ABBREVIATED>
pub fn DateTimePatternGenerator_DisplayWidth::get_abbreviated() -> DateTimePatternGenerator_DisplayWidth raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_date_time_pattern_generator_display_width__abbreviated.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DateTimePatternGenerator_DisplayWidth::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DateTimePatternGenerator_DisplayWidth::from_jobject(obj)
  }
}

///|
pub fn DateTimePatternGenerator_DisplayWidth::abbreviated_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_date_time_pattern_generator_display_width__narrow : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateTimePatternGenerator$DisplayWidth", b"NARROW", b"Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.DisplayWidth#NARROW>
pub fn DateTimePatternGenerator_DisplayWidth::get_narrow() -> DateTimePatternGenerator_DisplayWidth raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_date_time_pattern_generator_display_width__narrow.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DateTimePatternGenerator_DisplayWidth::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DateTimePatternGenerator_DisplayWidth::from_jobject(obj)
  }
}

///|
pub fn DateTimePatternGenerator_DisplayWidth::narrow_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_date_time_pattern_generator_display_width__wide : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateTimePatternGenerator$DisplayWidth", b"WIDE", b"Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.DisplayWidth#WIDE>
pub fn DateTimePatternGenerator_DisplayWidth::get_wide() -> DateTimePatternGenerator_DisplayWidth raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_date_time_pattern_generator_display_width__wide.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DateTimePatternGenerator_DisplayWidth::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DateTimePatternGenerator_DisplayWidth::from_jobject(obj)
  }
}

///|
pub fn DateTimePatternGenerator_DisplayWidth::wide_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_date_time_pattern_generator_display_width__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator$DisplayWidth", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.DisplayWidth#valueOf(java.lang.String)>
pub fn DateTimePatternGenerator_DisplayWidth::value_of(
  name : String,
) -> DateTimePatternGenerator_DisplayWidth? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_date_time_pattern_generator_display_width__value_of.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_date_time_pattern_generator_display_width__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_date_time_pattern_generator_display_width__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DateTimePatternGenerator_DisplayWidth::from_jobject(obj))
  }
}

///|
pub fn DateTimePatternGenerator_DisplayWidth::value_of_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_date_time_pattern_generator_display_width__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateTimePatternGenerator$DisplayWidth", b"values", b"()[Landroid/icu/text/DateTimePatternGenerator$DisplayWidth;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateTimePatternGenerator.DisplayWidth#values()>
pub fn DateTimePatternGenerator_DisplayWidth::values() -> @JniRuntime.JObjectArray[
  DateTimePatternGenerator_DisplayWidth,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_date_time_pattern_generator_display_width__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn DateTimePatternGenerator_DisplayWidth::values_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] DateTimePatternGenerator_DisplayWidth::cast(
  obj : T,
) -> DateTimePatternGenerator_DisplayWidth? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DateTimePatternGenerator_DisplayWidth::name(
  self : DateTimePatternGenerator_DisplayWidth,
) -> String {
  let super_ : @JavaLang.Enum[DateTimePatternGenerator_DisplayWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DateTimePatternGenerator_DisplayWidth::ordinal(
  self : DateTimePatternGenerator_DisplayWidth,
) -> Int32 {
  let super_ : @JavaLang.Enum[DateTimePatternGenerator_DisplayWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn DateTimePatternGenerator_DisplayWidth::to_string_(
  self : DateTimePatternGenerator_DisplayWidth,
) -> String {
  let super_ : @JavaLang.Enum[DateTimePatternGenerator_DisplayWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DateTimePatternGenerator_DisplayWidth::equals(
  self : DateTimePatternGenerator_DisplayWidth,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DateTimePatternGenerator_DisplayWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DateTimePatternGenerator_DisplayWidth::hash_code(
  self : DateTimePatternGenerator_DisplayWidth,
) -> Int32 {
  let super_ : @JavaLang.Enum[DateTimePatternGenerator_DisplayWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DateTimePatternGenerator_DisplayWidth::clone(
  self : DateTimePatternGenerator_DisplayWidth,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DateTimePatternGenerator_DisplayWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDateTimePatternGenerator_DisplayWidth] DateTimePatternGenerator_DisplayWidth::compare_to(
  self : DateTimePatternGenerator_DisplayWidth,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DateTimePatternGenerator_DisplayWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_date_time_pattern_generator_display_width())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DateTimePatternGenerator_DisplayWidth::declaring_class(
  self : DateTimePatternGenerator_DisplayWidth,
) -> @JavaLang.Class[DateTimePatternGenerator_DisplayWidth] {
  let super_ : @JavaLang.Enum[DateTimePatternGenerator_DisplayWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DateTimePatternGenerator_DisplayWidth::finalize(
  self : DateTimePatternGenerator_DisplayWidth,
) -> Unit {
  let super_ : @JavaLang.Enum[DateTimePatternGenerator_DisplayWidth] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
