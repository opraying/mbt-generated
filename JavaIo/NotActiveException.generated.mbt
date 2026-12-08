///|
/// Docs: <https://developer.android.com/reference/java/io/NotActiveException>
/// java: java.io.NotActiveException
pub struct NotActiveException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotActiveException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotActiveException with fn from_jobject(obj) {
  NotActiveException(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotActiveException with fn static_class_name() {
  Some(b"java/io/NotActiveException")
}

///|
pub impl Eq for NotActiveException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotActiveException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotActiveException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotActiveException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotActiveException with Eq::{equal, not_equal}

///|
pub extend NotActiveException with Hash::{hash_combine, hash}

///|
pub extend NotActiveException with Show::{output, to_string}

///|
pub impl @debug.Debug for NotActiveException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotActiveException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotActiveException with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotActiveException {
  fn as_not_active_exception(Self) -> NotActiveException
}

///|
pub impl IsNotActiveException for NotActiveException with fn as_not_active_exception(
  self,
) {
  self
}

///|
pub extend NotActiveException with IsNotActiveException::{
  as_not_active_exception,
}

///|
pub impl IsIOException for NotActiveException with fn as_io_exception(self) {
  IOException::from_jobject(self.0)
}

///|
pub extend NotActiveException with IsIOException::{as_io_exception}

///|
pub impl IsObjectStreamException for NotActiveException with fn as_object_stream_exception(
  self,
) {
  ObjectStreamException::from_jobject(self.0)
}

///|
pub extend NotActiveException with IsObjectStreamException::{
  as_object_stream_exception,
}

///|
pub impl IsSerializable for NotActiveException with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend NotActiveException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for NotActiveException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend NotActiveException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for NotActiveException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotActiveException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for NotActiveException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend NotActiveException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_not_active_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/NotActiveException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/NotActiveException#NotActiveException()>
pub fn NotActiveException::new() -> NotActiveException {
  let made = m_not_active_exception__new.invoke_new_0()
  match made {
    Some(obj) => NotActiveException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotActiveException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_not_active_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/NotActiveException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/NotActiveException#NotActiveException(java.lang.String)>
pub fn NotActiveException::new_string(reason : String) -> NotActiveException {
  let args = m_not_active_exception__new_string.borrow_args(1)
  args.set_string(0, reason)
  let made = m_not_active_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_not_active_exception__new_string.release_args()
  match made {
    Some(obj) => NotActiveException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotActiveException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotActiveException::cast(
  obj : T,
) -> NotActiveException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn NotActiveException::message(self : NotActiveException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn NotActiveException::localized_message(
  self : NotActiveException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn NotActiveException::cause(
  self : NotActiveException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NotActiveException::init_cause(
  self : NotActiveException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn NotActiveException::to_string_(self : NotActiveException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn NotActiveException::print_stack_trace(self : NotActiveException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn NotActiveException::fill_in_stack_trace(
  self : NotActiveException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn NotActiveException::stack_trace(
  self : NotActiveException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn NotActiveException::set_stack_trace(
  self : NotActiveException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NotActiveException::add_suppressed(
  self : NotActiveException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn NotActiveException::suppressed(
  self : NotActiveException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
