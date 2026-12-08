///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.FormattedList>
/// java: android.icu.text.ListFormatter$FormattedList
pub struct ListFormatter_FormattedList(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListFormatter_FormattedList with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListFormatter_FormattedList with fn from_jobject(
  obj,
) {
  ListFormatter_FormattedList(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListFormatter_FormattedList with fn static_class_name() {
  Some(b"android/icu/text/ListFormatter$FormattedList")
}

///|
pub impl Eq for ListFormatter_FormattedList with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListFormatter_FormattedList with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListFormatter_FormattedList with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListFormatter_FormattedList with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListFormatter_FormattedList with Eq::{equal, not_equal}

///|
pub extend ListFormatter_FormattedList with Hash::{hash_combine, hash}

///|
pub extend ListFormatter_FormattedList with Show::{output, to_string}

///|
pub impl @debug.Debug for ListFormatter_FormattedList with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListFormatter_FormattedList",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListFormatter_FormattedList with @debug.Debug::{to_repr}

///|
pub(open) trait IsListFormatter_FormattedList {
  fn as_list_formatter_formatted_list(Self) -> ListFormatter_FormattedList
}

///|
pub impl IsListFormatter_FormattedList for ListFormatter_FormattedList with fn as_list_formatter_formatted_list(
  self,
) {
  self
}

///|
pub extend ListFormatter_FormattedList with IsListFormatter_FormattedList::{
  as_list_formatter_formatted_list,
}

///|
pub impl IsFormattedValue for ListFormatter_FormattedList with fn as_formatted_value(
  self,
) {
  FormattedValue::from_jobject(self.0)
}

///|
pub extend ListFormatter_FormattedList with IsFormattedValue::{
  as_formatted_value,
}

///|
pub impl @JavaLang.IsCharSequence for ListFormatter_FormattedList with fn as_char_sequence(
  self,
) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend ListFormatter_FormattedList with @JavaLang.IsCharSequence::{
  as_char_sequence,
}

///|
pub impl @JavaLang.IsObject for ListFormatter_FormattedList with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListFormatter_FormattedList with @JavaLang.IsObject::{as_object}

///|
let m_list_formatter_formatted_list__append_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter$FormattedList", b"appendTo", b"(Ljava/lang/Appendable;)Ljava/lang/Appendable;",
  false,
)

///|
/// signature: <A::Ljava/lang/Appendable;>(TA;)TA;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.FormattedList#appendTo(java.lang.Appendable)>
pub fn[A : @JniRuntime.JavaObject] ListFormatter_FormattedList::append_to(
  self : ListFormatter_FormattedList,
  appendable : A,
) -> A? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_list_formatter_formatted_list__append_to.invoke_obj_obj(
    self.0,
    appendable.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(A::from_jobject(obj))
  }
}

///|
pub fn ListFormatter_FormattedList::append_to_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter_formatted_list__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter$FormattedList", b"charAt", b"(I)C", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.FormattedList#charAt(int)>
pub fn ListFormatter_FormattedList::char_at(
  self : ListFormatter_FormattedList,
  index : Int32,
) -> UInt16 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_list_formatter_formatted_list__char_at.invoke_char_i32(
    self.0,
    index,
  )
  value
}

///|
pub fn ListFormatter_FormattedList::char_at_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter_formatted_list__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter$FormattedList", b"length", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.FormattedList#length()>
pub fn ListFormatter_FormattedList::length(
  self : ListFormatter_FormattedList,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_list_formatter_formatted_list__length.invoke_i32_0(self.0)
  value
}

///|
pub fn ListFormatter_FormattedList::length_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter_formatted_list__next_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter$FormattedList", b"nextPosition", b"(Landroid/icu/text/ConstrainedFieldPosition;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.FormattedList#nextPosition(android.icu.text.ConstrainedFieldPosition)>
pub fn[T : IsConstrainedFieldPosition] ListFormatter_FormattedList::next_position(
  self : ListFormatter_FormattedList,
  cfpos : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_list_formatter_formatted_list__next_position.invoke_bool_obj(
    self.0,
    cfpos.as_constrained_field_position().as_jobject(),
  )
  value
}

///|
pub fn ListFormatter_FormattedList::next_position_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter_formatted_list__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter$FormattedList", b"subSequence", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.FormattedList#subSequence(int,%20int)>
pub fn ListFormatter_FormattedList::sub_sequence(
  self : ListFormatter_FormattedList,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_list_formatter_formatted_list__sub_sequence.invoke_obj_i32_i32(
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
pub fn ListFormatter_FormattedList::sub_sequence_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter_formatted_list__to_character_iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter$FormattedList", b"toCharacterIterator", b"()Ljava/text/AttributedCharacterIterator;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.FormattedList#toCharacterIterator()>
pub fn ListFormatter_FormattedList::to_character_iterator(
  self : ListFormatter_FormattedList,
) -> @JavaText.AttributedCharacterIterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_list_formatter_formatted_list__to_character_iterator.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaText.AttributedCharacterIterator::from_jobject(obj))
  }
}

///|
pub fn ListFormatter_FormattedList::to_character_iterator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_list_formatter_formatted_list__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/ListFormatter$FormattedList", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/ListFormatter.FormattedList#toString()>
pub fn ListFormatter_FormattedList::to_string_(
  self : ListFormatter_FormattedList,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_list_formatter_formatted_list__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn ListFormatter_FormattedList::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] ListFormatter_FormattedList::cast(
  obj : T,
) -> ListFormatter_FormattedList? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn ListFormatter_FormattedList::is_empty(
  self : ListFormatter_FormattedList,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn ListFormatter_FormattedList::chars(
  self : ListFormatter_FormattedList,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn ListFormatter_FormattedList::code_points(
  self : ListFormatter_FormattedList,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
