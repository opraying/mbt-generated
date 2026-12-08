///|
/// The contents of a Parcel (usually during unmarshalling) does not contain the expected data.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFormatException>
/// java: android.os.ParcelFormatException
pub struct ParcelFormatException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParcelFormatException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParcelFormatException with fn from_jobject(
  obj,
) {
  ParcelFormatException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParcelFormatException with fn static_class_name() {
  Some(b"android/os/ParcelFormatException")
}

///|
pub impl Eq for ParcelFormatException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ParcelFormatException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParcelFormatException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelFormatException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelFormatException with Eq::{equal, not_equal}

///|
pub extend ParcelFormatException with Hash::{hash_combine, hash}

///|
pub extend ParcelFormatException with Show::{output, to_string}

///|
pub impl @debug.Debug for ParcelFormatException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ParcelFormatException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParcelFormatException with @debug.Debug::{to_repr}

///|
pub(open) trait IsParcelFormatException {
  fn as_parcel_format_exception(Self) -> ParcelFormatException
}

///|
pub impl IsParcelFormatException for ParcelFormatException with fn as_parcel_format_exception(
  self,
) {
  self
}

///|
pub extend ParcelFormatException with IsParcelFormatException::{
  as_parcel_format_exception,
}

///|
pub impl @JavaIo.IsSerializable for ParcelFormatException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ParcelFormatException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for ParcelFormatException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ParcelFormatException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for ParcelFormatException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelFormatException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ParcelFormatException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ParcelFormatException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ParcelFormatException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ParcelFormatException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_parcel_format_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFormatException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFormatException#ParcelFormatException()>
pub fn ParcelFormatException::new() -> ParcelFormatException {
  let made = m_parcel_format_exception__new.invoke_new_0()
  match made {
    Some(obj) => ParcelFormatException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ParcelFormatException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_parcel_format_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFormatException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFormatException#ParcelFormatException(java.lang.String)>
pub fn ParcelFormatException::new_string(
  reason : String,
) -> ParcelFormatException {
  let args = m_parcel_format_exception__new_string.borrow_args(1)
  args.set_string(0, reason)
  let made = m_parcel_format_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_parcel_format_exception__new_string.release_args()
  match made {
    Some(obj) => ParcelFormatException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ParcelFormatException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ParcelFormatException::cast(
  obj : T,
) -> ParcelFormatException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ParcelFormatException::message(self : ParcelFormatException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ParcelFormatException::localized_message(
  self : ParcelFormatException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ParcelFormatException::cause(
  self : ParcelFormatException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ParcelFormatException::init_cause(
  self : ParcelFormatException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ParcelFormatException::to_string_(
  self : ParcelFormatException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ParcelFormatException::print_stack_trace(
  self : ParcelFormatException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ParcelFormatException::fill_in_stack_trace(
  self : ParcelFormatException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ParcelFormatException::stack_trace(
  self : ParcelFormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ParcelFormatException::set_stack_trace(
  self : ParcelFormatException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ParcelFormatException::add_suppressed(
  self : ParcelFormatException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ParcelFormatException::suppressed(
  self : ParcelFormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
