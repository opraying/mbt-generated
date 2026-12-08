///|
/// This is the class for text whose content is immutable but to which markup objects can be attached and detached.
/// Docs: <https://developer.android.com/reference/android/text/SpannableString>
/// java: android.text.SpannableString
pub struct SpannableString(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpannableString with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpannableString with fn from_jobject(obj) {
  SpannableString(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpannableString with fn static_class_name() {
  Some(b"android/text/SpannableString")
}

///|
pub impl Eq for SpannableString with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpannableString with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpannableString with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpannableString with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpannableString with Eq::{equal, not_equal}

///|
pub extend SpannableString with Hash::{hash_combine, hash}

///|
pub extend SpannableString with Show::{output, to_string}

///|
pub impl @debug.Debug for SpannableString with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SpannableString",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpannableString with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpannableString {
  fn as_spannable_string(Self) -> SpannableString
}

///|
pub impl IsSpannableString for SpannableString with fn as_spannable_string(self) {
  self
}

///|
pub extend SpannableString with IsSpannableString::{as_spannable_string}

///|
pub impl IsGetChars for SpannableString with fn as_get_chars(self) {
  GetChars::from_jobject(self.0)
}

///|
pub extend SpannableString with IsGetChars::{as_get_chars}

///|
pub impl IsSpannable for SpannableString with fn as_spannable(self) {
  Spannable::from_jobject(self.0)
}

///|
pub extend SpannableString with IsSpannable::{as_spannable}

///|
pub impl IsSpanned for SpannableString with fn as_spanned(self) {
  Spanned::from_jobject(self.0)
}

///|
pub extend SpannableString with IsSpanned::{as_spanned}

///|
pub impl @JavaLang.IsCharSequence for SpannableString with fn as_char_sequence(
  self,
) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend SpannableString with @JavaLang.IsCharSequence::{as_char_sequence}

///|
pub impl @JavaLang.IsObject for SpannableString with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpannableString with @JavaLang.IsObject::{as_object}

///|
let m_spannable_string__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"charAt", b"(I)C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#charAt(int)>
pub fn SpannableString::char_at(self : SpannableString, i : Int32) -> UInt16 {
  let value = m_spannable_string__char_at.invoke_char_i32(self.0, i)
  value
}

///|
let m_spannable_string__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannableString::equals(
  self : SpannableString,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_spannable_string__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_spannable_string__get_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"getChars", b"(II[CI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#getChars(int,%20int,%20char[],%20int)>
pub fn SpannableString::get_chars(
  self : SpannableString,
  start : Int32,
  end : Int32,
  dest : @JniRuntime.JCharArray,
  off : Int32,
) -> Unit {
  let args = m_spannable_string__get_chars.borrow_args(4)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = dest.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, off)
  m_spannable_string__get_chars.invoke_void(self.0, args)
  m_spannable_string__get_chars.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_spannable_string__get_span_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"getSpanEnd", b"(Ljava/lang/Object;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#getSpanEnd(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannableString::get_span_end(
  self : SpannableString,
  what : T,
) -> Int32 {
  let value = m_spannable_string__get_span_end.invoke_i32_obj(
    self.0,
    what.as_object().as_jobject(),
  )
  value
}

///|
let m_spannable_string__get_span_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"getSpanFlags", b"(Ljava/lang/Object;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#getSpanFlags(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannableString::get_span_flags(
  self : SpannableString,
  what : T,
) -> Int32 {
  let value = m_spannable_string__get_span_flags.invoke_i32_obj(
    self.0,
    what.as_object().as_jobject(),
  )
  value
}

///|
let m_spannable_string__get_span_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"getSpanStart", b"(Ljava/lang/Object;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#getSpanStart(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannableString::get_span_start(
  self : SpannableString,
  what : T,
) -> Int32 {
  let value = m_spannable_string__get_span_start.invoke_i32_obj(
    self.0,
    what.as_object().as_jobject(),
  )
  value
}

