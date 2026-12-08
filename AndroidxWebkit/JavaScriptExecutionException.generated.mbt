///|
/// Exception thrown when there was an error executing JavaScript via JavaScriptReplyProxy#executeJavaScript(String, WebViewOutcomeReceiver)}.
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptExecutionException>
/// java: androidx.webkit.JavaScriptExecutionException
pub struct JavaScriptExecutionException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JavaScriptExecutionException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JavaScriptExecutionException with fn from_jobject(
  obj,
) {
  JavaScriptExecutionException(obj)
}

///|
pub impl @JniRuntime.JavaObject for JavaScriptExecutionException with fn static_class_name() {
  Some(b"androidx/webkit/JavaScriptExecutionException")
}

///|
pub impl Eq for JavaScriptExecutionException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JavaScriptExecutionException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JavaScriptExecutionException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JavaScriptExecutionException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JavaScriptExecutionException with Eq::{equal, not_equal}

///|
pub extend JavaScriptExecutionException with Hash::{hash_combine, hash}

///|
pub extend JavaScriptExecutionException with Show::{output, to_string}

///|
pub impl @debug.Debug for JavaScriptExecutionException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "JavaScriptExecutionException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend JavaScriptExecutionException with @debug.Debug::{to_repr}

///|
pub(open) trait IsJavaScriptExecutionException {
  fn as_java_script_execution_exception(Self) -> JavaScriptExecutionException
}

///|
pub impl IsJavaScriptExecutionException for JavaScriptExecutionException with fn as_java_script_execution_exception(
  self,
) {
  self
}

///|
pub extend JavaScriptExecutionException with IsJavaScriptExecutionException::{
  as_java_script_execution_exception,
}

///|
pub impl @JavaIo.IsSerializable for JavaScriptExecutionException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend JavaScriptExecutionException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for JavaScriptExecutionException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend JavaScriptExecutionException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for JavaScriptExecutionException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JavaScriptExecutionException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for JavaScriptExecutionException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend JavaScriptExecutionException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptExecutionException#ERROR_FRAME_DESTROYED>
pub const JavaScriptExecutionException_ERROR_FRAME_DESTROYED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptExecutionException#ERROR_GENERIC>
pub const JavaScriptExecutionException_ERROR_GENERIC : Int32 = 0

///|
let m_java_script_execution_exception__error_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/JavaScriptExecutionException", b"getErrorType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptExecutionException#getErrorType()>
pub fn JavaScriptExecutionException::error_type(
  self : JavaScriptExecutionException,
) -> Int32 {
  let value = m_java_script_execution_exception__error_type.invoke_i32_0(self.0)
  value
}

///|
let m_java_script_execution_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/JavaScriptExecutionException", b"<init>", b"(ILjava/lang/String;)V",
  false,
)

///|
/// Creates a new JavaScriptExecutionException with the specified error type and message.
/// Docs: <https://developer.android.com/reference/androidx/webkit/JavaScriptExecutionException#JavaScriptExecutionException(int,%20java.lang.String)>
pub fn JavaScriptExecutionException::new(
  error_type : Int32,
  message : String?,
) -> JavaScriptExecutionException {
  let args = m_java_script_execution_exception__new.borrow_args(2)
  args.set_i32(0, error_type)
  args.set_string_opt(1, message)
  let made = m_java_script_execution_exception__new.invoke_new(args)
  args.drop_locals()
  m_java_script_execution_exception__new.release_args()
  match made {
    Some(obj) => JavaScriptExecutionException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JavaScriptExecutionException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JavaScriptExecutionException::cast(
  obj : T,
) -> JavaScriptExecutionException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn JavaScriptExecutionException::message(
  self : JavaScriptExecutionException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn JavaScriptExecutionException::localized_message(
  self : JavaScriptExecutionException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn JavaScriptExecutionException::cause(
  self : JavaScriptExecutionException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] JavaScriptExecutionException::init_cause(
  self : JavaScriptExecutionException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn JavaScriptExecutionException::to_string_(
  self : JavaScriptExecutionException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn JavaScriptExecutionException::print_stack_trace(
  self : JavaScriptExecutionException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn JavaScriptExecutionException::fill_in_stack_trace(
  self : JavaScriptExecutionException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn JavaScriptExecutionException::stack_trace(
  self : JavaScriptExecutionException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn JavaScriptExecutionException::set_stack_trace(
  self : JavaScriptExecutionException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] JavaScriptExecutionException::add_suppressed(
  self : JavaScriptExecutionException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn JavaScriptExecutionException::suppressed(
  self : JavaScriptExecutionException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
