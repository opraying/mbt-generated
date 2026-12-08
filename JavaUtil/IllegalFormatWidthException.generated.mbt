///|
/// Unchecked exception thrown when the format width is a negative value other than `-1` or is otherwise unsupported.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatWidthException>
/// java: java.util.IllegalFormatWidthException
pub struct IllegalFormatWidthException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalFormatWidthException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalFormatWidthException with fn from_jobject(
  obj,
) {
  IllegalFormatWidthException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalFormatWidthException with fn static_class_name() {
  Some(b"java/util/IllegalFormatWidthException")
}

///|
pub impl Eq for IllegalFormatWidthException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalFormatWidthException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalFormatWidthException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalFormatWidthException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalFormatWidthException with Eq::{equal, not_equal}

///|
pub extend IllegalFormatWidthException with Hash::{hash_combine, hash}

///|
pub extend IllegalFormatWidthException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalFormatWidthException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalFormatWidthException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalFormatWidthException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalFormatWidthException {
  fn as_illegal_format_width_exception(Self) -> IllegalFormatWidthException
}

///|
pub impl IsIllegalFormatWidthException for IllegalFormatWidthException with fn as_illegal_format_width_exception(
  self,
) {
  self
}

///|
pub extend IllegalFormatWidthException with IsIllegalFormatWidthException::{
  as_illegal_format_width_exception,
}

///|
pub impl @JavaIo.IsSerializable for IllegalFormatWidthException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IllegalFormatWidthException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for IllegalFormatWidthException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend IllegalFormatWidthException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for IllegalFormatWidthException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend IllegalFormatWidthException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for IllegalFormatWidthException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IllegalFormatWidthException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for IllegalFormatWidthException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend IllegalFormatWidthException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for IllegalFormatWidthException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IllegalFormatWidthException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsIllegalFormatException for IllegalFormatWidthException with fn as_illegal_format_exception(
  self,
) {
  IllegalFormatException::from_jobject(self.0)
}

///|
pub extend IllegalFormatWidthException with IsIllegalFormatException::{
  as_illegal_format_exception,
}

///|
let m_illegal_format_width_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatWidthException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatWidthException#getMessage()>
pub fn IllegalFormatWidthException::message(
  self : IllegalFormatWidthException,
) -> String? {
  let value = m_illegal_format_width_exception__message.invoke_string_0(self.0)
  value
}

///|
let m_illegal_format_width_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatWidthException", b"<init>", b"(I)V", false,
)

///|
/// Constructs an instance of this class with the specified width.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatWidthException#IllegalFormatWidthException(int)>
pub fn IllegalFormatWidthException::new(
  w : Int32,
) -> IllegalFormatWidthException {
  let made = m_illegal_format_width_exception__new.invoke_new_i32(w)
  match made {
    Some(obj) => IllegalFormatWidthException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalFormatWidthException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illegal_format_width_exception__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatWidthException", b"getWidth", b"()I", false,
)

///|
/// Returns the width. If the width is not representable by an `int`, then returns `Integer.MIN_VALUE`.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatWidthException#getWidth()>
pub fn IllegalFormatWidthException::width(
  self : IllegalFormatWidthException,
) -> Int32 {
  let value = m_illegal_format_width_exception__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalFormatWidthException::cast(
  obj : T,
) -> IllegalFormatWidthException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalFormatWidthException::localized_message(
  self : IllegalFormatWidthException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalFormatWidthException::cause(
  self : IllegalFormatWidthException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalFormatWidthException::init_cause(
  self : IllegalFormatWidthException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalFormatWidthException::to_string_(
  self : IllegalFormatWidthException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalFormatWidthException::print_stack_trace(
  self : IllegalFormatWidthException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalFormatWidthException::fill_in_stack_trace(
  self : IllegalFormatWidthException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalFormatWidthException::stack_trace(
  self : IllegalFormatWidthException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalFormatWidthException::set_stack_trace(
  self : IllegalFormatWidthException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalFormatWidthException::add_suppressed(
  self : IllegalFormatWidthException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalFormatWidthException::suppressed(
  self : IllegalFormatWidthException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
