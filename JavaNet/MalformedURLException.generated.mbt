///|
/// Docs: <https://developer.android.com/reference/java/net/MalformedURLException>
/// java: java.net.MalformedURLException
pub struct MalformedURLException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MalformedURLException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MalformedURLException with fn from_jobject(
  obj,
) {
  MalformedURLException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MalformedURLException with fn static_class_name() {
  Some(b"java/net/MalformedURLException")
}

///|
pub impl Eq for MalformedURLException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MalformedURLException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MalformedURLException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MalformedURLException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MalformedURLException with Eq::{equal, not_equal}

///|
pub extend MalformedURLException with Hash::{hash_combine, hash}

///|
pub extend MalformedURLException with Show::{output, to_string}

///|
pub impl @debug.Debug for MalformedURLException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MalformedURLException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MalformedURLException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMalformedURLException {
  fn as_malformed_url_exception(Self) -> MalformedURLException
}

///|
pub impl IsMalformedURLException for MalformedURLException with fn as_malformed_url_exception(
  self,
) {
  self
}

///|
pub extend MalformedURLException with IsMalformedURLException::{
  as_malformed_url_exception,
}

///|
pub impl @JavaIo.IsIOException for MalformedURLException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend MalformedURLException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for MalformedURLException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MalformedURLException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for MalformedURLException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MalformedURLException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for MalformedURLException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MalformedURLException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for MalformedURLException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MalformedURLException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_malformed_url_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MalformedURLException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MalformedURLException#MalformedURLException()>
pub fn MalformedURLException::new() -> MalformedURLException {
  let made = m_malformed_url_exception__new.invoke_new_0()
  match made {
    Some(obj) => MalformedURLException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MalformedURLException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_malformed_url_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MalformedURLException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MalformedURLException#MalformedURLException(java.lang.String)>
pub fn MalformedURLException::new_string(msg : String) -> MalformedURLException {
  let args = m_malformed_url_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_malformed_url_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_malformed_url_exception__new_string.release_args()
  match made {
    Some(obj) => MalformedURLException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MalformedURLException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MalformedURLException::cast(
  obj : T,
) -> MalformedURLException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MalformedURLException::message(self : MalformedURLException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MalformedURLException::localized_message(
  self : MalformedURLException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MalformedURLException::cause(
  self : MalformedURLException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MalformedURLException::init_cause(
  self : MalformedURLException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MalformedURLException::to_string_(
  self : MalformedURLException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MalformedURLException::print_stack_trace(
  self : MalformedURLException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MalformedURLException::fill_in_stack_trace(
  self : MalformedURLException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MalformedURLException::stack_trace(
  self : MalformedURLException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MalformedURLException::set_stack_trace(
  self : MalformedURLException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MalformedURLException::add_suppressed(
  self : MalformedURLException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MalformedURLException::suppressed(
  self : MalformedURLException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
