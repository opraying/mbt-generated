///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleDestroyedException>
/// java: androidx.lifecycle.LifecycleDestroyedException
pub struct LifecycleDestroyedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LifecycleDestroyedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LifecycleDestroyedException with fn from_jobject(
  obj,
) {
  LifecycleDestroyedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for LifecycleDestroyedException with fn static_class_name() {
  Some(b"androidx/lifecycle/LifecycleDestroyedException")
}

///|
pub impl Eq for LifecycleDestroyedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LifecycleDestroyedException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LifecycleDestroyedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LifecycleDestroyedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LifecycleDestroyedException with Eq::{equal, not_equal}

///|
pub extend LifecycleDestroyedException with Hash::{hash_combine, hash}

///|
pub extend LifecycleDestroyedException with Show::{output, to_string}

///|
pub impl @debug.Debug for LifecycleDestroyedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LifecycleDestroyedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LifecycleDestroyedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsLifecycleDestroyedException {
  fn as_lifecycle_destroyed_exception(Self) -> LifecycleDestroyedException
}

///|
pub impl IsLifecycleDestroyedException for LifecycleDestroyedException with fn as_lifecycle_destroyed_exception(
  self,
) {
  self
}

///|
pub extend LifecycleDestroyedException with IsLifecycleDestroyedException::{
  as_lifecycle_destroyed_exception,
}

///|
pub impl @JavaIo.IsSerializable for LifecycleDestroyedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend LifecycleDestroyedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for LifecycleDestroyedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend LifecycleDestroyedException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalStateException for LifecycleDestroyedException with fn as_illegal_state_exception(
  self,
) {
  @JavaLang.IllegalStateException::from_jobject(self.0)
}

///|
pub extend LifecycleDestroyedException with @JavaLang.IsIllegalStateException::{
  as_illegal_state_exception,
}

///|
pub impl @JavaLang.IsObject for LifecycleDestroyedException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LifecycleDestroyedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for LifecycleDestroyedException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend LifecycleDestroyedException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for LifecycleDestroyedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend LifecycleDestroyedException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl @JavaUtilConcurrent.IsCancellationException for LifecycleDestroyedException with fn as_cancellation_exception(
  self,
) {
  @JavaUtilConcurrent.CancellationException::from_jobject(self.0)
}

///|
pub extend LifecycleDestroyedException with @JavaUtilConcurrent.IsCancellationException::{
  as_cancellation_exception,
}

///|
let m_lifecycle_destroyed_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/LifecycleDestroyedException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/LifecycleDestroyedException#LifecycleDestroyedException()>
pub fn LifecycleDestroyedException::new() -> LifecycleDestroyedException {
  let made = m_lifecycle_destroyed_exception__new.invoke_new_0()
  match made {
    Some(obj) => LifecycleDestroyedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LifecycleDestroyedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LifecycleDestroyedException::cast(
  obj : T,
) -> LifecycleDestroyedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn LifecycleDestroyedException::message(
  self : LifecycleDestroyedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn LifecycleDestroyedException::localized_message(
  self : LifecycleDestroyedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn LifecycleDestroyedException::cause(
  self : LifecycleDestroyedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] LifecycleDestroyedException::init_cause(
  self : LifecycleDestroyedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn LifecycleDestroyedException::to_string_(
  self : LifecycleDestroyedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn LifecycleDestroyedException::print_stack_trace(
  self : LifecycleDestroyedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn LifecycleDestroyedException::fill_in_stack_trace(
  self : LifecycleDestroyedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn LifecycleDestroyedException::stack_trace(
  self : LifecycleDestroyedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn LifecycleDestroyedException::set_stack_trace(
  self : LifecycleDestroyedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] LifecycleDestroyedException::add_suppressed(
  self : LifecycleDestroyedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn LifecycleDestroyedException::suppressed(
  self : LifecycleDestroyedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
