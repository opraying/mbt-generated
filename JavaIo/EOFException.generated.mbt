///|
/// Docs: <https://developer.android.com/reference/java/io/EOFException>
/// java: java.io.EOFException
pub struct EOFException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EOFException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EOFException with fn from_jobject(obj) {
  EOFException(obj)
}

///|
pub impl @JniRuntime.JavaObject for EOFException with fn static_class_name() {
  Some(b"java/io/EOFException")
}

///|
pub impl Eq for EOFException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EOFException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EOFException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EOFException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EOFException with Eq::{equal, not_equal}

///|
pub extend EOFException with Hash::{hash_combine, hash}

///|
pub extend EOFException with Show::{output, to_string}

///|
pub impl @debug.Debug for EOFException with fn to_repr(self) {
  @debug.Repr::opaque_("EOFException", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend EOFException with @debug.Debug::{to_repr}

///|
pub(open) trait IsEOFException {
  fn as_eof_exception(Self) -> EOFException
}

///|
pub impl IsEOFException for EOFException with fn as_eof_exception(self) {
  self
}

///|
pub extend EOFException with IsEOFException::{as_eof_exception}

///|
pub impl IsIOException for EOFException with fn as_io_exception(self) {
  IOException::from_jobject(self.0)
}

///|
pub extend EOFException with IsIOException::{as_io_exception}

///|
pub impl IsSerializable for EOFException with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend EOFException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for EOFException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend EOFException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for EOFException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EOFException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for EOFException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend EOFException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_eof_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/EOFException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/EOFException#EOFException()>
pub fn EOFException::new() -> EOFException {
  let made = m_eof_exception__new.invoke_new_0()
  match made {
    Some(obj) => EOFException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EOFException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_eof_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/EOFException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/EOFException#EOFException(java.lang.String)>
pub fn EOFException::new_string(s : String) -> EOFException {
  let args = m_eof_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_eof_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_eof_exception__new_string.release_args()
  match made {
    Some(obj) => EOFException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EOFException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EOFException::cast(obj : T) -> EOFException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn EOFException::message(self : EOFException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn EOFException::localized_message(self : EOFException) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn EOFException::cause(self : EOFException) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] EOFException::init_cause(
  self : EOFException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn EOFException::to_string_(self : EOFException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn EOFException::print_stack_trace(self : EOFException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn EOFException::fill_in_stack_trace(
  self : EOFException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn EOFException::stack_trace(
  self : EOFException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn EOFException::set_stack_trace(
  self : EOFException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] EOFException::add_suppressed(
  self : EOFException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn EOFException::suppressed(
  self : EOFException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
