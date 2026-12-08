///|
/// Exception thrown when an app tries to start a `Service` when it's not allowed to do so.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ServiceStartNotAllowedException>
/// java: android.app.ServiceStartNotAllowedException
pub struct ServiceStartNotAllowedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceStartNotAllowedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceStartNotAllowedException with fn from_jobject(
  obj,
) {
  ServiceStartNotAllowedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceStartNotAllowedException with fn static_class_name() {
  Some(b"android/app/ServiceStartNotAllowedException")
}

///|
pub impl Eq for ServiceStartNotAllowedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceStartNotAllowedException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceStartNotAllowedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceStartNotAllowedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceStartNotAllowedException with Eq::{equal, not_equal}

///|
pub extend ServiceStartNotAllowedException with Hash::{hash_combine, hash}

///|
pub extend ServiceStartNotAllowedException with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceStartNotAllowedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceStartNotAllowedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceStartNotAllowedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceStartNotAllowedException {
  fn as_service_start_not_allowed_exception(Self) -> ServiceStartNotAllowedException
}

///|
pub impl IsServiceStartNotAllowedException for ServiceStartNotAllowedException with fn as_service_start_not_allowed_exception(
  self,
) {
  self
}

///|
pub extend ServiceStartNotAllowedException with IsServiceStartNotAllowedException::{
  as_service_start_not_allowed_exception,
}

///|
pub impl @JavaIo.IsSerializable for ServiceStartNotAllowedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ServiceStartNotAllowedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ServiceStartNotAllowedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ServiceStartNotAllowedException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalStateException for ServiceStartNotAllowedException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend ServiceStartNotAllowedException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for ServiceStartNotAllowedException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceStartNotAllowedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ServiceStartNotAllowedException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ServiceStartNotAllowedException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ServiceStartNotAllowedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ServiceStartNotAllowedException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_service_start_not_allowed_exception__cause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ServiceStartNotAllowedException", b"getCause", b"()Ljava/lang/Throwable;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ServiceStartNotAllowedException#getCause()>
pub fn ServiceStartNotAllowedException::cause(
  self : ServiceStartNotAllowedException,
) -> @JavaLang.Throwable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_service_start_not_allowed_exception__cause.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Throwable::from_jobject(obj))
  }
}

///|
pub fn ServiceStartNotAllowedException::cause_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceStartNotAllowedException::cast(
  obj : T,
) -> ServiceStartNotAllowedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ServiceStartNotAllowedException::message(
  self : ServiceStartNotAllowedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ServiceStartNotAllowedException::localized_message(
  self : ServiceStartNotAllowedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ServiceStartNotAllowedException::init_cause(
  self : ServiceStartNotAllowedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ServiceStartNotAllowedException::to_string_(
  self : ServiceStartNotAllowedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ServiceStartNotAllowedException::print_stack_trace(
  self : ServiceStartNotAllowedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ServiceStartNotAllowedException::fill_in_stack_trace(
  self : ServiceStartNotAllowedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ServiceStartNotAllowedException::stack_trace(
  self : ServiceStartNotAllowedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ServiceStartNotAllowedException::set_stack_trace(
  self : ServiceStartNotAllowedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ServiceStartNotAllowedException::add_suppressed(
  self : ServiceStartNotAllowedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ServiceStartNotAllowedException::suppressed(
  self : ServiceStartNotAllowedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
