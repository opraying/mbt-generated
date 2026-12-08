///|
/// Unchecked exception thrown when the argument corresponding to the format specifier is of an incompatible type.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatConversionException>
/// java: java.util.IllegalFormatConversionException
pub struct IllegalFormatConversionException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IllegalFormatConversionException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IllegalFormatConversionException with fn from_jobject(
  obj,
) {
  IllegalFormatConversionException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IllegalFormatConversionException with fn static_class_name() {
  Some(b"java/util/IllegalFormatConversionException")
}

///|
pub impl Eq for IllegalFormatConversionException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IllegalFormatConversionException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IllegalFormatConversionException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IllegalFormatConversionException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IllegalFormatConversionException with Eq::{equal, not_equal}

///|
pub extend IllegalFormatConversionException with Hash::{hash_combine, hash}

///|
pub extend IllegalFormatConversionException with Show::{output, to_string}

///|
pub impl @debug.Debug for IllegalFormatConversionException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IllegalFormatConversionException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IllegalFormatConversionException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIllegalFormatConversionException {
  fn as_illegal_format_conversion_exception(Self) -> IllegalFormatConversionException
}

///|
pub impl IsIllegalFormatConversionException for IllegalFormatConversionException with fn as_illegal_format_conversion_exception(
  self,
) {
  self
}

///|
pub extend IllegalFormatConversionException with IsIllegalFormatConversionException::{
  as_illegal_format_conversion_exception,
}

///|
pub impl @JavaIo.IsSerializable for IllegalFormatConversionException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IllegalFormatConversionException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for IllegalFormatConversionException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend IllegalFormatConversionException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIllegalArgumentException for IllegalFormatConversionException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend IllegalFormatConversionException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for IllegalFormatConversionException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IllegalFormatConversionException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for IllegalFormatConversionException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend IllegalFormatConversionException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for IllegalFormatConversionException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IllegalFormatConversionException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsIllegalFormatException for IllegalFormatConversionException with fn as_illegal_format_exception(
  self,
) {
  IllegalFormatException::from_jobject(self.0)
}

///|
pub extend IllegalFormatConversionException with IsIllegalFormatException::{
  as_illegal_format_exception,
}

///|
let m_illegal_format_conversion_exception__argument_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatConversionException", b"getArgumentClass", b"()Ljava/lang/Class;",
  false,
)

///|
/// Returns the class of the mismatched argument.
/// signature: ()Ljava/lang/Class<*>;
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatConversionException#getArgumentClass()>
pub fn IllegalFormatConversionException::argument_class(
  self : IllegalFormatConversionException,
) -> @JavaLang.Class[@JniRuntime.JObject]? {
  let value = m_illegal_format_conversion_exception__argument_class.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Class::from_jobject(obj))
  }
}

///|
let m_illegal_format_conversion_exception__conversion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatConversionException", b"getConversion", b"()C", false,
)

///|
/// Returns the inapplicable conversion.
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatConversionException#getConversion()>
pub fn IllegalFormatConversionException::conversion(
  self : IllegalFormatConversionException,
) -> UInt16 {
  let value = m_illegal_format_conversion_exception__conversion.invoke_char_0(
    self.0,
  )
  value
}

///|
let m_illegal_format_conversion_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatConversionException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatConversionException#getMessage()>
pub fn IllegalFormatConversionException::message(
  self : IllegalFormatConversionException,
) -> String? {
  let value = m_illegal_format_conversion_exception__message.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_illegal_format_conversion_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/IllegalFormatConversionException", b"<init>", b"(CLjava/lang/Class;)V",
  false,
)

///|
/// Constructs an instance of this class with the mismatched conversion and the corresponding argument class.
/// signature: (CLjava/lang/Class<*>;)V
/// Docs: <https://developer.android.com/reference/java/util/IllegalFormatConversionException#IllegalFormatConversionException(char,%20java.lang.Class)>
pub fn[T : @JavaLang.IsClass] IllegalFormatConversionException::new(
  c : UInt16,
  arg : T,
) -> IllegalFormatConversionException {
  let args = m_illegal_format_conversion_exception__new.borrow_args(2)
  args.set_u16(0, c)
  let held1 = arg.as_class().as_jobject()
  args.set_obj(1, held1)
  let made = m_illegal_format_conversion_exception__new.invoke_new(args)
  m_illegal_format_conversion_exception__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => IllegalFormatConversionException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IllegalFormatConversionException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IllegalFormatConversionException::cast(
  obj : T,
) -> IllegalFormatConversionException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IllegalFormatConversionException::localized_message(
  self : IllegalFormatConversionException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IllegalFormatConversionException::cause(
  self : IllegalFormatConversionException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalFormatConversionException::init_cause(
  self : IllegalFormatConversionException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IllegalFormatConversionException::to_string_(
  self : IllegalFormatConversionException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IllegalFormatConversionException::print_stack_trace(
  self : IllegalFormatConversionException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IllegalFormatConversionException::fill_in_stack_trace(
  self : IllegalFormatConversionException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IllegalFormatConversionException::stack_trace(
  self : IllegalFormatConversionException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IllegalFormatConversionException::set_stack_trace(
  self : IllegalFormatConversionException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IllegalFormatConversionException::add_suppressed(
  self : IllegalFormatConversionException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IllegalFormatConversionException::suppressed(
  self : IllegalFormatConversionException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
