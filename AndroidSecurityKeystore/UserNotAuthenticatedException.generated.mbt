///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/UserNotAuthenticatedException>
/// java: android.security.keystore.UserNotAuthenticatedException
pub struct UserNotAuthenticatedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserNotAuthenticatedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserNotAuthenticatedException with fn from_jobject(
  obj,
) {
  UserNotAuthenticatedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserNotAuthenticatedException with fn static_class_name() {
  Some(b"android/security/keystore/UserNotAuthenticatedException")
}

///|
pub impl Eq for UserNotAuthenticatedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserNotAuthenticatedException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserNotAuthenticatedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserNotAuthenticatedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserNotAuthenticatedException with Eq::{equal, not_equal}

///|
pub extend UserNotAuthenticatedException with Hash::{hash_combine, hash}

///|
pub extend UserNotAuthenticatedException with Show::{output, to_string}

///|
pub impl @debug.Debug for UserNotAuthenticatedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserNotAuthenticatedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserNotAuthenticatedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserNotAuthenticatedException {
  fn as_user_not_authenticated_exception(Self) -> UserNotAuthenticatedException
}

///|
pub impl IsUserNotAuthenticatedException for UserNotAuthenticatedException with fn as_user_not_authenticated_exception(
  self,
) {
  self
}

///|
pub extend UserNotAuthenticatedException with IsUserNotAuthenticatedException::{
  as_user_not_authenticated_exception,
}

///|
pub impl @JavaIo.IsSerializable for UserNotAuthenticatedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend UserNotAuthenticatedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for UserNotAuthenticatedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend UserNotAuthenticatedException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for UserNotAuthenticatedException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserNotAuthenticatedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for UserNotAuthenticatedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend UserNotAuthenticatedException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl @JavaSecurity.IsGeneralSecurityException for UserNotAuthenticatedException with fn as_general_security_exception(
  self,
) {
  @JavaSecurity.GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend UserNotAuthenticatedException with @JavaSecurity.IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
pub impl @JavaSecurity.IsInvalidKeyException for UserNotAuthenticatedException with fn as_invalid_key_exception(
  self,
) {
  @JavaSecurity.InvalidKeyException::from_jobject(self.0)
}

///|
pub extend UserNotAuthenticatedException with @JavaSecurity.IsInvalidKeyException::{
  as_invalid_key_exception,
}

///|
pub impl @JavaSecurity.IsKeyException for UserNotAuthenticatedException with fn as_key_exception(
  self,
) {
  @JavaSecurity.KeyException::from_jobject(self.0)
}

///|
pub extend UserNotAuthenticatedException with @JavaSecurity.IsKeyException::{
  as_key_exception,
}

///|
let m_user_not_authenticated_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/UserNotAuthenticatedException", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/UserNotAuthenticatedException#UserNotAuthenticatedException()>
pub fn UserNotAuthenticatedException::new() -> UserNotAuthenticatedException {
  let made = m_user_not_authenticated_exception__new.invoke_new_0()
  match made {
    Some(obj) => UserNotAuthenticatedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserNotAuthenticatedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_not_authenticated_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/UserNotAuthenticatedException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/UserNotAuthenticatedException#UserNotAuthenticatedException(java.lang.String)>
pub fn UserNotAuthenticatedException::new_string(
  message : String,
) -> UserNotAuthenticatedException {
  let args = m_user_not_authenticated_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_user_not_authenticated_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_user_not_authenticated_exception__new_string.release_args()
  match made {
    Some(obj) => UserNotAuthenticatedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserNotAuthenticatedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_not_authenticated_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/UserNotAuthenticatedException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/UserNotAuthenticatedException#UserNotAuthenticatedException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UserNotAuthenticatedException::new_string_throwable(
  message : String,
  cause : T,
) -> UserNotAuthenticatedException {
  let args = m_user_not_authenticated_exception__new_string_throwable.borrow_args(
    2,
  )
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_user_not_authenticated_exception__new_string_throwable.invoke_new(
    args,
  )
  args.drop_locals()
  m_user_not_authenticated_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => UserNotAuthenticatedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserNotAuthenticatedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserNotAuthenticatedException::cast(
  obj : T,
) -> UserNotAuthenticatedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn UserNotAuthenticatedException::message(
  self : UserNotAuthenticatedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UserNotAuthenticatedException::localized_message(
  self : UserNotAuthenticatedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UserNotAuthenticatedException::cause(
  self : UserNotAuthenticatedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UserNotAuthenticatedException::init_cause(
  self : UserNotAuthenticatedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UserNotAuthenticatedException::to_string_(
  self : UserNotAuthenticatedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UserNotAuthenticatedException::print_stack_trace(
  self : UserNotAuthenticatedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UserNotAuthenticatedException::fill_in_stack_trace(
  self : UserNotAuthenticatedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UserNotAuthenticatedException::stack_trace(
  self : UserNotAuthenticatedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UserNotAuthenticatedException::set_stack_trace(
  self : UserNotAuthenticatedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UserNotAuthenticatedException::add_suppressed(
  self : UserNotAuthenticatedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UserNotAuthenticatedException::suppressed(
  self : UserNotAuthenticatedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
