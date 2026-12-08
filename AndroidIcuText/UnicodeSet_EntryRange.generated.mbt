///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.EntryRange>
/// java: android.icu.text.UnicodeSet$EntryRange
pub struct UnicodeSet_EntryRange(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnicodeSet_EntryRange with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSet_EntryRange with fn from_jobject(
  obj,
) {
  UnicodeSet_EntryRange(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSet_EntryRange with fn static_class_name() {
  Some(b"android/icu/text/UnicodeSet$EntryRange")
}

///|
pub impl Eq for UnicodeSet_EntryRange with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnicodeSet_EntryRange with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnicodeSet_EntryRange with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnicodeSet_EntryRange with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnicodeSet_EntryRange with Eq::{equal, not_equal}

///|
pub extend UnicodeSet_EntryRange with Hash::{hash_combine, hash}

///|
pub extend UnicodeSet_EntryRange with Show::{output, to_string}

///|
pub impl @debug.Debug for UnicodeSet_EntryRange with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnicodeSet_EntryRange",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnicodeSet_EntryRange with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnicodeSet_EntryRange {
  fn as_unicode_set_entry_range(Self) -> UnicodeSet_EntryRange
}

///|
pub impl IsUnicodeSet_EntryRange for UnicodeSet_EntryRange with fn as_unicode_set_entry_range(
  self,
) {
  self
}

///|
pub extend UnicodeSet_EntryRange with IsUnicodeSet_EntryRange::{
  as_unicode_set_entry_range,
}

///|
pub impl @JavaLang.IsObject for UnicodeSet_EntryRange with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnicodeSet_EntryRange with @JavaLang.IsObject::{as_object}

///|
let f_unicode_set_entry_range__codepoint : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSet$EntryRange", b"codepoint", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.EntryRange#codepoint>
pub fn UnicodeSet_EntryRange::get_codepoint(
  self : UnicodeSet_EntryRange,
) -> Int32 {
  f_unicode_set_entry_range__codepoint.get_i32(self.0)
}

///|
pub fn UnicodeSet_EntryRange::set_codepoint(
  self : UnicodeSet_EntryRange,
  value : Int32,
) -> Unit {
  f_unicode_set_entry_range__codepoint.set_i32(self.0, value)
}

///|
let f_unicode_set_entry_range__codepoint_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSet$EntryRange", b"codepointEnd", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.EntryRange#codepointEnd>
pub fn UnicodeSet_EntryRange::get_codepoint_end(
  self : UnicodeSet_EntryRange,
) -> Int32 {
  f_unicode_set_entry_range__codepoint_end.get_i32(self.0)
}

///|
pub fn UnicodeSet_EntryRange::set_codepoint_end(
  self : UnicodeSet_EntryRange,
  value : Int32,
) -> Unit {
  f_unicode_set_entry_range__codepoint_end.set_i32(self.0, value)
}

///|
let m_unicode_set_entry_range__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSet$EntryRange", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSet.EntryRange#toString()>
pub fn UnicodeSet_EntryRange::to_string_(
  self : UnicodeSet_EntryRange,
) -> String? {
  let value = m_unicode_set_entry_range__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UnicodeSet_EntryRange::cast(
  obj : T,
) -> UnicodeSet_EntryRange? {
  @JniRuntime.cast(obj.as_jobject())
}
