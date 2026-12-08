///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/MalformedInputException>
/// java: java.nio.charset.MalformedInputException
pub struct MalformedInputException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MalformedInputException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MalformedInputException with fn from_jobject(
  obj,
) {
  MalformedInputException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MalformedInputException with fn static_class_name() {
  Some(b"java/nio/charset/MalformedInputException")
}

///|
pub impl Eq for MalformedInputException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MalformedInputException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MalformedInputException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MalformedInputException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MalformedInputException with Eq::{equal, not_equal}

///|
pub extend MalformedInputException with Hash::{hash_combine, hash}

///|
pub extend MalformedInputException with Show::{output, to_string}

///|
pub impl @debug.Debug for MalformedInputException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MalformedInputException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MalformedInputException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMalformedInputException {
  fn as_malformed_input_exception(Self) -> MalformedInputException
}

///|
pub impl IsMalformedInputException for MalformedInputException with fn as_malformed_input_exception(
  self,
) {
  self
}

///|
pub extend MalformedInputException with IsMalformedInputException::{
  as_malformed_input_exception,
}

///|
pub fn MalformedInputException::as_io_exception(
  self : MalformedInputException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn MalformedInputException::as_serializable(
  self : MalformedInputException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsException for MalformedInputException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MalformedInputException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for MalformedInputException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MalformedInputException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for MalformedInputException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MalformedInputException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl IsCharacterCodingException for MalformedInputException with fn as_character_coding_exception(
  self,
) {
  CharacterCodingException::from_jobject(self.0)
}

///|
pub extend MalformedInputException with IsCharacterCodingException::{
  as_character_coding_exception,
}

///|
let m_malformed_input_exception__input_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/MalformedInputException", b"getInputLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/MalformedInputException#getInputLength()>
pub fn MalformedInputException::input_length(
  self : MalformedInputException,
) -> Int32 {
  let value = m_malformed_input_exception__input_length.invoke_i32_0(self.0)
  value
}

///|
let m_malformed_input_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/MalformedInputException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/MalformedInputException#getMessage()>
pub fn MalformedInputException::message(
  self : MalformedInputException,
) -> String? {
  let value = m_malformed_input_exception__message.invoke_string_0(self.0)
  value
}

///|
let m_malformed_input_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/MalformedInputException", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/MalformedInputException#MalformedInputException(int)>
pub fn MalformedInputException::new(
  input_length : Int32,
) -> MalformedInputException {
  let made = m_malformed_input_exception__new.invoke_new_i32(input_length)
  match made {
    Some(obj) => MalformedInputException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MalformedInputException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MalformedInputException::cast(
  obj : T,
) -> MalformedInputException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MalformedInputException::localized_message(
  self : MalformedInputException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MalformedInputException::cause(
  self : MalformedInputException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MalformedInputException::init_cause(
  self : MalformedInputException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MalformedInputException::to_string_(
  self : MalformedInputException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MalformedInputException::print_stack_trace(
  self : MalformedInputException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn MalformedInputException::print_stack_trace_print_stream(
  self : MalformedInputException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn MalformedInputException::print_stack_trace_print_writer(
  self : MalformedInputException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MalformedInputException::fill_in_stack_trace(
  self : MalformedInputException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MalformedInputException::stack_trace(
  self : MalformedInputException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MalformedInputException::set_stack_trace(
  self : MalformedInputException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MalformedInputException::add_suppressed(
  self : MalformedInputException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MalformedInputException::suppressed(
  self : MalformedInputException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
