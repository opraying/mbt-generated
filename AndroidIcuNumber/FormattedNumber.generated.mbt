///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumber>
/// java: android.icu.number.FormattedNumber
pub struct FormattedNumber(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FormattedNumber with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FormattedNumber with fn from_jobject(obj) {
  FormattedNumber(obj)
}

///|
pub impl @JniRuntime.JavaObject for FormattedNumber with fn static_class_name() {
  Some(b"android/icu/number/FormattedNumber")
}

///|
pub impl Eq for FormattedNumber with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FormattedNumber with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FormattedNumber with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FormattedNumber with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FormattedNumber with Eq::{equal, not_equal}

///|
pub extend FormattedNumber with Hash::{hash_combine, hash}

///|
pub extend FormattedNumber with Show::{output, to_string}

///|
pub impl @debug.Debug for FormattedNumber with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FormattedNumber",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FormattedNumber with @debug.Debug::{to_repr}

///|
pub(open) trait IsFormattedNumber {
  fn as_formatted_number(Self) -> FormattedNumber
}

///|
pub impl IsFormattedNumber for FormattedNumber with fn as_formatted_number(self) {
  self
}

///|
pub extend FormattedNumber with IsFormattedNumber::{as_formatted_number}

///|
pub impl @AndroidIcuText.IsFormattedValue for FormattedNumber with fn as_formatted_value(
  self,
) {
  @AndroidIcuText.FormattedValue::from_jobject(self.0)
}

///|
pub extend FormattedNumber with @AndroidIcuText.IsFormattedValue::{
  as_formatted_value,
}

///|
pub impl @JavaLang.IsCharSequence for FormattedNumber with fn as_char_sequence(
  self,
) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend FormattedNumber with @JavaLang.IsCharSequence::{as_char_sequence}

///|
pub impl @JavaLang.IsObject for FormattedNumber with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FormattedNumber with @JavaLang.IsObject::{as_object}

///|
let m_formatted_number__append_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumber", b"appendTo", b"(Ljava/lang/Appendable;)Ljava/lang/Appendable;",
  false,
)

///|
/// signature: <A::Ljava/lang/Appendable;>(TA;)TA;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumber#appendTo(java.lang.Appendable)>
pub fn[A : @JniRuntime.JavaObject] FormattedNumber::append_to(
  self : FormattedNumber,
  appendable : A,
) -> A? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_formatted_number__append_to.invoke_obj_obj(
    self.0,
    appendable.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
pub fn FormattedNumber::append_to_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_formatted_number__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumber", b"charAt", b"(I)C", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumber#charAt(int)>
pub fn FormattedNumber::char_at(
  self : FormattedNumber,
  index : Int32,
) -> UInt16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number__char_at.invoke_char_i32(self.0, index)
  value
}

///|
pub fn FormattedNumber::char_at_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumber", b"length", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumber#length()>
pub fn FormattedNumber::length(
  self : FormattedNumber,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number__length.invoke_i32_0(self.0)
  value
}

///|
pub fn FormattedNumber::length_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number__next_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumber", b"nextPosition", b"(Landroid/icu/text/ConstrainedFieldPosition;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumber#nextPosition(android.icu.text.ConstrainedFieldPosition)>
pub fn[T : @AndroidIcuText.IsConstrainedFieldPosition] FormattedNumber::next_position(
  self : FormattedNumber,
  cfpos : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_formatted_number__next_position.invoke_bool_obj(
    self.0,
    cfpos.as_constrained_field_position().as_jobject(),
  )
  value
}

///|
pub fn FormattedNumber::next_position_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_formatted_number__noun_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumber", b"getNounClass", b"()Landroid/icu/text/DisplayOptions$NounClass;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumber#getNounClass()>
pub fn FormattedNumber::noun_class(
  self : FormattedNumber,
) -> @AndroidIcuText.DisplayOptions_NounClass? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_formatted_number__noun_class.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidIcuText.DisplayOptions_NounClass::from_jobject(obj))
  }
}

///|
pub fn FormattedNumber::noun_class_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_formatted_number__output_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumber", b"getOutputUnit", b"()Landroid/icu/util/MeasureUnit;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumber#getOutputUnit()>
pub fn FormattedNumber::output_unit(
  self : FormattedNumber,
) -> @AndroidIcuUtil.MeasureUnit? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_formatted_number__output_unit.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidIcuUtil.MeasureUnit::from_jobject(obj))
  }
}

///|
pub fn FormattedNumber::output_unit_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_formatted_number__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumber", b"subSequence", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumber#subSequence(int,%20int)>
pub fn FormattedNumber::sub_sequence(
  self : FormattedNumber,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number__sub_sequence.invoke_obj_i32_i32(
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
pub fn FormattedNumber::sub_sequence_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number__to_big_decimal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumber", b"toBigDecimal", b"()Ljava/math/BigDecimal;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumber#toBigDecimal()>
pub fn FormattedNumber::to_big_decimal(
  self : FormattedNumber,
) -> @JavaMath.BigDecimal? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number__to_big_decimal.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaMath.BigDecimal::from_jobject(obj))
  }
}

///|
pub fn FormattedNumber::to_big_decimal_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number__to_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumber", b"toCharacterIterator", b"()Ljava/text/AttributedCharacterIterator;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumber#toCharacterIterator()>
pub fn FormattedNumber::to_character_iterator(
  self : FormattedNumber,
) -> @JavaText.AttributedCharacterIterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number__to_character_iterator.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaText.AttributedCharacterIterator::from_jobject(obj))
  }
}

///|
pub fn FormattedNumber::to_character_iterator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_formatted_number__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/number/FormattedNumber", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/number/FormattedNumber#toString()>
pub fn FormattedNumber::to_string_(
  self : FormattedNumber,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_formatted_number__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn FormattedNumber::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] FormattedNumber::cast(
  obj : T,
) -> FormattedNumber? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn FormattedNumber::is_empty(
  self : FormattedNumber,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn FormattedNumber::chars(
  self : FormattedNumber,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn FormattedNumber::code_points(
  self : FormattedNumber,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
