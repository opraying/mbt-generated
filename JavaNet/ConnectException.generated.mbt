///|
/// Docs: <https://developer.android.com/reference/java/net/ConnectException>
/// java: java.net.ConnectException
pub struct ConnectException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConnectException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConnectException with fn from_jobject(obj) {
  ConnectException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConnectException with fn static_class_name() {
  Some(b"java/net/ConnectException")
}

///|
pub impl Eq for ConnectException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConnectException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConnectException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConnectException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConnectException with Eq::{equal, not_equal}

///|
pub extend ConnectException with Hash::{hash_combine, hash}

///|
pub extend ConnectException with Show::{output, to_string}

///|
pub impl @debug.Debug for ConnectException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConnectException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConnectException with @debug.Debug::{to_repr}

///|
pub(open) trait IsConnectException {
  fn as_connect_exception(Self) -> ConnectException
}

///|
pub impl IsConnectException for ConnectException with fn as_connect_exception(
  self,
) {
  self
}

///|
pub extend ConnectException with IsConnectException::{as_connect_exception}

///|
pub impl @JavaIo.IsIOException for ConnectException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend ConnectException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for ConnectException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ConnectException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for ConnectException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ConnectException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for ConnectException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConnectException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for ConnectException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ConnectException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsSocketException for ConnectException with fn as_socket_exception(
  self,
) {
  SocketException::from_jobject(self.0)
}

///|
pub extend ConnectException with IsSocketException::{as_socket_exception}

///|
let m_connect_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ConnectException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ConnectException#ConnectException()>
pub fn ConnectException::new() -> ConnectException {
  let made = m_connect_exception__new.invoke_new_0()
  match made {
    Some(obj) => ConnectException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConnectException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_connect_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ConnectException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ConnectException#ConnectException(java.lang.String)>
pub fn ConnectException::new_string(msg : String) -> ConnectException {
  let args = m_connect_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_connect_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_connect_exception__new_string.release_args()
  match made {
    Some(obj) => ConnectException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConnectException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConnectException::cast(
  obj : T,
) -> ConnectException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ConnectException::message(self : ConnectException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ConnectException::localized_message(self : ConnectException) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ConnectException::cause(self : ConnectException) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ConnectException::init_cause(
  self : ConnectException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ConnectException::to_string_(self : ConnectException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ConnectException::print_stack_trace(self : ConnectException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ConnectException::fill_in_stack_trace(
  self : ConnectException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ConnectException::stack_trace(
  self : ConnectException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ConnectException::set_stack_trace(
  self : ConnectException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ConnectException::add_suppressed(
  self : ConnectException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ConnectException::suppressed(
  self : ConnectException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
