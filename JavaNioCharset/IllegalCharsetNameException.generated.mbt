///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/IllegalCharsetNameException>
/// java: java.nio.charset.IllegalCharsetNameException
pub struct IllegalCharsetNameException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalCharsetNameException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalCharsetNameException with fn from_jobject(
  obj,
) {
  IllegalCharsetNameException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalCharsetNameException with fn static_class_name() {
  Some(b"java/nio/charset/IllegalCharsetNameException")
}

///|
pub impl Eq for IllegalCharsetNameException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalCharsetNameException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalCharsetNameException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalCharsetNameException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalCharsetNameException with Eq::{equal, not_equal}

///|
pub extend IllegalCharsetNameException with Hash::{hash_combine, hash}

///|
pub extend IllegalCharsetNameException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalCharsetNameException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalCharsetNameException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalCharsetNameException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalCharsetNameException {
  fn as_illegal_charset_name_exception(Self) -> IllegalCharsetNameException
}

///|
pub impl IsIllegalCharsetNameException for IllegalCharsetNameException with fn as_illegal_charset_name_exception(
  self,
) {
  self
}

///|
pub extend IllegalCharsetNameException with IsIllegalCharsetNameException::{
  as_illegal_charset_name_exception,
}

///|
pub fn IllegalCharsetNameException::as_serializable(
  self : IllegalCharsetNameException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsException for IllegalCharsetNameException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend IllegalCharsetNameException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for IllegalCharsetNameException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend IllegalCharsetNameException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for IllegalCharsetNameException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IllegalCharsetNameException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for IllegalCharsetNameException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend IllegalCharsetNameException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for IllegalCharsetNameException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IllegalCharsetNameException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_illegal_charset_name_exception__charset_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/IllegalCharsetNameException", b"getCharsetName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/IllegalCharsetNameException#getCharsetName()>
pub fn IllegalCharsetNameException::charset_name(
  self : IllegalCharsetNameException,
) -> String? {
  let value = m_illegal_charset_name_exception__charset_name.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_illegal_charset_name_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/IllegalCharsetNameException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/IllegalCharsetNameException#IllegalCharsetNameException(java.lang.String)>
pub fn IllegalCharsetNameException::new(
  charset_name : String,
) -> IllegalCharsetNameException {
  let args = m_illegal_charset_name_exception__new.borrow_args(1)
  args.set_string(0, charset_name)
  let made = m_illegal_charset_name_exception__new.invoke_new(args)
  args.drop_locals()
  m_illegal_charset_name_exception__new.release_args()
  match made {
    Some(obj) => IllegalCharsetNameException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalCharsetNameException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalCharsetNameException::cast(
  obj : T,
) -> IllegalCharsetNameException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IllegalCharsetNameException::message(
  self : IllegalCharsetNameException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalCharsetNameException::localized_message(
  self : IllegalCharsetNameException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalCharsetNameException::cause(
  self : IllegalCharsetNameException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalCharsetNameException::init_cause(
  self : IllegalCharsetNameException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalCharsetNameException::to_string_(
  self : IllegalCharsetNameException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalCharsetNameException::print_stack_trace(
  self : IllegalCharsetNameException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn IllegalCharsetNameException::print_stack_trace_print_stream(
  self : IllegalCharsetNameException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn IllegalCharsetNameException::print_stack_trace_print_writer(
  self : IllegalCharsetNameException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalCharsetNameException::fill_in_stack_trace(
  self : IllegalCharsetNameException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalCharsetNameException::stack_trace(
  self : IllegalCharsetNameException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalCharsetNameException::set_stack_trace(
  self : IllegalCharsetNameException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalCharsetNameException::add_suppressed(
  self : IllegalCharsetNameException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalCharsetNameException::suppressed(
  self : IllegalCharsetNameException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
