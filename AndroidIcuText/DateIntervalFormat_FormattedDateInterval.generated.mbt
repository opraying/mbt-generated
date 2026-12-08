///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat.FormattedDateInterval>
/// java: android.icu.text.DateIntervalFormat$FormattedDateInterval
pub struct DateIntervalFormat_FormattedDateInterval(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DateIntervalFormat_FormattedDateInterval with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DateIntervalFormat_FormattedDateInterval with fn from_jobject(
  obj,
) {
  DateIntervalFormat_FormattedDateInterval(obj)
}

///|
pub impl @JniRuntime.JavaObject for DateIntervalFormat_FormattedDateInterval with fn static_class_name() {
  Some(b"android/icu/text/DateIntervalFormat$FormattedDateInterval")
}

///|
pub impl Eq for DateIntervalFormat_FormattedDateInterval with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DateIntervalFormat_FormattedDateInterval with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DateIntervalFormat_FormattedDateInterval with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DateIntervalFormat_FormattedDateInterval with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DateIntervalFormat_FormattedDateInterval with Eq::{equal, not_equal}

///|
pub extend DateIntervalFormat_FormattedDateInterval with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DateIntervalFormat_FormattedDateInterval with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DateIntervalFormat_FormattedDateInterval with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DateIntervalFormat_FormattedDateInterval",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DateIntervalFormat_FormattedDateInterval with @debug.Debug::{to_repr}

///|
pub(open) trait IsDateIntervalFormat_FormattedDateInterval {
  fn as_date_interval_format_formatted_date_interval(Self) -> DateIntervalFormat_FormattedDateInterval
}

///|
pub impl IsDateIntervalFormat_FormattedDateInterval for DateIntervalFormat_FormattedDateInterval with fn as_date_interval_format_formatted_date_interval(
  self,
) {
  self
}

///|
pub extend DateIntervalFormat_FormattedDateInterval with IsDateIntervalFormat_FormattedDateInterval::{
  as_date_interval_format_formatted_date_interval,
}

///|
pub impl IsFormattedValue for DateIntervalFormat_FormattedDateInterval with fn as_formatted_value(
  self,
) {
  FormattedValue::from_jobject(self.0)
}

///|
pub extend DateIntervalFormat_FormattedDateInterval with IsFormattedValue::{
  as_formatted_value,
}

///|
pub impl @JavaLang.IsCharSequence for DateIntervalFormat_FormattedDateInterval with fn as_char_sequence(
  self,
) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend DateIntervalFormat_FormattedDateInterval with @JavaLang.IsCharSequence::{
  as_char_sequence,
}

///|
pub impl @JavaLang.IsObject for DateIntervalFormat_FormattedDateInterval with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DateIntervalFormat_FormattedDateInterval with @JavaLang.IsObject::{
  as_object,
}

///|
let m_date_interval_format_formatted_date_interval__append_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat$FormattedDateInterval", b"appendTo", b"(Ljava/lang/Appendable;)Ljava/lang/Appendable;",
  false,
)

///|
/// signature: <A::Ljava/lang/Appendable;>(TA;)TA;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat.FormattedDateInterval#appendTo(java.lang.Appendable)>
pub fn[A : @JniRuntime.JavaObject] DateIntervalFormat_FormattedDateInterval::append_to(
  self : DateIntervalFormat_FormattedDateInterval,
  appendable : A,
) -> A? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_date_interval_format_formatted_date_interval__append_to.invoke_obj_obj(
    self.0,
    appendable.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
pub fn DateIntervalFormat_FormattedDateInterval::append_to_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_date_interval_format_formatted_date_interval__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat$FormattedDateInterval", b"charAt", b"(I)C",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat.FormattedDateInterval#charAt(int)>
pub fn DateIntervalFormat_FormattedDateInterval::char_at(
  self : DateIntervalFormat_FormattedDateInterval,
  index : Int32,
) -> UInt16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_date_interval_format_formatted_date_interval__char_at.invoke_char_i32(
    self.0,
    index,
  )
  value
}

///|
pub fn DateIntervalFormat_FormattedDateInterval::char_at_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_date_interval_format_formatted_date_interval__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat$FormattedDateInterval", b"length", b"()I",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat.FormattedDateInterval#length()>
pub fn DateIntervalFormat_FormattedDateInterval::length(
  self : DateIntervalFormat_FormattedDateInterval,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_date_interval_format_formatted_date_interval__length.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn DateIntervalFormat_FormattedDateInterval::length_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_date_interval_format_formatted_date_interval__next_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat$FormattedDateInterval", b"nextPosition",
  b"(Landroid/icu/text/ConstrainedFieldPosition;)Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat.FormattedDateInterval#nextPosition(android.icu.text.ConstrainedFieldPosition)>
pub fn[T : IsConstrainedFieldPosition] DateIntervalFormat_FormattedDateInterval::next_position(
  self : DateIntervalFormat_FormattedDateInterval,
  cfpos : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_date_interval_format_formatted_date_interval__next_position.invoke_bool_obj(
    self.0,
    cfpos.as_constrained_field_position().as_jobject(),
  )
  value
}

///|
pub fn DateIntervalFormat_FormattedDateInterval::next_position_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_date_interval_format_formatted_date_interval__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat$FormattedDateInterval", b"subSequence", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat.FormattedDateInterval#subSequence(int,%20int)>
pub fn DateIntervalFormat_FormattedDateInterval::sub_sequence(
  self : DateIntervalFormat_FormattedDateInterval,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_date_interval_format_formatted_date_interval__sub_sequence.invoke_obj_i32_i32(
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
pub fn DateIntervalFormat_FormattedDateInterval::sub_sequence_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_date_interval_format_formatted_date_interval__to_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat$FormattedDateInterval", b"toCharacterIterator",
  b"()Ljava/text/AttributedCharacterIterator;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat.FormattedDateInterval#toCharacterIterator()>
pub fn DateIntervalFormat_FormattedDateInterval::to_character_iterator(
  self : DateIntervalFormat_FormattedDateInterval,
) -> @JavaText.AttributedCharacterIterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_date_interval_format_formatted_date_interval__to_character_iterator.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaText.AttributedCharacterIterator::from_jobject(obj))
  }
}

///|
pub fn DateIntervalFormat_FormattedDateInterval::to_character_iterator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_date_interval_format_formatted_date_interval__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/DateIntervalFormat$FormattedDateInterval", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/DateIntervalFormat.FormattedDateInterval#toString()>
pub fn DateIntervalFormat_FormattedDateInterval::to_string_(
  self : DateIntervalFormat_FormattedDateInterval,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_date_interval_format_formatted_date_interval__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn DateIntervalFormat_FormattedDateInterval::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] DateIntervalFormat_FormattedDateInterval::cast(
  obj : T,
) -> DateIntervalFormat_FormattedDateInterval? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn DateIntervalFormat_FormattedDateInterval::is_empty(
  self : DateIntervalFormat_FormattedDateInterval,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn DateIntervalFormat_FormattedDateInterval::chars(
  self : DateIntervalFormat_FormattedDateInterval,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn DateIntervalFormat_FormattedDateInterval::code_points(
  self : DateIntervalFormat_FormattedDateInterval,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
