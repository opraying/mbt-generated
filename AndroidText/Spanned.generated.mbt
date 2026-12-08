///|
/// This is the interface for text that has markup objects attached to ranges of it.
/// Docs: <https://developer.android.com/reference/android/text/Spanned>
/// java: android.text.Spanned
pub struct Spanned(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Spanned with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Spanned with fn from_jobject(obj) {
  Spanned(obj)
}

///|
pub impl @JniRuntime.JavaObject for Spanned with fn static_class_name() {
  Some(b"android/text/Spanned")
}

///|
pub impl Eq for Spanned with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Spanned with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Spanned with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spanned with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spanned with Eq::{equal, not_equal}

///|
pub extend Spanned with Hash::{hash_combine, hash}

///|
pub extend Spanned with Show::{output, to_string}

///|
pub impl @debug.Debug for Spanned with fn to_repr(self) {
  @debug.Repr::opaque_("Spanned", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Spanned with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpanned {
  fn as_spanned(Self) -> Spanned
}

///|
pub impl IsSpanned for Spanned with fn as_spanned(self) {
  self
}

///|
pub extend Spanned with IsSpanned::{as_spanned}

///|
pub impl @JavaLang.IsCharSequence for Spanned with fn as_char_sequence(self) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend Spanned with @JavaLang.IsCharSequence::{as_char_sequence}

///|
pub impl @JavaLang.IsObject for Spanned with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spanned with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_COMPOSING>
pub const Spanned_SPAN_COMPOSING : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_EXCLUSIVE_EXCLUSIVE>
pub const Spanned_SPAN_EXCLUSIVE_EXCLUSIVE : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_EXCLUSIVE_INCLUSIVE>
pub const Spanned_SPAN_EXCLUSIVE_INCLUSIVE : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_INCLUSIVE_EXCLUSIVE>
pub const Spanned_SPAN_INCLUSIVE_EXCLUSIVE : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_INCLUSIVE_INCLUSIVE>
pub const Spanned_SPAN_INCLUSIVE_INCLUSIVE : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_INTERMEDIATE>
pub const Spanned_SPAN_INTERMEDIATE : Int32 = 512

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_MARK_MARK>
pub const Spanned_SPAN_MARK_MARK : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_MARK_POINT>
pub const Spanned_SPAN_MARK_POINT : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_PARAGRAPH>
pub const Spanned_SPAN_PARAGRAPH : Int32 = 51

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_POINT_MARK>
pub const Spanned_SPAN_POINT_MARK : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_POINT_MARK_MASK>
pub const Spanned_SPAN_POINT_MARK_MASK : Int32 = 51

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_POINT_POINT>
pub const Spanned_SPAN_POINT_POINT : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_PRIORITY>
pub const Spanned_SPAN_PRIORITY : Int32 = 16711680

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_PRIORITY_SHIFT>
pub const Spanned_SPAN_PRIORITY_SHIFT : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_USER>
pub const Spanned_SPAN_USER : Int32 = -16777216

///|
/// Docs: <https://developer.android.com/reference/android/text/Spanned#SPAN_USER_SHIFT>
pub const Spanned_SPAN_USER_SHIFT : Int32 = 24

///|
let m_spanned__get_span_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Spanned", b"getSpanEnd", b"(Ljava/lang/Object;)I", false,
)

///|
/// Return the end of the range of text to which the specified markup object is attached, or -1 if the object is not attached.
/// Docs: <https://developer.android.com/reference/android/text/Spanned#getSpanEnd(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Spanned::get_span_end(
  self : Spanned,
  tag : T,
) -> Int32 {
  let value = m_spanned__get_span_end.invoke_i32_obj(
    self.0,
    tag.as_object().as_jobject(),
  )
  value
}

///|
let m_spanned__get_span_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Spanned", b"getSpanFlags", b"(Ljava/lang/Object;)I", false,
)

///|
/// Return the flags that were specified when `Spannable#setSpan` was used to attach the specified markup object, or 0 if the specified object has not been attached.
/// Docs: <https://developer.android.com/reference/android/text/Spanned#getSpanFlags(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Spanned::get_span_flags(
  self : Spanned,
  tag : T,
) -> Int32 {
  let value = m_spanned__get_span_flags.invoke_i32_obj(
    self.0,
    tag.as_object().as_jobject(),
  )
  value
}

///|
let m_spanned__get_span_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Spanned", b"getSpanStart", b"(Ljava/lang/Object;)I", false,
)

///|
/// Return the beginning of the range of text to which the specified markup object is attached, or -1 if the object is not attached.
/// Docs: <https://developer.android.com/reference/android/text/Spanned#getSpanStart(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Spanned::get_span_start(
  self : Spanned,
  tag : T,
) -> Int32 {
  let value = m_spanned__get_span_start.invoke_i32_obj(
    self.0,
    tag.as_object().as_jobject(),
  )
  value
}

///|
let m_spanned__get_spans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Spanned", b"getSpans", b"(IILjava/lang/Class;)[Ljava/lang/Object;",
  false,
)

///|
/// Return an array of the markup objects attached to the specified slice of this CharSequence and whose type is the specified type or a subclass of it.
/// signature: <T:Ljava/lang/Object;>(IILjava/lang/Class<TT;>;)[TT;
/// Docs: <https://developer.android.com/reference/android/text/Spanned#getSpans(int,%20int,%20java.lang.Class)>
pub fn[T] Spanned::get_spans(
  self : Spanned,
  start : Int32,
  end : Int32,
  type_ : @JavaLang.Class[T],
) -> @JniRuntime.JObjectArray[T]? {
  let args = m_spanned__get_spans.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = type_.as_jobject()
  args.set_obj(2, held2)
  let value = m_spanned__get_spans.invoke_obj(self.0, args)
  m_spanned__get_spans.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_spanned__next_span_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Spanned", b"nextSpanTransition", b"(IILjava/lang/Class;)I", false,
)

///|
/// Return the first offset greater than start where a markup object of class type begins or ends, or limit if there are no starts or ends greater than start but less than limit.
/// Docs: <https://developer.android.com/reference/android/text/Spanned#nextSpanTransition(int,%20int,%20java.lang.Class)>
pub fn[T : @JavaLang.IsClass] Spanned::next_span_transition(
  self : Spanned,
  start : Int32,
  limit : Int32,
  type_ : T,
) -> Int32 {
  let args = m_spanned__next_span_transition.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, limit)
  let held2 = type_.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_spanned__next_span_transition.invoke_i32(self.0, args)
  m_spanned__next_span_transition.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Spanned::cast(obj : T) -> Spanned? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the length of this character sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#length()>
pub fn Spanned::length(self : Spanned) -> Int32 {
  self.as_char_sequence().length()
}

///|
/// Returns the `char` value at the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#charAt(int)>
pub fn Spanned::char_at(self : Spanned, index : Int32) -> UInt16 {
  self.as_char_sequence().char_at(index)
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn Spanned::is_empty(self : Spanned) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a `CharSequence` that is a subsequence of this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#subSequence(int,%20int)>
pub fn Spanned::sub_sequence(
  self : Spanned,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence {
  self.as_char_sequence().sub_sequence(start, end)
}

///|
/// Returns a string containing the characters in this sequence in the same order as this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#toString()>
pub fn Spanned::to_string_(self : Spanned) -> String {
  self.as_char_sequence().to_string_()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn Spanned::chars(self : Spanned) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn Spanned::code_points(self : Spanned) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
