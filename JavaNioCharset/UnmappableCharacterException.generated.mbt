///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/UnmappableCharacterException>
/// java: java.nio.charset.UnmappableCharacterException
pub struct UnmappableCharacterException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnmappableCharacterException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnmappableCharacterException with fn from_jobject(
  obj,
) {
  UnmappableCharacterException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnmappableCharacterException with fn static_class_name() {
  Some(b"java/nio/charset/UnmappableCharacterException")
}

///|
pub impl Eq for UnmappableCharacterException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnmappableCharacterException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnmappableCharacterException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnmappableCharacterException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnmappableCharacterException with Eq::{equal, not_equal}

///|
pub extend UnmappableCharacterException with Hash::{hash_combine, hash}

///|
pub extend UnmappableCharacterException with Show::{output, to_string}

///|
pub impl @debug.Debug for UnmappableCharacterException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnmappableCharacterException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnmappableCharacterException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnmappableCharacterException {
  fn as_unmappable_character_exception(Self) -> UnmappableCharacterException
}

///|
pub impl IsUnmappableCharacterException for UnmappableCharacterException with fn as_unmappable_character_exception(
  self,
) {
  self
}

///|
pub extend UnmappableCharacterException with IsUnmappableCharacterException::{
  as_unmappable_character_exception,
}

///|
pub fn UnmappableCharacterException::as_io_exception(
  self : UnmappableCharacterException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn UnmappableCharacterException::as_serializable(
  self : UnmappableCharacterException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl @JavaLang.IsException for UnmappableCharacterException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend UnmappableCharacterException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for UnmappableCharacterException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnmappableCharacterException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for UnmappableCharacterException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend UnmappableCharacterException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsCharacterCodingException for UnmappableCharacterException with fn as_character_coding_exception(
  self,
) {
  CharacterCodingException::from_jobject(self.0)
}

///|
pub extend UnmappableCharacterException with IsCharacterCodingException::{
  as_character_coding_exception,
}

///|
let m_unmappable_character_exception__input_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/UnmappableCharacterException", b"getInputLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/UnmappableCharacterException#getInputLength()>
pub fn UnmappableCharacterException::input_length(
  self : UnmappableCharacterException,
) -> Int32 {
  let value = m_unmappable_character_exception__input_length.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_unmappable_character_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/UnmappableCharacterException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/UnmappableCharacterException#getMessage()>
pub fn UnmappableCharacterException::message(
  self : UnmappableCharacterException,
) -> String? {
  let value = m_unmappable_character_exception__message.invoke_string_0(self.0)
  value
}

///|
let m_unmappable_character_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/charset/UnmappableCharacterException", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/charset/UnmappableCharacterException#UnmappableCharacterException(int)>
pub fn UnmappableCharacterException::new(
  input_length : Int32,
) -> UnmappableCharacterException {
  let made = m_unmappable_character_exception__new.invoke_new_i32(input_length)
  match made {
    Some(obj) => UnmappableCharacterException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnmappableCharacterException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnmappableCharacterException::cast(
  obj : T,
) -> UnmappableCharacterException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UnmappableCharacterException::localized_message(
  self : UnmappableCharacterException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UnmappableCharacterException::cause(
  self : UnmappableCharacterException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UnmappableCharacterException::init_cause(
  self : UnmappableCharacterException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UnmappableCharacterException::to_string_(
  self : UnmappableCharacterException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UnmappableCharacterException::print_stack_trace(
  self : UnmappableCharacterException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn UnmappableCharacterException::print_stack_trace_print_stream(
  self : UnmappableCharacterException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn UnmappableCharacterException::print_stack_trace_print_writer(
  self : UnmappableCharacterException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UnmappableCharacterException::fill_in_stack_trace(
  self : UnmappableCharacterException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UnmappableCharacterException::stack_trace(
  self : UnmappableCharacterException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UnmappableCharacterException::set_stack_trace(
  self : UnmappableCharacterException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UnmappableCharacterException::add_suppressed(
  self : UnmappableCharacterException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UnmappableCharacterException::suppressed(
  self : UnmappableCharacterException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
