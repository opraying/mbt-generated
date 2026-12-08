///|
/// Docs: <https://developer.android.com/reference/javax/crypto/AEADBadTagException>
/// java: javax.crypto.AEADBadTagException
pub struct AEADBadTagException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AEADBadTagException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AEADBadTagException with fn from_jobject(
  obj,
) {
  AEADBadTagException(obj)
}

///|
pub impl @JniRuntime.JavaObject for AEADBadTagException with fn static_class_name() {
  Some(b"javax/crypto/AEADBadTagException")
}

///|
pub impl Eq for AEADBadTagException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AEADBadTagException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AEADBadTagException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AEADBadTagException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AEADBadTagException with Eq::{equal, not_equal}

///|
pub extend AEADBadTagException with Hash::{hash_combine, hash}

///|
pub extend AEADBadTagException with Show::{output, to_string}

///|
pub impl @debug.Debug for AEADBadTagException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AEADBadTagException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AEADBadTagException with @debug.Debug::{to_repr}

///|
pub(open) trait IsAEADBadTagException {
  fn as_aead_bad_tag_exception(Self) -> AEADBadTagException
}

///|
pub impl IsAEADBadTagException for AEADBadTagException with fn as_aead_bad_tag_exception(
  self,
) {
  self
}

///|
pub extend AEADBadTagException with IsAEADBadTagException::{
  as_aead_bad_tag_exception,
}

///|
pub impl @JavaIo.IsSerializable for AEADBadTagException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend AEADBadTagException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for AEADBadTagException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend AEADBadTagException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for AEADBadTagException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AEADBadTagException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for AEADBadTagException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend AEADBadTagException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl @JavaSecurity.IsGeneralSecurityException for AEADBadTagException with fn as_general_security_exception(
  self,
) {
  @JavaSecurity.GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend AEADBadTagException with @JavaSecurity.IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
pub impl IsBadPaddingException for AEADBadTagException with fn as_bad_padding_exception(
  self,
) {
  BadPaddingException::from_jobject(self.0)
}

///|
pub extend AEADBadTagException with IsBadPaddingException::{
  as_bad_padding_exception,
}

///|
let m_aead_bad_tag_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/AEADBadTagException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/AEADBadTagException#AEADBadTagException()>
pub fn AEADBadTagException::new() -> AEADBadTagException {
  let made = m_aead_bad_tag_exception__new.invoke_new_0()
  match made {
    Some(obj) => AEADBadTagException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AEADBadTagException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_aead_bad_tag_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/AEADBadTagException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/AEADBadTagException#AEADBadTagException(java.lang.String)>
pub fn AEADBadTagException::new_string(msg : String) -> AEADBadTagException {
  let args = m_aead_bad_tag_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_aead_bad_tag_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_aead_bad_tag_exception__new_string.release_args()
  match made {
    Some(obj) => AEADBadTagException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AEADBadTagException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AEADBadTagException::cast(
  obj : T,
) -> AEADBadTagException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn AEADBadTagException::message(self : AEADBadTagException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn AEADBadTagException::localized_message(
  self : AEADBadTagException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn AEADBadTagException::cause(
  self : AEADBadTagException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] AEADBadTagException::init_cause(
  self : AEADBadTagException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn AEADBadTagException::to_string_(self : AEADBadTagException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn AEADBadTagException::print_stack_trace(
  self : AEADBadTagException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn AEADBadTagException::fill_in_stack_trace(
  self : AEADBadTagException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn AEADBadTagException::stack_trace(
  self : AEADBadTagException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn AEADBadTagException::set_stack_trace(
  self : AEADBadTagException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] AEADBadTagException::add_suppressed(
  self : AEADBadTagException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn AEADBadTagException::suppressed(
  self : AEADBadTagException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
