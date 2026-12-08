///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyPermanentlyInvalidatedException>
/// java: android.security.keystore.KeyPermanentlyInvalidatedException
pub struct KeyPermanentlyInvalidatedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyPermanentlyInvalidatedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyPermanentlyInvalidatedException with fn from_jobject(
  obj,
) {
  KeyPermanentlyInvalidatedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyPermanentlyInvalidatedException with fn static_class_name() {
  Some(b"android/security/keystore/KeyPermanentlyInvalidatedException")
}

///|
pub impl Eq for KeyPermanentlyInvalidatedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyPermanentlyInvalidatedException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyPermanentlyInvalidatedException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyPermanentlyInvalidatedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyPermanentlyInvalidatedException with Eq::{equal, not_equal}

///|
pub extend KeyPermanentlyInvalidatedException with Hash::{hash_combine, hash}

///|
pub extend KeyPermanentlyInvalidatedException with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyPermanentlyInvalidatedException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "KeyPermanentlyInvalidatedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyPermanentlyInvalidatedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyPermanentlyInvalidatedException {
  fn as_key_permanently_invalidated_exception(Self) -> KeyPermanentlyInvalidatedException
}

///|
pub impl IsKeyPermanentlyInvalidatedException for KeyPermanentlyInvalidatedException with fn as_key_permanently_invalidated_exception(
  self,
) {
  self
}

///|
pub extend KeyPermanentlyInvalidatedException with IsKeyPermanentlyInvalidatedException::{
  as_key_permanently_invalidated_exception,
}

///|
pub impl @JavaIo.IsSerializable for KeyPermanentlyInvalidatedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend KeyPermanentlyInvalidatedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for KeyPermanentlyInvalidatedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend KeyPermanentlyInvalidatedException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for KeyPermanentlyInvalidatedException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyPermanentlyInvalidatedException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsThrowable for KeyPermanentlyInvalidatedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend KeyPermanentlyInvalidatedException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl @JavaSecurity.IsGeneralSecurityException for KeyPermanentlyInvalidatedException with fn as_general_security_exception(
  self,
) {
  @JavaSecurity.GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend KeyPermanentlyInvalidatedException with @JavaSecurity.IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
pub impl @JavaSecurity.IsInvalidKeyException for KeyPermanentlyInvalidatedException with fn as_invalid_key_exception(
  self,
) {
  @JavaSecurity.InvalidKeyException::from_jobject(self.0)
}

///|
pub extend KeyPermanentlyInvalidatedException with @JavaSecurity.IsInvalidKeyException::{
  as_invalid_key_exception,
}

///|
pub impl @JavaSecurity.IsKeyException for KeyPermanentlyInvalidatedException with fn as_key_exception(
  self,
) {
  @JavaSecurity.KeyException::from_jobject(self.0)
}

///|
pub extend KeyPermanentlyInvalidatedException with @JavaSecurity.IsKeyException::{
  as_key_exception,
}

///|
let m_key_permanently_invalidated_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyPermanentlyInvalidatedException", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyPermanentlyInvalidatedException#KeyPermanentlyInvalidatedException()>
pub fn KeyPermanentlyInvalidatedException::new() -> KeyPermanentlyInvalidatedException {
  let made = m_key_permanently_invalidated_exception__new.invoke_new_0()
  match made {
    Some(obj) => KeyPermanentlyInvalidatedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyPermanentlyInvalidatedException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_key_permanently_invalidated_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyPermanentlyInvalidatedException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyPermanentlyInvalidatedException#KeyPermanentlyInvalidatedException(java.lang.String)>
pub fn KeyPermanentlyInvalidatedException::new_string(
  message : String,
) -> KeyPermanentlyInvalidatedException {
  let args = m_key_permanently_invalidated_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_key_permanently_invalidated_exception__new_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_key_permanently_invalidated_exception__new_string.release_args()
  match made {
    Some(obj) => KeyPermanentlyInvalidatedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyPermanentlyInvalidatedException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_key_permanently_invalidated_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/KeyPermanentlyInvalidatedException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/security/keystore/KeyPermanentlyInvalidatedException#KeyPermanentlyInvalidatedException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] KeyPermanentlyInvalidatedException::new_string_throwable(
  message : String,
  cause : T,
) -> KeyPermanentlyInvalidatedException {
  let args = m_key_permanently_invalidated_exception__new_string_throwable.borrow_args(
    2,
  )
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_key_permanently_invalidated_exception__new_string_throwable.invoke_new(
    args,
  )
  args.drop_locals()
  m_key_permanently_invalidated_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => KeyPermanentlyInvalidatedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyPermanentlyInvalidatedException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyPermanentlyInvalidatedException::cast(
  obj : T,
) -> KeyPermanentlyInvalidatedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn KeyPermanentlyInvalidatedException::message(
  self : KeyPermanentlyInvalidatedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn KeyPermanentlyInvalidatedException::localized_message(
  self : KeyPermanentlyInvalidatedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn KeyPermanentlyInvalidatedException::cause(
  self : KeyPermanentlyInvalidatedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] KeyPermanentlyInvalidatedException::init_cause(
  self : KeyPermanentlyInvalidatedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn KeyPermanentlyInvalidatedException::to_string_(
  self : KeyPermanentlyInvalidatedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn KeyPermanentlyInvalidatedException::print_stack_trace(
  self : KeyPermanentlyInvalidatedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn KeyPermanentlyInvalidatedException::fill_in_stack_trace(
  self : KeyPermanentlyInvalidatedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn KeyPermanentlyInvalidatedException::stack_trace(
  self : KeyPermanentlyInvalidatedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn KeyPermanentlyInvalidatedException::set_stack_trace(
  self : KeyPermanentlyInvalidatedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] KeyPermanentlyInvalidatedException::add_suppressed(
  self : KeyPermanentlyInvalidatedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn KeyPermanentlyInvalidatedException::suppressed(
  self : KeyPermanentlyInvalidatedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
