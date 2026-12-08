///|
/// Thrown by methods in the `Stack` class to indicate that the stack is empty.
/// Docs: <https://developer.android.com/reference/java/util/EmptyStackException>
/// java: java.util.EmptyStackException
pub struct EmptyStackException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EmptyStackException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EmptyStackException with fn from_jobject(
  obj,
) {
  EmptyStackException(obj)
}

///|
pub impl @JniRuntime.JavaObject for EmptyStackException with fn static_class_name() {
  Some(b"java/util/EmptyStackException")
}

///|
pub impl Eq for EmptyStackException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EmptyStackException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EmptyStackException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EmptyStackException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EmptyStackException with Eq::{equal, not_equal}

///|
pub extend EmptyStackException with Hash::{hash_combine, hash}

///|
pub extend EmptyStackException with Show::{output, to_string}

///|
pub impl @debug.Debug for EmptyStackException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EmptyStackException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EmptyStackException with @debug.Debug::{to_repr}

///|
pub(open) trait IsEmptyStackException {
  fn as_empty_stack_exception(Self) -> EmptyStackException
}

///|
pub impl IsEmptyStackException for EmptyStackException with fn as_empty_stack_exception(
  self,
) {
  self
}

///|
pub extend EmptyStackException with IsEmptyStackException::{
  as_empty_stack_exception,
}

///|
pub impl @JavaIo.IsSerializable for EmptyStackException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend EmptyStackException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for EmptyStackException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend EmptyStackException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for EmptyStackException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EmptyStackException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for EmptyStackException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend EmptyStackException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for EmptyStackException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend EmptyStackException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_empty_stack_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/EmptyStackException", b"<init>", b"()V", false,
)

///|
/// Constructs a new `EmptyStackException` with `null` as its error message string.
/// Docs: <https://developer.android.com/reference/java/util/EmptyStackException#EmptyStackException()>
pub fn EmptyStackException::new() -> EmptyStackException {
  let made = m_empty_stack_exception__new.invoke_new_0()
  match made {
    Some(obj) => EmptyStackException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EmptyStackException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EmptyStackException::cast(
  obj : T,
) -> EmptyStackException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn EmptyStackException::message(self : EmptyStackException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn EmptyStackException::localized_message(
  self : EmptyStackException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn EmptyStackException::cause(
  self : EmptyStackException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] EmptyStackException::init_cause(
  self : EmptyStackException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn EmptyStackException::to_string_(self : EmptyStackException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn EmptyStackException::print_stack_trace(
  self : EmptyStackException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn EmptyStackException::fill_in_stack_trace(
  self : EmptyStackException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn EmptyStackException::stack_trace(
  self : EmptyStackException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn EmptyStackException::set_stack_trace(
  self : EmptyStackException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] EmptyStackException::add_suppressed(
  self : EmptyStackException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn EmptyStackException::suppressed(
  self : EmptyStackException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
