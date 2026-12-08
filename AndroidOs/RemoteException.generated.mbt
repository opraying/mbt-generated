///|
/// Parent exception for all Binder remote-invocation errors Note: not all exceptions from binder services will be subclasses of this.
/// Docs: <https://developer.android.com/reference/android/os/RemoteException>
/// java: android.os.RemoteException
pub struct RemoteException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteException with fn from_jobject(obj) {
  RemoteException(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteException with fn static_class_name() {
  Some(b"android/os/RemoteException")
}

///|
pub impl Eq for RemoteException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteException with Eq::{equal, not_equal}

///|
pub extend RemoteException with Hash::{hash_combine, hash}

///|
pub extend RemoteException with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteException with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteException {
  fn as_remote_exception(Self) -> RemoteException
}

///|
pub impl IsRemoteException for RemoteException with fn as_remote_exception(self) {
  self
}

///|
pub extend RemoteException with IsRemoteException::{as_remote_exception}

///|
pub impl @AndroidUtil.IsAndroidException for RemoteException with fn as_android_exception(
  self,
) {
  @AndroidUtil.AndroidException::from_jobject(self.0)
}

///|
pub extend RemoteException with @AndroidUtil.IsAndroidException::{
  as_android_exception,
}

///|
pub impl @JavaIo.IsSerializable for RemoteException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend RemoteException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for RemoteException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend RemoteException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for RemoteException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for RemoteException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend RemoteException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_remote_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/RemoteException#RemoteException()>
pub fn RemoteException::new() -> RemoteException {
  let made = m_remote_exception__new.invoke_new_0()
  match made {
    Some(obj) => RemoteException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/RemoteException#RemoteException(java.lang.String)>
pub fn RemoteException::new_string(message : String) -> RemoteException {
  let args = m_remote_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_remote_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_remote_exception__new_string.release_args()
  match made {
    Some(obj) => RemoteException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_exception__rethrow_as_runtime_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteException", b"rethrowAsRuntimeException", b"()Ljava/lang/RuntimeException;",
  false,
)

///|
/// Rethrow this as an unchecked runtime exception.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/RemoteException#rethrowAsRuntimeException()>
pub fn RemoteException::rethrow_as_runtime_exception(
  self : RemoteException,
) -> @JavaLang.RuntimeException raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_remote_exception__rethrow_as_runtime_exception.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.RuntimeException::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.RuntimeException::from_jobject(obj)
  }
}

///|
pub fn RemoteException::rethrow_as_runtime_exception_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_remote_exception__rethrow_from_system_server : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/RemoteException", b"rethrowFromSystemServer", b"()Ljava/lang/RuntimeException;",
  false,
)

///|
/// Rethrow this exception when we know it came from the system server.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/RemoteException#rethrowFromSystemServer()>
pub fn RemoteException::rethrow_from_system_server(
  self : RemoteException,
) -> @JavaLang.RuntimeException raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_remote_exception__rethrow_from_system_server.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.RuntimeException::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.RuntimeException::from_jobject(obj)
  }
}

///|
pub fn RemoteException::rethrow_from_system_server_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteException::cast(
  obj : T,
) -> RemoteException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn RemoteException::message(self : RemoteException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn RemoteException::localized_message(self : RemoteException) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn RemoteException::cause(self : RemoteException) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] RemoteException::init_cause(
  self : RemoteException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn RemoteException::to_string_(self : RemoteException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn RemoteException::print_stack_trace(self : RemoteException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn RemoteException::fill_in_stack_trace(
  self : RemoteException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn RemoteException::stack_trace(
  self : RemoteException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn RemoteException::set_stack_trace(
  self : RemoteException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] RemoteException::add_suppressed(
  self : RemoteException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn RemoteException::suppressed(
  self : RemoteException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
