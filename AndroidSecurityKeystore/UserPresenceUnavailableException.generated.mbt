///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/UserPresenceUnavailableException>
/// java: android.security.keystore.UserPresenceUnavailableException
pub struct UserPresenceUnavailableException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserPresenceUnavailableException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserPresenceUnavailableException with fn from_jobject(
  obj,
) {
  UserPresenceUnavailableException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserPresenceUnavailableException with fn static_class_name() {
  Some(b"android/security/keystore/UserPresenceUnavailableException")
}

///|
pub impl Eq for UserPresenceUnavailableException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserPresenceUnavailableException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserPresenceUnavailableException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserPresenceUnavailableException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserPresenceUnavailableException with Eq::{equal, not_equal}

///|
pub extend UserPresenceUnavailableException with Hash::{hash_combine, hash}

///|
pub extend UserPresenceUnavailableException with Show::{output, to_string}

///|
pub impl @debug.Debug for UserPresenceUnavailableException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserPresenceUnavailableException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserPresenceUnavailableException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserPresenceUnavailableException {
  fn as_user_presence_unavailable_exception(Self) -> UserPresenceUnavailableException
}

///|
pub impl IsUserPresenceUnavailableException for UserPresenceUnavailableException with fn as_user_presence_unavailable_exception(
  self,
) {
  self
}

///|
pub extend UserPresenceUnavailableException with IsUserPresenceUnavailableException::{
  as_user_presence_unavailable_exception,
}

///|
pub impl @JavaIo.IsSerializable for UserPresenceUnavailableException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend UserPresenceUnavailableException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for UserPresenceUnavailableException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend UserPresenceUnavailableException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for UserPresenceUnavailableException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserPresenceUnavailableException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for UserPresenceUnavailableException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend UserPresenceUnavailableException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl @JavaSecurity.IsGeneralSecurityException for UserPresenceUnavailableException with fn as_general_security_exception(
  self,
) {
  @JavaSecurity.GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend UserPresenceUnavailableException with @JavaSecurity.IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
pub impl @JavaSecurity.IsInvalidKeyException for UserPresenceUnavailableException with fn as_invalid_key_exception(
  self,
) {
  @JavaSecurity.InvalidKeyException::from_jobject(self.0)
}

///|
pub extend UserPresenceUnavailableException with @JavaSecurity.IsInvalidKeyException::{
  as_invalid_key_exception,
}

///|
pub impl @JavaSecurity.IsKeyException for UserPresenceUnavailableException with fn as_key_exception(
  self,
) {
  @JavaSecurity.KeyException::from_jobject(self.0)
}

///|
pub extend UserPresenceUnavailableException with @JavaSecurity.IsKeyException::{
  as_key_exception,
}

///|
let m_user_presence_unavailable_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/UserPresenceUnavailableException", b"<init>", b"()V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/UserPresenceUnavailableException#UserPresenceUnavailableException()>
pub fn UserPresenceUnavailableException::new() -> UserPresenceUnavailableException raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_user_presence_unavailable_exception__new.invoke_new_0()
  match made {
    Some(obj) => UserPresenceUnavailableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserPresenceUnavailableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn UserPresenceUnavailableException::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_user_presence_unavailable_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/UserPresenceUnavailableException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/UserPresenceUnavailableException#UserPresenceUnavailableException(java.lang.String)>
pub fn UserPresenceUnavailableException::new_string(
  message : String,
) -> UserPresenceUnavailableException raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_user_presence_unavailable_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_user_presence_unavailable_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_user_presence_unavailable_exception__new_string.release_args()
  match made {
    Some(obj) => UserPresenceUnavailableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserPresenceUnavailableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn UserPresenceUnavailableException::new_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_user_presence_unavailable_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/UserPresenceUnavailableException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/UserPresenceUnavailableException#UserPresenceUnavailableException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UserPresenceUnavailableException::new_string_throwable(
  message : String,
  cause : T,
) -> UserPresenceUnavailableException raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_user_presence_unavailable_exception__new_string_throwable.borrow_args(
    2,
  )
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_user_presence_unavailable_exception__new_string_throwable.invoke_new(
    args,
  )
  args.drop_locals()
  m_user_presence_unavailable_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => UserPresenceUnavailableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserPresenceUnavailableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn UserPresenceUnavailableException::new_string_throwable_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] UserPresenceUnavailableException::cast(
  obj : T,
) -> UserPresenceUnavailableException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn UserPresenceUnavailableException::message(
  self : UserPresenceUnavailableException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UserPresenceUnavailableException::localized_message(
  self : UserPresenceUnavailableException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UserPresenceUnavailableException::cause(
  self : UserPresenceUnavailableException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UserPresenceUnavailableException::init_cause(
  self : UserPresenceUnavailableException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UserPresenceUnavailableException::to_string_(
  self : UserPresenceUnavailableException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UserPresenceUnavailableException::print_stack_trace(
  self : UserPresenceUnavailableException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UserPresenceUnavailableException::fill_in_stack_trace(
  self : UserPresenceUnavailableException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UserPresenceUnavailableException::stack_trace(
  self : UserPresenceUnavailableException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UserPresenceUnavailableException::set_stack_trace(
  self : UserPresenceUnavailableException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UserPresenceUnavailableException::add_suppressed(
  self : UserPresenceUnavailableException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UserPresenceUnavailableException::suppressed(
  self : UserPresenceUnavailableException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
