///|
/// Unchecked exception thrown when the format width is required.
/// Docs: <https://developer.android.com/reference/java/util/MissingFormatWidthException>
/// java: java.util.MissingFormatWidthException
pub struct MissingFormatWidthException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MissingFormatWidthException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MissingFormatWidthException with fn from_jobject(
  obj,
) {
  MissingFormatWidthException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MissingFormatWidthException with fn static_class_name() {
  Some(b"java/util/MissingFormatWidthException")
}

///|
pub impl Eq for MissingFormatWidthException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MissingFormatWidthException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MissingFormatWidthException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MissingFormatWidthException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MissingFormatWidthException with Eq::{equal, not_equal}

///|
pub extend MissingFormatWidthException with Hash::{hash_combine, hash}

///|
pub extend MissingFormatWidthException with Show::{output, to_string}

///|
pub impl @debug.Debug for MissingFormatWidthException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MissingFormatWidthException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MissingFormatWidthException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMissingFormatWidthException {
  fn as_missing_format_width_exception(Self) -> MissingFormatWidthException
}

///|
pub impl IsMissingFormatWidthException for MissingFormatWidthException with fn as_missing_format_width_exception(
  self,
) {
  self
}

///|
pub extend MissingFormatWidthException with IsMissingFormatWidthException::{
  as_missing_format_width_exception,
}

///|
pub impl @JavaIo.IsSerializable for MissingFormatWidthException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MissingFormatWidthException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MissingFormatWidthException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MissingFormatWidthException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for MissingFormatWidthException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend MissingFormatWidthException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for MissingFormatWidthException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MissingFormatWidthException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for MissingFormatWidthException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend MissingFormatWidthException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for MissingFormatWidthException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MissingFormatWidthException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsIllegalFormatException for MissingFormatWidthException with fn as_illegal_format_exception(
  self,
) {
  IllegalFormatException::from_jobject(self.0)
}

///|
pub extend MissingFormatWidthException with IsIllegalFormatException::{
  as_illegal_format_exception,
}

///|
let m_missing_format_width_exception__format_specifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/MissingFormatWidthException", b"getFormatSpecifier", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the format specifier which does not have a width.
/// Docs: <https://developer.android.com/reference/java/util/MissingFormatWidthException#getFormatSpecifier()>
pub fn MissingFormatWidthException::format_specifier(
  self : MissingFormatWidthException,
) -> String? {
  let value = m_missing_format_width_exception__format_specifier.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_missing_format_width_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/MissingFormatWidthException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/MissingFormatWidthException#getMessage()>
pub fn MissingFormatWidthException::message(
  self : MissingFormatWidthException,
) -> String? {
  let value = m_missing_format_width_exception__message.invoke_string_0(self.0)
  value
}

///|
let m_missing_format_width_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/MissingFormatWidthException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an instance of this class with the specified format specifier.
/// Docs: <https://developer.android.com/reference/java/util/MissingFormatWidthException#MissingFormatWidthException(java.lang.String)>
pub fn MissingFormatWidthException::new(
  s : String,
) -> MissingFormatWidthException {
  let args = m_missing_format_width_exception__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_missing_format_width_exception__new.invoke_new(args)
  args.drop_locals()
  m_missing_format_width_exception__new.release_args()
  match made {
    Some(obj) => MissingFormatWidthException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MissingFormatWidthException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MissingFormatWidthException::cast(
  obj : T,
) -> MissingFormatWidthException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MissingFormatWidthException::localized_message(
  self : MissingFormatWidthException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MissingFormatWidthException::cause(
  self : MissingFormatWidthException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MissingFormatWidthException::init_cause(
  self : MissingFormatWidthException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MissingFormatWidthException::to_string_(
  self : MissingFormatWidthException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MissingFormatWidthException::print_stack_trace(
  self : MissingFormatWidthException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MissingFormatWidthException::fill_in_stack_trace(
  self : MissingFormatWidthException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MissingFormatWidthException::stack_trace(
  self : MissingFormatWidthException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MissingFormatWidthException::set_stack_trace(
  self : MissingFormatWidthException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MissingFormatWidthException::add_suppressed(
  self : MissingFormatWidthException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MissingFormatWidthException::suppressed(
  self : MissingFormatWidthException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
