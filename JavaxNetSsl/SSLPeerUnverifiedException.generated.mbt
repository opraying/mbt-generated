///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLPeerUnverifiedException>
/// java: javax.net.ssl.SSLPeerUnverifiedException
pub struct SSLPeerUnverifiedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLPeerUnverifiedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLPeerUnverifiedException with fn from_jobject(
  obj,
) {
  SSLPeerUnverifiedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLPeerUnverifiedException with fn static_class_name() {
  Some(b"javax/net/ssl/SSLPeerUnverifiedException")
}

///|
pub impl Eq for SSLPeerUnverifiedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLPeerUnverifiedException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLPeerUnverifiedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLPeerUnverifiedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLPeerUnverifiedException with Eq::{equal, not_equal}

///|
pub extend SSLPeerUnverifiedException with Hash::{hash_combine, hash}

///|
pub extend SSLPeerUnverifiedException with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLPeerUnverifiedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLPeerUnverifiedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLPeerUnverifiedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLPeerUnverifiedException {
  fn as_ssl_peer_unverified_exception(Self) -> SSLPeerUnverifiedException
}

///|
pub impl IsSSLPeerUnverifiedException for SSLPeerUnverifiedException with fn as_ssl_peer_unverified_exception(
  self,
) {
  self
}

///|
pub extend SSLPeerUnverifiedException with IsSSLPeerUnverifiedException::{
  as_ssl_peer_unverified_exception,
}

///|
pub impl @JavaIo.IsIOException for SSLPeerUnverifiedException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend SSLPeerUnverifiedException with @JavaIo.IsIOException::{
  as_io_exception,
}

///|
pub impl @JavaIo.IsSerializable for SSLPeerUnverifiedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SSLPeerUnverifiedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for SSLPeerUnverifiedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend SSLPeerUnverifiedException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for SSLPeerUnverifiedException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLPeerUnverifiedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for SSLPeerUnverifiedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend SSLPeerUnverifiedException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsSSLException for SSLPeerUnverifiedException with fn as_ssl_exception(
  self,
) {
  SSLException::from_jobject(self.0)
}

///|
pub extend SSLPeerUnverifiedException with IsSSLException::{as_ssl_exception}

///|
let m_ssl_peer_unverified_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLPeerUnverifiedException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLPeerUnverifiedException#SSLPeerUnverifiedException(java.lang.String)>
pub fn SSLPeerUnverifiedException::new(
  reason : String,
) -> SSLPeerUnverifiedException {
  let args = m_ssl_peer_unverified_exception__new.borrow_args(1)
  args.set_string(0, reason)
  let made = m_ssl_peer_unverified_exception__new.invoke_new(args)
  args.drop_locals()
  m_ssl_peer_unverified_exception__new.release_args()
  match made {
    Some(obj) => SSLPeerUnverifiedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLPeerUnverifiedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLPeerUnverifiedException::cast(
  obj : T,
) -> SSLPeerUnverifiedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SSLPeerUnverifiedException::message(
  self : SSLPeerUnverifiedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SSLPeerUnverifiedException::localized_message(
  self : SSLPeerUnverifiedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SSLPeerUnverifiedException::cause(
  self : SSLPeerUnverifiedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SSLPeerUnverifiedException::init_cause(
  self : SSLPeerUnverifiedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SSLPeerUnverifiedException::to_string_(
  self : SSLPeerUnverifiedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SSLPeerUnverifiedException::print_stack_trace(
  self : SSLPeerUnverifiedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SSLPeerUnverifiedException::fill_in_stack_trace(
  self : SSLPeerUnverifiedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SSLPeerUnverifiedException::stack_trace(
  self : SSLPeerUnverifiedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SSLPeerUnverifiedException::set_stack_trace(
  self : SSLPeerUnverifiedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SSLPeerUnverifiedException::add_suppressed(
  self : SSLPeerUnverifiedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SSLPeerUnverifiedException::suppressed(
  self : SSLPeerUnverifiedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
