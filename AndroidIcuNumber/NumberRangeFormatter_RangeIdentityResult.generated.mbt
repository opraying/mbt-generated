///|
/// signature: Ljava/lang/Enum<Landroid/icu/number/NumberRangeFormatter$RangeIdentityResult;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityResult>
/// java: android.icu.number.NumberRangeFormatter$RangeIdentityResult
pub struct NumberRangeFormatter_RangeIdentityResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NumberRangeFormatter_RangeIdentityResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NumberRangeFormatter_RangeIdentityResult with fn from_jobject(
  obj,
) {
  NumberRangeFormatter_RangeIdentityResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for NumberRangeFormatter_RangeIdentityResult with fn static_class_name() {
  Some(b"android/icu/number/NumberRangeFormatter$RangeIdentityResult")
}

///|
pub impl Eq for NumberRangeFormatter_RangeIdentityResult with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NumberRangeFormatter_RangeIdentityResult with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NumberRangeFormatter_RangeIdentityResult with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NumberRangeFormatter_RangeIdentityResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NumberRangeFormatter_RangeIdentityResult with Eq::{equal, not_equal}

///|
pub extend NumberRangeFormatter_RangeIdentityResult with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NumberRangeFormatter_RangeIdentityResult with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NumberRangeFormatter_RangeIdentityResult with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NumberRangeFormatter_RangeIdentityResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NumberRangeFormatter_RangeIdentityResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsNumberRangeFormatter_RangeIdentityResult {
  fn as_number_range_formatter_range_identity_result(Self) -> NumberRangeFormatter_RangeIdentityResult
}

///|
pub impl IsNumberRangeFormatter_RangeIdentityResult for NumberRangeFormatter_RangeIdentityResult with fn as_number_range_formatter_range_identity_result(
  self,
) {
  self
}

///|
pub extend NumberRangeFormatter_RangeIdentityResult with IsNumberRangeFormatter_RangeIdentityResult::{
  as_number_range_formatter_range_identity_result,
}

///|
pub impl @JavaIo.IsSerializable for NumberRangeFormatter_RangeIdentityResult with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter_RangeIdentityResult with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsComparable for NumberRangeFormatter_RangeIdentityResult with fn as_comparable(
  self,
) {
  @JavaLang.Comparable::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter_RangeIdentityResult with @JavaLang.IsComparable::{
  as_comparable,
}

///|
pub impl @JavaLang.IsEnum for NumberRangeFormatter_RangeIdentityResult with fn as_enum(
  self,
) {
  @JavaLang.Enum::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter_RangeIdentityResult with @JavaLang.IsEnum::{
  as_enum,
}

///|
pub impl @JavaLang.IsObject for NumberRangeFormatter_RangeIdentityResult with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NumberRangeFormatter_RangeIdentityResult with @JavaLang.IsObject::{
  as_object,
}

///|
let f_number_range_formatter_range_identity_result__equal_after_rounding : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeIdentityResult", b"EQUAL_AFTER_ROUNDING",
  b"Landroid/icu/number/NumberRangeFormatter$RangeIdentityResult;", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityResult#EQUAL_AFTER_ROUNDING>
pub fn NumberRangeFormatter_RangeIdentityResult::get_equal_after_rounding() -> NumberRangeFormatter_RangeIdentityResult raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_number_range_formatter_range_identity_result__equal_after_rounding.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberRangeFormatter_RangeIdentityResult::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberRangeFormatter_RangeIdentityResult::from_jobject(obj)
  }
}

///|
pub fn NumberRangeFormatter_RangeIdentityResult::equal_after_rounding_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_range_formatter_range_identity_result__equal_before_rounding : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeIdentityResult", b"EQUAL_BEFORE_ROUNDING",
  b"Landroid/icu/number/NumberRangeFormatter$RangeIdentityResult;", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityResult#EQUAL_BEFORE_ROUNDING>
pub fn NumberRangeFormatter_RangeIdentityResult::get_equal_before_rounding() -> NumberRangeFormatter_RangeIdentityResult raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_number_range_formatter_range_identity_result__equal_before_rounding.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberRangeFormatter_RangeIdentityResult::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberRangeFormatter_RangeIdentityResult::from_jobject(obj)
  }
}

///|
pub fn NumberRangeFormatter_RangeIdentityResult::equal_before_rounding_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_number_range_formatter_range_identity_result__not_equal : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeIdentityResult", b"NOT_EQUAL", b"Landroid/icu/number/NumberRangeFormatter$RangeIdentityResult;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityResult#NOT_EQUAL>
pub fn NumberRangeFormatter_RangeIdentityResult::get_not_equal() -> NumberRangeFormatter_RangeIdentityResult raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match
    f_number_range_formatter_range_identity_result__not_equal.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      NumberRangeFormatter_RangeIdentityResult::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NumberRangeFormatter_RangeIdentityResult::from_jobject(obj)
  }
}

