///|
/// Unchecked exception thrown when a character with an invalid Unicode code point as defined by `Character#isValidCodePoint` is passed to the `Formatter`.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatCodePointException>
/// java: java.util.IllegalFormatCodePointException
pub struct IllegalFormatCodePointException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalFormatCodePointException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalFormatCodePointException with fn from_jobject(
  obj,
) {
  IllegalFormatCodePointException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalFormatCodePointException with fn static_class_name() {
  Some(b"java/util/IllegalFormatCodePointException")
}

///|
pub impl Eq for IllegalFormatCodePointException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalFormatCodePointException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalFormatCodePointException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalFormatCodePointException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalFormatCodePointException with Eq::{equal, not_equal}

///|
pub extend IllegalFormatCodePointException with Hash::{hash_combine, hash}

///|
pub extend IllegalFormatCodePointException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalFormatCodePointException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalFormatCodePointException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalFormatCodePointException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalFormatCodePointException {
  fn as_illegal_format_code_point_exception(Self) -> IllegalFormatCodePointException
}

///|
pub impl IsIllegalFormatCodePointException for IllegalFormatCodePointException with fn as_illegal_format_code_point_exception(
  self,
) {
  self
}

///|
pub extend IllegalFormatCodePointException with IsIllegalFormatCodePointException::{
  as_illegal_format_code_point_exception,
}

///|
pub impl @JavaIo.IsSerializable for IllegalFormatCodePointException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IllegalFormatCodePointException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for IllegalFormatCodePointException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend IllegalFormatCodePointException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for IllegalFormatCodePointException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend IllegalFormatCodePointException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for IllegalFormatCodePointException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IllegalFormatCodePointException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for IllegalFormatCodePointException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend IllegalFormatCodePointException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for IllegalFormatCodePointException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IllegalFormatCodePointException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsIllegalFormatException for IllegalFormatCodePointException with fn as_illegal_format_exception(
  self,
) {
  IllegalFormatException::from_jobject(self.0)
}

///|
pub extend IllegalFormatCodePointException with IsIllegalFormatException::{
  as_illegal_format_exception,
}

///|
let m_illegal_format_code_point_exception__code_point : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatCodePointException", b"getCodePoint", b"()I", false,
)

///|
/// Returns the illegal code point as defined by Character#isValidCodePoint}.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatCodePointException#getCodePoint()>
pub fn IllegalFormatCodePointException::code_point(
  self : IllegalFormatCodePointException,
) -> Int32 {
  let value = m_illegal_format_code_point_exception__code_point.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_illegal_format_code_point_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatCodePointException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatCodePointException#getMessage()>
pub fn IllegalFormatCodePointException::message(
  self : IllegalFormatCodePointException,
) -> String? {
  let value = m_illegal_format_code_point_exception__message.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_illegal_format_code_point_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatCodePointException", b"<init>", b"(I)V", false,
)

///|
/// Constructs an instance of this class with the specified illegal code point as defined by `Character#isValidCodePoint`.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatCodePointException#IllegalFormatCodePointException(int)>
pub fn IllegalFormatCodePointException::new(
  c : Int32,
) -> IllegalFormatCodePointException {
  let made = m_illegal_format_code_point_exception__new.invoke_new_i32(c)
  match made {
    Some(obj) => IllegalFormatCodePointException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalFormatCodePointException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalFormatCodePointException::cast(
  obj : T,
) -> IllegalFormatCodePointException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalFormatCodePointException::localized_message(
  self : IllegalFormatCodePointException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalFormatCodePointException::cause(
  self : IllegalFormatCodePointException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalFormatCodePointException::init_cause(
  self : IllegalFormatCodePointException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalFormatCodePointException::to_string_(
  self : IllegalFormatCodePointException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalFormatCodePointException::print_stack_trace(
  self : IllegalFormatCodePointException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalFormatCodePointException::fill_in_stack_trace(
  self : IllegalFormatCodePointException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalFormatCodePointException::stack_trace(
  self : IllegalFormatCodePointException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalFormatCodePointException::set_stack_trace(
  self : IllegalFormatCodePointException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalFormatCodePointException::add_suppressed(
  self : IllegalFormatCodePointException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalFormatCodePointException::suppressed(
  self : IllegalFormatCodePointException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
