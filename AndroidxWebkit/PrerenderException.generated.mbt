///|
/// Super class for all asynchronous exceptions produced by `WebViewCompat` prerender operations.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderException>
/// java: androidx.webkit.PrerenderException
pub struct PrerenderException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrerenderException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrerenderException with fn from_jobject(obj) {
  PrerenderException(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrerenderException with fn static_class_name() {
  Some(b"androidx/webkit/PrerenderException")
}

///|
pub impl Eq for PrerenderException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrerenderException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrerenderException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrerenderException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrerenderException with Eq::{equal, not_equal}

///|
pub extend PrerenderException with Hash::{hash_combine, hash}

///|
pub extend PrerenderException with Show::{output, to_string}

///|
pub impl @debug.Debug for PrerenderException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrerenderException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrerenderException with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrerenderException {
  fn as_prerender_exception(Self) -> PrerenderException
}

///|
pub impl IsPrerenderException for PrerenderException with fn as_prerender_exception(
  self,
) {
  self
}

///|
pub extend PrerenderException with IsPrerenderException::{
  as_prerender_exception,
}

///|
pub impl @JavaIo.IsSerializable for PrerenderException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PrerenderException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for PrerenderException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend PrerenderException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for PrerenderException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrerenderException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for PrerenderException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend PrerenderException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_prerender_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrerenderException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new PrerenderException with the specified failure message and cause.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrerenderException#PrerenderException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PrerenderException::new(
  error : String,
  cause : T,
) -> PrerenderException {
  let args = m_prerender_exception__new.borrow_args(2)
  args.set_string(0, error)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_prerender_exception__new.invoke_new(args)
  args.drop_locals()
  m_prerender_exception__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PrerenderException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrerenderException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PrerenderException::cast(
  obj : T,
) -> PrerenderException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn PrerenderException::message(self : PrerenderException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn PrerenderException::localized_message(
  self : PrerenderException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn PrerenderException::cause(
  self : PrerenderException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PrerenderException::init_cause(
  self : PrerenderException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn PrerenderException::to_string_(self : PrerenderException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn PrerenderException::print_stack_trace(self : PrerenderException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn PrerenderException::fill_in_stack_trace(
  self : PrerenderException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn PrerenderException::stack_trace(
  self : PrerenderException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn PrerenderException::set_stack_trace(
  self : PrerenderException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PrerenderException::add_suppressed(
  self : PrerenderException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn PrerenderException::suppressed(
  self : PrerenderException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