///|
pub fn NumberRangeFormatter_RangeIdentityResult::not_equal_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter_range_identity_result__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeIdentityResult", b"valueOf", b"(Ljava/lang/String;)Landroid/icu/number/NumberRangeFormatter$RangeIdentityResult;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityResult#valueOf(java.lang.String)>
pub fn NumberRangeFormatter_RangeIdentityResult::value_of(
  name : String,
) -> NumberRangeFormatter_RangeIdentityResult? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_number_range_formatter_range_identity_result__value_of.borrow_args(
    1,
  )
  args.set_string(0, name)
  let value = m_number_range_formatter_range_identity_result__value_of.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_number_range_formatter_range_identity_result__value_of.release_args()
  match value {
    None => None
    Some(obj) =>
      Some(NumberRangeFormatter_RangeIdentityResult::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatter_RangeIdentityResult::value_of_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_number_range_formatter_range_identity_result__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/NumberRangeFormatter$RangeIdentityResult", b"values", b"()[Landroid/icu/number/NumberRangeFormatter$RangeIdentityResult;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/NumberRangeFormatter.RangeIdentityResult#values()>
pub fn NumberRangeFormatter_RangeIdentityResult::values() -> @JniRuntime.JObjectArray[
  NumberRangeFormatter_RangeIdentityResult,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_number_range_formatter_range_identity_result__values.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn NumberRangeFormatter_RangeIdentityResult::values_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] NumberRangeFormatter_RangeIdentityResult::cast(
  obj : T,
) -> NumberRangeFormatter_RangeIdentityResult? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the name of this enum constant, exactly as declared in its enum declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#name()>
pub fn NumberRangeFormatter_RangeIdentityResult::name(
  self : NumberRangeFormatter_RangeIdentityResult,
) -> String {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.name()
}

///|
/// Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero).
/// Docs: <https://developer.android.com/reference/java/lang/Enum#ordinal()>
pub fn NumberRangeFormatter_RangeIdentityResult::ordinal(
  self : NumberRangeFormatter_RangeIdentityResult,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.ordinal()
}

///|
/// Returns the name of this enum constant, as contained in the declaration.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#toString()>
pub fn NumberRangeFormatter_RangeIdentityResult::to_string_(
  self : NumberRangeFormatter_RangeIdentityResult,
) -> String {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.to_string_()
}

///|
/// Returns true if the specified object is equal to this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NumberRangeFormatter_RangeIdentityResult::equals(
  self : NumberRangeFormatter_RangeIdentityResult,
  other : T?,
) -> Bool {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.equals(other)
}

///|
/// Returns a hash code for this enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#hashCode()>
pub fn NumberRangeFormatter_RangeIdentityResult::hash_code(
  self : NumberRangeFormatter_RangeIdentityResult,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.hash_code()
}

///|
/// Throws CloneNotSupportedException.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#clone()>
pub fn NumberRangeFormatter_RangeIdentityResult::clone(
  self : NumberRangeFormatter_RangeIdentityResult,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.clone()
}

///|
/// Compares this enum with the specified object for order.
/// signature: (TE;)I
/// Docs: <https://developer.android.com/reference/java/lang/Enum#compareTo(java.lang.Enum)>
pub fn[T : IsNumberRangeFormatter_RangeIdentityResult] NumberRangeFormatter_RangeIdentityResult::compare_to(
  self : NumberRangeFormatter_RangeIdentityResult,
  o : T,
) -> Int32 {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.compare_to(o.as_number_range_formatter_range_identity_result())
}

///|
/// Returns the Class object corresponding to this enum constant's enum type.
/// signature: ()Ljava/lang/Class<TE;>;
/// Docs: <https://developer.android.com/reference/java/lang/Enum#getDeclaringClass()>
pub fn NumberRangeFormatter_RangeIdentityResult::declaring_class(
  self : NumberRangeFormatter_RangeIdentityResult,
) -> @JavaLang.Class[NumberRangeFormatter_RangeIdentityResult] {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.declaring_class()
}

///|
/// enum classes cannot have finalize methods.
/// Docs: <https://developer.android.com/reference/java/lang/Enum#finalize()>
pub fn NumberRangeFormatter_RangeIdentityResult::finalize(
  self : NumberRangeFormatter_RangeIdentityResult,
) -> Unit {
  let super_ : @JavaLang.Enum[NumberRangeFormatter_RangeIdentityResult] = @JavaLang.Enum::from_jobject(
    self.0,
  )
  super_.finalize()
}
