///|
/// Docs: <https://developer.android.com/reference/java/net/HttpRetryException>
/// java: java.net.HttpRetryException
pub struct HttpRetryException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HttpRetryException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HttpRetryException with fn from_jobject(obj) {
  HttpRetryException(obj)
}

///|
pub impl @JniRuntime.JavaObject for HttpRetryException with fn static_class_name() {
  Some(b"java/net/HttpRetryException")
}

///|
pub impl Eq for HttpRetryException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HttpRetryException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HttpRetryException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HttpRetryException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HttpRetryException with Eq::{equal, not_equal}

///|
pub extend HttpRetryException with Hash::{hash_combine, hash}

///|
pub extend HttpRetryException with Show::{output, to_string}

///|
pub impl @debug.Debug for HttpRetryException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HttpRetryException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HttpRetryException with @debug.Debug::{to_repr}

///|
pub(open) trait IsHttpRetryException {
  fn as_http_retry_exception(Self) -> HttpRetryException
}

///|
pub impl IsHttpRetryException for HttpRetryException with fn as_http_retry_exception(
  self,
) {
  self
}

///|
pub extend HttpRetryException with IsHttpRetryException::{
  as_http_retry_exception,
}

///|
pub impl @JavaIo.IsIOException for HttpRetryException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend HttpRetryException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for HttpRetryException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend HttpRetryException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for HttpRetryException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend HttpRetryException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for HttpRetryException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HttpRetryException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for HttpRetryException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend HttpRetryException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_http_retry_exception__location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpRetryException", b"getLocation", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpRetryException#getLocation()>
pub fn HttpRetryException::location(self : HttpRetryException) -> String? {
  let value = m_http_retry_exception__location.invoke_string_0(self.0)
  value
}

///|
let m_http_retry_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpRetryException", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpRetryException#HttpRetryException(java.lang.String,%20int)>
pub fn HttpRetryException::new(
  detail : String,
  code : Int32,
) -> HttpRetryException {
  let args = m_http_retry_exception__new.borrow_args(2)
  args.set_string(0, detail)
  args.set_i32(1, code)
  let made = m_http_retry_exception__new.invoke_new(args)
  args.drop_locals()
  m_http_retry_exception__new.release_args()
  match made {
    Some(obj) => HttpRetryException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HttpRetryException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_http_retry_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpRetryException", b"<init>", b"(Ljava/lang/String;ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpRetryException#HttpRetryException(java.lang.String,%20int,%20java.lang.String)>
pub fn HttpRetryException::new_string(
  detail : String,
  code : Int32,
  location : String,
) -> HttpRetryException {
  let args = m_http_retry_exception__new_string.borrow_args(3)
  args.set_string(0, detail)
  args.set_i32(1, code)
  args.set_string(2, location)
  let made = m_http_retry_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_http_retry_exception__new_string.release_args()
  match made {
    Some(obj) => HttpRetryException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HttpRetryException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_http_retry_exception__reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpRetryException", b"getReason", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpRetryException#getReason()>
pub fn HttpRetryException::reason(self : HttpRetryException) -> String? {
  let value = m_http_retry_exception__reason.invoke_string_0(self.0)
  value
}

///|
let m_http_retry_exception__response_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpRetryException", b"responseCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpRetryException#responseCode()>
pub fn HttpRetryException::response_code(self : HttpRetryException) -> Int32 {
  let value = m_http_retry_exception__response_code.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] HttpRetryException::cast(
  obj : T,
) -> HttpRetryException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn HttpRetryException::message(self : HttpRetryException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn HttpRetryException::localized_message(
  self : HttpRetryException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn HttpRetryException::cause(
  self : HttpRetryException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] HttpRetryException::init_cause(
  self : HttpRetryException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn HttpRetryException::to_string_(self : HttpRetryException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn HttpRetryException::print_stack_trace(self : HttpRetryException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn HttpRetryException::fill_in_stack_trace(
  self : HttpRetryException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn HttpRetryException::stack_trace(
  self : HttpRetryException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn HttpRetryException::set_stack_trace(
  self : HttpRetryException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] HttpRetryException::add_suppressed(
  self : HttpRetryException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn HttpRetryException::suppressed(
  self : HttpRetryException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
