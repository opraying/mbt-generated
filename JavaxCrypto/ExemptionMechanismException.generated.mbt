///|
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanismException>
/// java: javax.crypto.ExemptionMechanismException
pub struct ExemptionMechanismException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExemptionMechanismException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExemptionMechanismException with fn from_jobject(
  obj,
) {
  ExemptionMechanismException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExemptionMechanismException with fn static_class_name() {
  Some(b"javax/crypto/ExemptionMechanismException")
}

///|
pub impl Eq for ExemptionMechanismException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExemptionMechanismException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExemptionMechanismException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExemptionMechanismException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExemptionMechanismException with Eq::{equal, not_equal}

///|
pub extend ExemptionMechanismException with Hash::{hash_combine, hash}

///|
pub extend ExemptionMechanismException with Show::{output, to_string}

///|
pub impl @debug.Debug for ExemptionMechanismException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExemptionMechanismException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExemptionMechanismException with @debug.Debug::{to_repr}

///|
pub(open) trait IsExemptionMechanismException {
  fn as_exemption_mechanism_exception(Self) -> ExemptionMechanismException
}

///|
pub impl IsExemptionMechanismException for ExemptionMechanismException with fn as_exemption_mechanism_exception(
  self,
) {
  self
}

///|
pub extend ExemptionMechanismException with IsExemptionMechanismException::{
  as_exemption_mechanism_exception,
}

///|
pub impl @JavaIo.IsSerializable for ExemptionMechanismException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ExemptionMechanismException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ExemptionMechanismException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ExemptionMechanismException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for ExemptionMechanismException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExemptionMechanismException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for ExemptionMechanismException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ExemptionMechanismException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl @JavaSecurity.IsGeneralSecurityException for ExemptionMechanismException with fn as_general_security_exception(
  self,
) {
  @JavaSecurity.GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend ExemptionMechanismException with @JavaSecurity.IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
let m_exemption_mechanism_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/ExemptionMechanismException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanismException#ExemptionMechanismException()>
pub fn ExemptionMechanismException::new() -> ExemptionMechanismException {
  let made = m_exemption_mechanism_exception__new.invoke_new_0()
  match made {
    Some(obj) => ExemptionMechanismException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExemptionMechanismException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_exemption_mechanism_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/ExemptionMechanismException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/ExemptionMechanismException#ExemptionMechanismException(java.lang.String)>
pub fn ExemptionMechanismException::new_string(
  msg : String,
) -> ExemptionMechanismException {
  let args = m_exemption_mechanism_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_exemption_mechanism_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_exemption_mechanism_exception__new_string.release_args()
  match made {
    Some(obj) => ExemptionMechanismException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExemptionMechanismException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ExemptionMechanismException::cast(
  obj : T,
) -> ExemptionMechanismException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ExemptionMechanismException::message(
  self : ExemptionMechanismException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ExemptionMechanismException::localized_message(
  self : ExemptionMechanismException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ExemptionMechanismException::cause(
  self : ExemptionMechanismException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ExemptionMechanismException::init_cause(
  self : ExemptionMechanismException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ExemptionMechanismException::to_string_(
  self : ExemptionMechanismException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ExemptionMechanismException::print_stack_trace(
  self : ExemptionMechanismException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ExemptionMechanismException::fill_in_stack_trace(
  self : ExemptionMechanismException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ExemptionMechanismException::stack_trace(
  self : ExemptionMechanismException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ExemptionMechanismException::set_stack_trace(
  self : ExemptionMechanismException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ExemptionMechanismException::add_suppressed(
  self : ExemptionMechanismException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ExemptionMechanismException::suppressed(
  self : ExemptionMechanismException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
