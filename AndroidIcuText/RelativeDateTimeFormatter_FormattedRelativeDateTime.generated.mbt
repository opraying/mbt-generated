///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.FormattedRelativeDateTime>
/// java: android.icu.text.RelativeDateTimeFormatter$FormattedRelativeDateTime
pub struct RelativeDateTimeFormatter_FormattedRelativeDateTime(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_FormattedRelativeDateTime with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_FormattedRelativeDateTime with fn from_jobject(
  obj,
) {
  RelativeDateTimeFormatter_FormattedRelativeDateTime(obj)
}

///|
pub impl @JniRuntime.JavaObject for RelativeDateTimeFormatter_FormattedRelativeDateTime with fn static_class_name() {
  Some(b"android/icu/text/RelativeDateTimeFormatter$FormattedRelativeDateTime")
}

///|
pub impl Eq for RelativeDateTimeFormatter_FormattedRelativeDateTime with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for RelativeDateTimeFormatter_FormattedRelativeDateTime with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RelativeDateTimeFormatter_FormattedRelativeDateTime with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RelativeDateTimeFormatter_FormattedRelativeDateTime with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RelativeDateTimeFormatter_FormattedRelativeDateTime with Eq::{
  equal,
  not_equal,
}

///|
pub extend RelativeDateTimeFormatter_FormattedRelativeDateTime with Hash::{
  hash_combine,
  hash,
}

///|
pub extend RelativeDateTimeFormatter_FormattedRelativeDateTime with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for RelativeDateTimeFormatter_FormattedRelativeDateTime with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RelativeDateTimeFormatter_FormattedRelativeDateTime",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RelativeDateTimeFormatter_FormattedRelativeDateTime with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsRelativeDateTimeFormatter_FormattedRelativeDateTime {
  fn as_relative_date_time_formatter_formatted_relative_date_time(Self) -> RelativeDateTimeFormatter_FormattedRelativeDateTime
}

///|
pub impl IsRelativeDateTimeFormatter_FormattedRelativeDateTime for RelativeDateTimeFormatter_FormattedRelativeDateTime with fn as_relative_date_time_formatter_formatted_relative_date_time(
  self,
) {
  self
}

///|
pub extend RelativeDateTimeFormatter_FormattedRelativeDateTime with IsRelativeDateTimeFormatter_FormattedRelativeDateTime::{
  as_relative_date_time_formatter_formatted_relative_date_time,
}

///|
pub impl IsFormattedValue for RelativeDateTimeFormatter_FormattedRelativeDateTime with fn as_formatted_value(
  self,
) {
  FormattedValue::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_FormattedRelativeDateTime with IsFormattedValue::{
  as_formatted_value,
}

///|
pub impl @JavaLang.IsCharSequence for RelativeDateTimeFormatter_FormattedRelativeDateTime with fn as_char_sequence(
  self,
) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_FormattedRelativeDateTime with @JavaLang.IsCharSequence::{
  as_char_sequence,
}

///|
pub impl @JavaLang.IsObject for RelativeDateTimeFormatter_FormattedRelativeDateTime with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RelativeDateTimeFormatter_FormattedRelativeDateTime with @JavaLang.IsObject::{
  as_object,
}

///|
let m_relative_date_time_formatter_formatted_relative_date_time__append_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$FormattedRelativeDateTime", b"appendTo",
  b"(Ljava/lang/Appendable;)Ljava/lang/Appendable;", false,
)

///|
/// signature: <A::Ljava/lang/Appendable;>(TA;)TA;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.FormattedRelativeDateTime#appendTo(java.lang.Appendable)>
pub fn[A : @JniRuntime.JavaObject] RelativeDateTimeFormatter_FormattedRelativeDateTime::append_to(
  self : RelativeDateTimeFormatter_FormattedRelativeDateTime,
  appendable : A,
) -> A? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_relative_date_time_formatter_formatted_relative_date_time__append_to.invoke_obj_obj(
    self.0,
    appendable.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::append_to_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_relative_date_time_formatter_formatted_relative_date_time__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$FormattedRelativeDateTime", b"charAt",
  b"(I)C", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.FormattedRelativeDateTime#charAt(int)>
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::char_at(
  self : RelativeDateTimeFormatter_FormattedRelativeDateTime,
  index : Int32,
) -> UInt16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_relative_date_time_formatter_formatted_relative_date_time__char_at.invoke_char_i32(
    self.0,
    index,
  )
  value
}

///|
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::char_at_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_relative_date_time_formatter_formatted_relative_date_time__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$FormattedRelativeDateTime", b"length",
  b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.FormattedRelativeDateTime#length()>
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::length(
  self : RelativeDateTimeFormatter_FormattedRelativeDateTime,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_relative_date_time_formatter_formatted_relative_date_time__length.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::length_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_relative_date_time_formatter_formatted_relative_date_time__next_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$FormattedRelativeDateTime", b"nextPosition",
  b"(Landroid/icu/text/ConstrainedFieldPosition;)Z", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.FormattedRelativeDateTime#nextPosition(android.icu.text.ConstrainedFieldPosition)>
pub fn[T : IsConstrainedFieldPosition] RelativeDateTimeFormatter_FormattedRelativeDateTime::next_position(
  self : RelativeDateTimeFormatter_FormattedRelativeDateTime,
  cfpos : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_relative_date_time_formatter_formatted_relative_date_time__next_position.invoke_bool_obj(
    self.0,
    cfpos.as_constrained_field_position().as_jobject(),
  )
  value
}

///|
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::next_position_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_relative_date_time_formatter_formatted_relative_date_time__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$FormattedRelativeDateTime", b"subSequence",
  b"(II)Ljava/lang/CharSequence;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.FormattedRelativeDateTime#subSequence(int,%20int)>
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::sub_sequence(
  self : RelativeDateTimeFormatter_FormattedRelativeDateTime,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_relative_date_time_formatter_formatted_relative_date_time__sub_sequence.invoke_obj_i32_i32(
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
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::sub_sequence_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_relative_date_time_formatter_formatted_relative_date_time__to_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$FormattedRelativeDateTime", b"toCharacterIterator",
  b"()Ljava/text/AttributedCharacterIterator;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.FormattedRelativeDateTime#toCharacterIterator()>
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::to_character_iterator(
  self : RelativeDateTimeFormatter_FormattedRelativeDateTime,
) -> @JavaText.AttributedCharacterIterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_relative_date_time_formatter_formatted_relative_date_time__to_character_iterator.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaText.AttributedCharacterIterator::from_jobject(obj))
  }
}

///|
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::to_character_iterator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_relative_date_time_formatter_formatted_relative_date_time__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/RelativeDateTimeFormatter$FormattedRelativeDateTime", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/RelativeDateTimeFormatter.FormattedRelativeDateTime#toString()>
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::to_string_(
  self : RelativeDateTimeFormatter_FormattedRelativeDateTime,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_relative_date_time_formatter_formatted_relative_date_time__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::to_string__available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] RelativeDateTimeFormatter_FormattedRelativeDateTime::cast(
  obj : T,
) -> RelativeDateTimeFormatter_FormattedRelativeDateTime? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::is_empty(
  self : RelativeDateTimeFormatter_FormattedRelativeDateTime,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::chars(
  self : RelativeDateTimeFormatter_FormattedRelativeDateTime,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn RelativeDateTimeFormatter_FormattedRelativeDateTime::code_points(
  self : RelativeDateTimeFormatter_FormattedRelativeDateTime,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
