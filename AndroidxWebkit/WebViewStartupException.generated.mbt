///|
/// Exception class for errors occurring during `androidx.webkit.WebViewCompat#startUpWebView`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartupException>
/// java: androidx.webkit.WebViewStartupException
pub struct WebViewStartupException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewStartupException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewStartupException with fn from_jobject(
  obj,
) {
  WebViewStartupException(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewStartupException with fn static_class_name() {
  Some(b"androidx/webkit/WebViewStartupException")
}

///|
pub impl Eq for WebViewStartupException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewStartupException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewStartupException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewStartupException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewStartupException with Eq::{equal, not_equal}

///|
pub extend WebViewStartupException with Hash::{hash_combine, hash}

///|
pub extend WebViewStartupException with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewStartupException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewStartupException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewStartupException with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewStartupException {
  fn as_web_view_startup_exception(Self) -> WebViewStartupException
}

///|
pub impl IsWebViewStartupException for WebViewStartupException with fn as_web_view_startup_exception(
  self,
) {
  self
}

///|
pub extend WebViewStartupException with IsWebViewStartupException::{
  as_web_view_startup_exception,
}

///|
pub impl @JavaIo.IsSerializable for WebViewStartupException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WebViewStartupException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for WebViewStartupException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend WebViewStartupException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for WebViewStartupException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewStartupException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for WebViewStartupException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend WebViewStartupException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_web_view_startup_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewStartupException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewStartupException#WebViewStartupException(java.lang.String)>
pub fn WebViewStartupException::new(
  message : String?,
) -> WebViewStartupException {
  let args = m_web_view_startup_exception__new.borrow_args(1)
  args.set_string_opt(0, message)
  let made = m_web_view_startup_exception__new.invoke_new(args)
  args.drop_locals()
  m_web_view_startup_exception__new.release_args()
  match made {
    Some(obj) => WebViewStartupException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewStartupException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewStartupException::cast(
  obj : T,
) -> WebViewStartupException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn WebViewStartupException::message(
  self : WebViewStartupException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn WebViewStartupException::localized_message(
  self : WebViewStartupException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn WebViewStartupException::cause(
  self : WebViewStartupException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] WebViewStartupException::init_cause(
  self : WebViewStartupException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn WebViewStartupException::to_string_(
  self : WebViewStartupException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn WebViewStartupException::print_stack_trace(
  self : WebViewStartupException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn WebViewStartupException::fill_in_stack_trace(
  self : WebViewStartupException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn WebViewStartupException::stack_trace(
  self : WebViewStartupException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn WebViewStartupException::set_stack_trace(
  self : WebViewStartupException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] WebViewStartupException::add_suppressed(
  self : WebViewStartupException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn WebViewStartupException::suppressed(
  self : WebViewStartupException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
