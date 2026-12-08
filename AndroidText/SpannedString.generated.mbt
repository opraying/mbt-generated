///|
/// This is the class for text whose content and markup are immutable.
/// Docs: <https://developer.android.com/reference/android/text/SpannedString>
/// java: android.text.SpannedString
pub struct SpannedString(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SpannedString with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SpannedString with fn from_jobject(obj) {
  SpannedString(obj)
}

///|
pub impl @JniRuntime.JavaObject for SpannedString with fn static_class_name() {
  Some(b"android/text/SpannedString")
}

///|
pub impl Eq for SpannedString with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SpannedString with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SpannedString with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SpannedString with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SpannedString with Eq::{equal, not_equal}

///|
pub extend SpannedString with Hash::{hash_combine, hash}

///|
pub extend SpannedString with Show::{output, to_string}

///|
pub impl @debug.Debug for SpannedString with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SpannedString",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SpannedString with @debug.Debug::{to_repr}

///|
pub(open) trait IsSpannedString {
  fn as_spanned_string(Self) -> SpannedString
}

///|
pub impl IsSpannedString for SpannedString with fn as_spanned_string(self) {
  self
}

///|
pub extend SpannedString with IsSpannedString::{as_spanned_string}

///|
pub impl IsGetChars for SpannedString with fn as_get_chars(self) {
  GetChars::from_jobject(self.0)
}

///|
pub extend SpannedString with IsGetChars::{as_get_chars}

///|
pub impl IsSpanned for SpannedString with fn as_spanned(self) {
  Spanned::from_jobject(self.0)
}

///|
pub extend SpannedString with IsSpanned::{as_spanned}

///|
pub impl @JavaLang.IsCharSequence for SpannedString with fn as_char_sequence(
  self,
) {
  @JavaLang.CharSequence::from_jobject(self.0)
}

///|
pub extend SpannedString with @JavaLang.IsCharSequence::{as_char_sequence}

///|
pub impl @JavaLang.IsObject for SpannedString with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SpannedString with @JavaLang.IsObject::{as_object}

///|
let m_spanned_string__char_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"charAt", b"(I)C", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#charAt(int)>
pub fn SpannedString::char_at(self : SpannedString, i : Int32) -> UInt16 {
  let value = m_spanned_string__char_at.invoke_char_i32(self.0, i)
  value
}

///|
let m_spanned_string__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannedString::equals(
  self : SpannedString,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_spanned_string__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_spanned_string__get_chars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"getChars", b"(II[CI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#getChars(int,%20int,%20char[],%20int)>
pub fn SpannedString::get_chars(
  self : SpannedString,
  start : Int32,
  end : Int32,
  dest : @JniRuntime.JCharArray,
  off : Int32,
) -> Unit {
  let args = m_spanned_string__get_chars.borrow_args(4)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = dest.as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, off)
  m_spanned_string__get_chars.invoke_void(self.0, args)
  m_spanned_string__get_chars.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_spanned_string__get_span_end : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"getSpanEnd", b"(Ljava/lang/Object;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#getSpanEnd(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannedString::get_span_end(
  self : SpannedString,
  what : T,
) -> Int32 {
  let value = m_spanned_string__get_span_end.invoke_i32_obj(
    self.0,
    what.as_object().as_jobject(),
  )
  value
}

///|
let m_spanned_string__get_span_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"getSpanFlags", b"(Ljava/lang/Object;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#getSpanFlags(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannedString::get_span_flags(
  self : SpannedString,
  what : T,
) -> Int32 {
  let value = m_spanned_string__get_span_flags.invoke_i32_obj(
    self.0,
    what.as_object().as_jobject(),
  )
  value
}

///|
let m_spanned_string__get_span_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"getSpanStart", b"(Ljava/lang/Object;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#getSpanStart(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SpannedString::get_span_start(
  self : SpannedString,
  what : T,
) -> Int32 {
  let value = m_spanned_string__get_span_start.invoke_i32_obj(
    self.0,
    what.as_object().as_jobject(),
  )
  value
}

