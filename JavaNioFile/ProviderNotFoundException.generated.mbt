///|
/// Docs: <https://developer.android.com/reference/java/nio/file/ProviderNotFoundException>
/// java: java.nio.file.ProviderNotFoundException
pub struct ProviderNotFoundException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProviderNotFoundException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProviderNotFoundException with fn from_jobject(
  obj,
) {
  ProviderNotFoundException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProviderNotFoundException with fn static_class_name() {
  Some(b"java/nio/file/ProviderNotFoundException")
}

///|
pub impl Eq for ProviderNotFoundException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProviderNotFoundException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProviderNotFoundException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProviderNotFoundException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProviderNotFoundException with Eq::{equal, not_equal}

///|
pub extend ProviderNotFoundException with Hash::{hash_combine, hash}

///|
pub extend ProviderNotFoundException with Show::{output, to_string}

///|
pub impl @debug.Debug for ProviderNotFoundException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProviderNotFoundException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProviderNotFoundException with @debug.Debug::{to_repr}

///|
pub(open) trait IsProviderNotFoundException {
  fn as_provider_not_found_exception(Self) -> ProviderNotFoundException
}

///|
pub impl IsProviderNotFoundException for ProviderNotFoundException with fn as_provider_not_found_exception(
  self,
) {
  self
}

///|
pub extend ProviderNotFoundException with IsProviderNotFoundException::{
  as_provider_not_found_exception,
}

///|
pub impl @JavaIo.IsSerializable for ProviderNotFoundException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ProviderNotFoundException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ProviderNotFoundException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ProviderNotFoundException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for ProviderNotFoundException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProviderNotFoundException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ProviderNotFoundException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ProviderNotFoundException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ProviderNotFoundException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ProviderNotFoundException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_provider_not_found_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/ProviderNotFoundException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/ProviderNotFoundException#ProviderNotFoundException()>
pub fn ProviderNotFoundException::new() -> ProviderNotFoundException {
  let made = m_provider_not_found_exception__new.invoke_new_0()
  match made {
    Some(obj) => ProviderNotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProviderNotFoundException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_provider_not_found_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/ProviderNotFoundException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/ProviderNotFoundException#ProviderNotFoundException(java.lang.String)>
pub fn ProviderNotFoundException::new_string(
  msg : String,
) -> ProviderNotFoundException {
  let args = m_provider_not_found_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_provider_not_found_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_provider_not_found_exception__new_string.release_args()
  match made {
    Some(obj) => ProviderNotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProviderNotFoundException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProviderNotFoundException::cast(
  obj : T,
) -> ProviderNotFoundException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ProviderNotFoundException::message(
  self : ProviderNotFoundException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ProviderNotFoundException::localized_message(
  self : ProviderNotFoundException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ProviderNotFoundException::cause(
  self : ProviderNotFoundException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ProviderNotFoundException::init_cause(
  self : ProviderNotFoundException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ProviderNotFoundException::to_string_(
  self : ProviderNotFoundException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ProviderNotFoundException::print_stack_trace(
  self : ProviderNotFoundException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ProviderNotFoundException::fill_in_stack_trace(
  self : ProviderNotFoundException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ProviderNotFoundException::stack_trace(
  self : ProviderNotFoundException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ProviderNotFoundException::set_stack_trace(
  self : ProviderNotFoundException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ProviderNotFoundException::add_suppressed(
  self : ProviderNotFoundException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ProviderNotFoundException::suppressed(
  self : ProviderNotFoundException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
