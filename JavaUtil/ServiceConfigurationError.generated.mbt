///|
/// Error thrown when something goes wrong while locating, loading, or instantiating a service provider.
/// Docs: <https://developer.android.com/reference/java/util/ServiceConfigurationError>
/// java: java.util.ServiceConfigurationError
pub struct ServiceConfigurationError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServiceConfigurationError with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServiceConfigurationError with fn from_jobject(
  obj,
) {
  ServiceConfigurationError(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServiceConfigurationError with fn static_class_name() {
  Some(b"java/util/ServiceConfigurationError")
}

///|
pub impl Eq for ServiceConfigurationError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServiceConfigurationError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServiceConfigurationError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServiceConfigurationError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServiceConfigurationError with Eq::{equal, not_equal}

///|
pub extend ServiceConfigurationError with Hash::{hash_combine, hash}

///|
pub extend ServiceConfigurationError with Show::{output, to_string}

///|
pub impl @debug.Debug for ServiceConfigurationError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ServiceConfigurationError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ServiceConfigurationError with @debug.Debug::{to_repr}

///|
pub(open) trait IsServiceConfigurationError {
  fn as_service_configuration_error(Self) -> ServiceConfigurationError
}

///|
pub impl IsServiceConfigurationError for ServiceConfigurationError with fn as_service_configuration_error(
  self,
) {
  self
}

///|
pub extend ServiceConfigurationError with IsServiceConfigurationError::{
  as_service_configuration_error,
}

///|
pub impl @JavaIo.IsSerializable for ServiceConfigurationError with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ServiceConfigurationError with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsJError for ServiceConfigurationError with fn as_j_error(
  self,
) {
  @JavaLang.JError::from_jobject(self.0)
}

///|
pub extend ServiceConfigurationError with @JavaLang.IsJError::{as_j_error}

///|
pub impl @JavaLang.IsObject for ServiceConfigurationError with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServiceConfigurationError with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for ServiceConfigurationError with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ServiceConfigurationError with @JavaLang.IsThrowable::{as_throwable}

///|
let m_service_configuration_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ServiceConfigurationError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a new instance with the specified message.
/// Docs: <https://developer.android.com/reference/java/util/ServiceConfigurationError#ServiceConfigurationError(java.lang.String)>
pub fn ServiceConfigurationError::new(
  msg : String,
) -> ServiceConfigurationError {
  let args = m_service_configuration_error__new.borrow_args(1)
  args.set_string(0, msg)
  let made = m_service_configuration_error__new.invoke_new(args)
  args.drop_locals()
  m_service_configuration_error__new.release_args()
  match made {
    Some(obj) => ServiceConfigurationError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ServiceConfigurationError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_service_configuration_error__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ServiceConfigurationError", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new instance with the specified message and cause.
/// Docs: <https://developer.android.com/reference/java/util/ServiceConfigurationError#ServiceConfigurationError(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ServiceConfigurationError::new_throwable(
  msg : String,
  cause : T,
) -> ServiceConfigurationError {
  let args = m_service_configuration_error__new_throwable.borrow_args(2)
  args.set_string(0, msg)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_service_configuration_error__new_throwable.invoke_new(args)
  args.drop_locals()
  m_service_configuration_error__new_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ServiceConfigurationError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ServiceConfigurationError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ServiceConfigurationError::cast(
  obj : T,
) -> ServiceConfigurationError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ServiceConfigurationError::message(
  self : ServiceConfigurationError,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ServiceConfigurationError::localized_message(
  self : ServiceConfigurationError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ServiceConfigurationError::cause(
  self : ServiceConfigurationError,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ServiceConfigurationError::init_cause(
  self : ServiceConfigurationError,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ServiceConfigurationError::to_string_(
  self : ServiceConfigurationError,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ServiceConfigurationError::print_stack_trace(
  self : ServiceConfigurationError,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ServiceConfigurationError::fill_in_stack_trace(
  self : ServiceConfigurationError,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ServiceConfigurationError::stack_trace(
  self : ServiceConfigurationError,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ServiceConfigurationError::set_stack_trace(
  self : ServiceConfigurationError,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ServiceConfigurationError::add_suppressed(
  self : ServiceConfigurationError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ServiceConfigurationError::suppressed(
  self : ServiceConfigurationError,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
