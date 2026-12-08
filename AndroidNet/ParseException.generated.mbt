///|
/// Thrown when parsing failed.
/// Docs: <https://developer.android.com/reference/android/net/ParseException>
/// java: android.net.ParseException
pub struct ParseException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParseException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParseException with fn from_jobject(obj) {
  ParseException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParseException with fn static_class_name() {
  Some(b"android/net/ParseException")
}

///|
pub impl Eq for ParseException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParseException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParseException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParseException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParseException with Eq::{equal, not_equal}

///|
pub extend ParseException with Hash::{hash_combine, hash}

///|
pub extend ParseException with Show::{output, to_string}

///|
pub impl @debug.Debug for ParseException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ParseException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParseException with @debug.Debug::{to_repr}

///|
pub(open) trait IsParseException {
  fn as_parse_exception(Self) -> ParseException
}

///|
pub impl IsParseException for ParseException with fn as_parse_exception(self) {
  self
}

///|
pub extend ParseException with IsParseException::{as_parse_exception}

///|
pub impl @JavaIo.IsSerializable for ParseException with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ParseException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for ParseException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ParseException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for ParseException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParseException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ParseException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ParseException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ParseException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ParseException with @JavaLang.IsThrowable::{as_throwable}

///|
let f_parse_exception__response : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/ParseException", b"response", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/ParseException#response>
pub fn ParseException::get_response(self : ParseException) -> String? {
  match f_parse_exception__response.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ParseException::set_response(
  self : ParseException,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_parse_exception__response.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_parse_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ParseException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ParseException#ParseException(java.lang.String)>
pub fn ParseException::new(
  response : String,
) -> ParseException raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_parse_exception__new.borrow_args(1)
  args.set_string(0, response)
  let made = m_parse_exception__new.invoke_new(args)
  args.drop_locals()
  m_parse_exception__new.release_args()
  match made {
    Some(obj) => ParseException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ParseException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ParseException::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_parse_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/ParseException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/ParseException#ParseException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ParseException::new_throwable(
  response : String,
  cause : T,
) -> ParseException raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_parse_exception__new_throwable.borrow_args(2)
  args.set_string(0, response)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_parse_exception__new_throwable.invoke_new(args)
  args.drop_locals()
  m_parse_exception__new_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ParseException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ParseException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn ParseException::new_throwable_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ParseException::cast(
  obj : T,
) -> ParseException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ParseException::message(self : ParseException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ParseException::localized_message(self : ParseException) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ParseException::cause(self : ParseException) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ParseException::init_cause(
  self : ParseException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ParseException::to_string_(self : ParseException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ParseException::print_stack_trace(self : ParseException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ParseException::fill_in_stack_trace(
  self : ParseException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ParseException::stack_trace(
  self : ParseException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ParseException::set_stack_trace(
  self : ParseException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ParseException::add_suppressed(
  self : ParseException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ParseException::suppressed(
  self : ParseException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
