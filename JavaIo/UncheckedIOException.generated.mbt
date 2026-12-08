///|
/// Docs: <https://developer.android.com/reference/java/io/UncheckedIOException>
/// java: java.io.UncheckedIOException
pub struct UncheckedIOException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UncheckedIOException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UncheckedIOException with fn from_jobject(
  obj,
) {
  UncheckedIOException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UncheckedIOException with fn static_class_name() {
  Some(b"java/io/UncheckedIOException")
}

///|
pub impl Eq for UncheckedIOException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UncheckedIOException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UncheckedIOException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UncheckedIOException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UncheckedIOException with Eq::{equal, not_equal}

///|
pub extend UncheckedIOException with Hash::{hash_combine, hash}

///|
pub extend UncheckedIOException with Show::{output, to_string}

///|
pub impl @debug.Debug for UncheckedIOException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UncheckedIOException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UncheckedIOException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUncheckedIOException {
  fn as_unchecked_io_exception(Self) -> UncheckedIOException
}

///|
pub impl IsUncheckedIOException for UncheckedIOException with fn as_unchecked_io_exception(
  self,
) {
  self
}

///|
pub extend UncheckedIOException with IsUncheckedIOException::{
  as_unchecked_io_exception,
}

///|
pub impl IsSerializable for UncheckedIOException with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend UncheckedIOException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for UncheckedIOException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend UncheckedIOException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for UncheckedIOException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UncheckedIOException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for UncheckedIOException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend UncheckedIOException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for UncheckedIOException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend UncheckedIOException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_unchecked_io_exception__cause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/UncheckedIOException", b"getCause", b"()Ljava/io/IOException;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/UncheckedIOException#getCause()>
pub fn UncheckedIOException::cause(self : UncheckedIOException) -> IOException? {
  let value = m_unchecked_io_exception__cause.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(IOException::from_jobject(obj))
  }
}

///|
let m_unchecked_io_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/UncheckedIOException", b"<init>", b"(Ljava/io/IOException;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/UncheckedIOException#UncheckedIOException(java.io.IOException)>
pub fn[T : IsIOException] UncheckedIOException::new(
  cause : T,
) -> UncheckedIOException {
  let made = m_unchecked_io_exception__new.invoke_new_obj(
    cause.as_io_exception().as_jobject(),
  )
  match made {
    Some(obj) => UncheckedIOException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UncheckedIOException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unchecked_io_exception__new_string_io_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/UncheckedIOException", b"<init>", b"(Ljava/lang/String;Ljava/io/IOException;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/UncheckedIOException#UncheckedIOException(java.lang.String,%20java.io.IOException)>
pub fn[T : IsIOException] UncheckedIOException::new_string_io_exception(
  message : String,
  cause : T,
) -> UncheckedIOException {
  let args = m_unchecked_io_exception__new_string_io_exception.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_io_exception().as_jobject()
  args.set_obj(1, held1)
  let made = m_unchecked_io_exception__new_string_io_exception.invoke_new(args)
  args.drop_locals()
  m_unchecked_io_exception__new_string_io_exception.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => UncheckedIOException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UncheckedIOException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UncheckedIOException::cast(
  obj : T,
) -> UncheckedIOException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn UncheckedIOException::message(self : UncheckedIOException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UncheckedIOException::localized_message(
  self : UncheckedIOException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UncheckedIOException::init_cause(
  self : UncheckedIOException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UncheckedIOException::to_string_(self : UncheckedIOException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UncheckedIOException::print_stack_trace(
  self : UncheckedIOException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UncheckedIOException::fill_in_stack_trace(
  self : UncheckedIOException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UncheckedIOException::stack_trace(
  self : UncheckedIOException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UncheckedIOException::set_stack_trace(
  self : UncheckedIOException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UncheckedIOException::add_suppressed(
  self : UncheckedIOException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UncheckedIOException::suppressed(
  self : UncheckedIOException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
