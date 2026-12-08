///|
/// Thrown when code requests a `Property` on a class that does not expose the appropriate method or field.
/// Docs: <https://developer.android.com/reference/android/util/NoSuchPropertyException>
/// java: android.util.NoSuchPropertyException
pub struct NoSuchPropertyException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoSuchPropertyException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoSuchPropertyException with fn from_jobject(
  obj,
) {
  NoSuchPropertyException(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoSuchPropertyException with fn static_class_name() {
  Some(b"android/util/NoSuchPropertyException")
}

///|
pub impl Eq for NoSuchPropertyException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoSuchPropertyException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoSuchPropertyException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoSuchPropertyException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoSuchPropertyException with Eq::{equal, not_equal}

///|
pub extend NoSuchPropertyException with Hash::{hash_combine, hash}

///|
pub extend NoSuchPropertyException with Show::{output, to_string}

///|
pub impl @debug.Debug for NoSuchPropertyException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoSuchPropertyException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoSuchPropertyException with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoSuchPropertyException {
  fn as_no_such_property_exception(Self) -> NoSuchPropertyException
}

///|
pub impl IsNoSuchPropertyException for NoSuchPropertyException with fn as_no_such_property_exception(
  self,
) {
  self
}

///|
pub extend NoSuchPropertyException with IsNoSuchPropertyException::{
  as_no_such_property_exception,
}

///|
pub impl @JavaIo.IsSerializable for NoSuchPropertyException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NoSuchPropertyException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for NoSuchPropertyException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend NoSuchPropertyException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for NoSuchPropertyException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NoSuchPropertyException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for NoSuchPropertyException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend NoSuchPropertyException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for NoSuchPropertyException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend NoSuchPropertyException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_no_such_property_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/NoSuchPropertyException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/NoSuchPropertyException#NoSuchPropertyException(java.lang.String)>
pub fn NoSuchPropertyException::new(s : String) -> NoSuchPropertyException {
  let args = m_no_such_property_exception__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_no_such_property_exception__new.invoke_new(args)
  args.drop_locals()
  m_no_such_property_exception__new.release_args()
  match made {
    Some(obj) => NoSuchPropertyException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchPropertyException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NoSuchPropertyException::cast(
  obj : T,
) -> NoSuchPropertyException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn NoSuchPropertyException::message(
  self : NoSuchPropertyException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn NoSuchPropertyException::localized_message(
  self : NoSuchPropertyException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn NoSuchPropertyException::cause(
  self : NoSuchPropertyException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NoSuchPropertyException::init_cause(
  self : NoSuchPropertyException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn NoSuchPropertyException::to_string_(
  self : NoSuchPropertyException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn NoSuchPropertyException::print_stack_trace(
  self : NoSuchPropertyException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn NoSuchPropertyException::fill_in_stack_trace(
  self : NoSuchPropertyException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn NoSuchPropertyException::stack_trace(
  self : NoSuchPropertyException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn NoSuchPropertyException::set_stack_trace(
  self : NoSuchPropertyException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NoSuchPropertyException::add_suppressed(
  self : NoSuchPropertyException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn NoSuchPropertyException::suppressed(
  self : NoSuchPropertyException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
