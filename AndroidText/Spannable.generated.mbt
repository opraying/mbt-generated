///|
/// This is the interface for text to which markup objects can be attached and detached.
/// Docs: <https://developer.android.com/reference/android/text/Spannable>
/// java: android.text.Spannable
pub struct Spannable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Spannable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Spannable with fn from_jobject(obj) {
  Spannable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Spannable with fn static_class_name() {
  Some(b"android/text/Spannable")
}

///|
pub impl Eq for Spannable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Spannable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Spannable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Spannable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Spannable with Eq::{equal, not_equal}

///|
pub extend Spannable with Hash::{hash_combine, hash}

///|
pub extend Spannable with Show::{output, to_string}

///|
pub impl @debug.Debug for Spannable with fn to_repr(self) {
  @debug.Repr::opaque_("Spannable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Spannable with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpannable {
  fn as_spannable(Self) -> Spannable
}

///|
pub impl IsSpannable for Spannable with fn as_spannable(self) {
  self
}

///|
pub extend Spannable with IsSpannable::{as_spannable}

///|
pub impl IsSpanned for Spannable with fn as_spanned(self) {
  Spanned::from_jobject(self.0)
}

///|
pub extend Spannable with IsSpanned::{as_spanned}

///|
pub impl @JavaLang.IsCharSequence for Spannable with fn as_char_sequence(self) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend Spannable with @JavaLang.IsCharSequence::{as_char_sequence}

///|
pub impl @JavaLang.IsObject for Spannable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Spannable with @JavaLang.IsObject::{as_object}

///|
let m_spannable__remove_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Spannable", b"removeSpan", b"(Ljava/lang/Object;)V", false,
)

///|
/// Remove the specified object from the range of text to which it was attached, if any.
/// Docs: <https://developer.android.com/reference/android/text/Spannable#removeSpan(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Spannable::remove_span(
  self : Spannable,
  what : T,
) -> Unit {
  m_spannable__remove_span.invoke_void_obj(
    self.0,
    what.as_object().as_jobject(),
  )
}

///|
let m_spannable__set_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Spannable", b"setSpan", b"(Ljava/lang/Object;III)V", false,
)

///|
/// Attach the specified markup object to the range start&hellip;end of the text, or move the object to that range if it was already attached elsewhere.
/// Docs: <https://developer.android.com/reference/android/text/Spannable#setSpan(java.lang.Object,%20int,%20int,%20int)>
pub fn[T : @JavaLang.IsObject] Spannable::set_span(
  self : Spannable,
  what : T,
  start : Int32,
  end : Int32,
  flags : Int32,
) -> Unit {
  let args = m_spannable__set_span.borrow_args(4)
  let held0 = what.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, flags)
  m_spannable__set_span.invoke_void(self.0, args)
  m_spannable__set_span.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn[T : @JniRuntime.JavaObject] Spannable::cast(obj : T) -> Spannable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return an array of the markup objects attached to the specified slice of this CharSequence and whose type is the specified type or a subclass of it.
/// signature: <T:Ljava/lang/Object;>(IILjava/lang/Class<TT;>;)[TT;
/// Docs: <https://developer.android.com/reference/android/text/Spanned#getSpans(int,%20int,%20java.lang.Class)>
pub fn[T] Spannable::get_spans(
  self : Spannable,
  start : Int32,
  end : Int32,
  type_ : @JavaLang.Class[T],
) -> @JniRuntime.JObjectArray[T]? {
  self.as_spanned().get_spans(start, end, type_)
}

///|
/// Return the beginning of the range of text to which the specified markup object is attached, or -1 if the object is not attached.
/// Docs: <https://developer.android.com/reference/android/text/Spanned#getSpanStart(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Spannable::get_span_start(
  self : Spannable,
  tag : T,
) -> Int32 {
  self.as_spanned().get_span_start(tag)
}

///|
/// Return the end of the range of text to which the specified markup object is attached, or -1 if the object is not attached.
/// Docs: <https://developer.android.com/reference/android/text/Spanned#getSpanEnd(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Spannable::get_span_end(
  self : Spannable,
  tag : T,
) -> Int32 {
  self.as_spanned().get_span_end(tag)
}

///|
/// Return the flags that were specified when `Spannable#setSpan` was used to attach the specified markup object, or 0 if the specified object has not been attached.
/// Docs: <https://developer.android.com/reference/android/text/Spanned#getSpanFlags(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Spannable::get_span_flags(
  self : Spannable,
  tag : T,
) -> Int32 {
  self.as_spanned().get_span_flags(tag)
}

///|
/// Return the first offset greater than start where a markup object of class type begins or ends, or limit if there are no starts or ends greater than start but less than limit.
/// Docs: <https://developer.android.com/reference/android/text/Spanned#nextSpanTransition(int,%20int,%20java.lang.Class)>
pub fn[T : @JavaLang.IsClass] Spannable::next_span_transition(
  self : Spannable,
  start : Int32,
  limit : Int32,
  type_ : T,
) -> Int32 {
  self.as_spanned().next_span_transition(start, limit, type_)
}

///|
/// Returns the length of this character sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#length()>
pub fn Spannable::length(self : Spannable) -> Int32 {
  self.as_char_sequence().length()
}

///|
/// Returns the `char` value at the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#charAt(int)>
pub fn Spannable::char_at(self : Spannable, index : Int32) -> UInt16 {
  self.as_char_sequence().char_at(index)
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn Spannable::is_empty(self : Spannable) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a `CharSequence` that is a subsequence of this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#subSequence(int,%20int)>
pub fn Spannable::sub_sequence(
  self : Spannable,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence {
  self.as_char_sequence().sub_sequence(start, end)
}

///|
/// Returns a string containing the characters in this sequence in the same order as this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#toString()>
pub fn Spannable::to_string_(self : Spannable) -> String {
  self.as_char_sequence().to_string_()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn Spannable::chars(self : Spannable) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn Spannable::code_points(self : Spannable) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
