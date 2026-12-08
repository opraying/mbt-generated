///|
/// Thrown by `WebViewBuilder#build` if there was an issue with validation or constructing the WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewBuilderException>
/// java: androidx.webkit.WebViewBuilderException
pub struct WebViewBuilderException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewBuilderException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewBuilderException with fn from_jobject(
  obj,
) {
  WebViewBuilderException(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewBuilderException with fn static_class_name() {
  Some(b"androidx/webkit/WebViewBuilderException")
}

///|
pub impl Eq for WebViewBuilderException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewBuilderException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewBuilderException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewBuilderException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewBuilderException with Eq::{equal, not_equal}

///|
pub extend WebViewBuilderException with Hash::{hash_combine, hash}

///|
pub extend WebViewBuilderException with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewBuilderException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewBuilderException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewBuilderException with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewBuilderException {
  fn as_web_view_builder_exception(Self) -> WebViewBuilderException
}

///|
pub impl IsWebViewBuilderException for WebViewBuilderException with fn as_web_view_builder_exception(
  self,
) {
  self
}

///|
pub extend WebViewBuilderException with IsWebViewBuilderException::{
  as_web_view_builder_exception,
}

///|
pub impl @JavaIo.IsSerializable for WebViewBuilderException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend WebViewBuilderException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for WebViewBuilderException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend WebViewBuilderException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for WebViewBuilderException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewBuilderException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for WebViewBuilderException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend WebViewBuilderException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for WebViewBuilderException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend WebViewBuilderException with @JavaLang.IsThrowable::{as_throwable}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewBuilderException::cast(
  obj : T,
) -> WebViewBuilderException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn WebViewBuilderException::message(
  self : WebViewBuilderException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn WebViewBuilderException::localized_message(
  self : WebViewBuilderException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn WebViewBuilderException::cause(
  self : WebViewBuilderException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] WebViewBuilderException::init_cause(
  self : WebViewBuilderException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn WebViewBuilderException::to_string_(
  self : WebViewBuilderException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn WebViewBuilderException::print_stack_trace(
  self : WebViewBuilderException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn WebViewBuilderException::fill_in_stack_trace(
  self : WebViewBuilderException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn WebViewBuilderException::stack_trace(
  self : WebViewBuilderException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn WebViewBuilderException::set_stack_trace(
  self : WebViewBuilderException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] WebViewBuilderException::add_suppressed(
  self : WebViewBuilderException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn WebViewBuilderException::suppressed(
  self : WebViewBuilderException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
