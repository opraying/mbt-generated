///|
/// Unchecked exception thrown when an unknown flag is given.
/// Docs: <https://developer.android.com/reference/java/util/UnknownFormatFlagsException>
/// java: java.util.UnknownFormatFlagsException
pub struct UnknownFormatFlagsException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnknownFormatFlagsException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnknownFormatFlagsException with fn from_jobject(
  obj,
) {
  UnknownFormatFlagsException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnknownFormatFlagsException with fn static_class_name() {
  Some(b"java/util/UnknownFormatFlagsException")
}

///|
pub impl Eq for UnknownFormatFlagsException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnknownFormatFlagsException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnknownFormatFlagsException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnknownFormatFlagsException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnknownFormatFlagsException with Eq::{equal, not_equal}

///|
pub extend UnknownFormatFlagsException with Hash::{hash_combine, hash}

///|
pub extend UnknownFormatFlagsException with Show::{output, to_string}

///|
pub impl @debug.Debug for UnknownFormatFlagsException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnknownFormatFlagsException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnknownFormatFlagsException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnknownFormatFlagsException {
  fn as_unknown_format_flags_exception(Self) -> UnknownFormatFlagsException
}

///|
pub impl IsUnknownFormatFlagsException for UnknownFormatFlagsException with fn as_unknown_format_flags_exception(
  self,
) {
  self
}

///|
pub extend UnknownFormatFlagsException with IsUnknownFormatFlagsException::{
  as_unknown_format_flags_exception,
}

///|
pub impl @JavaIo.IsSerializable for UnknownFormatFlagsException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend UnknownFormatFlagsException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for UnknownFormatFlagsException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend UnknownFormatFlagsException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for UnknownFormatFlagsException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend UnknownFormatFlagsException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for UnknownFormatFlagsException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnknownFormatFlagsException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for UnknownFormatFlagsException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend UnknownFormatFlagsException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for UnknownFormatFlagsException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend UnknownFormatFlagsException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsIllegalFormatException for UnknownFormatFlagsException with fn as_illegal_format_exception(
  self,
) {
  IllegalFormatException::from_jobject(self.0)
}

///|
pub extend UnknownFormatFlagsException with IsIllegalFormatException::{
  as_illegal_format_exception,
}

///|
let m_unknown_format_flags_exception__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UnknownFormatFlagsException", b"getFlags", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the set of flags which contains an unknown flag.
/// Docs: <https://developer.android.com/reference/java/util/UnknownFormatFlagsException#getFlags()>
pub fn UnknownFormatFlagsException::flags(
  self : UnknownFormatFlagsException,
) -> String? {
  let value = m_unknown_format_flags_exception__flags.invoke_string_0(self.0)
  value
}

///|
let m_unknown_format_flags_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UnknownFormatFlagsException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/UnknownFormatFlagsException#getMessage()>
pub fn UnknownFormatFlagsException::message(
  self : UnknownFormatFlagsException,
) -> String? {
  let value = m_unknown_format_flags_exception__message.invoke_string_0(self.0)
  value
}

///|
let m_unknown_format_flags_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UnknownFormatFlagsException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an instance of this class with the specified flags.
/// Docs: <https://developer.android.com/reference/java/util/UnknownFormatFlagsException#UnknownFormatFlagsException(java.lang.String)>
pub fn UnknownFormatFlagsException::new(
  f : String,
) -> UnknownFormatFlagsException {
  let args = m_unknown_format_flags_exception__new.borrow_args(1)
  args.set_string(0, f)
  let made = m_unknown_format_flags_exception__new.invoke_new(args)
  args.drop_locals()
  m_unknown_format_flags_exception__new.release_args()
  match made {
    Some(obj) => UnknownFormatFlagsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnknownFormatFlagsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnknownFormatFlagsException::cast(
  obj : T,
) -> UnknownFormatFlagsException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UnknownFormatFlagsException::localized_message(
  self : UnknownFormatFlagsException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UnknownFormatFlagsException::cause(
  self : UnknownFormatFlagsException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UnknownFormatFlagsException::init_cause(
  self : UnknownFormatFlagsException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UnknownFormatFlagsException::to_string_(
  self : UnknownFormatFlagsException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UnknownFormatFlagsException::print_stack_trace(
  self : UnknownFormatFlagsException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UnknownFormatFlagsException::fill_in_stack_trace(
  self : UnknownFormatFlagsException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UnknownFormatFlagsException::stack_trace(
  self : UnknownFormatFlagsException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UnknownFormatFlagsException::set_stack_trace(
  self : UnknownFormatFlagsException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UnknownFormatFlagsException::add_suppressed(
  self : UnknownFormatFlagsException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UnknownFormatFlagsException::suppressed(
  self : UnknownFormatFlagsException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
