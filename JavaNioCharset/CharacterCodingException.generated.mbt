///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharacterCodingException>
/// java: java.nio.charset.CharacterCodingException
pub struct CharacterCodingException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CharacterCodingException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CharacterCodingException with fn from_jobject(
  obj,
) {
  CharacterCodingException(obj)
}

///|
pub impl @JniRuntime.JavaObject for CharacterCodingException with fn static_class_name() {
  Some(b"java/nio/charset/CharacterCodingException")
}

///|
pub impl Eq for CharacterCodingException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CharacterCodingException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CharacterCodingException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CharacterCodingException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CharacterCodingException with Eq::{equal, not_equal}

///|
pub extend CharacterCodingException with Hash::{hash_combine, hash}

///|
pub extend CharacterCodingException with Show::{output, to_string}

///|
pub impl @debug.Debug for CharacterCodingException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CharacterCodingException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CharacterCodingException with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharacterCodingException {
  fn as_character_coding_exception(Self) -> CharacterCodingException
}

///|
pub impl IsCharacterCodingException for CharacterCodingException with fn as_character_coding_exception(
  self,
) {
  self
}

///|
pub extend CharacterCodingException with IsCharacterCodingException::{
  as_character_coding_exception,
}

///|
pub fn CharacterCodingException::as_io_exception(
  self : CharacterCodingException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn CharacterCodingException::as_serializable(
  self : CharacterCodingException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsException for CharacterCodingException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend CharacterCodingException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for CharacterCodingException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CharacterCodingException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for CharacterCodingException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend CharacterCodingException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_character_coding_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/CharacterCodingException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/CharacterCodingException#CharacterCodingException()>
pub fn CharacterCodingException::new() -> CharacterCodingException {
  let made = m_character_coding_exception__new.invoke_new_0()
  match made {
    Some(obj) => CharacterCodingException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharacterCodingException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CharacterCodingException::cast(
  obj : T,
) -> CharacterCodingException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn CharacterCodingException::message(
  self : CharacterCodingException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn CharacterCodingException::localized_message(
  self : CharacterCodingException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn CharacterCodingException::cause(
  self : CharacterCodingException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CharacterCodingException::init_cause(
  self : CharacterCodingException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn CharacterCodingException::to_string_(
  self : CharacterCodingException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn CharacterCodingException::print_stack_trace(
  self : CharacterCodingException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn CharacterCodingException::print_stack_trace_print_stream(
  self : CharacterCodingException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn CharacterCodingException::print_stack_trace_print_writer(
  self : CharacterCodingException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn CharacterCodingException::fill_in_stack_trace(
  self : CharacterCodingException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn CharacterCodingException::stack_trace(
  self : CharacterCodingException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn CharacterCodingException::set_stack_trace(
  self : CharacterCodingException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CharacterCodingException::add_suppressed(
  self : CharacterCodingException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn CharacterCodingException::suppressed(
  self : CharacterCodingException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
