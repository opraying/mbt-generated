///|
/// Exception that is thrown when calling `#addView` to a secondary display that cannot be found.
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.InvalidDisplayException>
/// java: android.view.WindowManager$InvalidDisplayException
pub struct WindowManager_InvalidDisplayException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowManager_InvalidDisplayException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowManager_InvalidDisplayException with fn from_jobject(
  obj,
) {
  WindowManager_InvalidDisplayException(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowManager_InvalidDisplayException with fn static_class_name() {
  Some(b"android/view/WindowManager$InvalidDisplayException")
}

///|
pub impl Eq for WindowManager_InvalidDisplayException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowManager_InvalidDisplayException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowManager_InvalidDisplayException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowManager_InvalidDisplayException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowManager_InvalidDisplayException with Eq::{equal, not_equal}

///|
pub extend WindowManager_InvalidDisplayException with Hash::{hash_combine, hash}

///|
pub extend WindowManager_InvalidDisplayException with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowManager_InvalidDisplayException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WindowManager_InvalidDisplayException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowManager_InvalidDisplayException with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowManager_InvalidDisplayException {
  fn as_window_manager_invalid_display_exception(Self) -> WindowManager_InvalidDisplayException
}

///|
pub impl IsWindowManager_InvalidDisplayException for WindowManager_InvalidDisplayException with fn as_window_manager_invalid_display_exception(
  self,
) {
  self
}

///|
pub extend WindowManager_InvalidDisplayException with IsWindowManager_InvalidDisplayException::{
  as_window_manager_invalid_display_exception,
}

///|
pub impl @JavaIo.IsSerializable for WindowManager_InvalidDisplayException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WindowManager_InvalidDisplayException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for WindowManager_InvalidDisplayException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend WindowManager_InvalidDisplayException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for WindowManager_InvalidDisplayException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowManager_InvalidDisplayException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRuntimeException for WindowManager_InvalidDisplayException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend WindowManager_InvalidDisplayException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for WindowManager_InvalidDisplayException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend WindowManager_InvalidDisplayException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_window_manager_invalid_display_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$InvalidDisplayException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.InvalidDisplayException#InvalidDisplayException()>
pub fn WindowManager_InvalidDisplayException::new() -> WindowManager_InvalidDisplayException {
  let made = m_window_manager_invalid_display_exception__new.invoke_new_0()
  match made {
    Some(obj) => WindowManager_InvalidDisplayException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowManager_InvalidDisplayException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_window_manager_invalid_display_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowManager$InvalidDisplayException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowManager.InvalidDisplayException#InvalidDisplayException(java.lang.String)>
pub fn WindowManager_InvalidDisplayException::new_string(
  name : String,
) -> WindowManager_InvalidDisplayException {
  let args = m_window_manager_invalid_display_exception__new_string.borrow_args(
    1,
  )
  args.set_string(0, name)
  let made = m_window_manager_invalid_display_exception__new_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_window_manager_invalid_display_exception__new_string.release_args()
  match made {
    Some(obj) => WindowManager_InvalidDisplayException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WindowManager_InvalidDisplayException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowManager_InvalidDisplayException::cast(
  obj : T,
) -> WindowManager_InvalidDisplayException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn WindowManager_InvalidDisplayException::message(
  self : WindowManager_InvalidDisplayException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn WindowManager_InvalidDisplayException::localized_message(
  self : WindowManager_InvalidDisplayException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn WindowManager_InvalidDisplayException::cause(
  self : WindowManager_InvalidDisplayException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] WindowManager_InvalidDisplayException::init_cause(
  self : WindowManager_InvalidDisplayException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn WindowManager_InvalidDisplayException::to_string_(
  self : WindowManager_InvalidDisplayException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn WindowManager_InvalidDisplayException::print_stack_trace(
  self : WindowManager_InvalidDisplayException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn WindowManager_InvalidDisplayException::fill_in_stack_trace(
  self : WindowManager_InvalidDisplayException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn WindowManager_InvalidDisplayException::stack_trace(
  self : WindowManager_InvalidDisplayException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn WindowManager_InvalidDisplayException::set_stack_trace(
  self : WindowManager_InvalidDisplayException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] WindowManager_InvalidDisplayException::add_suppressed(
  self : WindowManager_InvalidDisplayException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn WindowManager_InvalidDisplayException::suppressed(
  self : WindowManager_InvalidDisplayException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
