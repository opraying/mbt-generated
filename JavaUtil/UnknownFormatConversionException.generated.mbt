///|
/// Unchecked exception thrown when an unknown conversion is given.
/// Docs: <https://developer.android.com/reference/java/util/UnknownFormatConversionException>
/// java: java.util.UnknownFormatConversionException
pub struct UnknownFormatConversionException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnknownFormatConversionException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnknownFormatConversionException with fn from_jobject(
  obj,
) {
  UnknownFormatConversionException(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnknownFormatConversionException with fn static_class_name() {
  Some(b"java/util/UnknownFormatConversionException")
}

///|
pub impl Eq for UnknownFormatConversionException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnknownFormatConversionException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnknownFormatConversionException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnknownFormatConversionException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnknownFormatConversionException with Eq::{equal, not_equal}

///|
pub extend UnknownFormatConversionException with Hash::{hash_combine, hash}

///|
pub extend UnknownFormatConversionException with Show::{output, to_string}

///|
pub impl @debug.Debug for UnknownFormatConversionException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnknownFormatConversionException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnknownFormatConversionException with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnknownFormatConversionException {
  fn as_unknown_format_conversion_exception(Self) -> UnknownFormatConversionException
}

///|
pub impl IsUnknownFormatConversionException for UnknownFormatConversionException with fn as_unknown_format_conversion_exception(
  self,
) {
  self
}

///|
pub extend UnknownFormatConversionException with IsUnknownFormatConversionException::{
  as_unknown_format_conversion_exception,
}

///|
pub impl @JavaIo.IsSerializable for UnknownFormatConversionException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend UnknownFormatConversionException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for UnknownFormatConversionException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend UnknownFormatConversionException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for UnknownFormatConversionException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend UnknownFormatConversionException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for UnknownFormatConversionException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UnknownFormatConversionException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for UnknownFormatConversionException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend UnknownFormatConversionException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for UnknownFormatConversionException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend UnknownFormatConversionException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsIllegalFormatException for UnknownFormatConversionException with fn as_illegal_format_exception(
  self,
) {
  IllegalFormatException::from_jobject(self.0)
}

///|
pub extend UnknownFormatConversionException with IsIllegalFormatException::{
  as_illegal_format_exception,
}

///|
let m_unknown_format_conversion_exception__conversion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UnknownFormatConversionException", b"getConversion", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the unknown conversion.
/// Docs: <https://developer.android.com/reference/java/util/UnknownFormatConversionException#getConversion()>
pub fn UnknownFormatConversionException::conversion(
  self : UnknownFormatConversionException,
) -> String? {
  let value = m_unknown_format_conversion_exception__conversion.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_unknown_format_conversion_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UnknownFormatConversionException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/UnknownFormatConversionException#getMessage()>
pub fn UnknownFormatConversionException::message(
  self : UnknownFormatConversionException,
) -> String? {
  let value = m_unknown_format_conversion_exception__message.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_unknown_format_conversion_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/UnknownFormatConversionException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an instance of this class with the unknown conversion.
/// Docs: <https://developer.android.com/reference/java/util/UnknownFormatConversionException#UnknownFormatConversionException(java.lang.String)>
pub fn UnknownFormatConversionException::new(
  s : String,
) -> UnknownFormatConversionException {
  let args = m_unknown_format_conversion_exception__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_unknown_format_conversion_exception__new.invoke_new(args)
  args.drop_locals()
  m_unknown_format_conversion_exception__new.release_args()
  match made {
    Some(obj) => UnknownFormatConversionException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnknownFormatConversionException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UnknownFormatConversionException::cast(
  obj : T,
) -> UnknownFormatConversionException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn UnknownFormatConversionException::localized_message(
  self : UnknownFormatConversionException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn UnknownFormatConversionException::cause(
  self : UnknownFormatConversionException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UnknownFormatConversionException::init_cause(
  self : UnknownFormatConversionException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn UnknownFormatConversionException::to_string_(
  self : UnknownFormatConversionException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn UnknownFormatConversionException::print_stack_trace(
  self : UnknownFormatConversionException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn UnknownFormatConversionException::fill_in_stack_trace(
  self : UnknownFormatConversionException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn UnknownFormatConversionException::stack_trace(
  self : UnknownFormatConversionException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn UnknownFormatConversionException::set_stack_trace(
  self : UnknownFormatConversionException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] UnknownFormatConversionException::add_suppressed(
  self : UnknownFormatConversionException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn UnknownFormatConversionException::suppressed(
  self : UnknownFormatConversionException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
