///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator>
/// java: android.icu.text.Edits$Iterator
pub struct Edits_Iterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Edits_Iterator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Edits_Iterator with fn from_jobject(obj) {
  Edits_Iterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for Edits_Iterator with fn static_class_name() {
  Some(b"android/icu/text/Edits$Iterator")
}

///|
pub impl Eq for Edits_Iterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Edits_Iterator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Edits_Iterator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Edits_Iterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Edits_Iterator with Eq::{equal, not_equal}

///|
pub extend Edits_Iterator with Hash::{hash_combine, hash}

///|
pub extend Edits_Iterator with Show::{output, to_string}

///|
pub impl @debug.Debug for Edits_Iterator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Edits_Iterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Edits_Iterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsEdits_Iterator {
  fn as_edits_iterator(Self) -> Edits_Iterator
}

///|
pub impl IsEdits_Iterator for Edits_Iterator with fn as_edits_iterator(self) {
  self
}

///|
pub extend Edits_Iterator with IsEdits_Iterator::{as_edits_iterator}

///|
pub impl @JavaLang.IsObject for Edits_Iterator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Edits_Iterator with @JavaLang.IsObject::{as_object}

///|
let m_edits_iterator__destination_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits$Iterator", b"destinationIndex", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator#destinationIndex()>
pub fn Edits_Iterator::destination_index(
  self : Edits_Iterator,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits_iterator__destination_index.invoke_i32_0(self.0)
  value
}

///|
pub fn Edits_Iterator::destination_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits_iterator__destination_index_from_source_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits$Iterator", b"destinationIndexFromSourceIndex", b"(I)I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator#destinationIndexFromSourceIndex(int)>
pub fn Edits_Iterator::destination_index_from_source_index(
  self : Edits_Iterator,
  i : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits_iterator__destination_index_from_source_index.invoke_i32_i32(
    self.0,
    i,
  )
  value
}

///|
pub fn Edits_Iterator::destination_index_from_source_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits_iterator__find_destination_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits$Iterator", b"findDestinationIndex", b"(I)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator#findDestinationIndex(int)>
pub fn Edits_Iterator::find_destination_index(
  self : Edits_Iterator,
  i : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits_iterator__find_destination_index.invoke_bool_i32(
    self.0,
    i,
  )
  value
}

///|
pub fn Edits_Iterator::find_destination_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits_iterator__find_source_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits$Iterator", b"findSourceIndex", b"(I)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator#findSourceIndex(int)>
pub fn Edits_Iterator::find_source_index(
  self : Edits_Iterator,
  i : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits_iterator__find_source_index.invoke_bool_i32(self.0, i)
  value
}

///|
pub fn Edits_Iterator::find_source_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits_iterator__has_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits$Iterator", b"hasChange", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator#hasChange()>
pub fn Edits_Iterator::has_change(
  self : Edits_Iterator,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits_iterator__has_change.invoke_bool_0(self.0)
  value
}

///|
pub fn Edits_Iterator::has_change_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits_iterator__new_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits$Iterator", b"newLength", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator#newLength()>
pub fn Edits_Iterator::new_length(
  self : Edits_Iterator,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits_iterator__new_length.invoke_i32_0(self.0)
  value
}

///|
pub fn Edits_Iterator::new_length_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits_iterator__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits$Iterator", b"next", b"()Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator#next()>
pub fn Edits_Iterator::next(
  self : Edits_Iterator,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits_iterator__next.invoke_bool_0(self.0)
  value
}

///|
pub fn Edits_Iterator::next_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits_iterator__old_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits$Iterator", b"oldLength", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator#oldLength()>
pub fn Edits_Iterator::old_length(
  self : Edits_Iterator,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits_iterator__old_length.invoke_i32_0(self.0)
  value
}

///|
pub fn Edits_Iterator::old_length_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits_iterator__replacement_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits$Iterator", b"replacementIndex", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator#replacementIndex()>
pub fn Edits_Iterator::replacement_index(
  self : Edits_Iterator,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits_iterator__replacement_index.invoke_i32_0(self.0)
  value
}

///|
pub fn Edits_Iterator::replacement_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits_iterator__source_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits$Iterator", b"sourceIndex", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator#sourceIndex()>
pub fn Edits_Iterator::source_index(
  self : Edits_Iterator,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits_iterator__source_index.invoke_i32_0(self.0)
  value
}

///|
pub fn Edits_Iterator::source_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits_iterator__source_index_from_destination_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits$Iterator", b"sourceIndexFromDestinationIndex", b"(I)I",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator#sourceIndexFromDestinationIndex(int)>
pub fn Edits_Iterator::source_index_from_destination_index(
  self : Edits_Iterator,
  i : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits_iterator__source_index_from_destination_index.invoke_i32_i32(
    self.0,
    i,
  )
  value
}

///|
pub fn Edits_Iterator::source_index_from_destination_index_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_edits_iterator__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/Edits$Iterator", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/Edits.Iterator#toString()>
pub fn Edits_Iterator::to_string_(
  self : Edits_Iterator,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_edits_iterator__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn Edits_Iterator::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Edits_Iterator::cast(
  obj : T,
) -> Edits_Iterator? {
  @JniRuntime.cast(obj.as_jobject())
}
