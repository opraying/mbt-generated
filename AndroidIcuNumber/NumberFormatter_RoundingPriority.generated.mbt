///|
/// signature: Ljava/lang/Enum<Landroid/icu/number/NumberFormatter$RoundingPriority;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.RoundingPriority>
/// java: android.icu.number.NumberFormatter$RoundingPriority
pub struct NumberFormatter_RoundingPriority(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_RoundingPriority with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_RoundingPriority with fn from_jobject(
  obj,
) {
  NumberFormatter_RoundingPriority(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberFormatter_RoundingPriority with fn static_class_name() {
  Some(b"android/icu/number/NumberFormatter$RoundingPriority")
}

///|
pub impl Eq for NumberFormatter_RoundingPriority with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NumberFormatter_RoundingPriority with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberFormatter_RoundingPriority with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberFormatter_RoundingPriority with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberFormatter_RoundingPriority with Eq::{equal, not_equal}

///|
pub extend NumberFormatter_RoundingPriority with Hash::{hash_combine, hash}

///|
pub extend NumberFormatter_RoundingPriority with Show::{output, to_string}

///|
pub impl @debug.Debug for NumberFormatter_RoundingPriority with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NumberFormatter_RoundingPriority",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberFormatter_RoundingPriority with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberFormatter_RoundingPriority {
  fn as_number_formatter_rounding_priority(Self) -> NumberFormatter_RoundingPriority
}

///|
pub impl IsNumberFormatter_RoundingPriority for NumberFormatter_RoundingPriority with fn as_number_formatter_rounding_priority(
  self,
) {
  self
}

///|
pub extend NumberFormatter_RoundingPriority with IsNumberFormatter_RoundingPriority::{
  as_number_formatter_rounding_priority,
}

///|
pub impl @JavaIo.IsSerializable for NumberFormatter_RoundingPriority with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NumberFormatter_RoundingPriority with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for NumberFormatter_RoundingPriority with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend NumberFormatter_RoundingPriority with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for NumberFormatter_RoundingPriority with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend NumberFormatter_RoundingPriority with @JavaLang.IsEnum::{as_enum}

///|
pub impl @JavaLang.IsObject for NumberFormatter_RoundingPriority with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberFormatter_RoundingPriority with @JavaLang.IsObject::{as_object}

///|
let f_number_formatter_rounding_priority__relaxed : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$RoundingPriority", b"RELAXED", b"Landroid/icu/number/NumberFormatter$RoundingPriority;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.RoundingPriority#RELAXED>
pub fn NumberFormatter_RoundingPriority::get_relaxed() -> NumberFormatter_RoundingPriority raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_number_formatter_rounding_priority__relaxed.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_RoundingPriority::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_RoundingPriority::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_RoundingPriority::relaxed_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let f_number_formatter_rounding_priority__strict : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberFormatter$RoundingPriority", b"STRICT", b"Landroid/icu/number/NumberFormatter$RoundingPriority;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.RoundingPriority#STRICT>
pub fn NumberFormatter_RoundingPriority::get_strict() -> NumberFormatter_RoundingPriority raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  match f_number_formatter_rounding_priority__strict.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberFormatter_RoundingPriority::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NumberFormatter_RoundingPriority::from_jobject(obj)
  }
}

///|
pub fn NumberFormatter_RoundingPriority::strict_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_number_formatter_rounding_priority__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter$RoundingPriority", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/number/NumberFormatter$RoundingPriority;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.RoundingPriority#valueOf(java.lang.String)>
pub fn NumberFormatter_RoundingPriority::value_of(
  name : String,
) -> NumberFormatter_RoundingPriority? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_number_formatter_rounding_priority__value_of.borrow_args(1)
  args.set_string(0, name)
  let value = m_number_formatter_rounding_priority__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_number_formatter_rounding_priority__value_of.release_args()
  match value {
    None => None
    Some(obj) => Some(NumberFormatter_RoundingPriority::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter_RoundingPriority::value_of_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_number_formatter_rounding_priority__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberFormatter$RoundingPriority", b"values", b"()[Landroid/icu/number/NumberFormatter$RoundingPriority;",
  true,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberFormatter.RoundingPriority#values()>
pub fn NumberFormatter_RoundingPriority::values() -> @JniRuntime.JObjectArray[
  NumberFormatter_RoundingPriority,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_number_formatter_rounding_priority__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn NumberFormatter_RoundingPriority::values_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberFormatter_RoundingPriority::cast(
  obj : T,
) -> NumberFormatter_RoundingPriority? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn NumberFormatter_RoundingPriority::name(
  self : NumberFormatter_RoundingPriority,
) -> String {
  let super_ : @JavaLang.Enum[NumberFormatter_RoundingPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn NumberFormatter_RoundingPriority::ordinal(
  self : NumberFormatter_RoundingPriority,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_RoundingPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn NumberFormatter_RoundingPriority::to_string_(
  self : NumberFormatter_RoundingPriority,
) -> String {
  let super_ : @JavaLang.Enum[NumberFormatter_RoundingPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NumberFormatter_RoundingPriority::equals(
  self : NumberFormatter_RoundingPriority,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[NumberFormatter_RoundingPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn NumberFormatter_RoundingPriority::hash_code(
  self : NumberFormatter_RoundingPriority,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_RoundingPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn NumberFormatter_RoundingPriority::clone(
  self : NumberFormatter_RoundingPriority,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[NumberFormatter_RoundingPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNumberFormatter_RoundingPriority] NumberFormatter_RoundingPriority::compare_to(
  self : NumberFormatter_RoundingPriority,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberFormatter_RoundingPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_number_formatter_rounding_priority())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn NumberFormatter_RoundingPriority::declaring_class(
  self : NumberFormatter_RoundingPriority,
) -> @JavaLang.Class[NumberFormatter_RoundingPriority] {
  let super_ : @JavaLang.Enum[NumberFormatter_RoundingPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn NumberFormatter_RoundingPriority::finalize(
  self : NumberFormatter_RoundingPriority,
) -> Unit {
  let super_ : @JavaLang.Enum[NumberFormatter_RoundingPriority] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
