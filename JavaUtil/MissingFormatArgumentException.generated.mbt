///|
/// Unchecked exception thrown when there is a format specifier which does not have a corresponding argument or if an argument index refers to an argument that does not exist.
/// Docs: <https://developer.android.com/reference/java/util/MissingFormatArgumentException>
/// java: java.util.MissingFormatArgumentException
pub struct MissingFormatArgumentException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MissingFormatArgumentException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MissingFormatArgumentException with fn from_jobject(
  obj,
) {
  MissingFormatArgumentException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MissingFormatArgumentException with fn static_class_name() {
  Some(b"java/util/MissingFormatArgumentException")
}

///|
pub impl Eq for MissingFormatArgumentException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MissingFormatArgumentException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MissingFormatArgumentException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MissingFormatArgumentException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MissingFormatArgumentException with Eq::{equal, not_equal}

///|
pub extend MissingFormatArgumentException with Hash::{hash_combine, hash}

///|
pub extend MissingFormatArgumentException with Show::{output, to_string}

///|
pub impl @debug.Debug for MissingFormatArgumentException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MissingFormatArgumentException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MissingFormatArgumentException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMissingFormatArgumentException {
  fn as_missing_format_argument_exception(Self) -> MissingFormatArgumentException
}

///|
pub impl IsMissingFormatArgumentException for MissingFormatArgumentException with fn as_missing_format_argument_exception(
  self,
) {
  self
}

///|
pub extend MissingFormatArgumentException with IsMissingFormatArgumentException::{
  as_missing_format_argument_exception,
}

///|
pub impl @JavaIo.IsSerializable for MissingFormatArgumentException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MissingFormatArgumentException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MissingFormatArgumentException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MissingFormatArgumentException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for MissingFormatArgumentException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend MissingFormatArgumentException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for MissingFormatArgumentException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MissingFormatArgumentException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for MissingFormatArgumentException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend MissingFormatArgumentException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for MissingFormatArgumentException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MissingFormatArgumentException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsIllegalFormatException for MissingFormatArgumentException with fn as_illegal_format_exception(
  self,
) {
  IllegalFormatException::from_jobject(self.0)
}

///|
pub extend MissingFormatArgumentException with IsIllegalFormatException::{
  as_illegal_format_exception,
}

///|
let m_missing_format_argument_exception__format_specifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/MissingFormatArgumentException", b"getFormatSpecifier", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the unmatched format specifier.
/// Docs: <https://developer.android.com/reference/java/util/MissingFormatArgumentException#getFormatSpecifier()>
pub fn MissingFormatArgumentException::format_specifier(
  self : MissingFormatArgumentException,
) -> String? {
  let value = m_missing_format_argument_exception__format_specifier.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_missing_format_argument_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/MissingFormatArgumentException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/MissingFormatArgumentException#getMessage()>
pub fn MissingFormatArgumentException::message(
  self : MissingFormatArgumentException,
) -> String? {
  let value = m_missing_format_argument_exception__message.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_missing_format_argument_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/MissingFormatArgumentException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an instance of this class with the unmatched format specifier.
/// Docs: <https://developer.android.com/reference/java/util/MissingFormatArgumentException#MissingFormatArgumentException(java.lang.String)>
pub fn MissingFormatArgumentException::new(
  s : String,
) -> MissingFormatArgumentException {
  let args = m_missing_format_argument_exception__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_missing_format_argument_exception__new.invoke_new(args)
  args.drop_locals()
  m_missing_format_argument_exception__new.release_args()
  match made {
    Some(obj) => MissingFormatArgumentException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MissingFormatArgumentException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MissingFormatArgumentException::cast(
  obj : T,
) -> MissingFormatArgumentException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MissingFormatArgumentException::localized_message(
  self : MissingFormatArgumentException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MissingFormatArgumentException::cause(
  self : MissingFormatArgumentException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MissingFormatArgumentException::init_cause(
  self : MissingFormatArgumentException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MissingFormatArgumentException::to_string_(
  self : MissingFormatArgumentException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MissingFormatArgumentException::print_stack_trace(
  self : MissingFormatArgumentException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MissingFormatArgumentException::fill_in_stack_trace(
  self : MissingFormatArgumentException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MissingFormatArgumentException::stack_trace(
  self : MissingFormatArgumentException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MissingFormatArgumentException::set_stack_trace(
  self : MissingFormatArgumentException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MissingFormatArgumentException::add_suppressed(
  self : MissingFormatArgumentException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MissingFormatArgumentException::suppressed(
  self : MissingFormatArgumentException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
