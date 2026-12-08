///|
/// Docs: <https://developer.android.com/reference/android/database/StaleDataException>
/// java: android.database.StaleDataException
pub struct StaleDataException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StaleDataException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StaleDataException with fn from_jobject(obj) {
  StaleDataException(obj)
}

///|
pub impl @JniRuntime.JavaObject for StaleDataException with fn static_class_name() {
  Some(b"android/database/StaleDataException")
}

///|
pub impl Eq for StaleDataException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StaleDataException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StaleDataException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StaleDataException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StaleDataException with Eq::{equal, not_equal}

///|
pub extend StaleDataException with Hash::{hash_combine, hash}

///|
pub extend StaleDataException with Show::{output, to_string}

///|
pub impl @debug.Debug for StaleDataException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StaleDataException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StaleDataException with @debug.Debug::{to_repr}

///|
pub(open) trait IsStaleDataException {
  fn as_stale_data_exception(Self) -> StaleDataException
}

///|
pub impl IsStaleDataException for StaleDataException with fn as_stale_data_exception(
  self,
) {
  self
}

///|
pub extend StaleDataException with IsStaleDataException::{
  as_stale_data_exception,
}

///|
pub impl @JavaIo.IsSerializable for StaleDataException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend StaleDataException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for StaleDataException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend StaleDataException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for StaleDataException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StaleDataException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for StaleDataException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend StaleDataException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for StaleDataException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend StaleDataException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_stale_data_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/StaleDataException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/StaleDataException#StaleDataException()>
pub fn StaleDataException::new() -> StaleDataException {
  let made = m_stale_data_exception__new.invoke_new_0()
  match made {
    Some(obj) => StaleDataException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaleDataException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_stale_data_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/StaleDataException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/StaleDataException#StaleDataException(java.lang.String)>
pub fn StaleDataException::new_string(
  description : String,
) -> StaleDataException {
  let args = m_stale_data_exception__new_string.borrow_args(1)
  args.set_string(0, description)
  let made = m_stale_data_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_stale_data_exception__new_string.release_args()
  match made {
    Some(obj) => StaleDataException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StaleDataException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StaleDataException::cast(
  obj : T,
) -> StaleDataException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn StaleDataException::message(self : StaleDataException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn StaleDataException::localized_message(
  self : StaleDataException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn StaleDataException::cause(
  self : StaleDataException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] StaleDataException::init_cause(
  self : StaleDataException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn StaleDataException::to_string_(self : StaleDataException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn StaleDataException::print_stack_trace(self : StaleDataException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn StaleDataException::fill_in_stack_trace(
  self : StaleDataException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn StaleDataException::stack_trace(
  self : StaleDataException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn StaleDataException::set_stack_trace(
  self : StaleDataException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] StaleDataException::add_suppressed(
  self : StaleDataException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn StaleDataException::suppressed(
  self : StaleDataException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
