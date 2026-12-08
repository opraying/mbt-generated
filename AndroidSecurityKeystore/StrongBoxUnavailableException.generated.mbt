///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/StrongBoxUnavailableException>
/// java: android.security.keystore.StrongBoxUnavailableException
pub struct StrongBoxUnavailableException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StrongBoxUnavailableException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StrongBoxUnavailableException with fn from_jobject(
  obj,
) {
  StrongBoxUnavailableException(obj)
}

///|
pub impl @JniRuntime.JavaObject for StrongBoxUnavailableException with fn static_class_name() {
  Some(b"android/security/keystore/StrongBoxUnavailableException")
}

///|
pub impl Eq for StrongBoxUnavailableException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StrongBoxUnavailableException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StrongBoxUnavailableException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StrongBoxUnavailableException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StrongBoxUnavailableException with Eq::{equal, not_equal}

///|
pub extend StrongBoxUnavailableException with Hash::{hash_combine, hash}

///|
pub extend StrongBoxUnavailableException with Show::{output, to_string}

///|
pub impl @debug.Debug for StrongBoxUnavailableException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StrongBoxUnavailableException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StrongBoxUnavailableException with @debug.Debug::{to_repr}

///|
pub(open) trait IsStrongBoxUnavailableException {
  fn as_strong_box_unavailable_exception(Self) -> StrongBoxUnavailableException
}

///|
pub impl IsStrongBoxUnavailableException for StrongBoxUnavailableException with fn as_strong_box_unavailable_exception(
  self,
) {
  self
}

///|
pub extend StrongBoxUnavailableException with IsStrongBoxUnavailableException::{
  as_strong_box_unavailable_exception,
}

///|
pub impl @JavaIo.IsSerializable for StrongBoxUnavailableException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend StrongBoxUnavailableException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for StrongBoxUnavailableException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend StrongBoxUnavailableException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for StrongBoxUnavailableException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StrongBoxUnavailableException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for StrongBoxUnavailableException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend StrongBoxUnavailableException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for StrongBoxUnavailableException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend StrongBoxUnavailableException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl @JavaSecurity.IsProviderException for StrongBoxUnavailableException with fn as_provider_exception(
  self,
) {
  @JavaSecurity.ProviderException::from_jobject(self.0)
}

///|
pub extend StrongBoxUnavailableException with @JavaSecurity.IsProviderException::{
  as_provider_exception,
}

///|
let m_strong_box_unavailable_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/StrongBoxUnavailableException", b"<init>", b"()V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/StrongBoxUnavailableException#StrongBoxUnavailableException()>
pub fn StrongBoxUnavailableException::new() -> StrongBoxUnavailableException raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_strong_box_unavailable_exception__new.invoke_new_0()
  match made {
    Some(obj) => StrongBoxUnavailableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StrongBoxUnavailableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn StrongBoxUnavailableException::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_strong_box_unavailable_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/StrongBoxUnavailableException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/StrongBoxUnavailableException#StrongBoxUnavailableException(java.lang.String)>
pub fn StrongBoxUnavailableException::new_string(
  message : String,
) -> StrongBoxUnavailableException raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_strong_box_unavailable_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_strong_box_unavailable_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_strong_box_unavailable_exception__new_string.release_args()
  match made {
    Some(obj) => StrongBoxUnavailableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StrongBoxUnavailableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn StrongBoxUnavailableException::new_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_strong_box_unavailable_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/StrongBoxUnavailableException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/StrongBoxUnavailableException#StrongBoxUnavailableException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] StrongBoxUnavailableException::new_string_throwable(
  message : String,
  cause : T,
) -> StrongBoxUnavailableException raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_strong_box_unavailable_exception__new_string_throwable.borrow_args(
    2,
  )
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_strong_box_unavailable_exception__new_string_throwable.invoke_new(
    args,
  )
  args.drop_locals()
  m_strong_box_unavailable_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => StrongBoxUnavailableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StrongBoxUnavailableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn StrongBoxUnavailableException::new_string_throwable_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_strong_box_unavailable_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/StrongBoxUnavailableException", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/StrongBoxUnavailableException#StrongBoxUnavailableException(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] StrongBoxUnavailableException::new_throwable(
  cause : T,
) -> StrongBoxUnavailableException raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_strong_box_unavailable_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => StrongBoxUnavailableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StrongBoxUnavailableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn StrongBoxUnavailableException::new_throwable_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] StrongBoxUnavailableException::cast(
  obj : T,
) -> StrongBoxUnavailableException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn StrongBoxUnavailableException::message(
  self : StrongBoxUnavailableException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn StrongBoxUnavailableException::localized_message(
  self : StrongBoxUnavailableException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn StrongBoxUnavailableException::cause(
  self : StrongBoxUnavailableException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] StrongBoxUnavailableException::init_cause(
  self : StrongBoxUnavailableException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn StrongBoxUnavailableException::to_string_(
  self : StrongBoxUnavailableException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn StrongBoxUnavailableException::print_stack_trace(
  self : StrongBoxUnavailableException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn StrongBoxUnavailableException::fill_in_stack_trace(
  self : StrongBoxUnavailableException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn StrongBoxUnavailableException::stack_trace(
  self : StrongBoxUnavailableException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn StrongBoxUnavailableException::set_stack_trace(
  self : StrongBoxUnavailableException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] StrongBoxUnavailableException::add_suppressed(
  self : StrongBoxUnavailableException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn StrongBoxUnavailableException::suppressed(
  self : StrongBoxUnavailableException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
