///|
/// Exception thrown when trying to send through a PendingIntent that has been canceled or is otherwise no longer able to execute the request.
/// Docs: <https://developer.android.com/reference/android/content/IntentSender.SendIntentException>
/// java: android.content.IntentSender$SendIntentException
pub struct IntentSender_SendIntentException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IntentSender_SendIntentException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IntentSender_SendIntentException with fn from_jobject(
  obj,
) {
  IntentSender_SendIntentException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IntentSender_SendIntentException with fn static_class_name() {
  Some(b"android/content/IntentSender$SendIntentException")
}

///|
pub impl Eq for IntentSender_SendIntentException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IntentSender_SendIntentException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IntentSender_SendIntentException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IntentSender_SendIntentException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IntentSender_SendIntentException with Eq::{equal, not_equal}

///|
pub extend IntentSender_SendIntentException with Hash::{hash_combine, hash}

///|
pub extend IntentSender_SendIntentException with Show::{output, to_string}

///|
pub impl @debug.Debug for IntentSender_SendIntentException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IntentSender_SendIntentException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IntentSender_SendIntentException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIntentSender_SendIntentException {
  fn as_intent_sender_send_intent_exception(Self) -> IntentSender_SendIntentException
}

///|
pub impl IsIntentSender_SendIntentException for IntentSender_SendIntentException with fn as_intent_sender_send_intent_exception(
  self,
) {
  self
}

///|
pub extend IntentSender_SendIntentException with IsIntentSender_SendIntentException::{
  as_intent_sender_send_intent_exception,
}

///|
pub impl @AndroidUtil.IsAndroidException for IntentSender_SendIntentException with fn as_android_exception(
  self,
) {
  @AndroidUtil.AndroidException::from_jobject(self.0)
}

///|
pub extend IntentSender_SendIntentException with @AndroidUtil.IsAndroidException::{
  as_android_exception,
}

///|
pub impl @JavaIo.IsSerializable for IntentSender_SendIntentException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IntentSender_SendIntentException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for IntentSender_SendIntentException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend IntentSender_SendIntentException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for IntentSender_SendIntentException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IntentSender_SendIntentException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for IntentSender_SendIntentException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IntentSender_SendIntentException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_intent_sender_send_intent_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender$SendIntentException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentSender.SendIntentException#SendIntentException()>
pub fn IntentSender_SendIntentException::new() -> IntentSender_SendIntentException {
  let made = m_intent_sender_send_intent_exception__new.invoke_new_0()
  match made {
    Some(obj) => IntentSender_SendIntentException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentSender_SendIntentException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent_sender_send_intent_exception__new_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender$SendIntentException", b"<init>", b"(Ljava/lang/Exception;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentSender.SendIntentException#SendIntentException(java.lang.Exception)>
pub fn[T : @JavaLang.IsException] IntentSender_SendIntentException::new_exception(
  cause : T,
) -> IntentSender_SendIntentException {
  let made = m_intent_sender_send_intent_exception__new_exception.invoke_new_obj(
    cause.as_exception().as_jobject(),
  )
  match made {
    Some(obj) => IntentSender_SendIntentException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentSender_SendIntentException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_intent_sender_send_intent_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/IntentSender$SendIntentException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/IntentSender.SendIntentException#SendIntentException(java.lang.String)>
pub fn IntentSender_SendIntentException::new_string(
  name : String,
) -> IntentSender_SendIntentException {
  let args = m_intent_sender_send_intent_exception__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_intent_sender_send_intent_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_intent_sender_send_intent_exception__new_string.release_args()
  match made {
    Some(obj) => IntentSender_SendIntentException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IntentSender_SendIntentException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IntentSender_SendIntentException::cast(
  obj : T,
) -> IntentSender_SendIntentException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IntentSender_SendIntentException::message(
  self : IntentSender_SendIntentException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IntentSender_SendIntentException::localized_message(
  self : IntentSender_SendIntentException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IntentSender_SendIntentException::cause(
  self : IntentSender_SendIntentException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IntentSender_SendIntentException::init_cause(
  self : IntentSender_SendIntentException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IntentSender_SendIntentException::to_string_(
  self : IntentSender_SendIntentException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IntentSender_SendIntentException::print_stack_trace(
  self : IntentSender_SendIntentException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IntentSender_SendIntentException::fill_in_stack_trace(
  self : IntentSender_SendIntentException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IntentSender_SendIntentException::stack_trace(
  self : IntentSender_SendIntentException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IntentSender_SendIntentException::set_stack_trace(
  self : IntentSender_SendIntentException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IntentSender_SendIntentException::add_suppressed(
  self : IntentSender_SendIntentException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IntentSender_SendIntentException::suppressed(
  self : IntentSender_SendIntentException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
