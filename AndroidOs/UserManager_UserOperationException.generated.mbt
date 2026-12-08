///|
/// Thrown to indicate user operation failed.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/UserManager.UserOperationException>
/// java: android.os.UserManager$UserOperationException
pub struct UserManager_UserOperationException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserManager_UserOperationException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserManager_UserOperationException with fn from_jobject(
  obj,
) {
  UserManager_UserOperationException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserManager_UserOperationException with fn static_class_name() {
  Some(b"android/os/UserManager$UserOperationException")
}

///|
pub impl Eq for UserManager_UserOperationException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserManager_UserOperationException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserManager_UserOperationException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserManager_UserOperationException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserManager_UserOperationException with Eq::{equal, not_equal}

///|
pub extend UserManager_UserOperationException with Hash::{hash_combine, hash}

///|
pub extend UserManager_UserOperationException with Show::{output, to_string}

///|
pub impl @debug.Debug for UserManager_UserOperationException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "UserManager_UserOperationException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserManager_UserOperationException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserManager_UserOperationException {
  fn as_user_manager_user_operation_exception(Self) -> UserManager_UserOperationException
}

///|
pub impl IsUserManager_UserOperationException for UserManager_UserOperationException with fn as_user_manager_user_operation_exception(
  self,
) {
  self
}

///|
pub extend UserManager_UserOperationException with IsUserManager_UserOperationException::{
  as_user_manager_user_operation_exception,
}

///|
pub impl @JavaIo.IsSerializable for UserManager_UserOperationException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend UserManager_UserOperationException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for UserManager_UserOperationException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend UserManager_UserOperationException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for UserManager_UserOperationException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserManager_UserOperationException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRuntimeException for UserManager_UserOperationException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend UserManager_UserOperationException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for UserManager_UserOperationException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend UserManager_UserOperationException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_user_manager_user_operation_exception__user_operation_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/UserManager$UserOperationException", b"getUserOperationResult", b"()I",
  false,
)

///|
/// Returns the operation result code.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/UserManager.UserOperationException#getUserOperationResult()>
pub fn UserManager_UserOperationException::user_operation_result(
  self : UserManager_UserOperationException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_user_manager_user_operation_exception__user_operation_result.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn UserManager_UserOperationException::user_operation_result_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] UserManager_UserOperationException::cast(
  obj : T,
) -> UserManager_UserOperationException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn UserManager_UserOperationException::message(
  self : UserManager_UserOperationException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UserManager_UserOperationException::localized_message(
  self : UserManager_UserOperationException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UserManager_UserOperationException::cause(
  self : UserManager_UserOperationException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UserManager_UserOperationException::init_cause(
  self : UserManager_UserOperationException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UserManager_UserOperationException::to_string_(
  self : UserManager_UserOperationException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UserManager_UserOperationException::print_stack_trace(
  self : UserManager_UserOperationException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UserManager_UserOperationException::fill_in_stack_trace(
  self : UserManager_UserOperationException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UserManager_UserOperationException::stack_trace(
  self : UserManager_UserOperationException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UserManager_UserOperationException::set_stack_trace(
  self : UserManager_UserOperationException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UserManager_UserOperationException::add_suppressed(
  self : UserManager_UserOperationException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UserManager_UserOperationException::suppressed(
  self : UserManager_UserOperationException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
