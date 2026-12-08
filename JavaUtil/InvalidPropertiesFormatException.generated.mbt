///|
/// Thrown to indicate that an operation could not complete because the input did not conform to the appropriate XML document type for a collection of properties, as per the `Properties` specification.
/// Docs: <https://developer.android.com/reference/java/util/InvalidPropertiesFormatException>
/// java: java.util.InvalidPropertiesFormatException
pub struct InvalidPropertiesFormatException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InvalidPropertiesFormatException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InvalidPropertiesFormatException with fn from_jobject(
  obj,
) {
  InvalidPropertiesFormatException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InvalidPropertiesFormatException with fn static_class_name() {
  Some(b"java/util/InvalidPropertiesFormatException")
}

///|
pub impl Eq for InvalidPropertiesFormatException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InvalidPropertiesFormatException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InvalidPropertiesFormatException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InvalidPropertiesFormatException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InvalidPropertiesFormatException with Eq::{equal, not_equal}

///|
pub extend InvalidPropertiesFormatException with Hash::{hash_combine, hash}

///|
pub extend InvalidPropertiesFormatException with Show::{output, to_string}

///|
pub impl @debug.Debug for InvalidPropertiesFormatException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InvalidPropertiesFormatException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InvalidPropertiesFormatException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInvalidPropertiesFormatException {
  fn as_invalid_properties_format_exception(Self) -> InvalidPropertiesFormatException
}

///|
pub impl IsInvalidPropertiesFormatException for InvalidPropertiesFormatException with fn as_invalid_properties_format_exception(
  self,
) {
  self
}

///|
pub extend InvalidPropertiesFormatException with IsInvalidPropertiesFormatException::{
  as_invalid_properties_format_exception,
}

///|
pub impl @JavaIo.IsIOException for InvalidPropertiesFormatException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend InvalidPropertiesFormatException with @JavaIo.IsIOException::{
  as_io_exception,
}

///|
pub impl @JavaIo.IsSerializable for InvalidPropertiesFormatException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend InvalidPropertiesFormatException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for InvalidPropertiesFormatException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend InvalidPropertiesFormatException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for InvalidPropertiesFormatException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InvalidPropertiesFormatException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for InvalidPropertiesFormatException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend InvalidPropertiesFormatException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_invalid_properties_format_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/InvalidPropertiesFormatException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an InvalidPropertiesFormatException with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/util/InvalidPropertiesFormatException#InvalidPropertiesFormatException(java.lang.String)>
pub fn InvalidPropertiesFormatException::new(
  message : String,
) -> InvalidPropertiesFormatException {
  let args = m_invalid_properties_format_exception__new.borrow_args(1)
  args.set_string(0, message)
  let made = m_invalid_properties_format_exception__new.invoke_new(args)
  args.drop_locals()
  m_invalid_properties_format_exception__new.release_args()
  match made {
    Some(obj) => InvalidPropertiesFormatException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidPropertiesFormatException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_invalid_properties_format_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/InvalidPropertiesFormatException", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs an InvalidPropertiesFormatException with the specified cause.
/// Docs: <https://developer.android.com/reference/java/util/InvalidPropertiesFormatException#InvalidPropertiesFormatException(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidPropertiesFormatException::new_throwable(
  cause : T,
) -> InvalidPropertiesFormatException {
  let made = m_invalid_properties_format_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => InvalidPropertiesFormatException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidPropertiesFormatException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InvalidPropertiesFormatException::cast(
  obj : T,
) -> InvalidPropertiesFormatException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn InvalidPropertiesFormatException::message(
  self : InvalidPropertiesFormatException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn InvalidPropertiesFormatException::localized_message(
  self : InvalidPropertiesFormatException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn InvalidPropertiesFormatException::cause(
  self : InvalidPropertiesFormatException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidPropertiesFormatException::init_cause(
  self : InvalidPropertiesFormatException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn InvalidPropertiesFormatException::to_string_(
  self : InvalidPropertiesFormatException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn InvalidPropertiesFormatException::print_stack_trace(
  self : InvalidPropertiesFormatException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn InvalidPropertiesFormatException::fill_in_stack_trace(
  self : InvalidPropertiesFormatException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn InvalidPropertiesFormatException::stack_trace(
  self : InvalidPropertiesFormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn InvalidPropertiesFormatException::set_stack_trace(
  self : InvalidPropertiesFormatException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidPropertiesFormatException::add_suppressed(
  self : InvalidPropertiesFormatException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn InvalidPropertiesFormatException::suppressed(
  self : InvalidPropertiesFormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
