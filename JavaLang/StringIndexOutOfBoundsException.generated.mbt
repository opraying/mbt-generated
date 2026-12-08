///|
/// Thrown by `String` methods to indicate that an index is either negative or greater than the size of the string.
/// Docs: <https://developer.android.com/reference/java/lang/StringIndexOutOfBoundsException>
/// java: java.lang.StringIndexOutOfBoundsException
pub struct StringIndexOutOfBoundsException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StringIndexOutOfBoundsException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StringIndexOutOfBoundsException with fn from_jobject(
  obj,
) {
  StringIndexOutOfBoundsException(obj)
}

///|
pub impl @JniRuntime.JavaObject for StringIndexOutOfBoundsException with fn static_class_name() {
  Some(b"java/lang/StringIndexOutOfBoundsException")
}

///|
pub impl Eq for StringIndexOutOfBoundsException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StringIndexOutOfBoundsException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StringIndexOutOfBoundsException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StringIndexOutOfBoundsException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StringIndexOutOfBoundsException with Eq::{equal, not_equal}

///|
pub extend StringIndexOutOfBoundsException with Hash::{hash_combine, hash}

///|
pub extend StringIndexOutOfBoundsException with Show::{output, to_string}

///|
pub impl @debug.Debug for StringIndexOutOfBoundsException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StringIndexOutOfBoundsException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StringIndexOutOfBoundsException with @debug.Debug::{to_repr}

///|
pub(open) trait IsStringIndexOutOfBoundsException {
  fn as_string_index_out_of_bounds_exception(Self) -> StringIndexOutOfBoundsException
}

///|
pub impl IsStringIndexOutOfBoundsException for StringIndexOutOfBoundsException with fn as_string_index_out_of_bounds_exception(
  self,
) {
  self
}

///|
pub extend StringIndexOutOfBoundsException with IsStringIndexOutOfBoundsException::{
  as_string_index_out_of_bounds_exception,
}

///|
pub fn StringIndexOutOfBoundsException::as_serializable(
  self : StringIndexOutOfBoundsException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for StringIndexOutOfBoundsException with fn as_exception(
  self,
) {
  Exception::from_jobject(self.0)
}

///|
pub extend StringIndexOutOfBoundsException with IsException::{as_exception}

///|
pub impl IsIndexOutOfBoundsException for StringIndexOutOfBoundsException with fn as_index_out_of_bounds_exception(
  self,
) {
  IndexOutOfBoundsException::from_jobject(self.0)
}

///|
pub extend StringIndexOutOfBoundsException with IsIndexOutOfBoundsException::{
  as_index_out_of_bounds_exception,
}

///|
pub impl IsObject for StringIndexOutOfBoundsException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend StringIndexOutOfBoundsException with IsObject::{as_object}

///|
pub impl IsRuntimeException for StringIndexOutOfBoundsException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend StringIndexOutOfBoundsException with IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl IsThrowable for StringIndexOutOfBoundsException with fn as_throwable(
  self,
) {
  Throwable::from_jobject(self.0)
}

///|
pub extend StringIndexOutOfBoundsException with IsThrowable::{as_throwable}

///|
let m_string_index_out_of_bounds_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringIndexOutOfBoundsException", b"<init>", b"()V", false,
)

///|
/// Constructs a `StringIndexOutOfBoundsException` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/StringIndexOutOfBoundsException#StringIndexOutOfBoundsException()>
pub fn StringIndexOutOfBoundsException::new() -> StringIndexOutOfBoundsException {
  let made = m_string_index_out_of_bounds_exception__new.invoke_new_0()
  match made {
    Some(obj) => StringIndexOutOfBoundsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringIndexOutOfBoundsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_index_out_of_bounds_exception__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringIndexOutOfBoundsException", b"<init>", b"(I)V", false,
)

///|
/// Constructs a new `StringIndexOutOfBoundsException` class with an argument indicating the illegal index.
/// Docs: <https://developer.android.com/reference/java/lang/StringIndexOutOfBoundsException#StringIndexOutOfBoundsException(int)>
pub fn StringIndexOutOfBoundsException::new_int(
  index : Int32,
) -> StringIndexOutOfBoundsException {
  let made = m_string_index_out_of_bounds_exception__new_int.invoke_new_i32(
    index,
  )
  match made {
    Some(obj) => StringIndexOutOfBoundsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringIndexOutOfBoundsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_index_out_of_bounds_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/StringIndexOutOfBoundsException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a `StringIndexOutOfBoundsException` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/StringIndexOutOfBoundsException#StringIndexOutOfBoundsException(java.lang.String)>
pub fn StringIndexOutOfBoundsException::new_string(
  s : String,
) -> StringIndexOutOfBoundsException {
  let args = m_string_index_out_of_bounds_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_string_index_out_of_bounds_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_string_index_out_of_bounds_exception__new_string.release_args()
  match made {
    Some(obj) => StringIndexOutOfBoundsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringIndexOutOfBoundsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StringIndexOutOfBoundsException::cast(
  obj : T,
) -> StringIndexOutOfBoundsException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn StringIndexOutOfBoundsException::message(
  self : StringIndexOutOfBoundsException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn StringIndexOutOfBoundsException::localized_message(
  self : StringIndexOutOfBoundsException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn StringIndexOutOfBoundsException::cause(
  self : StringIndexOutOfBoundsException,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] StringIndexOutOfBoundsException::init_cause(
  self : StringIndexOutOfBoundsException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn StringIndexOutOfBoundsException::to_string_(
  self : StringIndexOutOfBoundsException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn StringIndexOutOfBoundsException::print_stack_trace(
  self : StringIndexOutOfBoundsException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn StringIndexOutOfBoundsException::print_stack_trace_print_stream(
  self : StringIndexOutOfBoundsException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn StringIndexOutOfBoundsException::print_stack_trace_print_writer(
  self : StringIndexOutOfBoundsException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn StringIndexOutOfBoundsException::fill_in_stack_trace(
  self : StringIndexOutOfBoundsException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn StringIndexOutOfBoundsException::stack_trace(
  self : StringIndexOutOfBoundsException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn StringIndexOutOfBoundsException::set_stack_trace(
  self : StringIndexOutOfBoundsException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] StringIndexOutOfBoundsException::add_suppressed(
  self : StringIndexOutOfBoundsException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn StringIndexOutOfBoundsException::suppressed(
  self : StringIndexOutOfBoundsException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
