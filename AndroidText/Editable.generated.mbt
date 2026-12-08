///|
/// This is the interface for text whose content and markup can be changed (as opposed to immutable text like Strings).
/// Docs: <https://developer.android.com/reference/android/text/Editable>
/// java: android.text.Editable
pub struct Editable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Editable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Editable with fn from_jobject(obj) {
  Editable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Editable with fn static_class_name() {
  Some(b"android/text/Editable")
}

///|
pub impl Eq for Editable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Editable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Editable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Editable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Editable with Eq::{equal, not_equal}

///|
pub extend Editable with Hash::{hash_combine, hash}

///|
pub extend Editable with Show::{output, to_string}

///|
pub impl @debug.Debug for Editable with fn to_repr(self) {
  @debug.Repr::opaque_("Editable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Editable with @debug.Debug::{to_repr}

///|
pub(open) trait IsEditable {
  fn as_editable(Self) -> Editable
}

///|
pub impl IsEditable for Editable with fn as_editable(self) {
  self
}

///|
pub extend Editable with IsEditable::{as_editable}

///|
pub impl IsGetChars for Editable with fn as_get_chars(self) {
  GetChars::from_jobject(self.0)
}

///|
pub extend Editable with IsGetChars::{as_get_chars}

///|
pub impl IsSpannable for Editable with fn as_spannable(self) {
  Spannable::from_jobject(self.0)
}

///|
pub extend Editable with IsSpannable::{as_spannable}

///|
pub impl IsSpanned for Editable with fn as_spanned(self) {
  Spanned::from_jobject(self.0)
}

///|
pub extend Editable with IsSpanned::{as_spanned}

///|
pub impl @JavaLang.IsAppendable for Editable with fn as_appendable(self) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend Editable with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsCharSequence for Editable with fn as_char_sequence(self) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend Editable with @JavaLang.IsCharSequence::{as_char_sequence}

///|
pub impl @JavaLang.IsObject for Editable with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Editable with @JavaLang.IsObject::{as_object}

///|
let m_editable__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable", b"append", b"(Ljava/lang/CharSequence;)Landroid/text/Editable;",
  false,
)

///|
/// Convenience for replace(length(), length(), text, 0, text.length())
/// Docs: <https://developer.android.com/reference/android/text/Editable#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Editable::append(
  self : Editable,
  text : T,
) -> Editable? {
  let value = m_editable__append.invoke_obj_obj(self.0, text.to_char_sequence())
  match value {
    None => None
    Some(obj) => Some(Editable::from_jobject(obj))
  }
}

///|
let m_editable__append_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable", b"append", b"(C)Landroid/text/Editable;", false,
)

///|
/// Convenience for append(String.valueOf(text)).
/// Docs: <https://developer.android.com/reference/android/text/Editable#append(char)>
pub fn Editable::append_char(self : Editable, text : UInt16) -> Editable? {
  let args = m_editable__append_char.borrow_args(1)
  args.set_u16(0, text)
  let value = m_editable__append_char.invoke_obj(self.0, args)
  m_editable__append_char.release_args()
  match value {
    None => None
    Some(obj) => Some(Editable::from_jobject(obj))
  }
}

///|
let m_editable__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable", b"append", b"(Ljava/lang/CharSequence;II)Landroid/text/Editable;",
  false,
)

///|
/// Convenience for replace(length(), length(), text, start, end)
/// Docs: <https://developer.android.com/reference/android/text/Editable#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] Editable::append_int_int(
  self : Editable,
  text : T,
  start : Int32,
  end : Int32,
) -> Editable? {
  let args = m_editable__append_int_int.borrow_args(3)
  let held0 = text.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_editable__append_int_int.invoke_obj(self.0, args)
  m_editable__append_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(Editable::from_jobject(obj))
  }
}

///|
let m_editable__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable", b"clear", b"()V", false,
)

///|
/// Convenience for replace(0, length(), "", 0, 0).
/// Docs: <https://developer.android.com/reference/android/text/Editable#clear()>
pub fn Editable::clear(self : Editable) -> Unit {
  m_editable__clear.invoke_void_0(self.0)
}

///|
let m_editable__clear_spans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable", b"clearSpans", b"()V", false,
)

///|
/// Removes all spans from the Editable, as if by calling `#removeSpan` on each of them.
/// Docs: <https://developer.android.com/reference/android/text/Editable#clearSpans()>
pub fn Editable::clear_spans(self : Editable) -> Unit {
  m_editable__clear_spans.invoke_void_0(self.0)
}

