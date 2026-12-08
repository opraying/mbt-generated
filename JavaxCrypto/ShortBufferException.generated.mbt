///|
/// Docs: <https://developer.android.com/reference/javax/crypto/ShortBufferException>
/// java: javax.crypto.ShortBufferException
pub struct ShortBufferException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ShortBufferException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ShortBufferException with fn from_jobject(
  obj,
) {
  ShortBufferException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ShortBufferException with fn static_class_name() {
  Some(b"javax/crypto/ShortBufferException")
}

///|
pub impl Eq for ShortBufferException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ShortBufferException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ShortBufferException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ShortBufferException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ShortBufferException with Eq::{equal, not_equal}

///|
pub extend ShortBufferException with Hash::{hash_combine, hash}

///|
pub extend ShortBufferException with Show::{output, to_string}

///|
pub impl @debug.Debug for ShortBufferException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ShortBufferException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ShortBufferException with @debug.Debug::{to_repr}

///|
pub(open) trait IsShortBufferException {
  fn as_short_buffer_exception(Self) -> ShortBufferException
}

///|
pub impl IsShortBufferException for ShortBufferException with fn as_short_buffer_exception(
  self,
) {
  self
}

///|
pub extend ShortBufferException with IsShortBufferException::{
  as_short_buffer_exception,
}

///|
pub impl @JavaIo.IsSerializable for ShortBufferException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ShortBufferException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for ShortBufferException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ShortBufferException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for ShortBufferException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ShortBufferException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for ShortBufferException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ShortBufferException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl @JavaSecurity.IsGeneralSecurityException for ShortBufferException with fn as_general_security_exception(
  self,
) {
  @JavaSecurity.GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend ShortBufferException with @JavaSecurity.IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
let m_short_buffer_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/ShortBufferException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/ShortBufferException#ShortBufferException()>
pub fn ShortBufferException::new() -> ShortBufferException {
  let made = m_short_buffer_exception__new.invoke_new_0()
  match made {
    Some(obj) => ShortBufferException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ShortBufferException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_short_buffer_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/ShortBufferException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/ShortBufferException#ShortBufferException(java.lang.String)>
pub fn ShortBufferException::new_string(msg : String) -> ShortBufferException {
  let args = m_short_buffer_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_short_buffer_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_short_buffer_exception__new_string.release_args()
  match made {
    Some(obj) => ShortBufferException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ShortBufferException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ShortBufferException::cast(
  obj : T,
) -> ShortBufferException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ShortBufferException::message(self : ShortBufferException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ShortBufferException::localized_message(
  self : ShortBufferException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ShortBufferException::cause(
  self : ShortBufferException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ShortBufferException::init_cause(
  self : ShortBufferException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ShortBufferException::to_string_(self : ShortBufferException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ShortBufferException::print_stack_trace(
  self : ShortBufferException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ShortBufferException::fill_in_stack_trace(
  self : ShortBufferException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ShortBufferException::stack_trace(
  self : ShortBufferException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ShortBufferException::set_stack_trace(
  self : ShortBufferException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ShortBufferException::add_suppressed(
  self : ShortBufferException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ShortBufferException::suppressed(
  self : ShortBufferException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
