///|
/// Base class for all unchecked exceptions thrown by the Android frameworks.
/// Docs: <https://developer.android.com/reference/android/util/AndroidRuntimeException>
/// java: android.util.AndroidRuntimeException
pub struct AndroidRuntimeException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AndroidRuntimeException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AndroidRuntimeException with fn from_jobject(
  obj,
) {
  AndroidRuntimeException(obj)
}

///|
pub impl @JniRuntime.JavaObject for AndroidRuntimeException with fn static_class_name() {
  Some(b"android/util/AndroidRuntimeException")
}

///|
pub impl Eq for AndroidRuntimeException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AndroidRuntimeException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AndroidRuntimeException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AndroidRuntimeException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AndroidRuntimeException with Eq::{equal, not_equal}

///|
pub extend AndroidRuntimeException with Hash::{hash_combine, hash}

///|
pub extend AndroidRuntimeException with Show::{output, to_string}

///|
pub impl @debug.Debug for AndroidRuntimeException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AndroidRuntimeException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AndroidRuntimeException with @debug.Debug::{to_repr}

///|
pub(open) trait IsAndroidRuntimeException {
  fn as_android_runtime_exception(Self) -> AndroidRuntimeException
}

///|
pub impl IsAndroidRuntimeException for AndroidRuntimeException with fn as_android_runtime_exception(
  self,
) {
  self
}

///|
pub extend AndroidRuntimeException with IsAndroidRuntimeException::{
  as_android_runtime_exception,
}

///|
pub impl @JavaIo.IsSerializable for AndroidRuntimeException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend AndroidRuntimeException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for AndroidRuntimeException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend AndroidRuntimeException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for AndroidRuntimeException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AndroidRuntimeException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for AndroidRuntimeException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend AndroidRuntimeException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for AndroidRuntimeException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend AndroidRuntimeException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_android_runtime_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AndroidRuntimeException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/AndroidRuntimeException#AndroidRuntimeException()>
pub fn AndroidRuntimeException::new() -> AndroidRuntimeException {
  let made = m_android_runtime_exception__new.invoke_new_0()
  match made {
    Some(obj) => AndroidRuntimeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AndroidRuntimeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_android_runtime_exception__new_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AndroidRuntimeException", b"<init>", b"(Ljava/lang/Exception;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/AndroidRuntimeException#AndroidRuntimeException(java.lang.Exception)>
pub fn[T : @JavaLang.IsException] AndroidRuntimeException::new_exception(
  cause : T,
) -> AndroidRuntimeException {
  let made = m_android_runtime_exception__new_exception.invoke_new_obj(
    cause.as_exception().as_jobject(),
  )
  match made {
    Some(obj) => AndroidRuntimeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AndroidRuntimeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_android_runtime_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AndroidRuntimeException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/AndroidRuntimeException#AndroidRuntimeException(java.lang.String)>
pub fn AndroidRuntimeException::new_string(
  name : String,
) -> AndroidRuntimeException {
  let args = m_android_runtime_exception__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_android_runtime_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_android_runtime_exception__new_string.release_args()
  match made {
    Some(obj) => AndroidRuntimeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AndroidRuntimeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_android_runtime_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/AndroidRuntimeException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/AndroidRuntimeException#AndroidRuntimeException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] AndroidRuntimeException::new_string_throwable(
  name : String,
  cause : T,
) -> AndroidRuntimeException {
  let args = m_android_runtime_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, name)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_android_runtime_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_android_runtime_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AndroidRuntimeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AndroidRuntimeException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AndroidRuntimeException::cast(
  obj : T,
) -> AndroidRuntimeException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn AndroidRuntimeException::message(
  self : AndroidRuntimeException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn AndroidRuntimeException::localized_message(
  self : AndroidRuntimeException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn AndroidRuntimeException::cause(
  self : AndroidRuntimeException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] AndroidRuntimeException::init_cause(
  self : AndroidRuntimeException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn AndroidRuntimeException::to_string_(
  self : AndroidRuntimeException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn AndroidRuntimeException::print_stack_trace(
  self : AndroidRuntimeException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn AndroidRuntimeException::fill_in_stack_trace(
  self : AndroidRuntimeException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn AndroidRuntimeException::stack_trace(
  self : AndroidRuntimeException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn AndroidRuntimeException::set_stack_trace(
  self : AndroidRuntimeException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] AndroidRuntimeException::add_suppressed(
  self : AndroidRuntimeException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn AndroidRuntimeException::suppressed(
  self : AndroidRuntimeException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
