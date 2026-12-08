///|
/// Docs: <https://developer.android.com/reference/javax/crypto/IllegalBlockSizeException>
/// java: javax.crypto.IllegalBlockSizeException
pub struct IllegalBlockSizeException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalBlockSizeException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalBlockSizeException with fn from_jobject(
  obj,
) {
  IllegalBlockSizeException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalBlockSizeException with fn static_class_name() {
  Some(b"javax/crypto/IllegalBlockSizeException")
}

///|
pub impl Eq for IllegalBlockSizeException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalBlockSizeException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalBlockSizeException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalBlockSizeException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalBlockSizeException with Eq::{equal, not_equal}

///|
pub extend IllegalBlockSizeException with Hash::{hash_combine, hash}

///|
pub extend IllegalBlockSizeException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalBlockSizeException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalBlockSizeException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalBlockSizeException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalBlockSizeException {
  fn as_illegal_block_size_exception(Self) -> IllegalBlockSizeException
}

///|
pub impl IsIllegalBlockSizeException for IllegalBlockSizeException with fn as_illegal_block_size_exception(
  self,
) {
  self
}

///|
pub extend IllegalBlockSizeException with IsIllegalBlockSizeException::{
  as_illegal_block_size_exception,
}

///|
pub impl @JavaIo.IsSerializable for IllegalBlockSizeException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IllegalBlockSizeException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for IllegalBlockSizeException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend IllegalBlockSizeException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for IllegalBlockSizeException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IllegalBlockSizeException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for IllegalBlockSizeException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IllegalBlockSizeException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl @JavaSecurity.IsGeneralSecurityException for IllegalBlockSizeException with fn as_general_security_exception(
  self,
) {
  @JavaSecurity.GeneralSecurityException::from_jobject(self.0)
}

///|
pub extend IllegalBlockSizeException with @JavaSecurity.IsGeneralSecurityException::{
  as_general_security_exception,
}

///|
let m_illegal_block_size_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/IllegalBlockSizeException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/IllegalBlockSizeException#IllegalBlockSizeException()>
pub fn IllegalBlockSizeException::new() -> IllegalBlockSizeException {
  let made = m_illegal_block_size_exception__new.invoke_new_0()
  match made {
    Some(obj) => IllegalBlockSizeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalBlockSizeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illegal_block_size_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/IllegalBlockSizeException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/IllegalBlockSizeException#IllegalBlockSizeException(java.lang.String)>
pub fn IllegalBlockSizeException::new_string(
  msg : String,
) -> IllegalBlockSizeException {
  let args = m_illegal_block_size_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_illegal_block_size_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_illegal_block_size_exception__new_string.release_args()
  match made {
    Some(obj) => IllegalBlockSizeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalBlockSizeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalBlockSizeException::cast(
  obj : T,
) -> IllegalBlockSizeException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IllegalBlockSizeException::message(
  self : IllegalBlockSizeException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalBlockSizeException::localized_message(
  self : IllegalBlockSizeException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalBlockSizeException::cause(
  self : IllegalBlockSizeException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalBlockSizeException::init_cause(
  self : IllegalBlockSizeException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalBlockSizeException::to_string_(
  self : IllegalBlockSizeException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalBlockSizeException::print_stack_trace(
  self : IllegalBlockSizeException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalBlockSizeException::fill_in_stack_trace(
  self : IllegalBlockSizeException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalBlockSizeException::stack_trace(
  self : IllegalBlockSizeException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalBlockSizeException::set_stack_trace(
  self : IllegalBlockSizeException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalBlockSizeException::add_suppressed(
  self : IllegalBlockSizeException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalBlockSizeException::suppressed(
  self : IllegalBlockSizeException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
