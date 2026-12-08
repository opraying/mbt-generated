///|
/// Unchecked exception thrown when the precision is a negative value other than `-1`, the conversion does not support a precision, or the value is otherwise unsupported.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatPrecisionException>
/// java: java.util.IllegalFormatPrecisionException
pub struct IllegalFormatPrecisionException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalFormatPrecisionException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalFormatPrecisionException with fn from_jobject(
  obj,
) {
  IllegalFormatPrecisionException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalFormatPrecisionException with fn static_class_name() {
  Some(b"java/util/IllegalFormatPrecisionException")
}

///|
pub impl Eq for IllegalFormatPrecisionException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalFormatPrecisionException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalFormatPrecisionException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalFormatPrecisionException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalFormatPrecisionException with Eq::{equal, not_equal}

///|
pub extend IllegalFormatPrecisionException with Hash::{hash_combine, hash}

///|
pub extend IllegalFormatPrecisionException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalFormatPrecisionException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalFormatPrecisionException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalFormatPrecisionException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalFormatPrecisionException {
  fn as_illegal_format_precision_exception(Self) -> IllegalFormatPrecisionException
}

///|
pub impl IsIllegalFormatPrecisionException for IllegalFormatPrecisionException with fn as_illegal_format_precision_exception(
  self,
) {
  self
}

///|
pub extend IllegalFormatPrecisionException with IsIllegalFormatPrecisionException::{
  as_illegal_format_precision_exception,
}

///|
pub impl @JavaIo.IsSerializable for IllegalFormatPrecisionException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IllegalFormatPrecisionException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for IllegalFormatPrecisionException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend IllegalFormatPrecisionException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for IllegalFormatPrecisionException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend IllegalFormatPrecisionException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for IllegalFormatPrecisionException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IllegalFormatPrecisionException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for IllegalFormatPrecisionException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend IllegalFormatPrecisionException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for IllegalFormatPrecisionException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IllegalFormatPrecisionException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsIllegalFormatException for IllegalFormatPrecisionException with fn as_illegal_format_exception(
  self,
) {
  IllegalFormatException::from_jobject(self.0)
}

///|
pub extend IllegalFormatPrecisionException with IsIllegalFormatException::{
  as_illegal_format_exception,
}

///|
let m_illegal_format_precision_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatPrecisionException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatPrecisionException#getMessage()>
pub fn IllegalFormatPrecisionException::message(
  self : IllegalFormatPrecisionException,
) -> String? {
  let value = m_illegal_format_precision_exception__message.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_illegal_format_precision_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatPrecisionException", b"<init>", b"(I)V", false,
)

///|
/// Constructs an instance of this class with the specified precision.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatPrecisionException#IllegalFormatPrecisionException(int)>
pub fn IllegalFormatPrecisionException::new(
  p : Int32,
) -> IllegalFormatPrecisionException {
  let made = m_illegal_format_precision_exception__new.invoke_new_i32(p)
  match made {
    Some(obj) => IllegalFormatPrecisionException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalFormatPrecisionException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_illegal_format_precision_exception__precision : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatPrecisionException", b"getPrecision", b"()I", false,
)

///|
/// Returns the precision.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatPrecisionException#getPrecision()>
pub fn IllegalFormatPrecisionException::precision(
  self : IllegalFormatPrecisionException,
) -> Int32 {
  let value = m_illegal_format_precision_exception__precision.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalFormatPrecisionException::cast(
  obj : T,
) -> IllegalFormatPrecisionException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalFormatPrecisionException::localized_message(
  self : IllegalFormatPrecisionException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalFormatPrecisionException::cause(
  self : IllegalFormatPrecisionException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalFormatPrecisionException::init_cause(
  self : IllegalFormatPrecisionException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalFormatPrecisionException::to_string_(
  self : IllegalFormatPrecisionException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalFormatPrecisionException::print_stack_trace(
  self : IllegalFormatPrecisionException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalFormatPrecisionException::fill_in_stack_trace(
  self : IllegalFormatPrecisionException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalFormatPrecisionException::stack_trace(
  self : IllegalFormatPrecisionException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalFormatPrecisionException::set_stack_trace(
  self : IllegalFormatPrecisionException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalFormatPrecisionException::add_suppressed(
  self : IllegalFormatPrecisionException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalFormatPrecisionException::suppressed(
  self : IllegalFormatPrecisionException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