///|
let m_spanned_string__get_spans : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"getSpans", b"(IILjava/lang/Class;)[Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(IILjava/lang/Class<TT;>;)[TT;
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#getSpans(int,%20int,%20java.lang.Class)>
pub fn[T] SpannedString::get_spans(
  self : SpannedString,
  query_start : Int32,
  query_end : Int32,
  kind : @JavaLang.Class[T],
) -> @JniRuntime.JObjectArray[T]? {
  let args = m_spanned_string__get_spans.borrow_args(3)
  args.set_i32(0, query_start)
  args.set_i32(1, query_end)
  let held2 = kind.as_jobject()
  args.set_obj(2, held2)
  let value = m_spanned_string__get_spans.invoke_obj(self.0, args)
  m_spanned_string__get_spans.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_spanned_string__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#hashCode()>
pub fn SpannedString::hash_code(self : SpannedString) -> Int32 {
  let value = m_spanned_string__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_spanned_string__length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"length", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#length()>
pub fn SpannedString::length(self : SpannedString) -> Int32 {
  let value = m_spanned_string__length.invoke_i32_0(self.0)
  value
}

///|
let m_spanned_string__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"<init>", b"(Ljava/lang/CharSequence;)V", false,
)

///|
/// For the backward compatibility reasons, this constructor copies all spans including android.text.NoCopySpan}.
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#SpannedString(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SpannedString::new(
  source : T,
) -> SpannedString {
  let made = m_spanned_string__new.invoke_new_obj(source.to_char_sequence())
  match made {
    Some(obj) => SpannedString::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SpannedString::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_spanned_string__next_span_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"nextSpanTransition", b"(IILjava/lang/Class;)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#nextSpanTransition(int,%20int,%20java.lang.Class)>
pub fn[T : @JavaLang.IsClass] SpannedString::next_span_transition(
  self : SpannedString,
  start : Int32,
  limit : Int32,
  kind : T,
) -> Int32 {
  let args = m_spanned_string__next_span_transition.borrow_args(3)
  args.set_i32(0, start)
  args.set_i32(1, limit)
  let held2 = kind.as_class().as_jobject()
  args.set_obj(2, held2)
  let value = m_spanned_string__next_span_transition.invoke_i32(self.0, args)
  m_spanned_string__next_span_transition.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_spanned_string__sub_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"subSequence", b"(II)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#subSequence(int,%20int)>
pub fn SpannedString::sub_sequence(
  self : SpannedString,
  start : Int32,
  end : Int32,
) -> @JavaLang.CharSequence? {
  let value = m_spanned_string__sub_sequence.invoke_obj_i32_i32(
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
let m_spanned_string__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#toString()>
pub fn SpannedString::to_string_(self : SpannedString) -> String? {
  let value = m_spanned_string__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_spanned_string__value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/SpannedString", b"valueOf", b"(Ljava/lang/CharSequence;)Landroid/text/SpannedString;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/SpannedString#valueOf(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] SpannedString::value_of(
  source : T,
) -> SpannedString? {
  let value = m_spanned_string__value_of.invoke_static_obj_obj(
    source.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(SpannedString::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SpannedString::cast(
  obj : T,
) -> SpannedString? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns `true` if this character sequence is empty.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#isEmpty()>
pub fn SpannedString::is_empty(
  self : SpannedString,
) -> Bool raise @JniRuntime.JniError {
  self.as_char_sequence().is_empty()
}

///|
/// Returns a stream of `int` zero-extending the `char` values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#chars()>
pub fn SpannedString::chars(self : SpannedString) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().chars()
}

///|
/// Returns a stream of code point values from this sequence.
/// Docs: <https://developer.android.com/reference/java/lang/CharSequence#codePoints()>
pub fn SpannedString::code_points(
  self : SpannedString,
) -> @JavaUtilStream.IntStream {
  self.as_char_sequence().code_points()
}
