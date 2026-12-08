///|
/// Abstract class for filtering login-related text (user names and passwords)
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter>
/// java: android.text.LoginFilter
pub struct LoginFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LoginFilter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LoginFilter with fn from_jobject(obj) {
  LoginFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for LoginFilter with fn static_class_name() {
  Some(b"android/text/LoginFilter")
}

///|
pub impl Eq for LoginFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LoginFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LoginFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LoginFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LoginFilter with Eq::{equal, not_equal}

///|
pub extend LoginFilter with Hash::{hash_combine, hash}

///|
pub extend LoginFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for LoginFilter with fn to_repr(self) {
  @debug.Repr::opaque_("LoginFilter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LoginFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsLoginFilter {
  fn as_login_filter(Self) -> LoginFilter
}

///|
pub impl IsLoginFilter for LoginFilter with fn as_login_filter(self) {
  self
}

///|
pub extend LoginFilter with IsLoginFilter::{as_login_filter}

///|
pub impl IsInputFilter for LoginFilter with fn as_input_filter(self) {
  InputFilter::from_jobject(self.0)
}

///|
pub extend LoginFilter with IsInputFilter::{as_input_filter}

///|
pub impl @JavaLang.IsObject for LoginFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LoginFilter with @JavaLang.IsObject::{as_object}

///|
let m_login_filter__filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/LoginFilter", b"filter", b"(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;",
  false,
)

///|
/// This method is called when the buffer is going to replace the range dstart &hellip; dend of dest with the new text from the range start &hellip; end of source.
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter#filter(java.lang.CharSequence,%20int,%20int,%20android.text.Spanned,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : IsSpanned] LoginFilter::filter(
  self : LoginFilter,
  source : T0,
  start : Int32,
  end : Int32,
  dest : T3,
  dstart : Int32,
  dend : Int32,
) -> @JavaLang.CharSequence? {
  let args = m_login_filter__filter.borrow_args(6)
  let held0 = source.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let held3 = dest.as_spanned().as_jobject()
  args.set_obj(3, held3)
  args.set_i32(4, dstart)
  args.set_i32(5, dend)
  let value = m_login_filter__filter.invoke_obj(self.0, args)
  m_login_filter__filter.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_login_filter__is_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/LoginFilter", b"isAllowed", b"(C)Z", false,
)

///|
/// Returns whether or not we allow character c.
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter#isAllowed(char)>
pub fn LoginFilter::is_allowed(self : LoginFilter, c : UInt16) -> Bool {
  let args = m_login_filter__is_allowed.borrow_args(1)
  args.set_u16(0, c)
  let value = m_login_filter__is_allowed.invoke_bool(self.0, args)
  m_login_filter__is_allowed.release_args()
  value
}

///|
let m_login_filter__on_invalid_character : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/LoginFilter", b"onInvalidCharacter", b"(C)V", false,
)

///|
/// Called whenever we encounter an invalid character.
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter#onInvalidCharacter(char)>
pub fn LoginFilter::on_invalid_character(
  self : LoginFilter,
  c : UInt16,
) -> Unit {
  let args = m_login_filter__on_invalid_character.borrow_args(1)
  args.set_u16(0, c)
  m_login_filter__on_invalid_character.invoke_void(self.0, args)
  m_login_filter__on_invalid_character.release_args()
}

///|
let m_login_filter__on_start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/LoginFilter", b"onStart", b"()V", false,
)

///|
/// Called when we start processing filter.
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter#onStart()>
pub fn LoginFilter::on_start(self : LoginFilter) -> Unit {
  m_login_filter__on_start.invoke_void_0(self.0)
}

///|
let m_login_filter__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/LoginFilter", b"onStop", b"()V", false,
)

///|
/// Called when we're done processing filter
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter#onStop()>
pub fn LoginFilter::on_stop(self : LoginFilter) -> Unit {
  m_login_filter__on_stop.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] LoginFilter::cast(obj : T) -> LoginFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
