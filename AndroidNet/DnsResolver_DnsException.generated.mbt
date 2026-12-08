///|
/// Class to represent DNS error
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver.DnsException>
/// java: android.net.DnsResolver$DnsException
pub struct DnsResolver_DnsException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DnsResolver_DnsException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DnsResolver_DnsException with fn from_jobject(
  obj,
) {
  DnsResolver_DnsException(obj)
}

///|
pub impl @JniRuntime.JavaObject for DnsResolver_DnsException with fn static_class_name() {
  Some(b"android/net/DnsResolver$DnsException")
}

///|
pub impl Eq for DnsResolver_DnsException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DnsResolver_DnsException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DnsResolver_DnsException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DnsResolver_DnsException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DnsResolver_DnsException with Eq::{equal, not_equal}

///|
pub extend DnsResolver_DnsException with Hash::{hash_combine, hash}

///|
pub extend DnsResolver_DnsException with Show::{output, to_string}

///|
pub impl @debug.Debug for DnsResolver_DnsException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DnsResolver_DnsException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DnsResolver_DnsException with @debug.Debug::{to_repr}

///|
pub(open) trait IsDnsResolver_DnsException {
  fn as_dns_resolver_dns_exception(Self) -> DnsResolver_DnsException
}

///|
pub impl IsDnsResolver_DnsException for DnsResolver_DnsException with fn as_dns_resolver_dns_exception(
  self,
) {
  self
}

///|
pub extend DnsResolver_DnsException with IsDnsResolver_DnsException::{
  as_dns_resolver_dns_exception,
}

///|
pub impl @JavaIo.IsSerializable for DnsResolver_DnsException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DnsResolver_DnsException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for DnsResolver_DnsException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend DnsResolver_DnsException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for DnsResolver_DnsException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DnsResolver_DnsException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for DnsResolver_DnsException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend DnsResolver_DnsException with @JavaLang.IsThrowable::{as_throwable}

///|
let f_dns_resolver_dns_exception__code : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/DnsResolver$DnsException", b"code", b"I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver.DnsException#code>
pub fn DnsResolver_DnsException::get_code(
  self : DnsResolver_DnsException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  f_dns_resolver_dns_exception__code.get_i32(self.0)
}

///|
pub fn DnsResolver_DnsException::code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_dns_resolver_dns_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/DnsResolver$DnsException", b"<init>", b"(ILjava/lang/Throwable;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DnsResolver.DnsException#DnsException(int,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DnsResolver_DnsException::new(
  code : Int32,
  cause : T?,
) -> DnsResolver_DnsException raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_dns_resolver_dns_exception__new.borrow_args(2)
  args.set_i32(0, code)
  let held1 = match cause {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  args.set_obj(1, held1)
  let made = m_dns_resolver_dns_exception__new.invoke_new(args)
  m_dns_resolver_dns_exception__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DnsResolver_DnsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DnsResolver_DnsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn DnsResolver_DnsException::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] DnsResolver_DnsException::cast(
  obj : T,
) -> DnsResolver_DnsException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn DnsResolver_DnsException::message(
  self : DnsResolver_DnsException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn DnsResolver_DnsException::localized_message(
  self : DnsResolver_DnsException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn DnsResolver_DnsException::cause(
  self : DnsResolver_DnsException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DnsResolver_DnsException::init_cause(
  self : DnsResolver_DnsException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn DnsResolver_DnsException::to_string_(
  self : DnsResolver_DnsException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn DnsResolver_DnsException::print_stack_trace(
  self : DnsResolver_DnsException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn DnsResolver_DnsException::fill_in_stack_trace(
  self : DnsResolver_DnsException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn DnsResolver_DnsException::stack_trace(
  self : DnsResolver_DnsException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn DnsResolver_DnsException::set_stack_trace(
  self : DnsResolver_DnsException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DnsResolver_DnsException::add_suppressed(
  self : DnsResolver_DnsException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn DnsResolver_DnsException::suppressed(
  self : DnsResolver_DnsException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
