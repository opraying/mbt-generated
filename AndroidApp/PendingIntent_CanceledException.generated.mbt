///|
/// Exception thrown when trying to send through a PendingIntent that has been canceled or is otherwise no longer able to execute the request.
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent.CanceledException>
/// java: android.app.PendingIntent$CanceledException
pub struct PendingIntent_CanceledException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PendingIntent_CanceledException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PendingIntent_CanceledException with fn from_jobject(
  obj,
) {
  PendingIntent_CanceledException(obj)
}

///|
pub impl @JniRuntime.JavaObject for PendingIntent_CanceledException with fn static_class_name() {
  Some(b"android/app/PendingIntent$CanceledException")
}

///|
pub impl Eq for PendingIntent_CanceledException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PendingIntent_CanceledException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PendingIntent_CanceledException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PendingIntent_CanceledException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PendingIntent_CanceledException with Eq::{equal, not_equal}

///|
pub extend PendingIntent_CanceledException with Hash::{hash_combine, hash}

///|
pub extend PendingIntent_CanceledException with Show::{output, to_string}

///|
pub impl @debug.Debug for PendingIntent_CanceledException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PendingIntent_CanceledException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PendingIntent_CanceledException with @debug.Debug::{to_repr}

///|
pub(open) trait IsPendingIntent_CanceledException {
  fn as_pending_intent_canceled_exception(Self) -> PendingIntent_CanceledException
}

///|
pub impl IsPendingIntent_CanceledException for PendingIntent_CanceledException with fn as_pending_intent_canceled_exception(
  self,
) {
  self
}

///|
pub extend PendingIntent_CanceledException with IsPendingIntent_CanceledException::{
  as_pending_intent_canceled_exception,
}

///|
pub impl @AndroidUtil.IsAndroidException for PendingIntent_CanceledException with fn as_android_exception(
  self,
) {
  @AndroidUtil.AndroidException::from_jobject(self.0)
}

///|
pub extend PendingIntent_CanceledException with @AndroidUtil.IsAndroidException::{
  as_android_exception,
}

///|
pub impl @JavaIo.IsSerializable for PendingIntent_CanceledException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PendingIntent_CanceledException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for PendingIntent_CanceledException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend PendingIntent_CanceledException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for PendingIntent_CanceledException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PendingIntent_CanceledException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for PendingIntent_CanceledException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend PendingIntent_CanceledException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_pending_intent_canceled_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent$CanceledException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent.CanceledException#CanceledException()>
pub fn PendingIntent_CanceledException::new() -> PendingIntent_CanceledException {
  let made = m_pending_intent_canceled_exception__new.invoke_new_0()
  match made {
    Some(obj) => PendingIntent_CanceledException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PendingIntent_CanceledException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pending_intent_canceled_exception__new_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent$CanceledException", b"<init>", b"(Ljava/lang/Exception;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent.CanceledException#CanceledException(java.lang.Exception)>
pub fn[T : @JavaLang.IsException] PendingIntent_CanceledException::new_exception(
  cause : T,
) -> PendingIntent_CanceledException {
  let made = m_pending_intent_canceled_exception__new_exception.invoke_new_obj(
    cause.as_exception().as_jobject(),
  )
  match made {
    Some(obj) => PendingIntent_CanceledException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PendingIntent_CanceledException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pending_intent_canceled_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/PendingIntent$CanceledException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/PendingIntent.CanceledException#CanceledException(java.lang.String)>
pub fn PendingIntent_CanceledException::new_string(
  name : String,
) -> PendingIntent_CanceledException {
  let args = m_pending_intent_canceled_exception__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_pending_intent_canceled_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_pending_intent_canceled_exception__new_string.release_args()
  match made {
    Some(obj) => PendingIntent_CanceledException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PendingIntent_CanceledException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PendingIntent_CanceledException::cast(
  obj : T,
) -> PendingIntent_CanceledException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn PendingIntent_CanceledException::message(
  self : PendingIntent_CanceledException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn PendingIntent_CanceledException::localized_message(
  self : PendingIntent_CanceledException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn PendingIntent_CanceledException::cause(
  self : PendingIntent_CanceledException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PendingIntent_CanceledException::init_cause(
  self : PendingIntent_CanceledException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn PendingIntent_CanceledException::to_string_(
  self : PendingIntent_CanceledException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn PendingIntent_CanceledException::print_stack_trace(
  self : PendingIntent_CanceledException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn PendingIntent_CanceledException::fill_in_stack_trace(
  self : PendingIntent_CanceledException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn PendingIntent_CanceledException::stack_trace(
  self : PendingIntent_CanceledException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn PendingIntent_CanceledException::set_stack_trace(
  self : PendingIntent_CanceledException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PendingIntent_CanceledException::add_suppressed(
  self : PendingIntent_CanceledException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn PendingIntent_CanceledException::suppressed(
  self : PendingIntent_CanceledException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
