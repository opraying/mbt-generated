///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator>
/// java: android.icu.text.UnicodeSetIterator
pub struct UnicodeSetIterator(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnicodeSetIterator with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSetIterator with fn from_jobject(obj) {
  UnicodeSetIterator(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnicodeSetIterator with fn static_class_name() {
  Some(b"android/icu/text/UnicodeSetIterator")
}

///|
pub impl Eq for UnicodeSetIterator with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnicodeSetIterator with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnicodeSetIterator with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnicodeSetIterator with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnicodeSetIterator with Eq::{equal, not_equal}

///|
pub extend UnicodeSetIterator with Hash::{hash_combine, hash}

///|
pub extend UnicodeSetIterator with Show::{output, to_string}

///|
pub impl @debug.Debug for UnicodeSetIterator with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnicodeSetIterator",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnicodeSetIterator with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnicodeSetIterator {
  fn as_unicode_set_iterator(Self) -> UnicodeSetIterator
}

///|
pub impl IsUnicodeSetIterator for UnicodeSetIterator with fn as_unicode_set_iterator(
  self,
) {
  self
}

///|
pub extend UnicodeSetIterator with IsUnicodeSetIterator::{
  as_unicode_set_iterator,
}

///|
pub impl @JavaLang.IsObject for UnicodeSetIterator with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnicodeSetIterator with @JavaLang.IsObject::{as_object}

///|
let f_unicode_set_iterator__is_string : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSetIterator", b"IS_STRING", b"I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator#IS_STRING>
pub fn UnicodeSetIterator::get_is_string() -> Int32 {
  f_unicode_set_iterator__is_string.get_static_i32()
}

///|
pub fn UnicodeSetIterator::set_is_string(value : Int32) -> Unit {
  f_unicode_set_iterator__is_string.set_static_i32(value)
}

///|
let f_unicode_set_iterator__codepoint : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSetIterator", b"codepoint", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator#codepoint>
pub fn UnicodeSetIterator::get_codepoint(self : UnicodeSetIterator) -> Int32 {
  f_unicode_set_iterator__codepoint.get_i32(self.0)
}

///|
pub fn UnicodeSetIterator::set_codepoint(
  self : UnicodeSetIterator,
  value : Int32,
) -> Unit {
  f_unicode_set_iterator__codepoint.set_i32(self.0, value)
}

///|
let f_unicode_set_iterator__codepoint_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSetIterator", b"codepointEnd", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator#codepointEnd>
pub fn UnicodeSetIterator::get_codepoint_end(
  self : UnicodeSetIterator,
) -> Int32 {
  f_unicode_set_iterator__codepoint_end.get_i32(self.0)
}

///|
pub fn UnicodeSetIterator::set_codepoint_end(
  self : UnicodeSetIterator,
  value : Int32,
) -> Unit {
  f_unicode_set_iterator__codepoint_end.set_i32(self.0, value)
}

///|
let f_unicode_set_iterator__string : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/icu/text/UnicodeSetIterator", b"string", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator#string>
pub fn UnicodeSetIterator::get_string(self : UnicodeSetIterator) -> String? {
  match f_unicode_set_iterator__string.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn UnicodeSetIterator::set_string(
  self : UnicodeSetIterator,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_unicode_set_iterator__string.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_unicode_set_iterator__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSetIterator", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator#UnicodeSetIterator()>
pub fn UnicodeSetIterator::new() -> UnicodeSetIterator {
  let made = m_unicode_set_iterator__new.invoke_new_0()
  match made {
    Some(obj) => UnicodeSetIterator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnicodeSetIterator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unicode_set_iterator__new_unicode_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSetIterator", b"<init>", b"(Landroid/icu/text/UnicodeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator#UnicodeSetIterator(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSetIterator::new_unicode_set(
  set : T,
) -> UnicodeSetIterator {
  let made = m_unicode_set_iterator__new_unicode_set.invoke_new_obj(
    set.as_unicode_set().as_jobject(),
  )
  match made {
    Some(obj) => UnicodeSetIterator::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnicodeSetIterator::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unicode_set_iterator__next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSetIterator", b"next", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator#next()>
pub fn UnicodeSetIterator::next(self : UnicodeSetIterator) -> Bool {
  let value = m_unicode_set_iterator__next.invoke_bool_0(self.0)
  value
}

///|
let m_unicode_set_iterator__next_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSetIterator", b"nextRange", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator#nextRange()>
pub fn UnicodeSetIterator::next_range(self : UnicodeSetIterator) -> Bool {
  let value = m_unicode_set_iterator__next_range.invoke_bool_0(self.0)
  value
}

///|
let m_unicode_set_iterator__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSetIterator", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator#reset()>
pub fn UnicodeSetIterator::reset(self : UnicodeSetIterator) -> Unit {
  m_unicode_set_iterator__reset.invoke_void_0(self.0)
}

///|
let m_unicode_set_iterator__reset_unicode_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSetIterator", b"reset", b"(Landroid/icu/text/UnicodeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator#reset(android.icu.text.UnicodeSet)>
pub fn[T : IsUnicodeSet] UnicodeSetIterator::reset_unicode_set(
  self : UnicodeSetIterator,
  uset : T,
) -> Unit {
  m_unicode_set_iterator__reset_unicode_set.invoke_void_obj(
    self.0,
    uset.as_unicode_set().as_jobject(),
  )
}

///|
let m_unicode_set_iterator__skip_to_strings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSetIterator", b"skipToStrings", b"()Landroid/icu/text/UnicodeSetIterator;",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator#skipToStrings()>
pub fn UnicodeSetIterator::skip_to_strings(
  self : UnicodeSetIterator,
) -> UnicodeSetIterator? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_unicode_set_iterator__skip_to_strings.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(UnicodeSetIterator::from_jobject(obj))
  }
}

///|
pub fn UnicodeSetIterator::skip_to_strings_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_unicode_set_iterator__string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/icu/text/UnicodeSetIterator", b"getString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/icu/text/UnicodeSetIterator#getString()>
pub fn UnicodeSetIterator::string(self : UnicodeSetIterator) -> String? {
  let value = m_unicode_set_iterator__string.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UnicodeSetIterator::cast(
  obj : T,
) -> UnicodeSetIterator? {
  @JniRuntime.cast(obj.as_jobject())
}