///|
let m_editable__delete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable", b"delete", b"(II)Landroid/text/Editable;", false,
)

///|
/// Convenience for replace(st, en, "", 0, 0)
/// Docs: <https://developer.android.com/reference/android/text/Editable#delete(int,%20int)>
pub fn Editable::delete(self : Editable, st : Int32, en : Int32) -> Editable? {
  let value = m_editable__delete.invoke_obj_i32_i32(self.0, st, en)
  match value {
    None => None
    Some(obj) => Some(Editable::from_jobject(obj))
  }
}

///|
let m_editable__filters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable", b"getFilters", b"()[Landroid/text/InputFilter;", false,
)

///|
/// Returns the array of input filters that are currently applied to changes to this Editable.
/// Docs: <https://developer.android.com/reference/android/text/Editable#getFilters()>
pub fn Editable::filters(
  self : Editable,
) -> @JniRuntime.JObjectArray[InputFilter]? {
  let value = m_editable__filters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_editable__insert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable", b"insert", b"(ILjava/lang/CharSequence;)Landroid/text/Editable;",
  false,
)

///|
/// Convenience for replace(where, where, text, 0, text.length());
/// Docs: <https://developer.android.com/reference/android/text/Editable#insert(int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Editable::insert(
  self : Editable,
  where_ : Int32,
  text : T,
) -> Editable? {
  let value = m_editable__insert.invoke_obj_i32_obj(
    self.0,
    where_,
    text.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(Editable::from_jobject(obj))
  }
}

///|
let m_editable__insert_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable", b"insert", b"(ILjava/lang/CharSequence;II)Landroid/text/Editable;",
  false,
)

///|
/// Convenience for replace(where, where, text, start, end)
/// Docs: <https://developer.android.com/reference/android/text/Editable#insert(int,%20java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] Editable::insert_int_int(
  self : Editable,
  where_ : Int32,
  text : T,
  start : Int32,
  end : Int32,
) -> Editable? {
  let args = m_editable__insert_int_int.borrow_args(4)
  args.set_i32(0, where_)
  let held1 = text.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, start)
  args.set_i32(3, end)
  let value = m_editable__insert_int_int.invoke_obj(self.0, args)
  m_editable__insert_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Editable::from_jobject(obj))
  }
}

///|
let m_editable__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable", b"replace", b"(IILjava/lang/CharSequence;)Landroid/text/Editable;",
  false,
)

///|
/// Convenience for replace(st, en, text, 0, text.length())
/// Docs: <https://developer.android.com/reference/android/text/Editable#replace(int,%20int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] Editable::replace(
  self : Editable,
  st : Int32,
  en : Int32,
  text : T,
) -> Editable? {
  let args = m_editable__replace.borrow_args(3)
  args.set_i32(0, st)
  args.set_i32(1, en)
  let held2 = text.to_char_sequence()
  args.set_obj(2, held2)
  let value = m_editable__replace.invoke_obj(self.0, args)
  m_editable__replace.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Editable::from_jobject(obj))
  }
}

///|
let m_editable__replace_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable", b"replace", b"(IILjava/lang/CharSequence;II)Landroid/text/Editable;",
  false,
)

///|
/// Replaces the specified range (st&hellip;en) of text in this Editable with a copy of the slice start&hellip;end from source.
/// Docs: <https://developer.android.com/reference/android/text/Editable#replace(int,%20int,%20java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] Editable::replace_int_int(
  self : Editable,
  st : Int32,
  en : Int32,
  source : T,
  start : Int32,
  end : Int32,
) -> Editable? {
  let args = m_editable__replace_int_int.borrow_args(5)
  args.set_i32(0, st)
  args.set_i32(1, en)
  let held2 = source.to_char_sequence()
  args.set_obj(2, held2)
  args.set_i32(3, start)
  args.set_i32(4, end)
  let value = m_editable__replace_int_int.invoke_obj(self.0, args)
  m_editable__replace_int_int.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Editable::from_jobject(obj))
  }
}

///|
let m_editable__set_filters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Editable", b"setFilters", b"([Landroid/text/InputFilter;)V", false,
)

///|
/// Sets the series of filters that will be called in succession whenever the text of this Editable is changed, each of which has the opportunity to limit or transform the text that is
/// Docs: <https://developer.android.com/reference/android/text/Editable#setFilters(android.text.InputFilter[])>
pub fn Editable::set_filters(
  self : Editable,
  filters : @JniRuntime.JObjectArray[InputFilter],
) -> Unit {
  m_editable__set_filters.invoke_void_obj(self.0, filters.as_jobject())
}

