///|
/// The Binder transaction failed because it was too large.
/// Docs: <https://developer.android.com/reference/android/os/TransactionTooLargeException>
/// java: android.os.TransactionTooLargeException
pub struct TransactionTooLargeException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TransactionTooLargeException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TransactionTooLargeException with fn from_jobject(
  obj,
) {
  TransactionTooLargeException(obj)
}

///|
pub impl @JniRuntime.JavaObject for TransactionTooLargeException with fn static_class_name() {
  Some(b"android/os/TransactionTooLargeException")
}

///|
pub impl Eq for TransactionTooLargeException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TransactionTooLargeException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TransactionTooLargeException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TransactionTooLargeException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TransactionTooLargeException with Eq::{equal, not_equal}

///|
pub extend TransactionTooLargeException with Hash::{hash_combine, hash}

///|
pub extend TransactionTooLargeException with Show::{output, to_string}

///|
pub impl @debug.Debug for TransactionTooLargeException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TransactionTooLargeException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TransactionTooLargeException with @debug.Debug::{to_repr}

///|
pub(open) trait IsTransactionTooLargeException {
  fn as_transaction_too_large_exception(Self) -> TransactionTooLargeException
}

///|
pub impl IsTransactionTooLargeException for TransactionTooLargeException with fn as_transaction_too_large_exception(
  self,
) {
  self
}

///|
pub extend TransactionTooLargeException with IsTransactionTooLargeException::{
  as_transaction_too_large_exception,
}

///|
pub impl IsRemoteException for TransactionTooLargeException with fn as_remote_exception(
  self,
) {
  RemoteException::from_jobject(self.0)
}

///|
pub extend TransactionTooLargeException with IsRemoteException::{
  as_remote_exception,
}

///|
pub impl @AndroidUtil.IsAndroidException for TransactionTooLargeException with fn as_android_exception(
  self,
) {
  @AndroidUtil.AndroidException::from_jobject(self.0)
}

///|
pub extend TransactionTooLargeException with @AndroidUtil.IsAndroidException::{
  as_android_exception,
}

///|
pub impl @JavaIo.IsSerializable for TransactionTooLargeException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TransactionTooLargeException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for TransactionTooLargeException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend TransactionTooLargeException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for TransactionTooLargeException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TransactionTooLargeException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for TransactionTooLargeException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend TransactionTooLargeException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_transaction_too_large_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TransactionTooLargeException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/TransactionTooLargeException#TransactionTooLargeException()>
pub fn TransactionTooLargeException::new() -> TransactionTooLargeException {
  let made = m_transaction_too_large_exception__new.invoke_new_0()
  match made {
    Some(obj) => TransactionTooLargeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TransactionTooLargeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_transaction_too_large_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/TransactionTooLargeException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/TransactionTooLargeException#TransactionTooLargeException(java.lang.String)>
pub fn TransactionTooLargeException::new_string(
  msg : String,
) -> TransactionTooLargeException {
  let args = m_transaction_too_large_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_transaction_too_large_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_transaction_too_large_exception__new_string.release_args()
  match made {
    Some(obj) => TransactionTooLargeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TransactionTooLargeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TransactionTooLargeException::cast(
  obj : T,
) -> TransactionTooLargeException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Rethrow this as an unchecked runtime exception.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/RemoteException#rethrowAsRuntimeException()>
pub fn TransactionTooLargeException::rethrow_as_runtime_exception(
  self : TransactionTooLargeException,
) -> @JavaLang.RuntimeException raise @JniRuntime.JniError {
  self.as_remote_exception().rethrow_as_runtime_exception()
}

///|
/// Rethrow this exception when we know it came from the system server.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/RemoteException#rethrowFromSystemServer()>
pub fn TransactionTooLargeException::rethrow_from_system_server(
  self : TransactionTooLargeException,
) -> @JavaLang.RuntimeException raise @JniRuntime.JniError {
  self.as_remote_exception().rethrow_from_system_server()
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn TransactionTooLargeException::message(
  self : TransactionTooLargeException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn TransactionTooLargeException::localized_message(
  self : TransactionTooLargeException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn TransactionTooLargeException::cause(
  self : TransactionTooLargeException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] TransactionTooLargeException::init_cause(
  self : TransactionTooLargeException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn TransactionTooLargeException::to_string_(
  self : TransactionTooLargeException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn TransactionTooLargeException::print_stack_trace(
  self : TransactionTooLargeException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn TransactionTooLargeException::fill_in_stack_trace(
  self : TransactionTooLargeException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn TransactionTooLargeException::stack_trace(
  self : TransactionTooLargeException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn TransactionTooLargeException::set_stack_trace(
  self : TransactionTooLargeException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] TransactionTooLargeException::add_suppressed(
  self : TransactionTooLargeException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn TransactionTooLargeException::suppressed(
  self : TransactionTooLargeException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
