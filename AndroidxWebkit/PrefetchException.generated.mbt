///|
/// Super class for all asynchronous exceptions produced by `Profile` prefetch operations.
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchException>
/// java: androidx.webkit.PrefetchException
pub struct PrefetchException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrefetchException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrefetchException with fn from_jobject(obj) {
  PrefetchException(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrefetchException with fn static_class_name() {
  Some(b"androidx/webkit/PrefetchException")
}

///|
pub impl Eq for PrefetchException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrefetchException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrefetchException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrefetchException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrefetchException with Eq::{equal, not_equal}

///|
pub extend PrefetchException with Hash::{hash_combine, hash}

///|
pub extend PrefetchException with Show::{output, to_string}

///|
pub impl @debug.Debug for PrefetchException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrefetchException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrefetchException with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrefetchException {
  fn as_prefetch_exception(Self) -> PrefetchException
}

///|
pub impl IsPrefetchException for PrefetchException with fn as_prefetch_exception(
  self,
) {
  self
}

///|
pub extend PrefetchException with IsPrefetchException::{as_prefetch_exception}

///|
pub impl @JavaIo.IsSerializable for PrefetchException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PrefetchException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for PrefetchException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend PrefetchException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for PrefetchException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrefetchException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for PrefetchException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend PrefetchException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_prefetch_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchException#PrefetchException()>
pub fn PrefetchException::new() -> PrefetchException {
  let made = m_prefetch_exception__new.invoke_new_0()
  match made {
    Some(obj) => PrefetchException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrefetchException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_prefetch_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/PrefetchException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/PrefetchException#PrefetchException(java.lang.String)>
pub fn PrefetchException::new_string(error : String) -> PrefetchException {
  let args = m_prefetch_exception__new_string.borrow_args(1)
  args.set_string(0, error)
  let made = m_prefetch_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_prefetch_exception__new_string.release_args()
  match made {
    Some(obj) => PrefetchException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrefetchException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PrefetchException::cast(
  obj : T,
) -> PrefetchException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn PrefetchException::message(self : PrefetchException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn PrefetchException::localized_message(
  self : PrefetchException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn PrefetchException::cause(
  self : PrefetchException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PrefetchException::init_cause(
  self : PrefetchException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn PrefetchException::to_string_(self : PrefetchException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn PrefetchException::print_stack_trace(self : PrefetchException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn PrefetchException::fill_in_stack_trace(
  self : PrefetchException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn PrefetchException::stack_trace(
  self : PrefetchException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn PrefetchException::set_stack_trace(
  self : PrefetchException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PrefetchException::add_suppressed(
  self : PrefetchException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn PrefetchException::suppressed(
  self : PrefetchException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
