///|
/// Unchecked exception thrown when a conversion and flag are incompatible.
/// Docs: <https://developer.android.com/reference/java/util/FormatFlagsConversionMismatchException>
/// java: java.util.FormatFlagsConversionMismatchException
pub struct FormatFlagsConversionMismatchException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FormatFlagsConversionMismatchException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FormatFlagsConversionMismatchException with fn from_jobject(
  obj,
) {
  FormatFlagsConversionMismatchException(obj)
}

///|
pub impl @JniRuntime.JavaObject for FormatFlagsConversionMismatchException with fn static_class_name() {
  Some(b"java/util/FormatFlagsConversionMismatchException")
}

///|
pub impl Eq for FormatFlagsConversionMismatchException with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for FormatFlagsConversionMismatchException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FormatFlagsConversionMismatchException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FormatFlagsConversionMismatchException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FormatFlagsConversionMismatchException with Eq::{equal, not_equal}

///|
pub extend FormatFlagsConversionMismatchException with Hash::{
  hash_combine,
  hash,
}

///|
pub extend FormatFlagsConversionMismatchException with Show::{output, to_string}

///|
pub impl @debug.Debug for FormatFlagsConversionMismatchException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "FormatFlagsConversionMismatchException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FormatFlagsConversionMismatchException with @debug.Debug::{to_repr}

///|
pub(open) trait IsFormatFlagsConversionMismatchException {
  fn as_format_flags_conversion_mismatch_exception(Self) -> FormatFlagsConversionMismatchException
}

///|
pub impl IsFormatFlagsConversionMismatchException for FormatFlagsConversionMismatchException with fn as_format_flags_conversion_mismatch_exception(
  self,
) {
  self
}

///|
pub extend FormatFlagsConversionMismatchException with IsFormatFlagsConversionMismatchException::{
  as_format_flags_conversion_mismatch_exception,
}

///|
pub impl @JavaIo.IsSerializable for FormatFlagsConversionMismatchException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend FormatFlagsConversionMismatchException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for FormatFlagsConversionMismatchException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend FormatFlagsConversionMismatchException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for FormatFlagsConversionMismatchException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend FormatFlagsConversionMismatchException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for FormatFlagsConversionMismatchException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FormatFlagsConversionMismatchException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRuntimeException for FormatFlagsConversionMismatchException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend FormatFlagsConversionMismatchException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for FormatFlagsConversionMismatchException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend FormatFlagsConversionMismatchException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsIllegalFormatException for FormatFlagsConversionMismatchException with fn as_illegal_format_exception(
  self,
) {
  IllegalFormatException::from_jobject(self.0)
}

///|
pub extend FormatFlagsConversionMismatchException with IsIllegalFormatException::{
  as_illegal_format_exception,
}

///|
let m_format_flags_conversion_mismatch_exception__conversion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/FormatFlagsConversionMismatchException", b"getConversion", b"()C",
  false,
)

///|
/// Returns the incompatible conversion.
/// Docs: <https://developer.android.com/reference/java/util/FormatFlagsConversionMismatchException#getConversion()>
pub fn FormatFlagsConversionMismatchException::conversion(
  self : FormatFlagsConversionMismatchException,
) -> UInt16 {
  let value = m_format_flags_conversion_mismatch_exception__conversion.invoke_char_0(
    self.0,
  )
  value
}

///|
let m_format_flags_conversion_mismatch_exception__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/FormatFlagsConversionMismatchException", b"getFlags", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the incompatible flag.
/// Docs: <https://developer.android.com/reference/java/util/FormatFlagsConversionMismatchException#getFlags()>
pub fn FormatFlagsConversionMismatchException::flags(
  self : FormatFlagsConversionMismatchException,
) -> String? {
  let value = m_format_flags_conversion_mismatch_exception__flags.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_format_flags_conversion_mismatch_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/FormatFlagsConversionMismatchException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/FormatFlagsConversionMismatchException#getMessage()>
pub fn FormatFlagsConversionMismatchException::message(
  self : FormatFlagsConversionMismatchException,
) -> String? {
  let value = m_format_flags_conversion_mismatch_exception__message.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_format_flags_conversion_mismatch_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/FormatFlagsConversionMismatchException", b"<init>", b"(Ljava/lang/String;C)V",
  false,
)

///|
/// Constructs an instance of this class with the specified flag and conversion.
/// Docs: <https://developer.android.com/reference/java/util/FormatFlagsConversionMismatchException#FormatFlagsConversionMismatchException(java.lang.String,%20char)>
pub fn FormatFlagsConversionMismatchException::new(
  f : String,
  c : UInt16,
) -> FormatFlagsConversionMismatchException {
  let args = m_format_flags_conversion_mismatch_exception__new.borrow_args(2)
  args.set_string(0, f)
  args.set_u16(1, c)
  let made = m_format_flags_conversion_mismatch_exception__new.invoke_new(args)
  args.drop_locals()
  m_format_flags_conversion_mismatch_exception__new.release_args()
  match made {
    Some(obj) => FormatFlagsConversionMismatchException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FormatFlagsConversionMismatchException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FormatFlagsConversionMismatchException::cast(
  obj : T,
) -> FormatFlagsConversionMismatchException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn FormatFlagsConversionMismatchException::localized_message(
  self : FormatFlagsConversionMismatchException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn FormatFlagsConversionMismatchException::cause(
  self : FormatFlagsConversionMismatchException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FormatFlagsConversionMismatchException::init_cause(
  self : FormatFlagsConversionMismatchException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn FormatFlagsConversionMismatchException::to_string_(
  self : FormatFlagsConversionMismatchException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn FormatFlagsConversionMismatchException::print_stack_trace(
  self : FormatFlagsConversionMismatchException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn FormatFlagsConversionMismatchException::fill_in_stack_trace(
  self : FormatFlagsConversionMismatchException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn FormatFlagsConversionMismatchException::stack_trace(
  self : FormatFlagsConversionMismatchException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn FormatFlagsConversionMismatchException::set_stack_trace(
  self : FormatFlagsConversionMismatchException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] FormatFlagsConversionMismatchException::add_suppressed(
  self : FormatFlagsConversionMismatchException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn FormatFlagsConversionMismatchException::suppressed(
  self : FormatFlagsConversionMismatchException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
