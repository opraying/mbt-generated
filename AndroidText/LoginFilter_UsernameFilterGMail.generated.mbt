///|
/// This filter rejects characters in the user name that are not compatible with GMail account creation.
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter.UsernameFilterGMail>
/// java: android.text.LoginFilter$UsernameFilterGMail
pub struct LoginFilter_UsernameFilterGMail(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LoginFilter_UsernameFilterGMail with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LoginFilter_UsernameFilterGMail with fn from_jobject(
  obj,
) {
  LoginFilter_UsernameFilterGMail(obj)
}

///|
pub impl @JniRuntime.JavaObject for LoginFilter_UsernameFilterGMail with fn static_class_name() {
  Some(b"android/text/LoginFilter$UsernameFilterGMail")
}

///|
pub impl Eq for LoginFilter_UsernameFilterGMail with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LoginFilter_UsernameFilterGMail with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LoginFilter_UsernameFilterGMail with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LoginFilter_UsernameFilterGMail with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LoginFilter_UsernameFilterGMail with Eq::{equal, not_equal}

///|
pub extend LoginFilter_UsernameFilterGMail with Hash::{hash_combine, hash}

///|
pub extend LoginFilter_UsernameFilterGMail with Show::{output, to_string}

///|
pub impl @debug.Debug for LoginFilter_UsernameFilterGMail with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LoginFilter_UsernameFilterGMail",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LoginFilter_UsernameFilterGMail with @debug.Debug::{to_repr}

///|
pub(open) trait IsLoginFilter_UsernameFilterGMail {
  fn as_login_filter_username_filter_g_mail(Self) -> LoginFilter_UsernameFilterGMail
}

///|
pub impl IsLoginFilter_UsernameFilterGMail for LoginFilter_UsernameFilterGMail with fn as_login_filter_username_filter_g_mail(
  self,
) {
  self
}

///|
pub extend LoginFilter_UsernameFilterGMail with IsLoginFilter_UsernameFilterGMail::{
  as_login_filter_username_filter_g_mail,
}

///|
pub impl IsInputFilter for LoginFilter_UsernameFilterGMail with fn as_input_filter(
  self,
) {
  InputFilter::from_jobject(self.0)
}

///|
pub extend LoginFilter_UsernameFilterGMail with IsInputFilter::{as_input_filter}

///|
pub impl IsLoginFilter for LoginFilter_UsernameFilterGMail with fn as_login_filter(
  self,
) {
  LoginFilter::from_jobject(self.0)
}

///|
pub extend LoginFilter_UsernameFilterGMail with IsLoginFilter::{as_login_filter}

///|
pub impl @JavaLang.IsObject for LoginFilter_UsernameFilterGMail with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LoginFilter_UsernameFilterGMail with @JavaLang.IsObject::{as_object}

///|
let m_login_filter_username_filter_g_mail__is_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/LoginFilter$UsernameFilterGMail", b"isAllowed", b"(C)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter.UsernameFilterGMail#isAllowed(char)>
pub fn LoginFilter_UsernameFilterGMail::is_allowed(
  self : LoginFilter_UsernameFilterGMail,
  c : UInt16,
) -> Bool {
  let args = m_login_filter_username_filter_g_mail__is_allowed.borrow_args(1)
  args.set_u16(0, c)
  let value = m_login_filter_username_filter_g_mail__is_allowed.invoke_bool(
    self.0,
    args,
  )
  m_login_filter_username_filter_g_mail__is_allowed.release_args()
  value
}

///|
let m_login_filter_username_filter_g_mail__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/LoginFilter$UsernameFilterGMail", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter.UsernameFilterGMail#UsernameFilterGMail()>
pub fn LoginFilter_UsernameFilterGMail::new() -> LoginFilter_UsernameFilterGMail {
  let made = m_login_filter_username_filter_g_mail__new.invoke_new_0()
  match made {
    Some(obj) => LoginFilter_UsernameFilterGMail::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LoginFilter_UsernameFilterGMail::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_login_filter_username_filter_g_mail__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/LoginFilter$UsernameFilterGMail", b"<init>", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter.UsernameFilterGMail#UsernameFilterGMail(boolean)>
pub fn LoginFilter_UsernameFilterGMail::new_bool(
  append_invalid : Bool,
) -> LoginFilter_UsernameFilterGMail {
  let args = m_login_filter_username_filter_g_mail__new_bool.borrow_args(1)
  args.set_bool(0, append_invalid)
  let made = m_login_filter_username_filter_g_mail__new_bool.invoke_new(args)
  m_login_filter_username_filter_g_mail__new_bool.release_args()
  match made {
    Some(obj) => LoginFilter_UsernameFilterGMail::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LoginFilter_UsernameFilterGMail::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LoginFilter_UsernameFilterGMail::cast(
  obj : T,
) -> LoginFilter_UsernameFilterGMail? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// This method is called when the buffer is going to replace the range dstart &hellip; dend of dest with the new text from the range start &hellip; end of source.
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter#filter(java.lang.CharSequence,%20int,%20int,%20android.text.Spanned,%20int,%20int)>
pub fn[T0 : @JavaLang.ToCharSequence, T3 : IsSpanned] LoginFilter_UsernameFilterGMail::filter(
  self : LoginFilter_UsernameFilterGMail,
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
pub fn LoginFilter_UsernameFilterGMail::on_start(
  self : LoginFilter_UsernameFilterGMail,
) -> Unit {
  self.as_login_filter().on_start()
}

///|
/// Called whenever we encounter an invalid character.
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter#onInvalidCharacter(char)>
pub fn LoginFilter_UsernameFilterGMail::on_invalid_character(
  self : LoginFilter_UsernameFilterGMail,
  c : UInt16,
) -> Unit {
  self.as_login_filter().on_invalid_character(c)
}

///|
/// Called when we're done processing filter
/// Docs: <https://developer.android.com/reference/android/text/LoginFilter#onStop()>
pub fn LoginFilter_UsernameFilterGMail::on_stop(
  self : LoginFilter_UsernameFilterGMail,
) -> Unit {
  self.as_login_filter().on_stop()
}
