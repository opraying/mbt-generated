///|
/// Docs: <https://developer.android.com/reference/java/io/InterruptedIOException>
/// java: java.io.InterruptedIOException
pub struct InterruptedIOException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InterruptedIOException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InterruptedIOException with fn from_jobject(
  obj,
) {
  InterruptedIOException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InterruptedIOException with fn static_class_name() {
  Some(b"java/io/InterruptedIOException")
}

///|
pub impl Eq for InterruptedIOException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InterruptedIOException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InterruptedIOException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InterruptedIOException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InterruptedIOException with Eq::{equal, not_equal}

///|
pub extend InterruptedIOException with Hash::{hash_combine, hash}

///|
pub extend InterruptedIOException with Show::{output, to_string}

///|
pub impl @debug.Debug for InterruptedIOException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InterruptedIOException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InterruptedIOException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInterruptedIOException {
  fn as_interrupted_io_exception(Self) -> InterruptedIOException
}

///|
pub impl IsInterruptedIOException for InterruptedIOException with fn as_interrupted_io_exception(
  self,
) {
  self
}

///|
pub extend InterruptedIOException with IsInterruptedIOException::{
  as_interrupted_io_exception,
}

///|
pub impl IsIOException for InterruptedIOException with fn as_io_exception(self) {
  IOException::from_jobject(self.0)
}

///|
pub extend InterruptedIOException with IsIOException::{as_io_exception}

///|
pub impl IsSerializable for InterruptedIOException with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend InterruptedIOException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for InterruptedIOException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend InterruptedIOException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for InterruptedIOException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InterruptedIOException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for InterruptedIOException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend InterruptedIOException with @JavaLang.IsThrowable::{as_throwable}

///|
let f_interrupted_io_exception__bytes_transferred : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/InterruptedIOException", b"bytesTransferred", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InterruptedIOException#bytesTransferred>
pub fn InterruptedIOException::get_bytes_transferred(
  self : InterruptedIOException,
) -> Int32 {
  f_interrupted_io_exception__bytes_transferred.get_i32(self.0)
}

///|
pub fn InterruptedIOException::set_bytes_transferred(
  self : InterruptedIOException,
  value : Int32,
) -> Unit {
  f_interrupted_io_exception__bytes_transferred.set_i32(self.0, value)
}

///|
let m_interrupted_io_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InterruptedIOException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InterruptedIOException#InterruptedIOException()>
pub fn InterruptedIOException::new() -> InterruptedIOException {
  let made = m_interrupted_io_exception__new.invoke_new_0()
  match made {
    Some(obj) => InterruptedIOException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InterruptedIOException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_interrupted_io_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InterruptedIOException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InterruptedIOException#InterruptedIOException(java.lang.String)>
pub fn InterruptedIOException::new_string(s : String) -> InterruptedIOException {
  let args = m_interrupted_io_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_interrupted_io_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_interrupted_io_exception__new_string.release_args()
  match made {
    Some(obj) => InterruptedIOException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InterruptedIOException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InterruptedIOException::cast(
  obj : T,
) -> InterruptedIOException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn InterruptedIOException::message(
  self : InterruptedIOException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn InterruptedIOException::localized_message(
  self : InterruptedIOException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn InterruptedIOException::cause(
  self : InterruptedIOException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InterruptedIOException::init_cause(
  self : InterruptedIOException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn InterruptedIOException::to_string_(
  self : InterruptedIOException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn InterruptedIOException::print_stack_trace(
  self : InterruptedIOException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn InterruptedIOException::fill_in_stack_trace(
  self : InterruptedIOException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn InterruptedIOException::stack_trace(
  self : InterruptedIOException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn InterruptedIOException::set_stack_trace(
  self : InterruptedIOException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InterruptedIOException::add_suppressed(
  self : InterruptedIOException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn InterruptedIOException::suppressed(
  self : InterruptedIOException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
