///|
/// Unchecked exception thrown when an illegal combination flags is given.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatFlagsException>
/// java: java.util.IllegalFormatFlagsException
pub struct IllegalFormatFlagsException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalFormatFlagsException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalFormatFlagsException with fn from_jobject(
  obj,
) {
  IllegalFormatFlagsException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalFormatFlagsException with fn static_class_name() {
  Some(b"java/util/IllegalFormatFlagsException")
}

///|
pub impl Eq for IllegalFormatFlagsException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalFormatFlagsException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalFormatFlagsException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalFormatFlagsException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalFormatFlagsException with Eq::{equal, not_equal}

///|
pub extend IllegalFormatFlagsException with Hash::{hash_combine, hash}

///|
pub extend IllegalFormatFlagsException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalFormatFlagsException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalFormatFlagsException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalFormatFlagsException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalFormatFlagsException {
  fn as_illegal_format_flags_exception(Self) -> IllegalFormatFlagsException
}

///|
pub impl IsIllegalFormatFlagsException for IllegalFormatFlagsException with fn as_illegal_format_flags_exception(
  self,
) {
  self
}

///|
pub extend IllegalFormatFlagsException with IsIllegalFormatFlagsException::{
  as_illegal_format_flags_exception,
}

///|
pub impl @JavaIo.IsSerializable for IllegalFormatFlagsException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IllegalFormatFlagsException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for IllegalFormatFlagsException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend IllegalFormatFlagsException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for IllegalFormatFlagsException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend IllegalFormatFlagsException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for IllegalFormatFlagsException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IllegalFormatFlagsException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for IllegalFormatFlagsException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend IllegalFormatFlagsException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for IllegalFormatFlagsException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IllegalFormatFlagsException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsIllegalFormatException for IllegalFormatFlagsException with fn as_illegal_format_exception(
  self,
) {
  IllegalFormatException::from_jobject(self.0)
}

///|
pub extend IllegalFormatFlagsException with IsIllegalFormatException::{
  as_illegal_format_exception,
}

///|
let m_illegal_format_flags_exception__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatFlagsException", b"getFlags", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the set of flags which contains an illegal combination.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatFlagsException#getFlags()>
pub fn IllegalFormatFlagsException::flags(
  self : IllegalFormatFlagsException,
) -> String? {
  let value = m_illegal_format_flags_exception__flags.invoke_string_0(self.0)
  value
}

///|
let m_illegal_format_flags_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatFlagsException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatFlagsException#getMessage()>
pub fn IllegalFormatFlagsException::message(
  self : IllegalFormatFlagsException,
) -> String? {
  let value = m_illegal_format_flags_exception__message.invoke_string_0(self.0)
  value
}

///|
let m_illegal_format_flags_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatFlagsException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an instance of this class with the specified flags.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatFlagsException#IllegalFormatFlagsException(java.lang.String)>
pub fn IllegalFormatFlagsException::new(
  f : String,
) -> IllegalFormatFlagsException {
  let args = m_illegal_format_flags_exception__new.borrow_args(1)
  args.set_string(0, f)
  let made = m_illegal_format_flags_exception__new.invoke_new(args)
  args.drop_locals()
  m_illegal_format_flags_exception__new.release_args()
  match made {
    Some(obj) => IllegalFormatFlagsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalFormatFlagsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalFormatFlagsException::cast(
  obj : T,
) -> IllegalFormatFlagsException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalFormatFlagsException::localized_message(
  self : IllegalFormatFlagsException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalFormatFlagsException::cause(
  self : IllegalFormatFlagsException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalFormatFlagsException::init_cause(
  self : IllegalFormatFlagsException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalFormatFlagsException::to_string_(
  self : IllegalFormatFlagsException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalFormatFlagsException::print_stack_trace(
  self : IllegalFormatFlagsException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalFormatFlagsException::fill_in_stack_trace(
  self : IllegalFormatFlagsException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalFormatFlagsException::stack_trace(
  self : IllegalFormatFlagsException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalFormatFlagsException::set_stack_trace(
  self : IllegalFormatFlagsException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalFormatFlagsException::add_suppressed(
  self : IllegalFormatFlagsException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalFormatFlagsException::suppressed(
  self : IllegalFormatFlagsException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
