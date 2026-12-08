///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/SecureKeyImportUnavailableException>
/// java: android.security.keystore.SecureKeyImportUnavailableException
pub struct SecureKeyImportUnavailableException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecureKeyImportUnavailableException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecureKeyImportUnavailableException with fn from_jobject(
  obj,
) {
  SecureKeyImportUnavailableException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecureKeyImportUnavailableException with fn static_class_name() {
  Some(b"android/security/keystore/SecureKeyImportUnavailableException")
}

///|
pub impl Eq for SecureKeyImportUnavailableException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecureKeyImportUnavailableException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecureKeyImportUnavailableException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecureKeyImportUnavailableException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecureKeyImportUnavailableException with Eq::{equal, not_equal}

///|
pub extend SecureKeyImportUnavailableException with Hash::{hash_combine, hash}

///|
pub extend SecureKeyImportUnavailableException with Show::{output, to_string}

///|
pub impl @debug.Debug for SecureKeyImportUnavailableException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SecureKeyImportUnavailableException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SecureKeyImportUnavailableException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecureKeyImportUnavailableException {
  fn as_secure_key_import_unavailable_exception(Self) -> SecureKeyImportUnavailableException
}

///|
pub impl IsSecureKeyImportUnavailableException for SecureKeyImportUnavailableException with fn as_secure_key_import_unavailable_exception(
  self,
) {
  self
}

///|
pub extend SecureKeyImportUnavailableException with IsSecureKeyImportUnavailableException::{
  as_secure_key_import_unavailable_exception,
}

///|
pub impl @JavaIo.IsSerializable for SecureKeyImportUnavailableException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SecureKeyImportUnavailableException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for SecureKeyImportUnavailableException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend SecureKeyImportUnavailableException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for SecureKeyImportUnavailableException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SecureKeyImportUnavailableException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRuntimeException for SecureKeyImportUnavailableException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend SecureKeyImportUnavailableException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for SecureKeyImportUnavailableException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend SecureKeyImportUnavailableException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl @JavaSecurity.IsProviderException for SecureKeyImportUnavailableException with fn as_provider_exception(
  self,
) {
  @JavaSecurity.ProviderException::from_jobject(self.0)
}

///|
pub extend SecureKeyImportUnavailableException with @JavaSecurity.IsProviderException::{
  as_provider_exception,
}

///|
let m_secure_key_import_unavailable_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/SecureKeyImportUnavailableException", b"<init>", b"()V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/SecureKeyImportUnavailableException#SecureKeyImportUnavailableException()>
pub fn SecureKeyImportUnavailableException::new() -> SecureKeyImportUnavailableException raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_secure_key_import_unavailable_exception__new.invoke_new_0()
  match made {
    Some(obj) => SecureKeyImportUnavailableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecureKeyImportUnavailableException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn SecureKeyImportUnavailableException::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_secure_key_import_unavailable_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/SecureKeyImportUnavailableException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/SecureKeyImportUnavailableException#SecureKeyImportUnavailableException(java.lang.String)>
pub fn SecureKeyImportUnavailableException::new_string(
  message : String,
) -> SecureKeyImportUnavailableException raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_secure_key_import_unavailable_exception__new_string.borrow_args(
    1,
  )
  args.set_string(0, message)
  let made = m_secure_key_import_unavailable_exception__new_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_secure_key_import_unavailable_exception__new_string.release_args()
  match made {
    Some(obj) => SecureKeyImportUnavailableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecureKeyImportUnavailableException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn SecureKeyImportUnavailableException::new_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_secure_key_import_unavailable_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/SecureKeyImportUnavailableException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/SecureKeyImportUnavailableException#SecureKeyImportUnavailableException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SecureKeyImportUnavailableException::new_string_throwable(
  message : String,
  cause : T,
) -> SecureKeyImportUnavailableException raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_secure_key_import_unavailable_exception__new_string_throwable.borrow_args(
    2,
  )
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_secure_key_import_unavailable_exception__new_string_throwable.invoke_new(
    args,
  )
  args.drop_locals()
  m_secure_key_import_unavailable_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SecureKeyImportUnavailableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecureKeyImportUnavailableException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn SecureKeyImportUnavailableException::new_string_throwable_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_secure_key_import_unavailable_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/SecureKeyImportUnavailableException", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/SecureKeyImportUnavailableException#SecureKeyImportUnavailableException(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SecureKeyImportUnavailableException::new_throwable(
  cause : T,
) -> SecureKeyImportUnavailableException raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_secure_key_import_unavailable_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => SecureKeyImportUnavailableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SecureKeyImportUnavailableException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn SecureKeyImportUnavailableException::new_throwable_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] SecureKeyImportUnavailableException::cast(
  obj : T,
) -> SecureKeyImportUnavailableException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SecureKeyImportUnavailableException::message(
  self : SecureKeyImportUnavailableException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SecureKeyImportUnavailableException::localized_message(
  self : SecureKeyImportUnavailableException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SecureKeyImportUnavailableException::cause(
  self : SecureKeyImportUnavailableException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SecureKeyImportUnavailableException::init_cause(
  self : SecureKeyImportUnavailableException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SecureKeyImportUnavailableException::to_string_(
  self : SecureKeyImportUnavailableException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SecureKeyImportUnavailableException::print_stack_trace(
  self : SecureKeyImportUnavailableException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SecureKeyImportUnavailableException::fill_in_stack_trace(
  self : SecureKeyImportUnavailableException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SecureKeyImportUnavailableException::stack_trace(
  self : SecureKeyImportUnavailableException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SecureKeyImportUnavailableException::set_stack_trace(
  self : SecureKeyImportUnavailableException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SecureKeyImportUnavailableException::add_suppressed(
  self : SecureKeyImportUnavailableException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SecureKeyImportUnavailableException::suppressed(
  self : SecureKeyImportUnavailableException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
