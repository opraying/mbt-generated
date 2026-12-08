///|
/// Class for network & server related Exceptions produced by `Profile` prefetch operations.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchNetworkException>
/// java: androidx.webkit.PrefetchNetworkException
pub struct PrefetchNetworkException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrefetchNetworkException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrefetchNetworkException with fn from_jobject(
  obj,
) {
  PrefetchNetworkException(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrefetchNetworkException with fn static_class_name() {
  Some(b"androidx/webkit/PrefetchNetworkException")
}

///|
pub impl Eq for PrefetchNetworkException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrefetchNetworkException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrefetchNetworkException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrefetchNetworkException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrefetchNetworkException with Eq::{equal, not_equal}

///|
pub extend PrefetchNetworkException with Hash::{hash_combine, hash}

///|
pub extend PrefetchNetworkException with Show::{output, to_string}

///|
pub impl @debug.Debug for PrefetchNetworkException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrefetchNetworkException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrefetchNetworkException with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrefetchNetworkException {
  fn as_prefetch_network_exception(Self) -> PrefetchNetworkException
}

///|
pub impl IsPrefetchNetworkException for PrefetchNetworkException with fn as_prefetch_network_exception(
  self,
) {
  self
}

///|
pub extend PrefetchNetworkException with IsPrefetchNetworkException::{
  as_prefetch_network_exception,
}

///|
pub impl IsPrefetchException for PrefetchNetworkException with fn as_prefetch_exception(
  self,
) {
  PrefetchException::from_jobject(self.0)
}

///|
pub extend PrefetchNetworkException with IsPrefetchException::{
  as_prefetch_exception,
}

///|
pub impl @JavaIo.IsSerializable for PrefetchNetworkException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PrefetchNetworkException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for PrefetchNetworkException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend PrefetchNetworkException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for PrefetchNetworkException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrefetchNetworkException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for PrefetchNetworkException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend PrefetchNetworkException with @JavaLang.IsThrowable::{as_throwable}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchNetworkException#NO_HTTP_RESPONSE_STATUS_CODE>
pub const PrefetchNetworkException_NO_HTTP_RESPONSE_STATUS_CODE : Int32 = 0

///|
let f_prefetch_network_exception__http_response_status_code : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/webkit/PrefetchNetworkException", b"httpResponseStatusCode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchNetworkException#httpResponseStatusCode>
pub fn PrefetchNetworkException::get_http_response_status_code(
  self : PrefetchNetworkException,
) -> Int32 {
  f_prefetch_network_exception__http_response_status_code.get_i32(self.0)
}

///|
let m_prefetch_network_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchNetworkException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchNetworkException#PrefetchNetworkException()>
pub fn PrefetchNetworkException::new() -> PrefetchNetworkException {
  let made = m_prefetch_network_exception__new.invoke_new_0()
  match made {
    Some(obj) => PrefetchNetworkException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrefetchNetworkException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_prefetch_network_exception__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchNetworkException", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchNetworkException#PrefetchNetworkException(int)>
pub fn PrefetchNetworkException::new_int(
  http_response_status_code : Int32,
) -> PrefetchNetworkException {
  let made = m_prefetch_network_exception__new_int.invoke_new_i32(
    http_response_status_code,
  )
  match made {
    Some(obj) => PrefetchNetworkException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrefetchNetworkException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_prefetch_network_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchNetworkException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchNetworkException#PrefetchNetworkException(java.lang.String)>
pub fn PrefetchNetworkException::new_string(
  error : String,
) -> PrefetchNetworkException {
  let args = m_prefetch_network_exception__new_string.borrow_args(1)
  args.set_string(0, error)
  let made = m_prefetch_network_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_prefetch_network_exception__new_string.release_args()
  match made {
    Some(obj) => PrefetchNetworkException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrefetchNetworkException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_prefetch_network_exception__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchNetworkException", b"<init>", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchNetworkException#PrefetchNetworkException(java.lang.String,%20int)>
pub fn PrefetchNetworkException::new_string_int(
  error : String,
  http_response_status_code : Int32,
) -> PrefetchNetworkException {
  let args = m_prefetch_network_exception__new_string_int.borrow_args(2)
  args.set_string(0, error)
  args.set_i32(1, http_response_status_code)
  let made = m_prefetch_network_exception__new_string_int.invoke_new(args)
  args.drop_locals()
  m_prefetch_network_exception__new_string_int.release_args()
  match made {
    Some(obj) => PrefetchNetworkException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrefetchNetworkException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PrefetchNetworkException::cast(
  obj : T,
) -> PrefetchNetworkException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn PrefetchNetworkException::message(
  self : PrefetchNetworkException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn PrefetchNetworkException::localized_message(
  self : PrefetchNetworkException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn PrefetchNetworkException::cause(
  self : PrefetchNetworkException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PrefetchNetworkException::init_cause(
  self : PrefetchNetworkException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn PrefetchNetworkException::to_string_(
  self : PrefetchNetworkException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn PrefetchNetworkException::print_stack_trace(
  self : PrefetchNetworkException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn PrefetchNetworkException::fill_in_stack_trace(
  self : PrefetchNetworkException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn PrefetchNetworkException::stack_trace(
  self : PrefetchNetworkException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn PrefetchNetworkException::set_stack_trace(
  self : PrefetchNetworkException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PrefetchNetworkException::add_suppressed(
  self : PrefetchNetworkException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn PrefetchNetworkException::suppressed(
  self : PrefetchNetworkException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
