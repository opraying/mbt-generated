///|
/// Unchecked exception thrown when duplicate flags are provided in the format specifier.
/// Docs: <https://developer.android.com/reference/java/util/DuplicateFormatFlagsException>
/// java: java.util.DuplicateFormatFlagsException
pub struct DuplicateFormatFlagsException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DuplicateFormatFlagsException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DuplicateFormatFlagsException with fn from_jobject(
  obj,
) {
  DuplicateFormatFlagsException(obj)
}

///|
pub impl @JniRuntime.JavaObject for DuplicateFormatFlagsException with fn static_class_name() {
  Some(b"java/util/DuplicateFormatFlagsException")
}

///|
pub impl Eq for DuplicateFormatFlagsException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DuplicateFormatFlagsException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DuplicateFormatFlagsException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DuplicateFormatFlagsException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DuplicateFormatFlagsException with Eq::{equal, not_equal}

///|
pub extend DuplicateFormatFlagsException with Hash::{hash_combine, hash}

///|
pub extend DuplicateFormatFlagsException with Show::{output, to_string}

///|
pub impl @debug.Debug for DuplicateFormatFlagsException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DuplicateFormatFlagsException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DuplicateFormatFlagsException with @debug.Debug::{to_repr}

///|
pub(open) trait IsDuplicateFormatFlagsException {
  fn as_duplicate_format_flags_exception(Self) -> DuplicateFormatFlagsException
}

///|
pub impl IsDuplicateFormatFlagsException for DuplicateFormatFlagsException with fn as_duplicate_format_flags_exception(
  self,
) {
  self
}

///|
pub extend DuplicateFormatFlagsException with IsDuplicateFormatFlagsException::{
  as_duplicate_format_flags_exception,
}

///|
pub impl @JavaIo.IsSerializable for DuplicateFormatFlagsException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DuplicateFormatFlagsException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for DuplicateFormatFlagsException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend DuplicateFormatFlagsException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for DuplicateFormatFlagsException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend DuplicateFormatFlagsException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for DuplicateFormatFlagsException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DuplicateFormatFlagsException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for DuplicateFormatFlagsException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend DuplicateFormatFlagsException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for DuplicateFormatFlagsException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend DuplicateFormatFlagsException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsIllegalFormatException for DuplicateFormatFlagsException with fn as_illegal_format_exception(
  self,
) {
  IllegalFormatException::from_jobject(self.0)
}

///|
pub extend DuplicateFormatFlagsException with IsIllegalFormatException::{
  as_illegal_format_exception,
}

///|
let m_duplicate_format_flags_exception__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DuplicateFormatFlagsException", b"getFlags", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the set of flags which contains a duplicate flag.
/// Docs: <https://developer.android.com/reference/java/util/DuplicateFormatFlagsException#getFlags()>
pub fn DuplicateFormatFlagsException::flags(
  self : DuplicateFormatFlagsException,
) -> String? {
  let value = m_duplicate_format_flags_exception__flags.invoke_string_0(self.0)
  value
}

///|
let m_duplicate_format_flags_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DuplicateFormatFlagsException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/DuplicateFormatFlagsException#getMessage()>
pub fn DuplicateFormatFlagsException::message(
  self : DuplicateFormatFlagsException,
) -> String? {
  let value = m_duplicate_format_flags_exception__message.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_duplicate_format_flags_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/DuplicateFormatFlagsException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an instance of this class with the specified flags.
/// Docs: <https://developer.android.com/reference/java/util/DuplicateFormatFlagsException#DuplicateFormatFlagsException(java.lang.String)>
pub fn DuplicateFormatFlagsException::new(
  f : String,
) -> DuplicateFormatFlagsException {
  let args = m_duplicate_format_flags_exception__new.borrow_args(1)
  args.set_string(0, f)
  let made = m_duplicate_format_flags_exception__new.invoke_new(args)
  args.drop_locals()
  m_duplicate_format_flags_exception__new.release_args()
  match made {
    Some(obj) => DuplicateFormatFlagsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DuplicateFormatFlagsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DuplicateFormatFlagsException::cast(
  obj : T,
) -> DuplicateFormatFlagsException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn DuplicateFormatFlagsException::localized_message(
  self : DuplicateFormatFlagsException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn DuplicateFormatFlagsException::cause(
  self : DuplicateFormatFlagsException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DuplicateFormatFlagsException::init_cause(
  self : DuplicateFormatFlagsException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn DuplicateFormatFlagsException::to_string_(
  self : DuplicateFormatFlagsException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn DuplicateFormatFlagsException::print_stack_trace(
  self : DuplicateFormatFlagsException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn DuplicateFormatFlagsException::fill_in_stack_trace(
  self : DuplicateFormatFlagsException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn DuplicateFormatFlagsException::stack_trace(
  self : DuplicateFormatFlagsException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn DuplicateFormatFlagsException::set_stack_trace(
  self : DuplicateFormatFlagsException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DuplicateFormatFlagsException::add_suppressed(
  self : DuplicateFormatFlagsException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn DuplicateFormatFlagsException::suppressed(
  self : DuplicateFormatFlagsException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
