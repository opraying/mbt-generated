///|
/// Docs: <https://developer.android.com/reference/java/net/PortUnreachableException>
/// java: java.net.PortUnreachableException
pub struct PortUnreachableException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PortUnreachableException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PortUnreachableException with fn from_jobject(
  obj,
) {
  PortUnreachableException(obj)
}

///|
pub impl @JniRuntime.JavaObject for PortUnreachableException with fn static_class_name() {
  Some(b"java/net/PortUnreachableException")
}

///|
pub impl Eq for PortUnreachableException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PortUnreachableException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PortUnreachableException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PortUnreachableException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PortUnreachableException with Eq::{equal, not_equal}

///|
pub extend PortUnreachableException with Hash::{hash_combine, hash}

///|
pub extend PortUnreachableException with Show::{output, to_string}

///|
pub impl @debug.Debug for PortUnreachableException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PortUnreachableException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PortUnreachableException with @debug.Debug::{to_repr}

///|
pub(open) trait IsPortUnreachableException {
  fn as_port_unreachable_exception(Self) -> PortUnreachableException
}

///|
pub impl IsPortUnreachableException for PortUnreachableException with fn as_port_unreachable_exception(
  self,
) {
  self
}

///|
pub extend PortUnreachableException with IsPortUnreachableException::{
  as_port_unreachable_exception,
}

///|
pub impl @JavaIo.IsIOException for PortUnreachableException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend PortUnreachableException with @JavaIo.IsIOException::{
  as_io_exception,
}

///|
pub impl @JavaIo.IsSerializable for PortUnreachableException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PortUnreachableException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for PortUnreachableException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend PortUnreachableException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for PortUnreachableException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PortUnreachableException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for PortUnreachableException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend PortUnreachableException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsSocketException for PortUnreachableException with fn as_socket_exception(
  self,
) {
  SocketException::from_jobject(self.0)
}

///|
pub extend PortUnreachableException with IsSocketException::{
  as_socket_exception,
}

///|
let m_port_unreachable_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/PortUnreachableException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/PortUnreachableException#PortUnreachableException()>
pub fn PortUnreachableException::new() -> PortUnreachableException {
  let made = m_port_unreachable_exception__new.invoke_new_0()
  match made {
    Some(obj) => PortUnreachableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PortUnreachableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_port_unreachable_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/PortUnreachableException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/PortUnreachableException#PortUnreachableException(java.lang.String)>
pub fn PortUnreachableException::new_string(
  msg : String,
) -> PortUnreachableException {
  let args = m_port_unreachable_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_port_unreachable_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_port_unreachable_exception__new_string.release_args()
  match made {
    Some(obj) => PortUnreachableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PortUnreachableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PortUnreachableException::cast(
  obj : T,
) -> PortUnreachableException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn PortUnreachableException::message(
  self : PortUnreachableException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn PortUnreachableException::localized_message(
  self : PortUnreachableException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn PortUnreachableException::cause(
  self : PortUnreachableException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PortUnreachableException::init_cause(
  self : PortUnreachableException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn PortUnreachableException::to_string_(
  self : PortUnreachableException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn PortUnreachableException::print_stack_trace(
  self : PortUnreachableException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn PortUnreachableException::fill_in_stack_trace(
  self : PortUnreachableException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn PortUnreachableException::stack_trace(
  self : PortUnreachableException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn PortUnreachableException::set_stack_trace(
  self : PortUnreachableException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PortUnreachableException::add_suppressed(
  self : PortUnreachableException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn PortUnreachableException::suppressed(
  self : PortUnreachableException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
