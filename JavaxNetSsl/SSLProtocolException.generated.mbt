///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLProtocolException>
/// java: javax.net.ssl.SSLProtocolException
pub struct SSLProtocolException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLProtocolException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLProtocolException with fn from_jobject(
  obj,
) {
  SSLProtocolException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLProtocolException with fn static_class_name() {
  Some(b"javax/net/ssl/SSLProtocolException")
}

///|
pub impl Eq for SSLProtocolException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLProtocolException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLProtocolException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLProtocolException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLProtocolException with Eq::{equal, not_equal}

///|
pub extend SSLProtocolException with Hash::{hash_combine, hash}

///|
pub extend SSLProtocolException with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLProtocolException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLProtocolException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLProtocolException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLProtocolException {
  fn as_ssl_protocol_exception(Self) -> SSLProtocolException
}

///|
pub impl IsSSLProtocolException for SSLProtocolException with fn as_ssl_protocol_exception(
  self,
) {
  self
}

///|
pub extend SSLProtocolException with IsSSLProtocolException::{
  as_ssl_protocol_exception,
}

///|
pub impl @JavaIo.IsIOException for SSLProtocolException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend SSLProtocolException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for SSLProtocolException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SSLProtocolException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for SSLProtocolException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend SSLProtocolException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for SSLProtocolException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLProtocolException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for SSLProtocolException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend SSLProtocolException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsSSLException for SSLProtocolException with fn as_ssl_exception(self) {
  SSLException::from_jobject(self.0)
}

///|
pub extend SSLProtocolException with IsSSLException::{as_ssl_exception}

///|
let m_ssl_protocol_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLProtocolException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLProtocolException#SSLProtocolException(java.lang.String)>
pub fn SSLProtocolException::new(reason : String) -> SSLProtocolException {
  let args = m_ssl_protocol_exception__new.borrow_args(1)
  args.set_string(0, reason)
  let made = m_ssl_protocol_exception__new.invoke_new(args)
  args.drop_locals()
  m_ssl_protocol_exception__new.release_args()
  match made {
    Some(obj) => SSLProtocolException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLProtocolException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLProtocolException::cast(
  obj : T,
) -> SSLProtocolException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SSLProtocolException::message(self : SSLProtocolException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SSLProtocolException::localized_message(
  self : SSLProtocolException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SSLProtocolException::cause(
  self : SSLProtocolException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SSLProtocolException::init_cause(
  self : SSLProtocolException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SSLProtocolException::to_string_(self : SSLProtocolException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SSLProtocolException::print_stack_trace(
  self : SSLProtocolException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SSLProtocolException::fill_in_stack_trace(
  self : SSLProtocolException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SSLProtocolException::stack_trace(
  self : SSLProtocolException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SSLProtocolException::set_stack_trace(
  self : SSLProtocolException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SSLProtocolException::add_suppressed(
  self : SSLProtocolException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SSLProtocolException::suppressed(
  self : SSLProtocolException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
