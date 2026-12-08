///|
/// Docs: <https://developer.android.com/reference/org/json/JSONException>
/// java: org.json.JSONException
pub struct JSONException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JSONException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JSONException with fn from_jobject(obj) {
  JSONException(obj)
}

///|
pub impl @JniRuntime.JavaObject for JSONException with fn static_class_name() {
  Some(b"org/json/JSONException")
}

///|
pub impl Eq for JSONException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JSONException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JSONException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JSONException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JSONException with Eq::{equal, not_equal}

///|
pub extend JSONException with Hash::{hash_combine, hash}

///|
pub extend JSONException with Show::{output, to_string}

///|
pub impl @debug.Debug for JSONException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "JSONException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend JSONException with @debug.Debug::{to_repr}

///|
pub(open) trait IsJSONException {
  fn as_json_exception(Self) -> JSONException
}

///|
pub impl IsJSONException for JSONException with fn as_json_exception(self) {
  self
}

///|
pub extend JSONException with IsJSONException::{as_json_exception}

///|
pub fn JSONException::as_serializable(
  self : JSONException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsException for JSONException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend JSONException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for JSONException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JSONException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for JSONException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend JSONException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_json_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/org/json/JSONException#JSONException(java.lang.String)>
pub fn JSONException::new(s : String) -> JSONException {
  let args = m_json_exception__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_json_exception__new.invoke_new(args)
  args.drop_locals()
  m_json_exception__new.release_args()
  match made {
    Some(obj) => JSONException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JSONException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_json_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/org/json/JSONException#JSONException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] JSONException::new_throwable(
  message : String,
  cause : T,
) -> JSONException raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let args = m_json_exception__new_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_json_exception__new_throwable.invoke_new(args)
  args.drop_locals()
  m_json_exception__new_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => JSONException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JSONException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn JSONException::new_throwable_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_json_exception__new_throwable_void : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"org/json/JSONException", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/org/json/JSONException#JSONException(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] JSONException::new_throwable_void(
  cause : T,
) -> JSONException raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let made = m_json_exception__new_throwable_void.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => JSONException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JSONException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn JSONException::new_throwable_void_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
pub fn[T : @JniRuntime.JavaObject] JSONException::cast(
  obj : T,
) -> JSONException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn JSONException::message(self : JSONException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn JSONException::localized_message(self : JSONException) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn JSONException::cause(self : JSONException) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] JSONException::init_cause(
  self : JSONException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn JSONException::to_string_(self : JSONException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn JSONException::print_stack_trace(self : JSONException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn JSONException::print_stack_trace_print_stream(
  self : JSONException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn JSONException::print_stack_trace_print_writer(
  self : JSONException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn JSONException::fill_in_stack_trace(
  self : JSONException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn JSONException::stack_trace(
  self : JSONException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn JSONException::set_stack_trace(
  self : JSONException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] JSONException::add_suppressed(
  self : JSONException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn JSONException::suppressed(
  self : JSONException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
