///|
/// An AlteredCharSequence is a CharSequence that is largely mirrored from another CharSequence, except that a specified range of characters are mirrored from a different char array instead.
/// Docs: <https://developer.android.com/reference/android/text/AlteredCharSequence>
/// java: android.text.AlteredCharSequence
pub struct AlteredCharSequence(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AlteredCharSequence with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AlteredCharSequence with fn from_jobject(
  obj,
) {
  AlteredCharSequence(obj)
}

///|
pub impl @JniRuntime.JavaObject for AlteredCharSequence with fn static_class_name() {
  Some(b"android/text/AlteredCharSequence")
}

///|
pub impl Eq for AlteredCharSequence with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AlteredCharSequence with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AlteredCharSequence with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AlteredCharSequence with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AlteredCharSequence with Eq::{equal, not_equal}

///|
pub extend AlteredCharSequence with Hash::{hash_combine, hash}

///|
pub extend AlteredCharSequence with Show::{output, to_string}

///|
pub impl @debug.Debug for AlteredCharSequence with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AlteredCharSequence",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AlteredCharSequence with @debug.Debug::{to_repr}

///|
pub(open) trait IsAlteredCharSequence {
  fn as_altered_char_sequence(Self) -> AlteredCharSequence
}

///|
pub impl IsAlteredCharSequence for AlteredCharSequence with fn as_altered_char_sequence(
  self,
) {
  self
}

///|
pub extend AlteredCharSequence with IsAlteredCharSequence::{
  as_altered_char_sequence,
}

///|
pub impl IsGetChars for AlteredCharSequence with fn as_get_chars(self) {
  GetChars::from_jobject(self.0)
}

///|
pub extend AlteredCharSequence with IsGetChars::{as_get_chars}

///|
pub impl @JavaLang.IsCharSequence for AlteredCharSequence with fn as_char_sequence(
  self,
) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend AlteredCharSequence with @JavaLang.IsCharSequence::{as_char_sequence}

///|
pub impl @JavaLang.IsObject for AlteredCharSequence with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AlteredCharSequence with @JavaLang.IsObject::{as_object}

///|
let m_altered_char_sequence__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AlteredCharSequence", b"charAt", b"(I)C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/AlteredCharSequence#charAt(int)>
pub fn AlteredCharSequence::char_at(
  self : AlteredCharSequence,
  off : Int32,
) -> UInt16 {
  let value = m_altered_char_sequence__char_at.invoke_char_i32(self.0, off)
  value
}

///|
let m_altered_char_sequence__get_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AlteredCharSequence", b"getChars", b"(II[CI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/AlteredCharSequence#getChars(int,%20int,%20char[],%20int)>
pub fn AlteredCharSequence::get_chars(
  self : AlteredCharSequence,
  start : Int32,
  end : Int32,
  dest : @JniRuntime.JCharArray,
  off : Int32,
) -> Unit {
  let args = m_altered_char_sequence__get_chars.borrow_args(4)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = dest.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, off)
  m_altered_char_sequence__get_chars.invoke_void(self.0, args)
  m_altered_char_sequence__get_chars.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_altered_char_sequence__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AlteredCharSequence", b"length", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/AlteredCharSequence#length()>
pub fn AlteredCharSequence::length(self : AlteredCharSequence) -> Int32 {
  let value = m_altered_char_sequence__length.invoke_i32_0(self.0)
  value
}

///|
let m_altered_char_sequence__make : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AlteredCharSequence", b"make", b"(Ljava/lang/CharSequence;[CII)Landroid/text/AlteredCharSequence;",
  true,
)

///|
/// Create an AlteredCharSequence whose text (and possibly spans) are mirrored from source, except that the range of offsets substart inclusive to subend exclusive are mirrored instead
/// Docs: <https://developer.android.com/reference/android/text/AlteredCharSequence#make(java.lang.CharSequence,%20char[],%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] AlteredCharSequence::make(
  source : T,
  sub : @JniRuntime.JCharArray,
  substart : Int32,
  subend : Int32,
) -> AlteredCharSequence? {
  let args = m_altered_char_sequence__make.borrow_args(4)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = sub.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, substart)
  args.set_i32(3, subend)
  let value = m_altered_char_sequence__make.invoke_static_obj(args)
  m_altered_char_sequence__make.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(AlteredCharSequence::from_jobject(obj))
  }
}

///|
let m_altered_char_sequence__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AlteredCharSequence", b"subSequence", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/AlteredCharSequence#subSequence(int,%20int)>
pub fn AlteredCharSequence::sub_sequence(
  self : AlteredCharSequence,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_altered_char_sequence__sub_sequence.invoke_obj_i32_i32(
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
let m_altered_char_sequence__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/AlteredCharSequence", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/AlteredCharSequence#toString()>
pub fn AlteredCharSequence::to_string_(self : AlteredCharSequence) -> String? {
  let value = m_altered_char_sequence__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AlteredCharSequence::cast(
  obj : T,
) -> AlteredCharSequence? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn AlteredCharSequence::is_empty(
  self : AlteredCharSequence,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn AlteredCharSequence::chars(
  self : AlteredCharSequence,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn AlteredCharSequence::code_points(
  self : AlteredCharSequence,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
