///|
/// Docs: <https://developer.android.com/reference/java/io/NotSerializableException>
/// java: java.io.NotSerializableException
pub struct NotSerializableException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotSerializableException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotSerializableException with fn from_jobject(
  obj,
) {
  NotSerializableException(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotSerializableException with fn static_class_name() {
  Some(b"java/io/NotSerializableException")
}

///|
pub impl Eq for NotSerializableException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotSerializableException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotSerializableException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotSerializableException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotSerializableException with Eq::{equal, not_equal}

///|
pub extend NotSerializableException with Hash::{hash_combine, hash}

///|
pub extend NotSerializableException with Show::{output, to_string}

///|
pub impl @debug.Debug for NotSerializableException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotSerializableException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotSerializableException with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotSerializableException {
  fn as_not_serializable_exception(Self) -> NotSerializableException
}

///|
pub impl IsNotSerializableException for NotSerializableException with fn as_not_serializable_exception(
  self,
) {
  self
}

///|
pub extend NotSerializableException with IsNotSerializableException::{
  as_not_serializable_exception,
}

///|
pub impl IsIOException for NotSerializableException with fn as_io_exception(
  self,
) {
  IOException::from_jobject(self.0)
}

///|
pub extend NotSerializableException with IsIOException::{as_io_exception}

///|
pub impl IsObjectStreamException for NotSerializableException with fn as_object_stream_exception(
  self,
) {
  ObjectStreamException::from_jobject(self.0)
}

///|
pub extend NotSerializableException with IsObjectStreamException::{
  as_object_stream_exception,
}

///|
pub impl IsSerializable for NotSerializableException with fn as_serializable(
  self,
) {
  Serializable::from_jobject(self.0)
}

///|
pub extend NotSerializableException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for NotSerializableException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend NotSerializableException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for NotSerializableException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotSerializableException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for NotSerializableException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend NotSerializableException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_not_serializable_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/NotSerializableException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/NotSerializableException#NotSerializableException()>
pub fn NotSerializableException::new() -> NotSerializableException {
  let made = m_not_serializable_exception__new.invoke_new_0()
  match made {
    Some(obj) => NotSerializableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotSerializableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_not_serializable_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/NotSerializableException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/NotSerializableException#NotSerializableException(java.lang.String)>
pub fn NotSerializableException::new_string(
  classname : String,
) -> NotSerializableException {
  let args = m_not_serializable_exception__new_string.borrow_args(1)
  args.set_string(0, classname)
  let made = m_not_serializable_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_not_serializable_exception__new_string.release_args()
  match made {
    Some(obj) => NotSerializableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotSerializableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotSerializableException::cast(
  obj : T,
) -> NotSerializableException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn NotSerializableException::message(
  self : NotSerializableException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn NotSerializableException::localized_message(
  self : NotSerializableException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn NotSerializableException::cause(
  self : NotSerializableException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NotSerializableException::init_cause(
  self : NotSerializableException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn NotSerializableException::to_string_(
  self : NotSerializableException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn NotSerializableException::print_stack_trace(
  self : NotSerializableException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn NotSerializableException::fill_in_stack_trace(
  self : NotSerializableException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn NotSerializableException::stack_trace(
  self : NotSerializableException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn NotSerializableException::set_stack_trace(
  self : NotSerializableException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NotSerializableException::add_suppressed(
  self : NotSerializableException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn NotSerializableException::suppressed(
  self : NotSerializableException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
