///|
/// Docs: <https://developer.android.com/reference/javax/crypto/BadPaddingException>
/// java: javax.crypto.BadPaddingException
pub struct BadPaddingException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BadPaddingException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BadPaddingException with fn from_jobject(
  obj,
) {
  BadPaddingException(obj)
}

///|
pub impl @JniRuntime.JavaObject for BadPaddingException with fn static_class_name() {
  Some(b"javax/crypto/BadPaddingException")
}

///|
pub impl Eq for BadPaddingException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BadPaddingException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BadPaddingException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BadPaddingException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BadPaddingException with Eq::{equal, not_equal}

///|
pub extend BadPaddingException with Hash::{hash_combine, hash}

///|
pub extend BadPaddingException with Show::{output, to_string}

///|
pub impl @debug.Debug for BadPaddingException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BadPaddingException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BadPaddingException with @debug.Debug::{to_repr}

///|
pub(open) trait IsBadPaddingException {
  fn as_bad_padding_exception(Self) -> BadPaddingException
}

///|
pub impl IsBadPaddingException for BadPaddingException with fn as_bad_padding_exception(
  self,
) {
  self
}

///|
pub extend BadPaddingException with IsBadPaddingException::{
  as_bad_padding_exception,
}

///|
pub impl @JavaIo.IsSerializable for BadPaddingException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend BadPaddingException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for BadPaddingException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend BadPaddingException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for BadPaddingException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BadPaddingException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for BadPaddingException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend BadPaddingException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl @JavaSecurity.IsGeneralSecurityException for BadPaddingException with fn as_general_security_exception(
  self,
) {
  @JavaSecurity.GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend BadPaddingException with @JavaSecurity.IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
let m_bad_padding_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/BadPaddingException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/BadPaddingException#BadPaddingException()>
pub fn BadPaddingException::new() -> BadPaddingException {
  let made = m_bad_padding_exception__new.invoke_new_0()
  match made {
    Some(obj) => BadPaddingException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BadPaddingException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bad_padding_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/BadPaddingException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/BadPaddingException#BadPaddingException(java.lang.String)>
pub fn BadPaddingException::new_string(msg : String) -> BadPaddingException {
  let args = m_bad_padding_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_bad_padding_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_bad_padding_exception__new_string.release_args()
  match made {
    Some(obj) => BadPaddingException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BadPaddingException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BadPaddingException::cast(
  obj : T,
) -> BadPaddingException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn BadPaddingException::message(self : BadPaddingException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn BadPaddingException::localized_message(
  self : BadPaddingException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn BadPaddingException::cause(
  self : BadPaddingException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BadPaddingException::init_cause(
  self : BadPaddingException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn BadPaddingException::to_string_(self : BadPaddingException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn BadPaddingException::print_stack_trace(
  self : BadPaddingException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn BadPaddingException::fill_in_stack_trace(
  self : BadPaddingException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn BadPaddingException::stack_trace(
  self : BadPaddingException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn BadPaddingException::set_stack_trace(
  self : BadPaddingException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BadPaddingException::add_suppressed(
  self : BadPaddingException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn BadPaddingException::suppressed(
  self : BadPaddingException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
