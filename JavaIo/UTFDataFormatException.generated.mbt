///|
/// Docs: <https://developer.android.com/reference/java/io/UTFDataFormatException>
/// java: java.io.UTFDataFormatException
pub struct UTFDataFormatException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UTFDataFormatException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UTFDataFormatException with fn from_jobject(
  obj,
) {
  UTFDataFormatException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UTFDataFormatException with fn static_class_name() {
  Some(b"java/io/UTFDataFormatException")
}

///|
pub impl Eq for UTFDataFormatException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UTFDataFormatException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UTFDataFormatException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UTFDataFormatException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UTFDataFormatException with Eq::{equal, not_equal}

///|
pub extend UTFDataFormatException with Hash::{hash_combine, hash}

///|
pub extend UTFDataFormatException with Show::{output, to_string}

///|
pub impl @debug.Debug for UTFDataFormatException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UTFDataFormatException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UTFDataFormatException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUTFDataFormatException {
  fn as_utf_data_format_exception(Self) -> UTFDataFormatException
}

///|
pub impl IsUTFDataFormatException for UTFDataFormatException with fn as_utf_data_format_exception(
  self,
) {
  self
}

///|
pub extend UTFDataFormatException with IsUTFDataFormatException::{
  as_utf_data_format_exception,
}

///|
pub impl IsIOException for UTFDataFormatException with fn as_io_exception(self) {
  IOException::from_jobject(self.0)
}

///|
pub extend UTFDataFormatException with IsIOException::{as_io_exception}

///|
pub impl IsSerializable for UTFDataFormatException with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend UTFDataFormatException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for UTFDataFormatException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend UTFDataFormatException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for UTFDataFormatException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UTFDataFormatException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for UTFDataFormatException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend UTFDataFormatException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_utf_data_format_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/UTFDataFormatException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/UTFDataFormatException#UTFDataFormatException()>
pub fn UTFDataFormatException::new() -> UTFDataFormatException {
  let made = m_utf_data_format_exception__new.invoke_new_0()
  match made {
    Some(obj) => UTFDataFormatException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UTFDataFormatException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_utf_data_format_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/UTFDataFormatException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/UTFDataFormatException#UTFDataFormatException(java.lang.String)>
pub fn UTFDataFormatException::new_string(s : String) -> UTFDataFormatException {
  let args = m_utf_data_format_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_utf_data_format_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_utf_data_format_exception__new_string.release_args()
  match made {
    Some(obj) => UTFDataFormatException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UTFDataFormatException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UTFDataFormatException::cast(
  obj : T,
) -> UTFDataFormatException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn UTFDataFormatException::message(
  self : UTFDataFormatException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UTFDataFormatException::localized_message(
  self : UTFDataFormatException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UTFDataFormatException::cause(
  self : UTFDataFormatException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UTFDataFormatException::init_cause(
  self : UTFDataFormatException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UTFDataFormatException::to_string_(
  self : UTFDataFormatException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UTFDataFormatException::print_stack_trace(
  self : UTFDataFormatException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UTFDataFormatException::fill_in_stack_trace(
  self : UTFDataFormatException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UTFDataFormatException::stack_trace(
  self : UTFDataFormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UTFDataFormatException::set_stack_trace(
  self : UTFDataFormatException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UTFDataFormatException::add_suppressed(
  self : UTFDataFormatException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UTFDataFormatException::suppressed(
  self : UTFDataFormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
