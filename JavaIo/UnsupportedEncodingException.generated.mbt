///|
/// Docs: <https://developer.android.com/reference/java/io/UnsupportedEncodingException>
/// java: java.io.UnsupportedEncodingException
pub struct UnsupportedEncodingException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnsupportedEncodingException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnsupportedEncodingException with fn from_jobject(
  obj,
) {
  UnsupportedEncodingException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnsupportedEncodingException with fn static_class_name() {
  Some(b"java/io/UnsupportedEncodingException")
}

///|
pub impl Eq for UnsupportedEncodingException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnsupportedEncodingException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnsupportedEncodingException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnsupportedEncodingException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnsupportedEncodingException with Eq::{equal, not_equal}

///|
pub extend UnsupportedEncodingException with Hash::{hash_combine, hash}

///|
pub extend UnsupportedEncodingException with Show::{output, to_string}

///|
pub impl @debug.Debug for UnsupportedEncodingException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnsupportedEncodingException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnsupportedEncodingException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnsupportedEncodingException {
  fn as_unsupported_encoding_exception(Self) -> UnsupportedEncodingException
}

///|
pub impl IsUnsupportedEncodingException for UnsupportedEncodingException with fn as_unsupported_encoding_exception(
  self,
) {
  self
}

///|
pub extend UnsupportedEncodingException with IsUnsupportedEncodingException::{
  as_unsupported_encoding_exception,
}

///|
pub impl IsIOException for UnsupportedEncodingException with fn as_io_exception(
  self,
) {
  IOException::from_jobject(self.0)
}

///|
pub extend UnsupportedEncodingException with IsIOException::{as_io_exception}

///|
pub impl IsSerializable for UnsupportedEncodingException with fn as_serializable(
  self,
) {
  Serializable::from_jobject(self.0)
}

///|
pub extend UnsupportedEncodingException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for UnsupportedEncodingException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend UnsupportedEncodingException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for UnsupportedEncodingException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnsupportedEncodingException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for UnsupportedEncodingException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend UnsupportedEncodingException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_unsupported_encoding_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/UnsupportedEncodingException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/UnsupportedEncodingException#UnsupportedEncodingException()>
pub fn UnsupportedEncodingException::new() -> UnsupportedEncodingException {
  let made = m_unsupported_encoding_exception__new.invoke_new_0()
  match made {
    Some(obj) => UnsupportedEncodingException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnsupportedEncodingException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unsupported_encoding_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/UnsupportedEncodingException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/UnsupportedEncodingException#UnsupportedEncodingException(java.lang.String)>
pub fn UnsupportedEncodingException::new_string(
  s : String,
) -> UnsupportedEncodingException {
  let args = m_unsupported_encoding_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_unsupported_encoding_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_unsupported_encoding_exception__new_string.release_args()
  match made {
    Some(obj) => UnsupportedEncodingException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnsupportedEncodingException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnsupportedEncodingException::cast(
  obj : T,
) -> UnsupportedEncodingException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn UnsupportedEncodingException::message(
  self : UnsupportedEncodingException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UnsupportedEncodingException::localized_message(
  self : UnsupportedEncodingException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UnsupportedEncodingException::cause(
  self : UnsupportedEncodingException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UnsupportedEncodingException::init_cause(
  self : UnsupportedEncodingException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UnsupportedEncodingException::to_string_(
  self : UnsupportedEncodingException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UnsupportedEncodingException::print_stack_trace(
  self : UnsupportedEncodingException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UnsupportedEncodingException::fill_in_stack_trace(
  self : UnsupportedEncodingException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UnsupportedEncodingException::stack_trace(
  self : UnsupportedEncodingException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UnsupportedEncodingException::set_stack_trace(
  self : UnsupportedEncodingException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UnsupportedEncodingException::add_suppressed(
  self : UnsupportedEncodingException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UnsupportedEncodingException::suppressed(
  self : UnsupportedEncodingException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
