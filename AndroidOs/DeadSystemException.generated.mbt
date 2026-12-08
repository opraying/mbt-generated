///|
/// The core Android system has died and is going through a runtime restart.
/// Docs: <https://developer.android.com/reference/android/os/DeadSystemException>
/// java: android.os.DeadSystemException
pub struct DeadSystemException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeadSystemException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeadSystemException with fn from_jobject(
  obj,
) {
  DeadSystemException(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeadSystemException with fn static_class_name() {
  Some(b"android/os/DeadSystemException")
}

///|
pub impl Eq for DeadSystemException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DeadSystemException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeadSystemException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeadSystemException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeadSystemException with Eq::{equal, not_equal}

///|
pub extend DeadSystemException with Hash::{hash_combine, hash}

///|
pub extend DeadSystemException with Show::{output, to_string}

///|
pub impl @debug.Debug for DeadSystemException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DeadSystemException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeadSystemException with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeadSystemException {
  fn as_dead_system_exception(Self) -> DeadSystemException
}

///|
pub impl IsDeadSystemException for DeadSystemException with fn as_dead_system_exception(
  self,
) {
  self
}

///|
pub extend DeadSystemException with IsDeadSystemException::{
  as_dead_system_exception,
}

///|
pub impl IsDeadObjectException for DeadSystemException with fn as_dead_object_exception(
  self,
) {
  DeadObjectException::from_jobject(self.0)
}

///|
pub extend DeadSystemException with IsDeadObjectException::{
  as_dead_object_exception,
}

///|
pub impl IsRemoteException for DeadSystemException with fn as_remote_exception(
  self,
) {
  RemoteException::from_jobject(self.0)
}

///|
pub extend DeadSystemException with IsRemoteException::{as_remote_exception}

///|
pub impl @AndroidUtil.IsAndroidException for DeadSystemException with fn as_android_exception(
  self,
) {
  @AndroidUtil.AndroidException::from_jobject(self.0)
}

///|
pub extend DeadSystemException with @AndroidUtil.IsAndroidException::{
  as_android_exception,
}

///|
pub impl @JavaIo.IsSerializable for DeadSystemException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DeadSystemException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for DeadSystemException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend DeadSystemException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for DeadSystemException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeadSystemException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for DeadSystemException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend DeadSystemException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_dead_system_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DeadSystemException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/DeadSystemException#DeadSystemException()>
pub fn DeadSystemException::new() -> DeadSystemException {
  let made = m_dead_system_exception__new.invoke_new_0()
  match made {
    Some(obj) => DeadSystemException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DeadSystemException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DeadSystemException::cast(
  obj : T,
) -> DeadSystemException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Rethrow this as an unchecked runtime exception.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/RemoteException#rethrowAsRuntimeException()>
pub fn DeadSystemException::rethrow_as_runtime_exception(
  self : DeadSystemException,
) -> @JavaLang.RuntimeException raise @JniRuntime.JniError {
  self.as_remote_exception().rethrow_as_runtime_exception()
}

///|
/// Rethrow this exception when we know it came from the system server.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/RemoteException#rethrowFromSystemServer()>
pub fn DeadSystemException::rethrow_from_system_server(
  self : DeadSystemException,
) -> @JavaLang.RuntimeException raise @JniRuntime.JniError {
  self.as_remote_exception().rethrow_from_system_server()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn DeadSystemException::message(self : DeadSystemException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn DeadSystemException::localized_message(
  self : DeadSystemException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn DeadSystemException::cause(
  self : DeadSystemException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DeadSystemException::init_cause(
  self : DeadSystemException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn DeadSystemException::to_string_(self : DeadSystemException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn DeadSystemException::print_stack_trace(
  self : DeadSystemException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn DeadSystemException::fill_in_stack_trace(
  self : DeadSystemException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn DeadSystemException::stack_trace(
  self : DeadSystemException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn DeadSystemException::set_stack_trace(
  self : DeadSystemException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DeadSystemException::add_suppressed(
  self : DeadSystemException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn DeadSystemException::suppressed(
  self : DeadSystemException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
