///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange>
/// java: android.icu.number.FormattedNumberRange
pub struct FormattedNumberRange(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FormattedNumberRange with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FormattedNumberRange with fn from_jobject(
  obj,
) {
  FormattedNumberRange(obj)
}

///|
pub impl @JniRuntime.JavaObject for FormattedNumberRange with fn static_class_name() {
  Some(b"android/icu/number/FormattedNumberRange")
}

///|
pub impl Eq for FormattedNumberRange with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FormattedNumberRange with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FormattedNumberRange with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FormattedNumberRange with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FormattedNumberRange with Eq::{equal, not_equal}

///|
pub extend FormattedNumberRange with Hash::{hash_combine, hash}

///|
pub extend FormattedNumberRange with Show::{output, to_string}

///|
pub impl @debug.Debug for FormattedNumberRange with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FormattedNumberRange",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FormattedNumberRange with @debug.Debug::{to_repr}

///|
pub(open) trait IsFormattedNumberRange {
  fn as_formatted_number_range(Self) -> FormattedNumberRange
}

///|
pub impl IsFormattedNumberRange for FormattedNumberRange with fn as_formatted_number_range(
  self,
) {
  self
}

///|
pub extend FormattedNumberRange with IsFormattedNumberRange::{
  as_formatted_number_range,
}

///|
pub impl @AndroidIcuText.IsFormattedValue for FormattedNumberRange with fn as_formatted_value(
  self,
) {
  @AndroidIcuText.FormattedValue::from_jobject(self.0)
}

///|
pub extend FormattedNumberRange with @AndroidIcuText.IsFormattedValue::{
  as_formatted_value,
}

///|
pub impl @JavaLang.IsCharSequence for FormattedNumberRange with fn as_char_sequence(
  self,
) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend FormattedNumberRange with @JavaLang.IsCharSequence::{
  as_char_sequence,
}

///|
pub impl @JavaLang.IsObject for FormattedNumberRange with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FormattedNumberRange with @JavaLang.IsObject::{as_object}

///|
let m_formatted_number_range__append_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumberRange", b"appendTo", b"(Ljava/lang/Appendable;)Ljava/lang/Appendable;",
  false,
)

///|
/// signature: <A::Ljava/lang/Appendable;>(TA;)TA;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange#appendTo(java.lang.Appendable)>
pub fn[A : @JniRuntime.JavaObject] FormattedNumberRange::append_to(
  self : FormattedNumberRange,
  appendable : A,
) -> A? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_formatted_number_range__append_to.invoke_obj_obj(
    self.0,
    appendable.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
pub fn FormattedNumberRange::append_to_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_formatted_number_range__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumberRange", b"charAt", b"(I)C", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange#charAt(int)>
pub fn FormattedNumberRange::char_at(
  self : FormattedNumberRange,
  index : Int32,
) -> UInt16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number_range__char_at.invoke_char_i32(self.0, index)
  value
}

///|
pub fn FormattedNumberRange::char_at_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number_range__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumberRange", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] FormattedNumberRange::equals(
  self : FormattedNumberRange,
  other : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number_range__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
pub fn FormattedNumberRange::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number_range__first_big_decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumberRange", b"getFirstBigDecimal", b"()Ljava/math/BigDecimal;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange#getFirstBigDecimal()>
pub fn FormattedNumberRange::first_big_decimal(
  self : FormattedNumberRange,
) -> @JavaMath.BigDecimal? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number_range__first_big_decimal.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigDecimal::from_jobject(obj))
  }
}

///|
pub fn FormattedNumberRange::first_big_decimal_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number_range__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumberRange", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange#hashCode()>
pub fn FormattedNumberRange::hash_code(
  self : FormattedNumberRange,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number_range__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn FormattedNumberRange::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number_range__identity_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumberRange", b"getIdentityResult", b"()Landroid/icu/number/NumberRangeFormatter$RangeIdentityResult;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange#getIdentityResult()>
pub fn FormattedNumberRange::identity_result(
  self : FormattedNumberRange,
) -> NumberRangeFormatter_RangeIdentityResult? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number_range__identity_result.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(NumberRangeFormatter_RangeIdentityResult::from_jobject(obj))
  }
}

///|
pub fn FormattedNumberRange::identity_result_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number_range__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumberRange", b"length", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange#length()>
pub fn FormattedNumberRange::length(
  self : FormattedNumberRange,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number_range__length.invoke_i32_0(self.0)
  value
}

///|
pub fn FormattedNumberRange::length_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number_range__next_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumberRange", b"nextPosition", b"(Landroid/icu/text/ConstrainedFieldPosition;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange#nextPosition(android.icu.text.ConstrainedFieldPosition)>
pub fn[T : @AndroidIcuText.IsConstrainedFieldPosition] FormattedNumberRange::next_position(
  self : FormattedNumberRange,
  cfpos : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_formatted_number_range__next_position.invoke_bool_obj(
    self.0,
    cfpos.as_constrained_field_position().as_jobject(),
  )
  value
}

///|
pub fn FormattedNumberRange::next_position_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_formatted_number_range__second_big_decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumberRange", b"getSecondBigDecimal", b"()Ljava/math/BigDecimal;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange#getSecondBigDecimal()>
pub fn FormattedNumberRange::second_big_decimal(
  self : FormattedNumberRange,
) -> @JavaMath.BigDecimal? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number_range__second_big_decimal.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigDecimal::from_jobject(obj))
  }
}

///|
pub fn FormattedNumberRange::second_big_decimal_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number_range__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumberRange", b"subSequence", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange#subSequence(int,%20int)>
pub fn FormattedNumberRange::sub_sequence(
  self : FormattedNumberRange,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number_range__sub_sequence.invoke_obj_i32_i32(
    self.0,
    start,
    end,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
pub fn FormattedNumberRange::sub_sequence_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number_range__to_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumberRange", b"toCharacterIterator", b"()Ljava/text/AttributedCharacterIterator;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange#toCharacterIterator()>
pub fn FormattedNumberRange::to_character_iterator(
  self : FormattedNumberRange,
) -> @JavaText.AttributedCharacterIterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number_range__to_character_iterator.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaText.AttributedCharacterIterator::from_jobject(obj))
  }
}

///|
pub fn FormattedNumberRange::to_character_iterator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number_range__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumberRange", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumberRange#toString()>
pub fn FormattedNumberRange::to_string_(
  self : FormattedNumberRange,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number_range__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn FormattedNumberRange::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] FormattedNumberRange::cast(
  obj : T,
) -> FormattedNumberRange? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn FormattedNumberRange::is_empty(
  self : FormattedNumberRange,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn FormattedNumberRange::chars(
  self : FormattedNumberRange,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn FormattedNumberRange::code_points(
  self : FormattedNumberRange,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
