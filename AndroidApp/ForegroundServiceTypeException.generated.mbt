///|
/// Base exception thrown when an app tries to start a foreground `Service` without a valid type.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ForegroundServiceTypeException>
/// java: android.app.ForegroundServiceTypeException
pub struct ForegroundServiceTypeException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ForegroundServiceTypeException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ForegroundServiceTypeException with fn from_jobject(
  obj,
) {
  ForegroundServiceTypeException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ForegroundServiceTypeException with fn static_class_name() {
  Some(b"android/app/ForegroundServiceTypeException")
}

///|
pub impl Eq for ForegroundServiceTypeException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ForegroundServiceTypeException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ForegroundServiceTypeException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ForegroundServiceTypeException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ForegroundServiceTypeException with Eq::{equal, not_equal}

///|
pub extend ForegroundServiceTypeException with Hash::{hash_combine, hash}

///|
pub extend ForegroundServiceTypeException with Show::{output, to_string}

///|
pub impl @debug.Debug for ForegroundServiceTypeException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ForegroundServiceTypeException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ForegroundServiceTypeException with @debug.Debug::{to_repr}

///|
pub(open) trait IsForegroundServiceTypeException {
  fn as_foreground_service_type_exception(Self) -> ForegroundServiceTypeException
}

///|
pub impl IsForegroundServiceTypeException for ForegroundServiceTypeException with fn as_foreground_service_type_exception(
  self,
) {
  self
}

///|
pub extend ForegroundServiceTypeException with IsForegroundServiceTypeException::{
  as_foreground_service_type_exception,
}

///|
pub impl IsServiceStartNotAllowedException for ForegroundServiceTypeException with fn as_service_start_not_allowed_exception(
  self,
) {
  ServiceStartNotAllowedException::from_jobject(self.0)
}

///|
pub extend ForegroundServiceTypeException with IsServiceStartNotAllowedException::{
  as_service_start_not_allowed_exception,
}

///|
pub impl @JavaIo.IsSerializable for ForegroundServiceTypeException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ForegroundServiceTypeException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ForegroundServiceTypeException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ForegroundServiceTypeException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalStateException for ForegroundServiceTypeException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend ForegroundServiceTypeException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for ForegroundServiceTypeException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ForegroundServiceTypeException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ForegroundServiceTypeException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ForegroundServiceTypeException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ForegroundServiceTypeException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ForegroundServiceTypeException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_foreground_service_type_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/ForegroundServiceTypeException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructor.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ForegroundServiceTypeException#ForegroundServiceTypeException(java.lang.String)>
pub fn ForegroundServiceTypeException::new(
  message : String,
) -> ForegroundServiceTypeException raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_foreground_service_type_exception__new.borrow_args(1)
  args.set_string(0, message)
  let made = m_foreground_service_type_exception__new.invoke_new(args)
  args.drop_locals()
  m_foreground_service_type_exception__new.release_args()
  match made {
    Some(obj) => ForegroundServiceTypeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ForegroundServiceTypeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ForegroundServiceTypeException::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] ForegroundServiceTypeException::cast(
  obj : T,
) -> ForegroundServiceTypeException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/ServiceStartNotAllowedException#getCause()>
pub fn ForegroundServiceTypeException::cause(
  self : ForegroundServiceTypeException,
) -> @JavaLang.Throwable? raise @JniRuntime.JniError {
  self.as_service_start_not_allowed_exception().cause()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ForegroundServiceTypeException::message(
  self : ForegroundServiceTypeException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ForegroundServiceTypeException::localized_message(
  self : ForegroundServiceTypeException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ForegroundServiceTypeException::init_cause(
  self : ForegroundServiceTypeException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ForegroundServiceTypeException::to_string_(
  self : ForegroundServiceTypeException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ForegroundServiceTypeException::print_stack_trace(
  self : ForegroundServiceTypeException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ForegroundServiceTypeException::fill_in_stack_trace(
  self : ForegroundServiceTypeException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ForegroundServiceTypeException::stack_trace(
  self : ForegroundServiceTypeException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ForegroundServiceTypeException::set_stack_trace(
  self : ForegroundServiceTypeException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ForegroundServiceTypeException::add_suppressed(
  self : ForegroundServiceTypeException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ForegroundServiceTypeException::suppressed(
  self : ForegroundServiceTypeException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
