///|
/// Docs: <https://developer.android.com/reference/java/io/InvalidObjectException>
/// java: java.io.InvalidObjectException
pub struct InvalidObjectException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InvalidObjectException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InvalidObjectException with fn from_jobject(
  obj,
) {
  InvalidObjectException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InvalidObjectException with fn static_class_name() {
  Some(b"java/io/InvalidObjectException")
}

///|
pub impl Eq for InvalidObjectException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InvalidObjectException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InvalidObjectException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InvalidObjectException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InvalidObjectException with Eq::{equal, not_equal}

///|
pub extend InvalidObjectException with Hash::{hash_combine, hash}

///|
pub extend InvalidObjectException with Show::{output, to_string}

///|
pub impl @debug.Debug for InvalidObjectException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InvalidObjectException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InvalidObjectException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInvalidObjectException {
  fn as_invalid_object_exception(Self) -> InvalidObjectException
}

///|
pub impl IsInvalidObjectException for InvalidObjectException with fn as_invalid_object_exception(
  self,
) {
  self
}

///|
pub extend InvalidObjectException with IsInvalidObjectException::{
  as_invalid_object_exception,
}

///|
pub impl IsIOException for InvalidObjectException with fn as_io_exception(self) {
  IOException::from_jobject(self.0)
}

///|
pub extend InvalidObjectException with IsIOException::{as_io_exception}

///|
pub impl IsObjectStreamException for InvalidObjectException with fn as_object_stream_exception(
  self,
) {
  ObjectStreamException::from_jobject(self.0)
}

///|
pub extend InvalidObjectException with IsObjectStreamException::{
  as_object_stream_exception,
}

///|
pub impl IsSerializable for InvalidObjectException with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend InvalidObjectException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for InvalidObjectException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend InvalidObjectException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for InvalidObjectException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InvalidObjectException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for InvalidObjectException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend InvalidObjectException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_invalid_object_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InvalidObjectException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InvalidObjectException#InvalidObjectException(java.lang.String)>
pub fn InvalidObjectException::new(reason : String) -> InvalidObjectException {
  let args = m_invalid_object_exception__new.borrow_args(1)
  args.set_string(0, reason)
  let made = m_invalid_object_exception__new.invoke_new(args)
  args.drop_locals()
  m_invalid_object_exception__new.release_args()
  match made {
    Some(obj) => InvalidObjectException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidObjectException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InvalidObjectException::cast(
  obj : T,
) -> InvalidObjectException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn InvalidObjectException::message(
  self : InvalidObjectException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn InvalidObjectException::localized_message(
  self : InvalidObjectException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn InvalidObjectException::cause(
  self : InvalidObjectException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidObjectException::init_cause(
  self : InvalidObjectException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn InvalidObjectException::to_string_(
  self : InvalidObjectException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn InvalidObjectException::print_stack_trace(
  self : InvalidObjectException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn InvalidObjectException::fill_in_stack_trace(
  self : InvalidObjectException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn InvalidObjectException::stack_trace(
  self : InvalidObjectException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn InvalidObjectException::set_stack_trace(
  self : InvalidObjectException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidObjectException::add_suppressed(
  self : InvalidObjectException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn InvalidObjectException::suppressed(
  self : InvalidObjectException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
