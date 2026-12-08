///|
/// Thrown when a reader encounters malformed JSON.
/// Docs: <https://developer.android.com/reference/android/util/MalformedJsonException>
/// java: android.util.MalformedJsonException
pub struct MalformedJsonException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MalformedJsonException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MalformedJsonException with fn from_jobject(
  obj,
) {
  MalformedJsonException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MalformedJsonException with fn static_class_name() {
  Some(b"android/util/MalformedJsonException")
}

///|
pub impl Eq for MalformedJsonException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MalformedJsonException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MalformedJsonException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MalformedJsonException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MalformedJsonException with Eq::{equal, not_equal}

///|
pub extend MalformedJsonException with Hash::{hash_combine, hash}

///|
pub extend MalformedJsonException with Show::{output, to_string}

///|
pub impl @debug.Debug for MalformedJsonException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MalformedJsonException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MalformedJsonException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMalformedJsonException {
  fn as_malformed_json_exception(Self) -> MalformedJsonException
}

///|
pub impl IsMalformedJsonException for MalformedJsonException with fn as_malformed_json_exception(
  self,
) {
  self
}

///|
pub extend MalformedJsonException with IsMalformedJsonException::{
  as_malformed_json_exception,
}

///|
pub impl @JavaIo.IsIOException for MalformedJsonException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend MalformedJsonException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for MalformedJsonException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MalformedJsonException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for MalformedJsonException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MalformedJsonException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for MalformedJsonException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MalformedJsonException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for MalformedJsonException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MalformedJsonException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_malformed_json_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/MalformedJsonException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/MalformedJsonException#MalformedJsonException(java.lang.String)>
pub fn MalformedJsonException::new(message : String) -> MalformedJsonException {
  let args = m_malformed_json_exception__new.borrow_args(1)
  args.set_string(0, message)
  let made = m_malformed_json_exception__new.invoke_new(args)
  args.drop_locals()
  m_malformed_json_exception__new.release_args()
  match made {
    Some(obj) => MalformedJsonException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MalformedJsonException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MalformedJsonException::cast(
  obj : T,
) -> MalformedJsonException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MalformedJsonException::message(
  self : MalformedJsonException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MalformedJsonException::localized_message(
  self : MalformedJsonException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MalformedJsonException::cause(
  self : MalformedJsonException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MalformedJsonException::init_cause(
  self : MalformedJsonException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MalformedJsonException::to_string_(
  self : MalformedJsonException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MalformedJsonException::print_stack_trace(
  self : MalformedJsonException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MalformedJsonException::fill_in_stack_trace(
  self : MalformedJsonException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MalformedJsonException::stack_trace(
  self : MalformedJsonException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MalformedJsonException::set_stack_trace(
  self : MalformedJsonException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MalformedJsonException::add_suppressed(
  self : MalformedJsonException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MalformedJsonException::suppressed(
  self : MalformedJsonException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
