///|
/// Docs: <https://developer.android.com/reference/java/io/OptionalDataException>
/// java: java.io.OptionalDataException
pub struct OptionalDataException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OptionalDataException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OptionalDataException with fn from_jobject(
  obj,
) {
  OptionalDataException(obj)
}

///|
pub impl @JniRuntime.JavaObject for OptionalDataException with fn static_class_name() {
  Some(b"java/io/OptionalDataException")
}

///|
pub impl Eq for OptionalDataException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OptionalDataException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OptionalDataException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OptionalDataException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OptionalDataException with Eq::{equal, not_equal}

///|
pub extend OptionalDataException with Hash::{hash_combine, hash}

///|
pub extend OptionalDataException with Show::{output, to_string}

///|
pub impl @debug.Debug for OptionalDataException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OptionalDataException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OptionalDataException with @debug.Debug::{to_repr}

///|
pub(open) trait IsOptionalDataException {
  fn as_optional_data_exception(Self) -> OptionalDataException
}

///|
pub impl IsOptionalDataException for OptionalDataException with fn as_optional_data_exception(
  self,
) {
  self
}

///|
pub extend OptionalDataException with IsOptionalDataException::{
  as_optional_data_exception,
}

///|
pub impl IsIOException for OptionalDataException with fn as_io_exception(self) {
  IOException::from_jobject(self.0)
}

///|
pub extend OptionalDataException with IsIOException::{as_io_exception}

///|
pub impl IsObjectStreamException for OptionalDataException with fn as_object_stream_exception(
  self,
) {
  ObjectStreamException::from_jobject(self.0)
}

///|
pub extend OptionalDataException with IsObjectStreamException::{
  as_object_stream_exception,
}

///|
pub impl IsSerializable for OptionalDataException with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend OptionalDataException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for OptionalDataException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend OptionalDataException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for OptionalDataException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OptionalDataException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for OptionalDataException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend OptionalDataException with @JavaLang.IsThrowable::{as_throwable}

///|
let f_optional_data_exception__eof : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/OptionalDataException", b"eof", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OptionalDataException#eof>
pub fn OptionalDataException::get_eof(self : OptionalDataException) -> Bool {
  f_optional_data_exception__eof.get_bool(self.0)
}

///|
pub fn OptionalDataException::set_eof(
  self : OptionalDataException,
  value : Bool,
) -> Unit {
  f_optional_data_exception__eof.set_bool(self.0, value)
}

///|
let f_optional_data_exception__length : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/OptionalDataException", b"length", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OptionalDataException#length>
pub fn OptionalDataException::get_length(self : OptionalDataException) -> Int32 {
  f_optional_data_exception__length.get_i32(self.0)
}

///|
pub fn OptionalDataException::set_length(
  self : OptionalDataException,
  value : Int32,
) -> Unit {
  f_optional_data_exception__length.set_i32(self.0, value)
}

///|
pub fn[T : @JniRuntime.JavaObject] OptionalDataException::cast(
  obj : T,
) -> OptionalDataException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn OptionalDataException::message(self : OptionalDataException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn OptionalDataException::localized_message(
  self : OptionalDataException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn OptionalDataException::cause(
  self : OptionalDataException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] OptionalDataException::init_cause(
  self : OptionalDataException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn OptionalDataException::to_string_(
  self : OptionalDataException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn OptionalDataException::print_stack_trace(
  self : OptionalDataException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn OptionalDataException::fill_in_stack_trace(
  self : OptionalDataException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn OptionalDataException::stack_trace(
  self : OptionalDataException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn OptionalDataException::set_stack_trace(
  self : OptionalDataException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] OptionalDataException::add_suppressed(
  self : OptionalDataException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn OptionalDataException::suppressed(
  self : OptionalDataException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
