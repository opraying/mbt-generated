///|
/// Thrown by a `Scanner` to indicate that the token retrieved does not match the pattern for the expected type, or that the token is out of range for the expected type.
/// Docs: <https://developer.android.com/reference/java/util/InputMismatchException>
/// java: java.util.InputMismatchException
pub struct InputMismatchException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputMismatchException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputMismatchException with fn from_jobject(
  obj,
) {
  InputMismatchException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputMismatchException with fn static_class_name() {
  Some(b"java/util/InputMismatchException")
}

///|
pub impl Eq for InputMismatchException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputMismatchException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputMismatchException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputMismatchException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputMismatchException with Eq::{equal, not_equal}

///|
pub extend InputMismatchException with Hash::{hash_combine, hash}

///|
pub extend InputMismatchException with Show::{output, to_string}

///|
pub impl @debug.Debug for InputMismatchException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputMismatchException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputMismatchException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputMismatchException {
  fn as_input_mismatch_exception(Self) -> InputMismatchException
}

///|
pub impl IsInputMismatchException for InputMismatchException with fn as_input_mismatch_exception(
  self,
) {
  self
}

///|
pub extend InputMismatchException with IsInputMismatchException::{
  as_input_mismatch_exception,
}

///|
pub impl @JavaIo.IsSerializable for InputMismatchException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend InputMismatchException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for InputMismatchException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend InputMismatchException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for InputMismatchException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputMismatchException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for InputMismatchException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend InputMismatchException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for InputMismatchException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend InputMismatchException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsNoSuchElementException for InputMismatchException with fn as_no_such_element_exception(
  self,
) {
  NoSuchElementException::from_jobject(self.0)
}

///|
pub extend InputMismatchException with IsNoSuchElementException::{
  as_no_such_element_exception,
}

///|
let m_input_mismatch_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/InputMismatchException", b"<init>", b"()V", false,
)

///|
/// Constructs an `InputMismatchException` with `null` as its error message string.
/// Docs: <https://developer.android.com/reference/java/util/InputMismatchException#InputMismatchException()>
pub fn InputMismatchException::new() -> InputMismatchException {
  let made = m_input_mismatch_exception__new.invoke_new_0()
  match made {
    Some(obj) => InputMismatchException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputMismatchException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_mismatch_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/InputMismatchException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `InputMismatchException`, saving a reference to the error message string `s` for later retrieval by the `getMessage` method.
/// Docs: <https://developer.android.com/reference/java/util/InputMismatchException#InputMismatchException(java.lang.String)>
pub fn InputMismatchException::new_string(s : String) -> InputMismatchException {
  let args = m_input_mismatch_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_input_mismatch_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_input_mismatch_exception__new_string.release_args()
  match made {
    Some(obj) => InputMismatchException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputMismatchException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InputMismatchException::cast(
  obj : T,
) -> InputMismatchException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn InputMismatchException::message(
  self : InputMismatchException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn InputMismatchException::localized_message(
  self : InputMismatchException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn InputMismatchException::cause(
  self : InputMismatchException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InputMismatchException::init_cause(
  self : InputMismatchException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn InputMismatchException::to_string_(
  self : InputMismatchException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn InputMismatchException::print_stack_trace(
  self : InputMismatchException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn InputMismatchException::fill_in_stack_trace(
  self : InputMismatchException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn InputMismatchException::stack_trace(
  self : InputMismatchException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn InputMismatchException::set_stack_trace(
  self : InputMismatchException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InputMismatchException::add_suppressed(
  self : InputMismatchException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn InputMismatchException::suppressed(
  self : InputMismatchException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
