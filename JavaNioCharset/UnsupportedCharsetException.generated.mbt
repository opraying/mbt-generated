///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/UnsupportedCharsetException>
/// java: java.nio.charset.UnsupportedCharsetException
pub struct UnsupportedCharsetException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnsupportedCharsetException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnsupportedCharsetException with fn from_jobject(
  obj,
) {
  UnsupportedCharsetException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnsupportedCharsetException with fn static_class_name() {
  Some(b"java/nio/charset/UnsupportedCharsetException")
}

///|
pub impl Eq for UnsupportedCharsetException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnsupportedCharsetException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnsupportedCharsetException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnsupportedCharsetException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnsupportedCharsetException with Eq::{equal, not_equal}

///|
pub extend UnsupportedCharsetException with Hash::{hash_combine, hash}

///|
pub extend UnsupportedCharsetException with Show::{output, to_string}

///|
pub impl @debug.Debug for UnsupportedCharsetException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnsupportedCharsetException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnsupportedCharsetException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnsupportedCharsetException {
  fn as_unsupported_charset_exception(Self) -> UnsupportedCharsetException
}

///|
pub impl IsUnsupportedCharsetException for UnsupportedCharsetException with fn as_unsupported_charset_exception(
  self,
) {
  self
}

///|
pub extend UnsupportedCharsetException with IsUnsupportedCharsetException::{
  as_unsupported_charset_exception,
}

///|
pub fn UnsupportedCharsetException::as_serializable(
  self : UnsupportedCharsetException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsException for UnsupportedCharsetException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend UnsupportedCharsetException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for UnsupportedCharsetException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend UnsupportedCharsetException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for UnsupportedCharsetException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnsupportedCharsetException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for UnsupportedCharsetException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend UnsupportedCharsetException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for UnsupportedCharsetException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend UnsupportedCharsetException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_unsupported_charset_exception__charset_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/UnsupportedCharsetException", b"getCharsetName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/UnsupportedCharsetException#getCharsetName()>
pub fn UnsupportedCharsetException::charset_name(
  self : UnsupportedCharsetException,
) -> String? {
  let value = m_unsupported_charset_exception__charset_name.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_unsupported_charset_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/UnsupportedCharsetException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/UnsupportedCharsetException#UnsupportedCharsetException(java.lang.String)>
pub fn UnsupportedCharsetException::new(
  charset_name : String,
) -> UnsupportedCharsetException {
  let args = m_unsupported_charset_exception__new.borrow_args(1)
  args.set_string(0, charset_name)
  let made = m_unsupported_charset_exception__new.invoke_new(args)
  args.drop_locals()
  m_unsupported_charset_exception__new.release_args()
  match made {
    Some(obj) => UnsupportedCharsetException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnsupportedCharsetException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnsupportedCharsetException::cast(
  obj : T,
) -> UnsupportedCharsetException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn UnsupportedCharsetException::message(
  self : UnsupportedCharsetException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UnsupportedCharsetException::localized_message(
  self : UnsupportedCharsetException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UnsupportedCharsetException::cause(
  self : UnsupportedCharsetException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UnsupportedCharsetException::init_cause(
  self : UnsupportedCharsetException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UnsupportedCharsetException::to_string_(
  self : UnsupportedCharsetException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UnsupportedCharsetException::print_stack_trace(
  self : UnsupportedCharsetException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn UnsupportedCharsetException::print_stack_trace_print_stream(
  self : UnsupportedCharsetException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn UnsupportedCharsetException::print_stack_trace_print_writer(
  self : UnsupportedCharsetException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UnsupportedCharsetException::fill_in_stack_trace(
  self : UnsupportedCharsetException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UnsupportedCharsetException::stack_trace(
  self : UnsupportedCharsetException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UnsupportedCharsetException::set_stack_trace(
  self : UnsupportedCharsetException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UnsupportedCharsetException::add_suppressed(
  self : UnsupportedCharsetException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UnsupportedCharsetException::suppressed(
  self : UnsupportedCharsetException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
