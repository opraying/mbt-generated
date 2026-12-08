///|
/// Unchecked exception thrown when the formatter has been closed.
/// Docs: <https://developer.android.com/reference/java/util/FormatterClosedException>
/// java: java.util.FormatterClosedException
pub struct FormatterClosedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FormatterClosedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FormatterClosedException with fn from_jobject(
  obj,
) {
  FormatterClosedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for FormatterClosedException with fn static_class_name() {
  Some(b"java/util/FormatterClosedException")
}

///|
pub impl Eq for FormatterClosedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FormatterClosedException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FormatterClosedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FormatterClosedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FormatterClosedException with Eq::{equal, not_equal}

///|
pub extend FormatterClosedException with Hash::{hash_combine, hash}

///|
pub extend FormatterClosedException with Show::{output, to_string}

///|
pub impl @debug.Debug for FormatterClosedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FormatterClosedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FormatterClosedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsFormatterClosedException {
  fn as_formatter_closed_exception(Self) -> FormatterClosedException
}

///|
pub impl IsFormatterClosedException for FormatterClosedException with fn as_formatter_closed_exception(
  self,
) {
  self
}

///|
pub extend FormatterClosedException with IsFormatterClosedException::{
  as_formatter_closed_exception,
}

///|
pub impl @JavaIo.IsSerializable for FormatterClosedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend FormatterClosedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for FormatterClosedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend FormatterClosedException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsIllegalStateException for FormatterClosedException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend FormatterClosedException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for FormatterClosedException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FormatterClosedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for FormatterClosedException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend FormatterClosedException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for FormatterClosedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend FormatterClosedException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_formatter_closed_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/FormatterClosedException", b"<init>", b"()V", false,
)

///|
/// Constructs an instance of this class.
/// Docs: <https://developer.android.com/reference/java/util/FormatterClosedException#FormatterClosedException()>
pub fn FormatterClosedException::new() -> FormatterClosedException {
  let made = m_formatter_closed_exception__new.invoke_new_0()
  match made {
    Some(obj) => FormatterClosedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FormatterClosedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FormatterClosedException::cast(
  obj : T,
) -> FormatterClosedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn FormatterClosedException::message(
  self : FormatterClosedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn FormatterClosedException::localized_message(
  self : FormatterClosedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn FormatterClosedException::cause(
  self : FormatterClosedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FormatterClosedException::init_cause(
  self : FormatterClosedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn FormatterClosedException::to_string_(
  self : FormatterClosedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn FormatterClosedException::print_stack_trace(
  self : FormatterClosedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn FormatterClosedException::fill_in_stack_trace(
  self : FormatterClosedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn FormatterClosedException::stack_trace(
  self : FormatterClosedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn FormatterClosedException::set_stack_trace(
  self : FormatterClosedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FormatterClosedException::add_suppressed(
  self : FormatterClosedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn FormatterClosedException::suppressed(
  self : FormatterClosedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