///|
pub fn[T : @JniRuntime.JavaObject] Editable::cast(obj : T) -> Editable? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the length of this character sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#length()>
pub fn Editable::length(self : Editable) -> Int32 {
  self.as_char_sequence().length()
}

///|
/// Returns the `char` value at the specified index.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#charAt(int)>
pub fn Editable::char_at(self : Editable, index : Int32) -> UInt16 {
  self.as_char_sequence().char_at(index)
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn Editable::is_empty(self : Editable) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a `CharSequence` that is a subsequence of this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#subSequence(int,%20int)>
pub fn Editable::sub_sequence(
  self : Editable,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence {
  self.as_char_sequence().sub_sequence(start, end)
}

///|
/// Returns a string containing the characters in this sequence in the same order as this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#toString()>
pub fn Editable::to_string_(self : Editable) -> String {
  self.as_char_sequence().to_string_()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn Editable::chars(self : Editable) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn Editable::code_points(self : Editable) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}

///|
/// Exactly like String.getChars(): copy chars start through end - 1 from this CharSequence into dest beginning at offset destoff.
/// Docs: <https://developer.android.com/reference/android/text/GetChars#getChars(int,%20int,%20char[],%20int)>
pub fn Editable::get_chars(
  self : Editable,
  start : Int32,
  end : Int32,
  dest : @JniRuntime.JCharArray,
  destoff : Int32,
) -> Unit {
  self.as_get_chars().get_chars(start, end, dest, destoff)
}

///|
/// Attach the specified markup object to the range start&hellip;end of the text, or move the object to that range if it was already attached elsewhere.
/// Docs: <https://developer.android.com/reference/android/text/Spannable#setSpan(java.lang.Object,%20int,%20int,%20int)>
pub fn[T : @JavaLang.IsObject] Editable::set_span(
  self : Editable,
  what : T,
  start : Int32,
  end : Int32,
  flags : Int32,
) -> Unit {
  self.as_spannable().set_span(what, start, end, flags)
}

///|
/// Remove the specified object from the range of text to which it was attached, if any.
/// Docs: <https://developer.android.com/reference/android/text/Spannable#removeSpan(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Editable::remove_span(
  self : Editable,
  what : T,
) -> Unit {
  self.as_spannable().remove_span(what)
}

///|
/// Return an array of the markup objects attached to the specified slice of this CharSequence and whose type is the specified type or a subclass of it.
/// signature: <T:Ljava/lang/Object;>(IILjava/lang/Class<TT;>;)[TT;
/// Docs: <https://developer.android.com/reference/android/text/Spanned#getSpans(int,%20int,%20java.lang.Class)>
pub fn[T] Editable::get_spans(
  self : Editable,
  start : Int32,
  end : Int32,
  type_ : @JavaLang.Class[T],
) -> @JniRuntime.JObjectArray[T]? {
  self.as_spanned().get_spans(start, end, type_)
}

///|
/// Return the beginning of the range of text to which the specified markup object is attached, or -1 if the object is not attached.
/// Docs: <https://developer.android.com/reference/android/text/Spanned#getSpanStart(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Editable::get_span_start(
  self : Editable,
  tag : T,
) -> Int32 {
  self.as_spanned().get_span_start(tag)
}

///|
/// Return the end of the range of text to which the specified markup object is attached, or -1 if the object is not attached.
/// Docs: <https://developer.android.com/reference/android/text/Spanned#getSpanEnd(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Editable::get_span_end(
  self : Editable,
  tag : T,
) -> Int32 {
  self.as_spanned().get_span_end(tag)
}

///|
/// Return the flags that were specified when `Spannable#setSpan` was used to attach the specified markup object, or 0 if the specified object has not been attached.
/// Docs: <https://developer.android.com/reference/android/text/Spanned#getSpanFlags(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Editable::get_span_flags(
  self : Editable,
  tag : T,
) -> Int32 {
  self.as_spanned().get_span_flags(tag)
}

///|
/// Return the first offset greater than start where a markup object of class type begins or ends, or limit if there are no starts or ends greater than start but less than limit.
/// Docs: <https://developer.android.com/reference/android/text/Spanned#nextSpanTransition(int,%20int,%20java.lang.Class)>
pub fn[T : @JavaLang.IsClass] Editable::next_span_transition(
  self : Editable,
  start : Int32,
  limit : Int32,
  type_ : T,
) -> Int32 {
  self.as_spanned().next_span_transition(start, limit, type_)
}