///|
let m_spannable_string__get_spans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"getSpans", b"(IILjava/lang/Class;)[Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(IILjava/lang/Class<TT;>;)[TT;
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#getSpans(int,%20int,%20java.lang.Class)>
pub fn[T] SpannableString::get_spans(
  self : SpannableString,
  query_start : Int32,
  query_end : Int32,
  kind : @JavaLang.Class[T],
) -> @JniRuntime.JObjectArray[T]? {
  let args = m_spannable_string__get_spans.borrow_args(3)
  args.set_i32(0, query_start)
  args.set_i32(1, query_end)
  let held2 = kind.as_jobject()
  args.set_obj(2, held2)
  let value = m_spannable_string__get_spans.invoke_obj(self.0, args)
  m_spannable_string__get_spans.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_spannable_string__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#hashCode()>
pub fn SpannableString::hash_code(self : SpannableString) -> Int32 {
  let value = m_spannable_string__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_spannable_string__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"length", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#length()>
pub fn SpannableString::length(self : SpannableString) -> Int32 {
  let value = m_spannable_string__length.invoke_i32_0(self.0)
  value
}

///|
let m_spannable_string__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"<init>", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// For the backward compatibility reasons, this constructor copies all spans including android.text.NoCopySpan}.
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#SpannableString(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SpannableString::new(
  source : T,
) -> SpannableString {
  let made = m_spannable_string__new.invoke_new_obj(source.to_char_sequence())
  match made {
    Some(obj) => SpannableString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SpannableString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_spannable_string__next_span_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"nextSpanTransition", b"(IILjava/lang/Class;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#nextSpanTransition(int,%20int,%20java.lang.Class)>
pub fn[T : @JavaLang.IsClass] SpannableString::next_span_transition(
  self : SpannableString,
  start : Int32,
  limit : Int32,
  kind : T,
) -> Int32 {
  let args = m_spannable_string__next_span_transition.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, limit)
  let held2 = kind.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_spannable_string__next_span_transition.invoke_i32(self.0, args)
  m_spannable_string__next_span_transition.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_spannable_string__remove_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"removeSpan", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#removeSpan(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannableString::remove_span(
  self : SpannableString,
  what : T,
) -> Unit {
  m_spannable_string__remove_span.invoke_void_obj(
    self.0,
    what.as_object().as_jobject(),
  )
}

///|
let m_spannable_string__set_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"setSpan", b"(Ljava/lang/Object;III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#setSpan(java.lang.Object,%20int,%20int,%20int)>
pub fn[T : @JavaLang.IsObject] SpannableString::set_span(
  self : SpannableString,
  what : T,
  start : Int32,
  end : Int32,
  flags : Int32,
) -> Unit {
  let args = m_spannable_string__set_span.borrow_args(4)
  let held0 = what.as_object().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  args.set_i32(3, flags)
  m_spannable_string__set_span.invoke_void(self.0, args)
  m_spannable_string__set_span.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_spannable_string__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"subSequence", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#subSequence(int,%20int)>
pub fn SpannableString::sub_sequence(
  self : SpannableString,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_spannable_string__sub_sequence.invoke_obj_i32_i32(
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
let m_spannable_string__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#toString()>
pub fn SpannableString::to_string_(self : SpannableString) -> String? {
  let value = m_spannable_string__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_spannable_string__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannableString", b"valueOf", b"(Ljava/lang/CharSequence;)Landroid/text/SpannableString;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannableString#valueOf(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SpannableString::value_of(
  source : T,
) -> SpannableString? {
  let value = m_spannable_string__value_of.invoke_static_obj_obj(
    source.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(SpannableString::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SpannableString::cast(
  obj : T,
) -> SpannableString? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn SpannableString::is_empty(
  self : SpannableString,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn SpannableString::chars(
  self : SpannableString,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn SpannableString::code_points(
  self : SpannableString,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
