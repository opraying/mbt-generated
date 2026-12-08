///|
/// Docs: <https://developer.android.com/reference/java/net/BindException>
/// java: java.net.BindException
pub struct BindException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BindException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BindException with fn from_jobject(obj) {
  BindException(obj)
}

///|
pub impl @JniRuntime.JavaObject for BindException with fn static_class_name() {
  Some(b"java/net/BindException")
}

///|
pub impl Eq for BindException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BindException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BindException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BindException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BindException with Eq::{equal, not_equal}

///|
pub extend BindException with Hash::{hash_combine, hash}

///|
pub extend BindException with Show::{output, to_string}

///|
pub impl @debug.Debug for BindException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BindException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BindException with @debug.Debug::{to_repr}

///|
pub(open) trait IsBindException {
  fn as_bind_exception(Self) -> BindException
}

///|
pub impl IsBindException for BindException with fn as_bind_exception(self) {
  self
}

///|
pub extend BindException with IsBindException::{as_bind_exception}

///|
pub impl @JavaIo.IsIOException for BindException with fn as_io_exception(self) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend BindException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for BindException with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend BindException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for BindException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend BindException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for BindException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BindException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for BindException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend BindException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsSocketException for BindException with fn as_socket_exception(self) {
  SocketException::from_jobject(self.0)
}

///|
pub extend BindException with IsSocketException::{as_socket_exception}

///|
let m_bind_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/BindException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/BindException#BindException()>
pub fn BindException::new() -> BindException {
  let made = m_bind_exception__new.invoke_new_0()
  match made {
    Some(obj) => BindException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BindException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bind_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/BindException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/BindException#BindException(java.lang.String)>
pub fn BindException::new_string(msg : String) -> BindException {
  let args = m_bind_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_bind_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_bind_exception__new_string.release_args()
  match made {
    Some(obj) => BindException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BindException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BindException::cast(
  obj : T,
) -> BindException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn BindException::message(self : BindException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn BindException::localized_message(self : BindException) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn BindException::cause(self : BindException) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BindException::init_cause(
  self : BindException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn BindException::to_string_(self : BindException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn BindException::print_stack_trace(self : BindException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn BindException::fill_in_stack_trace(
  self : BindException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn BindException::stack_trace(
  self : BindException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn BindException::set_stack_trace(
  self : BindException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BindException::add_suppressed(
  self : BindException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn BindException::suppressed(
  self : BindException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
