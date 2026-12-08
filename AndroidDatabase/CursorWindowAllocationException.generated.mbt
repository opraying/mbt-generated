///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/CursorWindowAllocationException>
/// java: android.database.CursorWindowAllocationException
pub struct CursorWindowAllocationException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorWindowAllocationException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorWindowAllocationException with fn from_jobject(
  obj,
) {
  CursorWindowAllocationException(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorWindowAllocationException with fn static_class_name() {
  Some(b"android/database/CursorWindowAllocationException")
}

///|
pub impl Eq for CursorWindowAllocationException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorWindowAllocationException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorWindowAllocationException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorWindowAllocationException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorWindowAllocationException with Eq::{equal, not_equal}

///|
pub extend CursorWindowAllocationException with Hash::{hash_combine, hash}

///|
pub extend CursorWindowAllocationException with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorWindowAllocationException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CursorWindowAllocationException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CursorWindowAllocationException with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorWindowAllocationException {
  fn as_cursor_window_allocation_exception(Self) -> CursorWindowAllocationException
}

///|
pub impl IsCursorWindowAllocationException for CursorWindowAllocationException with fn as_cursor_window_allocation_exception(
  self,
) {
  self
}

///|
pub extend CursorWindowAllocationException with IsCursorWindowAllocationException::{
  as_cursor_window_allocation_exception,
}

///|
pub impl @JavaIo.IsSerializable for CursorWindowAllocationException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend CursorWindowAllocationException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for CursorWindowAllocationException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend CursorWindowAllocationException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for CursorWindowAllocationException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CursorWindowAllocationException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for CursorWindowAllocationException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend CursorWindowAllocationException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for CursorWindowAllocationException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend CursorWindowAllocationException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_cursor_window_allocation_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorWindowAllocationException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/database/CursorWindowAllocationException#CursorWindowAllocationException(java.lang.String)>
pub fn CursorWindowAllocationException::new(
  description : String,
) -> CursorWindowAllocationException raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_cursor_window_allocation_exception__new.borrow_args(1)
  args.set_string(0, description)
  let made = m_cursor_window_allocation_exception__new.invoke_new(args)
  args.drop_locals()
  m_cursor_window_allocation_exception__new.release_args()
  match made {
    Some(obj) => CursorWindowAllocationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorWindowAllocationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn CursorWindowAllocationException::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] CursorWindowAllocationException::cast(
  obj : T,
) -> CursorWindowAllocationException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn CursorWindowAllocationException::message(
  self : CursorWindowAllocationException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn CursorWindowAllocationException::localized_message(
  self : CursorWindowAllocationException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn CursorWindowAllocationException::cause(
  self : CursorWindowAllocationException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CursorWindowAllocationException::init_cause(
  self : CursorWindowAllocationException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn CursorWindowAllocationException::to_string_(
  self : CursorWindowAllocationException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn CursorWindowAllocationException::print_stack_trace(
  self : CursorWindowAllocationException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn CursorWindowAllocationException::fill_in_stack_trace(
  self : CursorWindowAllocationException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn CursorWindowAllocationException::stack_trace(
  self : CursorWindowAllocationException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn CursorWindowAllocationException::set_stack_trace(
  self : CursorWindowAllocationException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CursorWindowAllocationException::add_suppressed(
  self : CursorWindowAllocationException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn CursorWindowAllocationException::suppressed(
  self : CursorWindowAllocationException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
