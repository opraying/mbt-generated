///|
/// signature: Ljava/lang/Enum<Landroid/icu/number/NumberRangeFormatter$RangeIdentityFallback;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityFallback>
/// java: android.icu.number.NumberRangeFormatter$RangeIdentityFallback
pub struct NumberRangeFormatter_RangeIdentityFallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberRangeFormatter_RangeIdentityFallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberRangeFormatter_RangeIdentityFallback with fn from_jobject(
  obj,
) {
  NumberRangeFormatter_RangeIdentityFallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberRangeFormatter_RangeIdentityFallback with fn static_class_name() {
  Some(b"android/icu/number/NumberRangeFormatter$RangeIdentityFallback")
}

///|
pub impl Eq for NumberRangeFormatter_RangeIdentityFallback with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NumberRangeFormatter_RangeIdentityFallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberRangeFormatter_RangeIdentityFallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberRangeFormatter_RangeIdentityFallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberRangeFormatter_RangeIdentityFallback with Eq::{
  equal,
  not_equal,
}

///|
pub extend NumberRangeFormatter_RangeIdentityFallback with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NumberRangeFormatter_RangeIdentityFallback with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NumberRangeFormatter_RangeIdentityFallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NumberRangeFormatter_RangeIdentityFallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberRangeFormatter_RangeIdentityFallback with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNumberRangeFormatter_RangeIdentityFallback {
  fn as_number_range_formatter_range_identity_fallback(Self) -> NumberRangeFormatter_RangeIdentityFallback
}

///|
pub impl IsNumberRangeFormatter_RangeIdentityFallback for NumberRangeFormatter_RangeIdentityFallback with fn as_number_range_formatter_range_identity_fallback(
  self,
) {
  self
}

///|
pub extend NumberRangeFormatter_RangeIdentityFallback with IsNumberRangeFormatter_RangeIdentityFallback::{
  as_number_range_formatter_range_identity_fallback,
}

///|
pub impl @JavaIo.IsSerializable for NumberRangeFormatter_RangeIdentityFallback with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter_RangeIdentityFallback with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for NumberRangeFormatter_RangeIdentityFallback with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter_RangeIdentityFallback with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for NumberRangeFormatter_RangeIdentityFallback with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter_RangeIdentityFallback with @JavaLang.IsEnum::{
  as_enum,
}

///|
pub impl @JavaLang.IsObject for NumberRangeFormatter_RangeIdentityFallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter_RangeIdentityFallback with @JavaLang.IsObject::{
  as_object,
}

///|
let f_number_range_formatter_range_identity_fallback__approximately : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeIdentityFallback", b"APPROXIMATELY",
  b"Landroid/icu/number/NumberRangeFormatter$RangeIdentityFallback;", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityFallback#APPROXIMATELY>
pub fn NumberRangeFormatter_RangeIdentityFallback::get_approximately() -> NumberRangeFormatter_RangeIdentityFallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_number_range_formatter_range_identity_fallback__approximately.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberRangeFormatter_RangeIdentityFallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberRangeFormatter_RangeIdentityFallback::from_jobject(obj)
  }
}

///|
pub fn NumberRangeFormatter_RangeIdentityFallback::approximately_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_range_formatter_range_identity_fallback__approximately_or_single_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeIdentityFallback", b"APPROXIMATELY_OR_SINGLE_VALUE",
  b"Landroid/icu/number/NumberRangeFormatter$RangeIdentityFallback;", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityFallback#APPROXIMATELY_OR_SINGLE_VALUE>
pub fn NumberRangeFormatter_RangeIdentityFallback::get_approximately_or_single_value() -> NumberRangeFormatter_RangeIdentityFallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_number_range_formatter_range_identity_fallback__approximately_or_single_value.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberRangeFormatter_RangeIdentityFallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberRangeFormatter_RangeIdentityFallback::from_jobject(obj)
  }
}

