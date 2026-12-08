///|
/// Docs: <https://developer.android.com/reference/java/io/CharConversionException>
/// java: java.io.CharConversionException
pub struct CharConversionException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CharConversionException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CharConversionException with fn from_jobject(
  obj,
) {
  CharConversionException(obj)
}

///|
pub impl @JniRuntime.JavaObject for CharConversionException with fn static_class_name() {
  Some(b"java/io/CharConversionException")
}

///|
pub impl Eq for CharConversionException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CharConversionException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CharConversionException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CharConversionException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CharConversionException with Eq::{equal, not_equal}

///|
pub extend CharConversionException with Hash::{hash_combine, hash}

///|
pub extend CharConversionException with Show::{output, to_string}

///|
pub impl @debug.Debug for CharConversionException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CharConversionException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CharConversionException with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharConversionException {
  fn as_char_conversion_exception(Self) -> CharConversionException
}

///|
pub impl IsCharConversionException for CharConversionException with fn as_char_conversion_exception(
  self,
) {
  self
}

///|
pub extend CharConversionException with IsCharConversionException::{
  as_char_conversion_exception,
}

///|
pub impl IsIOException for CharConversionException with fn as_io_exception(self) {
  IOException::from_jobject(self.0)
}

///|
pub extend CharConversionException with IsIOException::{as_io_exception}

///|
pub impl IsSerializable for CharConversionException with fn as_serializable(
  self,
) {
  Serializable::from_jobject(self.0)
}

///|
pub extend CharConversionException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for CharConversionException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend CharConversionException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for CharConversionException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CharConversionException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for CharConversionException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend CharConversionException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_char_conversion_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharConversionException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharConversionException#CharConversionException()>
pub fn CharConversionException::new() -> CharConversionException {
  let made = m_char_conversion_exception__new.invoke_new_0()
  match made {
    Some(obj) => CharConversionException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharConversionException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_char_conversion_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharConversionException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharConversionException#CharConversionException(java.lang.String)>
pub fn CharConversionException::new_string(
  s : String,
) -> CharConversionException {
  let args = m_char_conversion_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_char_conversion_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_char_conversion_exception__new_string.release_args()
  match made {
    Some(obj) => CharConversionException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharConversionException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CharConversionException::cast(
  obj : T,
) -> CharConversionException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn CharConversionException::message(
  self : CharConversionException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn CharConversionException::localized_message(
  self : CharConversionException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn CharConversionException::cause(
  self : CharConversionException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CharConversionException::init_cause(
  self : CharConversionException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn CharConversionException::to_string_(
  self : CharConversionException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn CharConversionException::print_stack_trace(
  self : CharConversionException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn CharConversionException::fill_in_stack_trace(
  self : CharConversionException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn CharConversionException::stack_trace(
  self : CharConversionException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn CharConversionException::set_stack_trace(
  self : CharConversionException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CharConversionException::add_suppressed(
  self : CharConversionException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn CharConversionException::suppressed(
  self : CharConversionException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
