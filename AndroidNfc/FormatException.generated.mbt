///|
/// Docs: <https://developer.android.com/reference/android/nfc/FormatException>
/// java: android.nfc.FormatException
pub struct FormatException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FormatException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FormatException with fn from_jobject(obj) {
  FormatException(obj)
}

///|
pub impl @JniRuntime.JavaObject for FormatException with fn static_class_name() {
  Some(b"android/nfc/FormatException")
}

///|
pub impl Eq for FormatException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FormatException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FormatException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FormatException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FormatException with Eq::{equal, not_equal}

///|
pub extend FormatException with Hash::{hash_combine, hash}

///|
pub extend FormatException with Show::{output, to_string}

///|
pub impl @debug.Debug for FormatException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FormatException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FormatException with @debug.Debug::{to_repr}

///|
pub(open) trait IsFormatException {
  fn as_format_exception(Self) -> FormatException
}

///|
pub impl IsFormatException for FormatException with fn as_format_exception(self) {
  self
}

///|
pub extend FormatException with IsFormatException::{as_format_exception}

///|
pub impl @JavaIo.IsSerializable for FormatException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend FormatException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for FormatException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend FormatException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for FormatException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FormatException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for FormatException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend FormatException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_format_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/FormatException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/FormatException#FormatException()>
pub fn FormatException::new() -> FormatException {
  let made = m_format_exception__new.invoke_new_0()
  match made {
    Some(obj) => FormatException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FormatException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_format_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/FormatException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/FormatException#FormatException(java.lang.String)>
pub fn FormatException::new_string(message : String) -> FormatException {
  let args = m_format_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_format_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_format_exception__new_string.release_args()
  match made {
    Some(obj) => FormatException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FormatException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_format_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/FormatException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/FormatException#FormatException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FormatException::new_string_throwable(
  message : String,
  e : T,
) -> FormatException {
  let args = m_format_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = e.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_format_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_format_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => FormatException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FormatException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FormatException::cast(
  obj : T,
) -> FormatException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn FormatException::message(self : FormatException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn FormatException::localized_message(self : FormatException) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn FormatException::cause(self : FormatException) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FormatException::init_cause(
  self : FormatException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn FormatException::to_string_(self : FormatException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn FormatException::print_stack_trace(self : FormatException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn FormatException::fill_in_stack_trace(
  self : FormatException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn FormatException::stack_trace(
  self : FormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn FormatException::set_stack_trace(
  self : FormatException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FormatException::add_suppressed(
  self : FormatException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn FormatException::suppressed(
  self : FormatException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