///|
pub fn NumberRangeFormatter_RangeIdentityFallback::approximately_or_single_value_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_range_formatter_range_identity_fallback__range : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeIdentityFallback", b"RANGE", b"Landroid/icu/number/NumberRangeFormatter$RangeIdentityFallback;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityFallback#RANGE>
pub fn NumberRangeFormatter_RangeIdentityFallback::get_range() -> NumberRangeFormatter_RangeIdentityFallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_number_range_formatter_range_identity_fallback__range.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberRangeFormatter_RangeIdentityFallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberRangeFormatter_RangeIdentityFallback::from_jobject(obj)
  }
}

///|
pub fn NumberRangeFormatter_RangeIdentityFallback::range_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_range_formatter_range_identity_fallback__single_value : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeIdentityFallback", b"SINGLE_VALUE",
  b"Landroid/icu/number/NumberRangeFormatter$RangeIdentityFallback;", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityFallback#SINGLE_VALUE>
pub fn NumberRangeFormatter_RangeIdentityFallback::get_single_value() -> NumberRangeFormatter_RangeIdentityFallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_number_range_formatter_range_identity_fallback__single_value.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberRangeFormatter_RangeIdentityFallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberRangeFormatter_RangeIdentityFallback::from_jobject(obj)
  }
}

///|
pub fn NumberRangeFormatter_RangeIdentityFallback::single_value_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter_range_identity_fallback__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeIdentityFallback", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/number/NumberRangeFormatter$RangeIdentityFallback;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityFallback#valueOf(java.lang.String)>
pub fn NumberRangeFormatter_RangeIdentityFallback::value_of(
  name : String,
) -> NumberRangeFormatter_RangeIdentityFallback? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_number_range_formatter_range_identity_fallback__value_of.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_number_range_formatter_range_identity_fallback__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_number_range_formatter_range_identity_fallback__value_of.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(NumberRangeFormatter_RangeIdentityFallback::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatter_RangeIdentityFallback::value_of_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter_range_identity_fallback__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeIdentityFallback", b"values", b"()[Landroid/icu/number/NumberRangeFormatter$RangeIdentityFallback;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityFallback#values()>
pub fn NumberRangeFormatter_RangeIdentityFallback::values() -> @JniRuntime.JObjectArray[
  NumberRangeFormatter_RangeIdentityFallback,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter_range_identity_fallback__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatter_RangeIdentityFallback::values_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberRangeFormatter_RangeIdentityFallback::cast(
  obj : T,
) -> NumberRangeFormatter_RangeIdentityFallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn NumberRangeFormatter_RangeIdentityFallback::name(
  self : NumberRangeFormatter_RangeIdentityFallback,
) -> String {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityFallback] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn NumberRangeFormatter_RangeIdentityFallback::ordinal(
  self : NumberRangeFormatter_RangeIdentityFallback,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityFallback] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn NumberRangeFormatter_RangeIdentityFallback::to_string_(
  self : NumberRangeFormatter_RangeIdentityFallback,
) -> String {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityFallback] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NumberRangeFormatter_RangeIdentityFallback::equals(
  self : NumberRangeFormatter_RangeIdentityFallback,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityFallback] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn NumberRangeFormatter_RangeIdentityFallback::hash_code(
  self : NumberRangeFormatter_RangeIdentityFallback,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityFallback] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn NumberRangeFormatter_RangeIdentityFallback::clone(
  self : NumberRangeFormatter_RangeIdentityFallback,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityFallback] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNumberRangeFormatter_RangeIdentityFallback] NumberRangeFormatter_RangeIdentityFallback::compare_to(
  self : NumberRangeFormatter_RangeIdentityFallback,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityFallback] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_number_range_formatter_range_identity_fallback())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn NumberRangeFormatter_RangeIdentityFallback::declaring_class(
  self : NumberRangeFormatter_RangeIdentityFallback,
) -> @JavaLang.Class[NumberRangeFormatter_RangeIdentityFallback] {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityFallback] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn NumberRangeFormatter_RangeIdentityFallback::finalize(
  self : NumberRangeFormatter_RangeIdentityFallback,
) -> Unit {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityFallback] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
