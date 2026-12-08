///|
/// This exception is thrown by `Base64InputStream` or `Base64OutputStream` when an error is detected in the data being decoded.
/// Docs: <https://developer.android.com/reference/android/util/Base64DataException>
/// java: android.util.Base64DataException
pub struct Base64DataException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Base64DataException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Base64DataException with fn from_jobject(
  obj,
) {
  Base64DataException(obj)
}

///|
pub impl @JniRuntime.JavaObject for Base64DataException with fn static_class_name() {
  Some(b"android/util/Base64DataException")
}

///|
pub impl Eq for Base64DataException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Base64DataException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Base64DataException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Base64DataException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Base64DataException with Eq::{equal, not_equal}

///|
pub extend Base64DataException with Hash::{hash_combine, hash}

///|
pub extend Base64DataException with Show::{output, to_string}

///|
pub impl @debug.Debug for Base64DataException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Base64DataException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Base64DataException with @debug.Debug::{to_repr}

///|
pub(open) trait IsBase64DataException {
  fn as_base64data_exception(Self) -> Base64DataException
}

///|
pub impl IsBase64DataException for Base64DataException with fn as_base64data_exception(
  self,
) {
  self
}

///|
pub extend Base64DataException with IsBase64DataException::{
  as_base64data_exception,
}

///|
pub impl @JavaIo.IsIOException for Base64DataException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend Base64DataException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for Base64DataException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Base64DataException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for Base64DataException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend Base64DataException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for Base64DataException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Base64DataException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for Base64DataException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend Base64DataException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_base64data_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64DataException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64DataException#Base64DataException(java.lang.String)>
pub fn Base64DataException::new(detail_message : String) -> Base64DataException {
  let args = m_base64data_exception__new.borrow_args(1)
  args.set_string(0, detail_message)
  let made = m_base64data_exception__new.invoke_new(args)
  args.drop_locals()
  m_base64data_exception__new.release_args()
  match made {
    Some(obj) => Base64DataException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Base64DataException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Base64DataException::cast(
  obj : T,
) -> Base64DataException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn Base64DataException::message(self : Base64DataException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn Base64DataException::localized_message(
  self : Base64DataException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn Base64DataException::cause(
  self : Base64DataException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Base64DataException::init_cause(
  self : Base64DataException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn Base64DataException::to_string_(self : Base64DataException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn Base64DataException::print_stack_trace(
  self : Base64DataException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn Base64DataException::fill_in_stack_trace(
  self : Base64DataException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn Base64DataException::stack_trace(
  self : Base64DataException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn Base64DataException::set_stack_trace(
  self : Base64DataException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Base64DataException::add_suppressed(
  self : Base64DataException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn Base64DataException::suppressed(
  self : Base64DataException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
