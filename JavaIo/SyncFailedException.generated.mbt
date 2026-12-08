///|
/// Docs: <https://developer.android.com/reference/java/io/SyncFailedException>
/// java: java.io.SyncFailedException
pub struct SyncFailedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncFailedException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncFailedException with fn from_jobject(
  obj,
) {
  SyncFailedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncFailedException with fn static_class_name() {
  Some(b"java/io/SyncFailedException")
}

///|
pub impl Eq for SyncFailedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncFailedException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncFailedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncFailedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncFailedException with Eq::{equal, not_equal}

///|
pub extend SyncFailedException with Hash::{hash_combine, hash}

///|
pub extend SyncFailedException with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncFailedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SyncFailedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SyncFailedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncFailedException {
  fn as_sync_failed_exception(Self) -> SyncFailedException
}

///|
pub impl IsSyncFailedException for SyncFailedException with fn as_sync_failed_exception(
  self,
) {
  self
}

///|
pub extend SyncFailedException with IsSyncFailedException::{
  as_sync_failed_exception,
}

///|
pub impl IsIOException for SyncFailedException with fn as_io_exception(self) {
  IOException::from_jobject(self.0)
}

///|
pub extend SyncFailedException with IsIOException::{as_io_exception}

///|
pub impl IsSerializable for SyncFailedException with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend SyncFailedException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for SyncFailedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend SyncFailedException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for SyncFailedException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncFailedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for SyncFailedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend SyncFailedException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_sync_failed_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/SyncFailedException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/SyncFailedException#SyncFailedException(java.lang.String)>
pub fn SyncFailedException::new(desc : String) -> SyncFailedException {
  let args = m_sync_failed_exception__new.borrow_args(1)
  args.set_string(0, desc)
  let made = m_sync_failed_exception__new.invoke_new(args)
  args.drop_locals()
  m_sync_failed_exception__new.release_args()
  match made {
    Some(obj) => SyncFailedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SyncFailedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncFailedException::cast(
  obj : T,
) -> SyncFailedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SyncFailedException::message(self : SyncFailedException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SyncFailedException::localized_message(
  self : SyncFailedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SyncFailedException::cause(
  self : SyncFailedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SyncFailedException::init_cause(
  self : SyncFailedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SyncFailedException::to_string_(self : SyncFailedException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SyncFailedException::print_stack_trace(
  self : SyncFailedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SyncFailedException::fill_in_stack_trace(
  self : SyncFailedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SyncFailedException::stack_trace(
  self : SyncFailedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SyncFailedException::set_stack_trace(
  self : SyncFailedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SyncFailedException::add_suppressed(
  self : SyncFailedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SyncFailedException::suppressed(
  self : SyncFailedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
