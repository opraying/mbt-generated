///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyExpiredException>
/// java: android.security.keystore.KeyExpiredException
pub struct KeyExpiredException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyExpiredException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyExpiredException with fn from_jobject(
  obj,
) {
  KeyExpiredException(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyExpiredException with fn static_class_name() {
  Some(b"android/security/keystore/KeyExpiredException")
}

///|
pub impl Eq for KeyExpiredException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyExpiredException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyExpiredException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyExpiredException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyExpiredException with Eq::{equal, not_equal}

///|
pub extend KeyExpiredException with Hash::{hash_combine, hash}

///|
pub extend KeyExpiredException with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyExpiredException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyExpiredException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyExpiredException with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyExpiredException {
  fn as_key_expired_exception(Self) -> KeyExpiredException
}

///|
pub impl IsKeyExpiredException for KeyExpiredException with fn as_key_expired_exception(
  self,
) {
  self
}

///|
pub extend KeyExpiredException with IsKeyExpiredException::{
  as_key_expired_exception,
}

///|
pub impl @JavaIo.IsSerializable for KeyExpiredException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend KeyExpiredException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for KeyExpiredException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend KeyExpiredException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for KeyExpiredException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyExpiredException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for KeyExpiredException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend KeyExpiredException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl @JavaSecurity.IsGeneralSecurityException for KeyExpiredException with fn as_general_security_exception(
  self,
) {
  @JavaSecurity.GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend KeyExpiredException with @JavaSecurity.IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
pub impl @JavaSecurity.IsInvalidKeyException for KeyExpiredException with fn as_invalid_key_exception(
  self,
) {
  @JavaSecurity.InvalidKeyException::from_jobject(self.0)
}

///|
pub extend KeyExpiredException with @JavaSecurity.IsInvalidKeyException::{
  as_invalid_key_exception,
}

///|
pub impl @JavaSecurity.IsKeyException for KeyExpiredException with fn as_key_exception(
  self,
) {
  @JavaSecurity.KeyException::from_jobject(self.0)
}

///|
pub extend KeyExpiredException with @JavaSecurity.IsKeyException::{
  as_key_exception,
}

///|
let m_key_expired_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyExpiredException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyExpiredException#KeyExpiredException()>
pub fn KeyExpiredException::new() -> KeyExpiredException {
  let made = m_key_expired_exception__new.invoke_new_0()
  match made {
    Some(obj) => KeyExpiredException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyExpiredException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_expired_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyExpiredException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyExpiredException#KeyExpiredException(java.lang.String)>
pub fn KeyExpiredException::new_string(message : String) -> KeyExpiredException {
  let args = m_key_expired_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_key_expired_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_key_expired_exception__new_string.release_args()
  match made {
    Some(obj) => KeyExpiredException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyExpiredException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_expired_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyExpiredException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyExpiredException#KeyExpiredException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] KeyExpiredException::new_string_throwable(
  message : String,
  cause : T,
) -> KeyExpiredException {
  let args = m_key_expired_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_key_expired_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_key_expired_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyExpiredException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyExpiredException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyExpiredException::cast(
  obj : T,
) -> KeyExpiredException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn KeyExpiredException::message(self : KeyExpiredException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn KeyExpiredException::localized_message(
  self : KeyExpiredException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn KeyExpiredException::cause(
  self : KeyExpiredException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] KeyExpiredException::init_cause(
  self : KeyExpiredException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn KeyExpiredException::to_string_(self : KeyExpiredException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn KeyExpiredException::print_stack_trace(
  self : KeyExpiredException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn KeyExpiredException::fill_in_stack_trace(
  self : KeyExpiredException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn KeyExpiredException::stack_trace(
  self : KeyExpiredException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn KeyExpiredException::set_stack_trace(
  self : KeyExpiredException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] KeyExpiredException::add_suppressed(
  self : KeyExpiredException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn KeyExpiredException::suppressed(
  self : KeyExpiredException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
