///|
/// Docs: <https://developer.android.com/reference/java/net/ProtocolException>
/// java: java.net.ProtocolException
pub struct ProtocolException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProtocolException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProtocolException with fn from_jobject(obj) {
  ProtocolException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProtocolException with fn static_class_name() {
  Some(b"java/net/ProtocolException")
}

///|
pub impl Eq for ProtocolException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProtocolException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProtocolException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProtocolException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProtocolException with Eq::{equal, not_equal}

///|
pub extend ProtocolException with Hash::{hash_combine, hash}

///|
pub extend ProtocolException with Show::{output, to_string}

///|
pub impl @debug.Debug for ProtocolException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProtocolException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProtocolException with @debug.Debug::{to_repr}

///|
pub(open) trait IsProtocolException {
  fn as_protocol_exception(Self) -> ProtocolException
}

///|
pub impl IsProtocolException for ProtocolException with fn as_protocol_exception(
  self,
) {
  self
}

///|
pub extend ProtocolException with IsProtocolException::{as_protocol_exception}

///|
pub impl @JavaIo.IsIOException for ProtocolException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend ProtocolException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for ProtocolException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ProtocolException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for ProtocolException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ProtocolException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for ProtocolException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProtocolException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for ProtocolException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ProtocolException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_protocol_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ProtocolException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ProtocolException#ProtocolException()>
pub fn ProtocolException::new() -> ProtocolException {
  let made = m_protocol_exception__new.invoke_new_0()
  match made {
    Some(obj) => ProtocolException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProtocolException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_protocol_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ProtocolException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ProtocolException#ProtocolException(java.lang.String)>
pub fn ProtocolException::new_string(message : String) -> ProtocolException {
  let args = m_protocol_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_protocol_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_protocol_exception__new_string.release_args()
  match made {
    Some(obj) => ProtocolException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProtocolException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProtocolException::cast(
  obj : T,
) -> ProtocolException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ProtocolException::message(self : ProtocolException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ProtocolException::localized_message(
  self : ProtocolException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ProtocolException::cause(
  self : ProtocolException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ProtocolException::init_cause(
  self : ProtocolException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ProtocolException::to_string_(self : ProtocolException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ProtocolException::print_stack_trace(self : ProtocolException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ProtocolException::fill_in_stack_trace(
  self : ProtocolException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ProtocolException::stack_trace(
  self : ProtocolException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ProtocolException::set_stack_trace(
  self : ProtocolException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ProtocolException::add_suppressed(
  self : ProtocolException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ProtocolException::suppressed(
  self : ProtocolException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
