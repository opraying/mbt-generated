///|
/// Exception thrown when a `Parcelable` is malformed or otherwise invalid.
/// Docs: <https://developer.android.com/reference/android/os/BadParcelableException>
/// java: android.os.BadParcelableException
pub struct BadParcelableException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BadParcelableException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BadParcelableException with fn from_jobject(
  obj,
) {
  BadParcelableException(obj)
}

///|
pub impl @JniRuntime.JavaObject for BadParcelableException with fn static_class_name() {
  Some(b"android/os/BadParcelableException")
}

///|
pub impl Eq for BadParcelableException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BadParcelableException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BadParcelableException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BadParcelableException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BadParcelableException with Eq::{equal, not_equal}

///|
pub extend BadParcelableException with Hash::{hash_combine, hash}

///|
pub extend BadParcelableException with Show::{output, to_string}

///|
pub impl @debug.Debug for BadParcelableException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BadParcelableException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BadParcelableException with @debug.Debug::{to_repr}

///|
pub(open) trait IsBadParcelableException {
  fn as_bad_parcelable_exception(Self) -> BadParcelableException
}

///|
pub impl IsBadParcelableException for BadParcelableException with fn as_bad_parcelable_exception(
  self,
) {
  self
}

///|
pub extend BadParcelableException with IsBadParcelableException::{
  as_bad_parcelable_exception,
}

///|
pub impl @AndroidUtil.IsAndroidRuntimeException for BadParcelableException with fn as_android_runtime_exception(
  self,
) {
  @AndroidUtil.AndroidRuntimeException::from_jobject(self.0)
}

///|
pub extend BadParcelableException with @AndroidUtil.IsAndroidRuntimeException::{
  as_android_runtime_exception,
}

///|
pub impl @JavaIo.IsSerializable for BadParcelableException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend BadParcelableException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for BadParcelableException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend BadParcelableException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for BadParcelableException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BadParcelableException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for BadParcelableException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend BadParcelableException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for BadParcelableException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend BadParcelableException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_bad_parcelable_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BadParcelableException", b"<init>", b"(Ljava/lang/Exception;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/BadParcelableException#BadParcelableException(java.lang.Exception)>
pub fn[T : @JavaLang.IsException] BadParcelableException::new(
  cause : T,
) -> BadParcelableException {
  let made = m_bad_parcelable_exception__new.invoke_new_obj(
    cause.as_exception().as_jobject(),
  )
  match made {
    Some(obj) => BadParcelableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BadParcelableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_bad_parcelable_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BadParcelableException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/BadParcelableException#BadParcelableException(java.lang.String)>
pub fn BadParcelableException::new_string(
  msg : String,
) -> BadParcelableException {
  let args = m_bad_parcelable_exception__new_string.borrow_args(1)
  args.set_string(0, msg)
  let made = m_bad_parcelable_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_bad_parcelable_exception__new_string.release_args()
  match made {
    Some(obj) => BadParcelableException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BadParcelableException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BadParcelableException::cast(
  obj : T,
) -> BadParcelableException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn BadParcelableException::message(
  self : BadParcelableException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn BadParcelableException::localized_message(
  self : BadParcelableException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn BadParcelableException::cause(
  self : BadParcelableException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BadParcelableException::init_cause(
  self : BadParcelableException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn BadParcelableException::to_string_(
  self : BadParcelableException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn BadParcelableException::print_stack_trace(
  self : BadParcelableException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn BadParcelableException::fill_in_stack_trace(
  self : BadParcelableException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn BadParcelableException::stack_trace(
  self : BadParcelableException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn BadParcelableException::set_stack_trace(
  self : BadParcelableException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] BadParcelableException::add_suppressed(
  self : BadParcelableException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn BadParcelableException::suppressed(
  self : BadParcelableException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
