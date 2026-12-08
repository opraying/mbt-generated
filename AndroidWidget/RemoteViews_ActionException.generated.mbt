///|
/// Exception to send when something goes wrong executing an action
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.ActionException>
/// java: android.widget.RemoteViews$ActionException
pub struct RemoteViews_ActionException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RemoteViews_ActionException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_ActionException with fn from_jobject(
  obj,
) {
  RemoteViews_ActionException(obj)
}

///|
pub impl @JniRuntime.JavaObject for RemoteViews_ActionException with fn static_class_name() {
  Some(b"android/widget/RemoteViews$ActionException")
}

///|
pub impl Eq for RemoteViews_ActionException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RemoteViews_ActionException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RemoteViews_ActionException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RemoteViews_ActionException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RemoteViews_ActionException with Eq::{equal, not_equal}

///|
pub extend RemoteViews_ActionException with Hash::{hash_combine, hash}

///|
pub extend RemoteViews_ActionException with Show::{output, to_string}

///|
pub impl @debug.Debug for RemoteViews_ActionException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RemoteViews_ActionException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RemoteViews_ActionException with @debug.Debug::{to_repr}

///|
pub(open) trait IsRemoteViews_ActionException {
  fn as_remote_views_action_exception(Self) -> RemoteViews_ActionException
}

///|
pub impl IsRemoteViews_ActionException for RemoteViews_ActionException with fn as_remote_views_action_exception(
  self,
) {
  self
}

///|
pub extend RemoteViews_ActionException with IsRemoteViews_ActionException::{
  as_remote_views_action_exception,
}

///|
pub impl @JavaIo.IsSerializable for RemoteViews_ActionException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend RemoteViews_ActionException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for RemoteViews_ActionException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend RemoteViews_ActionException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for RemoteViews_ActionException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RemoteViews_ActionException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for RemoteViews_ActionException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend RemoteViews_ActionException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for RemoteViews_ActionException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend RemoteViews_ActionException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_remote_views_action_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$ActionException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.ActionException#ActionException(java.lang.String)>
pub fn RemoteViews_ActionException::new(
  message : String,
) -> RemoteViews_ActionException {
  let args = m_remote_views_action_exception__new.borrow_args(1)
  args.set_string(0, message)
  let made = m_remote_views_action_exception__new.invoke_new(args)
  args.drop_locals()
  m_remote_views_action_exception__new.release_args()
  match made {
    Some(obj) => RemoteViews_ActionException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews_ActionException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_remote_views_action_exception__new_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/RemoteViews$ActionException", b"<init>", b"(Ljava/lang/Exception;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/widget/RemoteViews.ActionException#ActionException(java.lang.Exception)>
pub fn[T : @JavaLang.IsException] RemoteViews_ActionException::new_exception(
  ex : T,
) -> RemoteViews_ActionException {
  let made = m_remote_views_action_exception__new_exception.invoke_new_obj(
    ex.as_exception().as_jobject(),
  )
  match made {
    Some(obj) => RemoteViews_ActionException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RemoteViews_ActionException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RemoteViews_ActionException::cast(
  obj : T,
) -> RemoteViews_ActionException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn RemoteViews_ActionException::message(
  self : RemoteViews_ActionException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn RemoteViews_ActionException::localized_message(
  self : RemoteViews_ActionException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn RemoteViews_ActionException::cause(
  self : RemoteViews_ActionException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] RemoteViews_ActionException::init_cause(
  self : RemoteViews_ActionException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn RemoteViews_ActionException::to_string_(
  self : RemoteViews_ActionException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn RemoteViews_ActionException::print_stack_trace(
  self : RemoteViews_ActionException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn RemoteViews_ActionException::fill_in_stack_trace(
  self : RemoteViews_ActionException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn RemoteViews_ActionException::stack_trace(
  self : RemoteViews_ActionException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn RemoteViews_ActionException::set_stack_trace(
  self : RemoteViews_ActionException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] RemoteViews_ActionException::add_suppressed(
  self : RemoteViews_ActionException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn RemoteViews_ActionException::suppressed(
  self : RemoteViews_ActionException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
