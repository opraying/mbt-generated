///|
/// The exception that is thrown when an application attempts to perform a networking operation on its main thread.
/// Docs: <https://developer.android.com/reference/android/os/NetworkOnMainThreadException>
/// java: android.os.NetworkOnMainThreadException
pub struct NetworkOnMainThreadException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NetworkOnMainThreadException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NetworkOnMainThreadException with fn from_jobject(
  obj,
) {
  NetworkOnMainThreadException(obj)
}

///|
pub impl @JniRuntime.JavaObject for NetworkOnMainThreadException with fn static_class_name() {
  Some(b"android/os/NetworkOnMainThreadException")
}

///|
pub impl Eq for NetworkOnMainThreadException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NetworkOnMainThreadException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NetworkOnMainThreadException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NetworkOnMainThreadException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NetworkOnMainThreadException with Eq::{equal, not_equal}

///|
pub extend NetworkOnMainThreadException with Hash::{hash_combine, hash}

///|
pub extend NetworkOnMainThreadException with Show::{output, to_string}

///|
pub impl @debug.Debug for NetworkOnMainThreadException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NetworkOnMainThreadException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NetworkOnMainThreadException with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetworkOnMainThreadException {
  fn as_network_on_main_thread_exception(Self) -> NetworkOnMainThreadException
}

///|
pub impl IsNetworkOnMainThreadException for NetworkOnMainThreadException with fn as_network_on_main_thread_exception(
  self,
) {
  self
}

///|
pub extend NetworkOnMainThreadException with IsNetworkOnMainThreadException::{
  as_network_on_main_thread_exception,
}

///|
pub impl @JavaIo.IsSerializable for NetworkOnMainThreadException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NetworkOnMainThreadException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for NetworkOnMainThreadException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend NetworkOnMainThreadException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for NetworkOnMainThreadException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NetworkOnMainThreadException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for NetworkOnMainThreadException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend NetworkOnMainThreadException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for NetworkOnMainThreadException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend NetworkOnMainThreadException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_network_on_main_thread_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/NetworkOnMainThreadException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/NetworkOnMainThreadException#NetworkOnMainThreadException()>
pub fn NetworkOnMainThreadException::new() -> NetworkOnMainThreadException {
  let made = m_network_on_main_thread_exception__new.invoke_new_0()
  match made {
    Some(obj) => NetworkOnMainThreadException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NetworkOnMainThreadException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NetworkOnMainThreadException::cast(
  obj : T,
) -> NetworkOnMainThreadException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn NetworkOnMainThreadException::message(
  self : NetworkOnMainThreadException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn NetworkOnMainThreadException::localized_message(
  self : NetworkOnMainThreadException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn NetworkOnMainThreadException::cause(
  self : NetworkOnMainThreadException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NetworkOnMainThreadException::init_cause(
  self : NetworkOnMainThreadException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn NetworkOnMainThreadException::to_string_(
  self : NetworkOnMainThreadException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn NetworkOnMainThreadException::print_stack_trace(
  self : NetworkOnMainThreadException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn NetworkOnMainThreadException::fill_in_stack_trace(
  self : NetworkOnMainThreadException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn NetworkOnMainThreadException::stack_trace(
  self : NetworkOnMainThreadException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn NetworkOnMainThreadException::set_stack_trace(
  self : NetworkOnMainThreadException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NetworkOnMainThreadException::add_suppressed(
  self : NetworkOnMainThreadException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn NetworkOnMainThreadException::suppressed(
  self : NetworkOnMainThreadException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
