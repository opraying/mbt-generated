///|
/// This exception is thrown when a call to `Context#startActivity` or one of its variants fails because an Activity can not be found to execute the given Intent.
/// Docs: <https://developer.android.com/reference/android/content/ActivityNotFoundException>
/// java: android.content.ActivityNotFoundException
pub struct ActivityNotFoundException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityNotFoundException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityNotFoundException with fn from_jobject(
  obj,
) {
  ActivityNotFoundException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityNotFoundException with fn static_class_name() {
  Some(b"android/content/ActivityNotFoundException")
}

///|
pub impl Eq for ActivityNotFoundException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityNotFoundException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityNotFoundException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityNotFoundException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityNotFoundException with Eq::{equal, not_equal}

///|
pub extend ActivityNotFoundException with Hash::{hash_combine, hash}

///|
pub extend ActivityNotFoundException with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityNotFoundException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityNotFoundException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityNotFoundException with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityNotFoundException {
  fn as_activity_not_found_exception(Self) -> ActivityNotFoundException
}

///|
pub impl IsActivityNotFoundException for ActivityNotFoundException with fn as_activity_not_found_exception(
  self,
) {
  self
}

///|
pub extend ActivityNotFoundException with IsActivityNotFoundException::{
  as_activity_not_found_exception,
}

///|
pub impl @JavaIo.IsSerializable for ActivityNotFoundException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ActivityNotFoundException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ActivityNotFoundException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ActivityNotFoundException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for ActivityNotFoundException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityNotFoundException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ActivityNotFoundException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ActivityNotFoundException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ActivityNotFoundException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ActivityNotFoundException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_activity_not_found_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ActivityNotFoundException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ActivityNotFoundException#ActivityNotFoundException()>
pub fn ActivityNotFoundException::new() -> ActivityNotFoundException {
  let made = m_activity_not_found_exception__new.invoke_new_0()
  match made {
    Some(obj) => ActivityNotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityNotFoundException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_activity_not_found_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/ActivityNotFoundException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/ActivityNotFoundException#ActivityNotFoundException(java.lang.String)>
pub fn ActivityNotFoundException::new_string(
  name : String,
) -> ActivityNotFoundException {
  let args = m_activity_not_found_exception__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_activity_not_found_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_activity_not_found_exception__new_string.release_args()
  match made {
    Some(obj) => ActivityNotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityNotFoundException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityNotFoundException::cast(
  obj : T,
) -> ActivityNotFoundException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ActivityNotFoundException::message(
  self : ActivityNotFoundException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ActivityNotFoundException::localized_message(
  self : ActivityNotFoundException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ActivityNotFoundException::cause(
  self : ActivityNotFoundException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ActivityNotFoundException::init_cause(
  self : ActivityNotFoundException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ActivityNotFoundException::to_string_(
  self : ActivityNotFoundException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ActivityNotFoundException::print_stack_trace(
  self : ActivityNotFoundException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ActivityNotFoundException::fill_in_stack_trace(
  self : ActivityNotFoundException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ActivityNotFoundException::stack_trace(
  self : ActivityNotFoundException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ActivityNotFoundException::set_stack_trace(
  self : ActivityNotFoundException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ActivityNotFoundException::add_suppressed(
  self : ActivityNotFoundException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ActivityNotFoundException::suppressed(
  self : ActivityNotFoundException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
