///|
/// The object you are calling has died, because its hosting process no longer exists, or there has been a low-level binder error.
/// Docs: <https://developer.android.com/reference/android/os/DeadObjectException>
/// java: android.os.DeadObjectException
pub struct DeadObjectException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DeadObjectException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DeadObjectException with fn from_jobject(
  obj,
) {
  DeadObjectException(obj)
}

///|
pub impl @JniRuntime.JavaObject for DeadObjectException with fn static_class_name() {
  Some(b"android/os/DeadObjectException")
}

///|
pub impl Eq for DeadObjectException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DeadObjectException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DeadObjectException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DeadObjectException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DeadObjectException with Eq::{equal, not_equal}

///|
pub extend DeadObjectException with Hash::{hash_combine, hash}

///|
pub extend DeadObjectException with Show::{output, to_string}

///|
pub impl @debug.Debug for DeadObjectException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DeadObjectException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DeadObjectException with @debug.Debug::{to_repr}

///|
pub(open) trait IsDeadObjectException {
  fn as_dead_object_exception(Self) -> DeadObjectException
}

///|
pub impl IsDeadObjectException for DeadObjectException with fn as_dead_object_exception(
  self,
) {
  self
}

///|
pub extend DeadObjectException with IsDeadObjectException::{
  as_dead_object_exception,
}

///|
pub impl IsRemoteException for DeadObjectException with fn as_remote_exception(
  self,
) {
  RemoteException::from_jobject(self.0)
}

///|
pub extend DeadObjectException with IsRemoteException::{as_remote_exception}

///|
pub impl @AndroidUtil.IsAndroidException for DeadObjectException with fn as_android_exception(
  self,
) {
  @AndroidUtil.AndroidException::from_jobject(self.0)
}

///|
pub extend DeadObjectException with @AndroidUtil.IsAndroidException::{
  as_android_exception,
}

///|
pub impl @JavaIo.IsSerializable for DeadObjectException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DeadObjectException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for DeadObjectException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend DeadObjectException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for DeadObjectException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DeadObjectException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for DeadObjectException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend DeadObjectException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_dead_object_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DeadObjectException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/DeadObjectException#DeadObjectException()>
pub fn DeadObjectException::new() -> DeadObjectException {
  let made = m_dead_object_exception__new.invoke_new_0()
  match made {
    Some(obj) => DeadObjectException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DeadObjectException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dead_object_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/DeadObjectException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/DeadObjectException#DeadObjectException(java.lang.String)>
pub fn DeadObjectException::new_string(message : String) -> DeadObjectException {
  let args = m_dead_object_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_dead_object_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_dead_object_exception__new_string.release_args()
  match made {
    Some(obj) => DeadObjectException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DeadObjectException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DeadObjectException::cast(
  obj : T,
) -> DeadObjectException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Rethrow this as an unchecked runtime exception.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/RemoteException#rethrowAsRuntimeException()>
pub fn DeadObjectException::rethrow_as_runtime_exception(
  self : DeadObjectException,
) -> @JavaLang.RuntimeException raise @JniRuntime.JniError {
  self.as_remote_exception().rethrow_as_runtime_exception()
}

///|
/// Rethrow this exception when we know it came from the system server.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/RemoteException#rethrowFromSystemServer()>
pub fn DeadObjectException::rethrow_from_system_server(
  self : DeadObjectException,
) -> @JavaLang.RuntimeException raise @JniRuntime.JniError {
  self.as_remote_exception().rethrow_from_system_server()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn DeadObjectException::message(self : DeadObjectException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn DeadObjectException::localized_message(
  self : DeadObjectException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn DeadObjectException::cause(
  self : DeadObjectException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DeadObjectException::init_cause(
  self : DeadObjectException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn DeadObjectException::to_string_(self : DeadObjectException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn DeadObjectException::print_stack_trace(
  self : DeadObjectException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn DeadObjectException::fill_in_stack_trace(
  self : DeadObjectException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn DeadObjectException::stack_trace(
  self : DeadObjectException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn DeadObjectException::set_stack_trace(
  self : DeadObjectException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DeadObjectException::add_suppressed(
  self : DeadObjectException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn DeadObjectException::suppressed(
  self : DeadObjectException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
