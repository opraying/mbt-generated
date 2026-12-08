///|
/// Indicates that the app has exceeded a limit set by the System.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/LimitExceededException>
/// java: android.os.LimitExceededException
pub struct LimitExceededException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LimitExceededException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LimitExceededException with fn from_jobject(
  obj,
) {
  LimitExceededException(obj)
}

///|
pub impl @JniRuntime.JavaObject for LimitExceededException with fn static_class_name() {
  Some(b"android/os/LimitExceededException")
}

///|
pub impl Eq for LimitExceededException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LimitExceededException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LimitExceededException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LimitExceededException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LimitExceededException with Eq::{equal, not_equal}

///|
pub extend LimitExceededException with Hash::{hash_combine, hash}

///|
pub extend LimitExceededException with Show::{output, to_string}

///|
pub impl @debug.Debug for LimitExceededException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LimitExceededException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LimitExceededException with @debug.Debug::{to_repr}

///|
pub(open) trait IsLimitExceededException {
  fn as_limit_exceeded_exception(Self) -> LimitExceededException
}

///|
pub impl IsLimitExceededException for LimitExceededException with fn as_limit_exceeded_exception(
  self,
) {
  self
}

///|
pub extend LimitExceededException with IsLimitExceededException::{
  as_limit_exceeded_exception,
}

///|
pub impl @JavaIo.IsSerializable for LimitExceededException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend LimitExceededException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for LimitExceededException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend LimitExceededException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsIllegalStateException for LimitExceededException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend LimitExceededException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for LimitExceededException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LimitExceededException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for LimitExceededException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend LimitExceededException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for LimitExceededException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend LimitExceededException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_limit_exceeded_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LimitExceededException", b"<init>", b"()V", false,
)

///|
/// Constructs a new `LimitExceededException` with `null` as its detail message.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/LimitExceededException#LimitExceededException()>
pub fn LimitExceededException::new() -> LimitExceededException raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_limit_exceeded_exception__new.invoke_new_0()
  match made {
    Some(obj) => LimitExceededException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LimitExceededException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LimitExceededException::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_limit_exceeded_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/LimitExceededException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a new `LimitExceededException` with the specified detail message.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/LimitExceededException#LimitExceededException(java.lang.String)>
pub fn LimitExceededException::new_string(
  message : String,
) -> LimitExceededException raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_limit_exceeded_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_limit_exceeded_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_limit_exceeded_exception__new_string.release_args()
  match made {
    Some(obj) => LimitExceededException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LimitExceededException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LimitExceededException::new_string_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] LimitExceededException::cast(
  obj : T,
) -> LimitExceededException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn LimitExceededException::message(
  self : LimitExceededException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn LimitExceededException::localized_message(
  self : LimitExceededException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn LimitExceededException::cause(
  self : LimitExceededException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] LimitExceededException::init_cause(
  self : LimitExceededException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn LimitExceededException::to_string_(
  self : LimitExceededException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn LimitExceededException::print_stack_trace(
  self : LimitExceededException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn LimitExceededException::fill_in_stack_trace(
  self : LimitExceededException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn LimitExceededException::stack_trace(
  self : LimitExceededException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn LimitExceededException::set_stack_trace(
  self : LimitExceededException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] LimitExceededException::add_suppressed(
  self : LimitExceededException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn LimitExceededException::suppressed(
  self : LimitExceededException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
