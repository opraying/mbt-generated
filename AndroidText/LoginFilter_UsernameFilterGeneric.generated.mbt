///|
/// This filter rejects characters in the user name that are not compatible with Google login.
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter.UsernameFilterGeneric>
/// java: android.text.LoginFilter$UsernameFilterGeneric
pub struct LoginFilter_UsernameFilterGeneric(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LoginFilter_UsernameFilterGeneric with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LoginFilter_UsernameFilterGeneric with fn from_jobject(
  obj,
) {
  LoginFilter_UsernameFilterGeneric(obj)
}

///|
pub impl @JniRuntime.JavaObject for LoginFilter_UsernameFilterGeneric with fn static_class_name() {
  Some(b"android/text/LoginFilter$UsernameFilterGeneric")
}

///|
pub impl Eq for LoginFilter_UsernameFilterGeneric with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LoginFilter_UsernameFilterGeneric with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LoginFilter_UsernameFilterGeneric with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LoginFilter_UsernameFilterGeneric with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LoginFilter_UsernameFilterGeneric with Eq::{equal, not_equal}

///|
pub extend LoginFilter_UsernameFilterGeneric with Hash::{hash_combine, hash}

///|
pub extend LoginFilter_UsernameFilterGeneric with Show::{output, to_string}

///|
pub impl @debug.Debug for LoginFilter_UsernameFilterGeneric with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LoginFilter_UsernameFilterGeneric",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LoginFilter_UsernameFilterGeneric with @debug.Debug::{to_repr}

///|
pub(open) trait IsLoginFilter_UsernameFilterGeneric {
  fn as_login_filter_username_filter_generic(Self) -> LoginFilter_UsernameFilterGeneric
}

///|
pub impl IsLoginFilter_UsernameFilterGeneric for LoginFilter_UsernameFilterGeneric with fn as_login_filter_username_filter_generic(
  self,
) {
  self
}

///|
pub extend LoginFilter_UsernameFilterGeneric with IsLoginFilter_UsernameFilterGeneric::{
  as_login_filter_username_filter_generic,
}

///|
pub impl IsInputFilter for LoginFilter_UsernameFilterGeneric with fn as_input_filter(
  self,
) {
  InputFilter::from_jobject(self.0)
}

///|
pub extend LoginFilter_UsernameFilterGeneric with IsInputFilter::{
  as_input_filter,
}

///|
pub impl IsLoginFilter for LoginFilter_UsernameFilterGeneric with fn as_login_filter(
  self,
) {
  LoginFilter::from_jobject(self.0)
}

///|
pub extend LoginFilter_UsernameFilterGeneric with IsLoginFilter::{
  as_login_filter,
}

///|
pub impl @JavaLang.IsObject for LoginFilter_UsernameFilterGeneric with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LoginFilter_UsernameFilterGeneric with @JavaLang.IsObject::{
  as_object,
}

///|
let m_login_filter_username_filter_generic__is_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/LoginFilter$UsernameFilterGeneric", b"isAllowed", b"(C)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter.UsernameFilterGeneric#isAllowed(char)>
pub fn LoginFilter_UsernameFilterGeneric::is_allowed(
  self : LoginFilter_UsernameFilterGeneric,
  c : UInt16,
) -> Bool {
  let args = m_login_filter_username_filter_generic__is_allowed.borrow_args(1)
  args.set_u16(0, c)
  let value = m_login_filter_username_filter_generic__is_allowed.invoke_bool(
    self.0,
    args,
  )
  m_login_filter_username_filter_generic__is_allowed.release_args()
  value
}

///|
let m_login_filter_username_filter_generic__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/LoginFilter$UsernameFilterGeneric", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter.UsernameFilterGeneric#UsernameFilterGeneric()>
pub fn LoginFilter_UsernameFilterGeneric::new() -> LoginFilter_UsernameFilterGeneric {
  let made = m_login_filter_username_filter_generic__new.invoke_new_0()
  match made {
    Some(obj) => LoginFilter_UsernameFilterGeneric::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LoginFilter_UsernameFilterGeneric::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_login_filter_username_filter_generic__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/LoginFilter$UsernameFilterGeneric", b"<init>", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter.UsernameFilterGeneric#UsernameFilterGeneric(boolean)>
pub fn LoginFilter_UsernameFilterGeneric::new_bool(
  append_invalid : Bool,
) -> LoginFilter_UsernameFilterGeneric {
  let args = m_login_filter_username_filter_generic__new_bool.borrow_args(1)
  args.set_bool(0, append_invalid)
  let made = m_login_filter_username_filter_generic__new_bool.invoke_new(args)
  m_login_filter_username_filter_generic__new_bool.release_args()
  match made {
    Some(obj) => LoginFilter_UsernameFilterGeneric::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LoginFilter_UsernameFilterGeneric::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LoginFilter_UsernameFilterGeneric::cast(
  obj : T,
) -> LoginFilter_UsernameFilterGeneric? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// This method is called when the buffer is going to replace the range dstart &hellip; dend of dest with the new text from the range start &hellip; end of source.
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter#filter(java.lang.CharSequence,%20int,%20int,%20android.text.Spanned,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : IsSpanned] LoginFilter_UsernameFilterGeneric::filter(
  self : LoginFilter_UsernameFilterGeneric,
  source : T0,
  start : Int32,
  end : Int32,
  dest : T3,
  dstart : Int32,
  dend : Int32,
) -> @JavaLang.CharSequence? {
  self.as_login_filter().filter(source, start, end, dest, dstart, dend)
}

///|
/// Called when we start processing filter.
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter#onStart()>
pub fn LoginFilter_UsernameFilterGeneric::on_start(
  self : LoginFilter_UsernameFilterGeneric,
) -> Unit {
  self.as_login_filter().on_start()
}

///|
/// Called whenever we encounter an invalid character.
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter#onInvalidCharacter(char)>
pub fn LoginFilter_UsernameFilterGeneric::on_invalid_character(
  self : LoginFilter_UsernameFilterGeneric,
  c : UInt16,
) -> Unit {
  self.as_login_filter().on_invalid_character(c)
}

///|
/// Called when we're done processing filter
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter#onStop()>
pub fn LoginFilter_UsernameFilterGeneric::on_stop(
  self : LoginFilter_UsernameFilterGeneric,
) -> Unit {
  self.as_login_filter().on_stop()
}
