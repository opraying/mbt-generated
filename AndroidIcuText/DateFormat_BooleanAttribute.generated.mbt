///|
/// signature: Ljava/lang/Enum<Landroid/icu/text/DateFormat$BooleanAttribute;>;
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.BooleanAttribute>
/// java: android.icu.text.DateFormat$BooleanAttribute
pub struct DateFormat_BooleanAttribute(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateFormat_BooleanAttribute with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateFormat_BooleanAttribute with fn from_jobject(
  obj,
) {
  DateFormat_BooleanAttribute(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateFormat_BooleanAttribute with fn static_class_name() {
  Some(b"android/icu/text/DateFormat$BooleanAttribute")
}

///|
pub impl Eq for DateFormat_BooleanAttribute with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DateFormat_BooleanAttribute with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateFormat_BooleanAttribute with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateFormat_BooleanAttribute with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateFormat_BooleanAttribute with Eq::{equal, not_equal}

///|
pub extend DateFormat_BooleanAttribute with Hash::{hash_combine, hash}

///|
pub extend DateFormat_BooleanAttribute with Show::{output, to_string}

///|
pub impl @debug.Debug for DateFormat_BooleanAttribute with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DateFormat_BooleanAttribute",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DateFormat_BooleanAttribute with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateFormat_BooleanAttribute {
  fn as_date_format_boolean_attribute(Self) -> DateFormat_BooleanAttribute
}

///|
pub impl IsDateFormat_BooleanAttribute for DateFormat_BooleanAttribute with fn as_date_format_boolean_attribute(
  self,
) {
  self
}

///|
pub extend DateFormat_BooleanAttribute with IsDateFormat_BooleanAttribute::{
  as_date_format_boolean_attribute,
}

///|
pub impl @JavaIo.IsSerializable for DateFormat_BooleanAttribute with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DateFormat_BooleanAttribute with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for DateFormat_BooleanAttribute with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend DateFormat_BooleanAttribute with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for DateFormat_BooleanAttribute with fn as_enum(self) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend DateFormat_BooleanAttribute with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for DateFormat_BooleanAttribute with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateFormat_BooleanAttribute with @JavaLang.IsObject::{as_object}

///|
let f_date_format_boolean_attribute__parse_allow_numeric : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$BooleanAttribute", b"PARSE_ALLOW_NUMERIC", b"Landroid/icu/text/DateFormat$BooleanAttribute;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.BooleanAttribute#PARSE_ALLOW_NUMERIC>
pub fn DateFormat_BooleanAttribute::get_parse_allow_numeric() -> DateFormat_BooleanAttribute {
  match f_date_format_boolean_attribute__parse_allow_numeric.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DateFormat_BooleanAttribute::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DateFormat_BooleanAttribute::from_jobject(obj)
  }
}

///|
let f_date_format_boolean_attribute__parse_allow_whitespace : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$BooleanAttribute", b"PARSE_ALLOW_WHITESPACE", b"Landroid/icu/text/DateFormat$BooleanAttribute;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.BooleanAttribute#PARSE_ALLOW_WHITESPACE>
pub fn DateFormat_BooleanAttribute::get_parse_allow_whitespace() -> DateFormat_BooleanAttribute {
  match
    f_date_format_boolean_attribute__parse_allow_whitespace.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DateFormat_BooleanAttribute::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DateFormat_BooleanAttribute::from_jobject(obj)
  }
}

///|
let f_date_format_boolean_attribute__parse_multiple_patterns_for_match : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$BooleanAttribute", b"PARSE_MULTIPLE_PATTERNS_FOR_MATCH",
  b"Landroid/icu/text/DateFormat$BooleanAttribute;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.BooleanAttribute#PARSE_MULTIPLE_PATTERNS_FOR_MATCH>
pub fn DateFormat_BooleanAttribute::get_parse_multiple_patterns_for_match() -> DateFormat_BooleanAttribute {
  match
    f_date_format_boolean_attribute__parse_multiple_patterns_for_match.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DateFormat_BooleanAttribute::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DateFormat_BooleanAttribute::from_jobject(obj)
  }
}

///|
let f_date_format_boolean_attribute__parse_partial_literal_match : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/DateFormat$BooleanAttribute", b"PARSE_PARTIAL_LITERAL_MATCH",
  b"Landroid/icu/text/DateFormat$BooleanAttribute;", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.BooleanAttribute#PARSE_PARTIAL_LITERAL_MATCH>
pub fn DateFormat_BooleanAttribute::get_parse_partial_literal_match() -> DateFormat_BooleanAttribute {
  match
    f_date_format_boolean_attribute__parse_partial_literal_match.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      DateFormat_BooleanAttribute::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DateFormat_BooleanAttribute::from_jobject(obj)
  }
}

///|
let m_date_format_boolean_attribute__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat$BooleanAttribute", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/text/DateFormat$BooleanAttribute;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.BooleanAttribute#valueOf(java.lang.String)>
pub fn DateFormat_BooleanAttribute::value_of(
  name : String,
) -> DateFormat_BooleanAttribute? {
  let args = m_date_format_boolean_attribute__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_date_format_boolean_attribute__value_of.invoke_static_obj(args)
  args.drop_locals()
  m_date_format_boolean_attribute__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(DateFormat_BooleanAttribute::from_jobject(obj))
  }
}

///|
let m_date_format_boolean_attribute__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateFormat$BooleanAttribute", b"values", b"()[Landroid/icu/text/DateFormat$BooleanAttribute;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/DateFormat.BooleanAttribute#values()>
pub fn DateFormat_BooleanAttribute::values() -> @JniRuntime.JObjectArray[
  DateFormat_BooleanAttribute,
]? {
  let value = m_date_format_boolean_attribute__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DateFormat_BooleanAttribute::cast(
  obj : T,
) -> DateFormat_BooleanAttribute? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn DateFormat_BooleanAttribute::name(
  self : DateFormat_BooleanAttribute,
) -> String {
  let super_ : @JavaLang.Enum[DateFormat_BooleanAttribute] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn DateFormat_BooleanAttribute::ordinal(
  self : DateFormat_BooleanAttribute,
) -> Int32 {
  let super_ : @JavaLang.Enum[DateFormat_BooleanAttribute] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn DateFormat_BooleanAttribute::to_string_(
  self : DateFormat_BooleanAttribute,
) -> String {
  let super_ : @JavaLang.Enum[DateFormat_BooleanAttribute] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DateFormat_BooleanAttribute::equals(
  self : DateFormat_BooleanAttribute,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[DateFormat_BooleanAttribute] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn DateFormat_BooleanAttribute::hash_code(
  self : DateFormat_BooleanAttribute,
) -> Int32 {
  let super_ : @JavaLang.Enum[DateFormat_BooleanAttribute] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn DateFormat_BooleanAttribute::clone(
  self : DateFormat_BooleanAttribute,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[DateFormat_BooleanAttribute] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsDateFormat_BooleanAttribute] DateFormat_BooleanAttribute::compare_to(
  self : DateFormat_BooleanAttribute,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[DateFormat_BooleanAttribute] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_date_format_boolean_attribute())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn DateFormat_BooleanAttribute::declaring_class(
  self : DateFormat_BooleanAttribute,
) -> @JavaLang.Class[DateFormat_BooleanAttribute] {
  let super_ : @JavaLang.Enum[DateFormat_BooleanAttribute] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn DateFormat_BooleanAttribute::finalize(
  self : DateFormat_BooleanAttribute,
) -> Unit {
  let super_ : @JavaLang.Enum[DateFormat_BooleanAttribute] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
