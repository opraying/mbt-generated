/// Please implement this interface if your CharSequence has a getChars() method like the one in String that is faster than calling charAt() multiple times.
/// Docs: <https://developer.android.com/reference/android/text/GetChars>
/// java: android.text.GetChars
pub struct GetChars(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for GetChars with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for GetChars with from_jobject(obj) {
  GetChars(obj)
}

pub impl @JniRuntime.JavaObject for GetChars with static_class_name() {
  Some(b"android/text/GetChars")
}

pub impl Eq for GetChars with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for GetChars with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for GetChars with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend GetChars with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend GetChars with Eq::{equal, not_equal}

pub extend GetChars with Hash::{hash_combine, hash}

pub extend GetChars with Show::{output, to_string}

pub impl @debug.Debug for GetChars with to_repr(self) {
  @debug.Repr::opaque_("GetChars", @debug.Repr::literal(self.0.to_string()))
}

pub extend GetChars with @debug.Debug::{to_repr}

pub(open) trait IsGetChars {
  as_get_chars(Self) -> GetChars
}

pub impl IsGetChars for GetChars with as_get_chars(self) {
  self
}

pub extend GetChars with IsGetChars::{as_get_chars}

pub impl @JavaLang.IsCharSequence for GetChars with as_char_sequence(self) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

pub extend GetChars with @JavaLang.IsCharSequence::{as_char_sequence}

pub impl @JavaLang.IsObject for GetChars with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend GetChars with @JavaLang.IsObject::{as_object}

let m_get_chars__get_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/text/GetChars", b"getChars", b"(II[CI)V", false)
/// Exactly like String.getChars(): copy chars start through end - 1 from this CharSequence into dest beginning at offset destoff.
/// Docs: <https://developer.android.com/reference/android/text/GetChars#getChars(int,%20int,%20char[],%20int)>
pub fn GetChars::get_chars(self : GetChars, start : Int, end : Int, dest : @JniRuntime.JCharArray, destoff : Int) -> Unit {
  let args = m_get_chars__get_chars.borrow_args(4)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = dest.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, destoff)
  m_get_chars__get_chars.invoke_void(self.0, args)
  m_get_chars__get_chars.release_args()
  @JniRuntime.keepalive(held2)
}

pub fn[T : @JniRuntime.JavaObject] GetChars::cast(obj : T) -> GetChars? {
  @JniRuntime.cast(obj.as_jobject())
}

/// Returns the length of this character sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#length()>
pub fn GetChars::length(self : GetChars) -> Int {
  self.as_char_sequence().length()
}

/// Returns the `char` value at the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#charAt(int)>
pub fn GetChars::char_at(self : GetChars, index : Int) -> UInt16 {
  self.as_char_sequence().char_at(index)
}

/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn GetChars::is_empty(self : GetChars) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

/// Returns a `CharSequence` that is a subsequence of this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#subSequence(int,%20int)>
pub fn GetChars::sub_sequence(self : GetChars, start : Int, end : Int) -> @JavaLang.CharSequence {
  self.as_char_sequence().sub_sequence(start, end)
}

/// Returns a string containing the characters in this sequence in the same order as this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#toString()>
pub fn GetChars::to_string_(self : GetChars) -> String {
  self.as_char_sequence().to_string_()
}

/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn GetChars::chars(self : GetChars) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn GetChars::code_points(self : GetChars) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}

