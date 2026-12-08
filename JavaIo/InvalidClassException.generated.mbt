///|
/// Docs: <https://developer.android.com/reference/java/io/InvalidClassException>
/// java: java.io.InvalidClassException
pub struct InvalidClassException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InvalidClassException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InvalidClassException with fn from_jobject(
  obj,
) {
  InvalidClassException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InvalidClassException with fn static_class_name() {
  Some(b"java/io/InvalidClassException")
}

///|
pub impl Eq for InvalidClassException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InvalidClassException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InvalidClassException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InvalidClassException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InvalidClassException with Eq::{equal, not_equal}

///|
pub extend InvalidClassException with Hash::{hash_combine, hash}

///|
pub extend InvalidClassException with Show::{output, to_string}

///|
pub impl @debug.Debug for InvalidClassException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InvalidClassException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InvalidClassException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInvalidClassException {
  fn as_invalid_class_exception(Self) -> InvalidClassException
}

///|
pub impl IsInvalidClassException for InvalidClassException with fn as_invalid_class_exception(
  self,
) {
  self
}

///|
pub extend InvalidClassException with IsInvalidClassException::{
  as_invalid_class_exception,
}

///|
pub impl IsIOException for InvalidClassException with fn as_io_exception(self) {
  IOException::from_jobject(self.0)
}

///|
pub extend InvalidClassException with IsIOException::{as_io_exception}

///|
pub impl IsObjectStreamException for InvalidClassException with fn as_object_stream_exception(
  self,
) {
  ObjectStreamException::from_jobject(self.0)
}

///|
pub extend InvalidClassException with IsObjectStreamException::{
  as_object_stream_exception,
}

///|
pub impl IsSerializable for InvalidClassException with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend InvalidClassException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for InvalidClassException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend InvalidClassException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for InvalidClassException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InvalidClassException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for InvalidClassException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend InvalidClassException with @JavaLang.IsThrowable::{as_throwable}

///|
let f_invalid_class_exception__classname : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/InvalidClassException", b"classname", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InvalidClassException#classname>
pub fn InvalidClassException::get_classname(
  self : InvalidClassException,
) -> String? {
  match f_invalid_class_exception__classname.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn InvalidClassException::set_classname(
  self : InvalidClassException,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_invalid_class_exception__classname.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_invalid_class_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InvalidClassException", b"getMessage", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InvalidClassException#getMessage()>
pub fn InvalidClassException::message(self : InvalidClassException) -> String? {
  let value = m_invalid_class_exception__message.invoke_string_0(self.0)
  value
}

///|
let m_invalid_class_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InvalidClassException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InvalidClassException#InvalidClassException(java.lang.String)>
pub fn InvalidClassException::new(reason : String) -> InvalidClassException {
  let args = m_invalid_class_exception__new.borrow_args(1)
  args.set_string(0, reason)
  let made = m_invalid_class_exception__new.invoke_new(args)
  args.drop_locals()
  m_invalid_class_exception__new.release_args()
  match made {
    Some(obj) => InvalidClassException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidClassException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_invalid_class_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InvalidClassException", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InvalidClassException#InvalidClassException(java.lang.String,%20java.lang.String)>
pub fn InvalidClassException::new_string(
  cname : String,
  reason : String,
) -> InvalidClassException {
  let args = m_invalid_class_exception__new_string.borrow_args(2)
  args.set_string(0, cname)
  args.set_string(1, reason)
  let made = m_invalid_class_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_invalid_class_exception__new_string.release_args()
  match made {
    Some(obj) => InvalidClassException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidClassException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InvalidClassException::cast(
  obj : T,
) -> InvalidClassException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn InvalidClassException::localized_message(
  self : InvalidClassException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn InvalidClassException::cause(
  self : InvalidClassException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidClassException::init_cause(
  self : InvalidClassException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn InvalidClassException::to_string_(
  self : InvalidClassException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn InvalidClassException::print_stack_trace(
  self : InvalidClassException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn InvalidClassException::fill_in_stack_trace(
  self : InvalidClassException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn InvalidClassException::stack_trace(
  self : InvalidClassException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn InvalidClassException::set_stack_trace(
  self : InvalidClassException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidClassException::add_suppressed(
  self : InvalidClassException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn InvalidClassException::suppressed(
  self : InvalidClassException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
