///|
/// Docs: <https://developer.android.com/reference/android/nfc/TagLostException>
/// java: android.nfc.TagLostException
pub struct TagLostException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TagLostException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TagLostException with fn from_jobject(obj) {
  TagLostException(obj)
}

///|
pub impl @JniRuntime.JavaObject for TagLostException with fn static_class_name() {
  Some(b"android/nfc/TagLostException")
}

///|
pub impl Eq for TagLostException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TagLostException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TagLostException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TagLostException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TagLostException with Eq::{equal, not_equal}

///|
pub extend TagLostException with Hash::{hash_combine, hash}

///|
pub extend TagLostException with Show::{output, to_string}

///|
pub impl @debug.Debug for TagLostException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TagLostException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TagLostException with @debug.Debug::{to_repr}

///|
pub(open) trait IsTagLostException {
  fn as_tag_lost_exception(Self) -> TagLostException
}

///|
pub impl IsTagLostException for TagLostException with fn as_tag_lost_exception(
  self,
) {
  self
}

///|
pub extend TagLostException with IsTagLostException::{as_tag_lost_exception}

///|
pub impl @JavaIo.IsIOException for TagLostException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend TagLostException with @JavaIo.IsIOException::{as_io_exception}

///|
pub impl @JavaIo.IsSerializable for TagLostException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TagLostException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for TagLostException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend TagLostException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for TagLostException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TagLostException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for TagLostException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend TagLostException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_tag_lost_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/TagLostException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/TagLostException#TagLostException()>
pub fn TagLostException::new() -> TagLostException {
  let made = m_tag_lost_exception__new.invoke_new_0()
  match made {
    Some(obj) => TagLostException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TagLostException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_tag_lost_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/nfc/TagLostException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/nfc/TagLostException#TagLostException(java.lang.String)>
pub fn TagLostException::new_string(message : String) -> TagLostException {
  let args = m_tag_lost_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_tag_lost_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_tag_lost_exception__new_string.release_args()
  match made {
    Some(obj) => TagLostException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TagLostException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TagLostException::cast(
  obj : T,
) -> TagLostException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn TagLostException::message(self : TagLostException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn TagLostException::localized_message(self : TagLostException) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn TagLostException::cause(self : TagLostException) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] TagLostException::init_cause(
  self : TagLostException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn TagLostException::to_string_(self : TagLostException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn TagLostException::print_stack_trace(self : TagLostException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn TagLostException::fill_in_stack_trace(
  self : TagLostException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn TagLostException::stack_trace(
  self : TagLostException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn TagLostException::set_stack_trace(
  self : TagLostException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] TagLostException::add_suppressed(
  self : TagLostException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn TagLostException::suppressed(
  self : TagLostException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
