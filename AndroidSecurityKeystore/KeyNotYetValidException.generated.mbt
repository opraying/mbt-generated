///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyNotYetValidException>
/// java: android.security.keystore.KeyNotYetValidException
pub struct KeyNotYetValidException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyNotYetValidException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyNotYetValidException with fn from_jobject(
  obj,
) {
  KeyNotYetValidException(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyNotYetValidException with fn static_class_name() {
  Some(b"android/security/keystore/KeyNotYetValidException")
}

///|
pub impl Eq for KeyNotYetValidException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyNotYetValidException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyNotYetValidException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyNotYetValidException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyNotYetValidException with Eq::{equal, not_equal}

///|
pub extend KeyNotYetValidException with Hash::{hash_combine, hash}

///|
pub extend KeyNotYetValidException with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyNotYetValidException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyNotYetValidException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyNotYetValidException with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyNotYetValidException {
  fn as_key_not_yet_valid_exception(Self) -> KeyNotYetValidException
}

///|
pub impl IsKeyNotYetValidException for KeyNotYetValidException with fn as_key_not_yet_valid_exception(
  self,
) {
  self
}

///|
pub extend KeyNotYetValidException with IsKeyNotYetValidException::{
  as_key_not_yet_valid_exception,
}

///|
pub impl @JavaIo.IsSerializable for KeyNotYetValidException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend KeyNotYetValidException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for KeyNotYetValidException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend KeyNotYetValidException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for KeyNotYetValidException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyNotYetValidException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for KeyNotYetValidException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend KeyNotYetValidException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl @JavaSecurity.IsGeneralSecurityException for KeyNotYetValidException with fn as_general_security_exception(
  self,
) {
  @JavaSecurity.GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend KeyNotYetValidException with @JavaSecurity.IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
pub impl @JavaSecurity.IsInvalidKeyException for KeyNotYetValidException with fn as_invalid_key_exception(
  self,
) {
  @JavaSecurity.InvalidKeyException::from_jobject(self.0)
}

///|
pub extend KeyNotYetValidException with @JavaSecurity.IsInvalidKeyException::{
  as_invalid_key_exception,
}

///|
pub impl @JavaSecurity.IsKeyException for KeyNotYetValidException with fn as_key_exception(
  self,
) {
  @JavaSecurity.KeyException::from_jobject(self.0)
}

///|
pub extend KeyNotYetValidException with @JavaSecurity.IsKeyException::{
  as_key_exception,
}

///|
let m_key_not_yet_valid_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyNotYetValidException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyNotYetValidException#KeyNotYetValidException()>
pub fn KeyNotYetValidException::new() -> KeyNotYetValidException {
  let made = m_key_not_yet_valid_exception__new.invoke_new_0()
  match made {
    Some(obj) => KeyNotYetValidException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyNotYetValidException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_not_yet_valid_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyNotYetValidException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyNotYetValidException#KeyNotYetValidException(java.lang.String)>
pub fn KeyNotYetValidException::new_string(
  message : String,
) -> KeyNotYetValidException {
  let args = m_key_not_yet_valid_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_key_not_yet_valid_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_key_not_yet_valid_exception__new_string.release_args()
  match made {
    Some(obj) => KeyNotYetValidException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyNotYetValidException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_not_yet_valid_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyNotYetValidException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyNotYetValidException#KeyNotYetValidException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] KeyNotYetValidException::new_string_throwable(
  message : String,
  cause : T,
) -> KeyNotYetValidException {
  let args = m_key_not_yet_valid_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_key_not_yet_valid_exception__new_string_throwable.invoke_new(
    args,
  )
  args.drop_locals()
  m_key_not_yet_valid_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyNotYetValidException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyNotYetValidException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyNotYetValidException::cast(
  obj : T,
) -> KeyNotYetValidException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn KeyNotYetValidException::message(
  self : KeyNotYetValidException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn KeyNotYetValidException::localized_message(
  self : KeyNotYetValidException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn KeyNotYetValidException::cause(
  self : KeyNotYetValidException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] KeyNotYetValidException::init_cause(
  self : KeyNotYetValidException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn KeyNotYetValidException::to_string_(
  self : KeyNotYetValidException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn KeyNotYetValidException::print_stack_trace(
  self : KeyNotYetValidException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn KeyNotYetValidException::fill_in_stack_trace(
  self : KeyNotYetValidException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn KeyNotYetValidException::stack_trace(
  self : KeyNotYetValidException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn KeyNotYetValidException::set_stack_trace(
  self : KeyNotYetValidException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] KeyNotYetValidException::add_suppressed(
  self : KeyNotYetValidException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn KeyNotYetValidException::suppressed(
  self : KeyNotYetValidException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
