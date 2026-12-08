///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/BackendBusyException>
/// java: android.security.keystore.BackendBusyException
pub struct BackendBusyException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BackendBusyException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BackendBusyException with fn from_jobject(
  obj,
) {
  BackendBusyException(obj)
}

///|
pub impl @JniRuntime.JavaObject for BackendBusyException with fn static_class_name() {
  Some(b"android/security/keystore/BackendBusyException")
}

///|
pub impl Eq for BackendBusyException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BackendBusyException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BackendBusyException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BackendBusyException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BackendBusyException with Eq::{equal, not_equal}

///|
pub extend BackendBusyException with Hash::{hash_combine, hash}

///|
pub extend BackendBusyException with Show::{output, to_string}

///|
pub impl @debug.Debug for BackendBusyException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BackendBusyException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BackendBusyException with @debug.Debug::{to_repr}

///|
pub(open) trait IsBackendBusyException {
  fn as_backend_busy_exception(Self) -> BackendBusyException
}

///|
pub impl IsBackendBusyException for BackendBusyException with fn as_backend_busy_exception(
  self,
) {
  self
}

///|
pub extend BackendBusyException with IsBackendBusyException::{
  as_backend_busy_exception,
}

///|
pub impl @JavaIo.IsSerializable for BackendBusyException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend BackendBusyException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for BackendBusyException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend BackendBusyException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for BackendBusyException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BackendBusyException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for BackendBusyException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend BackendBusyException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for BackendBusyException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend BackendBusyException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl @JavaSecurity.IsProviderException for BackendBusyException with fn as_provider_exception(
  self,
) {
  @JavaSecurity.ProviderException::from_jobject(self.0)
}

///|
pub extend BackendBusyException with @JavaSecurity.IsProviderException::{
  as_provider_exception,
}

///|
let m_backend_busy_exception__back_off_hint_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/BackendBusyException", b"getBackOffHintMillis", b"()J",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/BackendBusyException#getBackOffHintMillis()>
pub fn BackendBusyException::back_off_hint_millis(
  self : BackendBusyException,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_backend_busy_exception__back_off_hint_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn BackendBusyException::back_off_hint_millis_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_backend_busy_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/BackendBusyException", b"<init>", b"(J)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/BackendBusyException#BackendBusyException(long)>
pub fn BackendBusyException::new(
  back_off_hint_millis : Int64,
) -> BackendBusyException raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_backend_busy_exception__new.borrow_args(1)
  args.set_i64(0, back_off_hint_millis)
  let made = m_backend_busy_exception__new.invoke_new(args)
  m_backend_busy_exception__new.release_args()
  match made {
    Some(obj) => BackendBusyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BackendBusyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BackendBusyException::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_backend_busy_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/BackendBusyException", b"<init>", b"(JLjava/lang/String;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/BackendBusyException#BackendBusyException(long,%20java.lang.String)>
pub fn BackendBusyException::new_string(
  back_off_hint_millis : Int64,
  message : String,
) -> BackendBusyException raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_backend_busy_exception__new_string.borrow_args(2)
  args.set_i64(0, back_off_hint_millis)
  args.set_string(1, message)
  let made = m_backend_busy_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_backend_busy_exception__new_string.release_args()
  match made {
    Some(obj) => BackendBusyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BackendBusyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BackendBusyException::new_string_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_backend_busy_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/BackendBusyException", b"<init>", b"(JLjava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/BackendBusyException#BackendBusyException(long,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BackendBusyException::new_string_throwable(
  back_off_hint_millis : Int64,
  message : String,
  cause : T,
) -> BackendBusyException raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_backend_busy_exception__new_string_throwable.borrow_args(3)
  args.set_i64(0, back_off_hint_millis)
  args.set_string(1, message)
  let held2 = cause.as_throwable().as_jobject()
  args.set_obj(2, held2)
  let made = m_backend_busy_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_backend_busy_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => BackendBusyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BackendBusyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn BackendBusyException::new_string_throwable_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] BackendBusyException::cast(
  obj : T,
) -> BackendBusyException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn BackendBusyException::message(self : BackendBusyException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn BackendBusyException::localized_message(
  self : BackendBusyException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn BackendBusyException::cause(
  self : BackendBusyException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BackendBusyException::init_cause(
  self : BackendBusyException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn BackendBusyException::to_string_(self : BackendBusyException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn BackendBusyException::print_stack_trace(
  self : BackendBusyException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn BackendBusyException::fill_in_stack_trace(
  self : BackendBusyException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn BackendBusyException::stack_trace(
  self : BackendBusyException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn BackendBusyException::set_stack_trace(
  self : BackendBusyException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BackendBusyException::add_suppressed(
  self : BackendBusyException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn BackendBusyException::suppressed(
  self : BackendBusyException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
