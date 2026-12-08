///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamException>
/// java: java.io.ObjectStreamException
pub struct ObjectStreamException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ObjectStreamException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ObjectStreamException with fn from_jobject(
  obj,
) {
  ObjectStreamException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ObjectStreamException with fn static_class_name() {
  Some(b"java/io/ObjectStreamException")
}

///|
pub impl Eq for ObjectStreamException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ObjectStreamException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ObjectStreamException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ObjectStreamException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ObjectStreamException with Eq::{equal, not_equal}

///|
pub extend ObjectStreamException with Hash::{hash_combine, hash}

///|
pub extend ObjectStreamException with Show::{output, to_string}

///|
pub impl @debug.Debug for ObjectStreamException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ObjectStreamException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ObjectStreamException with @debug.Debug::{to_repr}

///|
pub(open) trait IsObjectStreamException {
  fn as_object_stream_exception(Self) -> ObjectStreamException
}

///|
pub impl IsObjectStreamException for ObjectStreamException with fn as_object_stream_exception(
  self,
) {
  self
}

///|
pub extend ObjectStreamException with IsObjectStreamException::{
  as_object_stream_exception,
}

///|
pub impl IsIOException for ObjectStreamException with fn as_io_exception(self) {
  IOException::from_jobject(self.0)
}

///|
pub extend ObjectStreamException with IsIOException::{as_io_exception}

///|
pub impl IsSerializable for ObjectStreamException with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend ObjectStreamException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for ObjectStreamException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ObjectStreamException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for ObjectStreamException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ObjectStreamException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for ObjectStreamException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ObjectStreamException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_object_stream_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamException#ObjectStreamException()>
pub fn ObjectStreamException::new() -> ObjectStreamException {
  let made = m_object_stream_exception__new.invoke_new_0()
  match made {
    Some(obj) => ObjectStreamException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ObjectStreamException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_object_stream_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ObjectStreamException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ObjectStreamException#ObjectStreamException(java.lang.String)>
pub fn ObjectStreamException::new_string(
  message : String,
) -> ObjectStreamException {
  let args = m_object_stream_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_object_stream_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_object_stream_exception__new_string.release_args()
  match made {
    Some(obj) => ObjectStreamException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ObjectStreamException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ObjectStreamException::cast(
  obj : T,
) -> ObjectStreamException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ObjectStreamException::message(self : ObjectStreamException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ObjectStreamException::localized_message(
  self : ObjectStreamException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ObjectStreamException::cause(
  self : ObjectStreamException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ObjectStreamException::init_cause(
  self : ObjectStreamException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ObjectStreamException::to_string_(
  self : ObjectStreamException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ObjectStreamException::print_stack_trace(
  self : ObjectStreamException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ObjectStreamException::fill_in_stack_trace(
  self : ObjectStreamException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ObjectStreamException::stack_trace(
  self : ObjectStreamException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ObjectStreamException::set_stack_trace(
  self : ObjectStreamException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ObjectStreamException::add_suppressed(
  self : ObjectStreamException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ObjectStreamException::suppressed(
  self : ObjectStreamException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
