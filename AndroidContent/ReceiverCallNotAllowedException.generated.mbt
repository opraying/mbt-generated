///|
/// This exception is thrown from `Context#registerReceiver` and `Context#bindService` when these methods are being used from an `BroadcastReceiver` component.
/// Docs: <https://developer.android.com/reference/android/content/ReceiverCallNotAllowedException>
/// java: android.content.ReceiverCallNotAllowedException
pub struct ReceiverCallNotAllowedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ReceiverCallNotAllowedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ReceiverCallNotAllowedException with fn from_jobject(
  obj,
) {
  ReceiverCallNotAllowedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ReceiverCallNotAllowedException with fn static_class_name() {
  Some(b"android/content/ReceiverCallNotAllowedException")
}

///|
pub impl Eq for ReceiverCallNotAllowedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ReceiverCallNotAllowedException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ReceiverCallNotAllowedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ReceiverCallNotAllowedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ReceiverCallNotAllowedException with Eq::{equal, not_equal}

///|
pub extend ReceiverCallNotAllowedException with Hash::{hash_combine, hash}

///|
pub extend ReceiverCallNotAllowedException with Show::{output, to_string}

///|
pub impl @debug.Debug for ReceiverCallNotAllowedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ReceiverCallNotAllowedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ReceiverCallNotAllowedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsReceiverCallNotAllowedException {
  fn as_receiver_call_not_allowed_exception(Self) -> ReceiverCallNotAllowedException
}

///|
pub impl IsReceiverCallNotAllowedException for ReceiverCallNotAllowedException with fn as_receiver_call_not_allowed_exception(
  self,
) {
  self
}

///|
pub extend ReceiverCallNotAllowedException with IsReceiverCallNotAllowedException::{
  as_receiver_call_not_allowed_exception,
}

///|
pub impl @AndroidUtil.IsAndroidRuntimeException for ReceiverCallNotAllowedException with fn as_android_runtime_exception(
  self,
) {
  @AndroidUtil.AndroidRuntimeException::from_jobject(self.0)
}

///|
pub extend ReceiverCallNotAllowedException with @AndroidUtil.IsAndroidRuntimeException::{
  as_android_runtime_exception,
}

///|
pub impl @JavaIo.IsSerializable for ReceiverCallNotAllowedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ReceiverCallNotAllowedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ReceiverCallNotAllowedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ReceiverCallNotAllowedException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for ReceiverCallNotAllowedException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ReceiverCallNotAllowedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ReceiverCallNotAllowedException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ReceiverCallNotAllowedException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ReceiverCallNotAllowedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ReceiverCallNotAllowedException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_receiver_call_not_allowed_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ReceiverCallNotAllowedException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ReceiverCallNotAllowedException#ReceiverCallNotAllowedException(java.lang.String)>
pub fn ReceiverCallNotAllowedException::new(
  msg : String,
) -> ReceiverCallNotAllowedException {
  let args = m_receiver_call_not_allowed_exception__new.borrow_args(1)
  args.set_string(0, msg)
  let made = m_receiver_call_not_allowed_exception__new.invoke_new(args)
  args.drop_locals()
  m_receiver_call_not_allowed_exception__new.release_args()
  match made {
    Some(obj) => ReceiverCallNotAllowedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ReceiverCallNotAllowedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ReceiverCallNotAllowedException::cast(
  obj : T,
) -> ReceiverCallNotAllowedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ReceiverCallNotAllowedException::message(
  self : ReceiverCallNotAllowedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ReceiverCallNotAllowedException::localized_message(
  self : ReceiverCallNotAllowedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ReceiverCallNotAllowedException::cause(
  self : ReceiverCallNotAllowedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ReceiverCallNotAllowedException::init_cause(
  self : ReceiverCallNotAllowedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ReceiverCallNotAllowedException::to_string_(
  self : ReceiverCallNotAllowedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ReceiverCallNotAllowedException::print_stack_trace(
  self : ReceiverCallNotAllowedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ReceiverCallNotAllowedException::fill_in_stack_trace(
  self : ReceiverCallNotAllowedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ReceiverCallNotAllowedException::stack_trace(
  self : ReceiverCallNotAllowedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ReceiverCallNotAllowedException::set_stack_trace(
  self : ReceiverCallNotAllowedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ReceiverCallNotAllowedException::add_suppressed(
  self : ReceiverCallNotAllowedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ReceiverCallNotAllowedException::suppressed(
  self : ReceiverCallNotAllowedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
