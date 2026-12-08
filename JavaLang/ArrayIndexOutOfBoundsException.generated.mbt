///|
/// Thrown to indicate that an array has been accessed with an illegal index.
/// Docs: <https://developer.android.com/reference/java/lang/ArrayIndexOutOfBoundsException>
/// java: java.lang.ArrayIndexOutOfBoundsException
pub struct ArrayIndexOutOfBoundsException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ArrayIndexOutOfBoundsException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ArrayIndexOutOfBoundsException with fn from_jobject(
  obj,
) {
  ArrayIndexOutOfBoundsException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ArrayIndexOutOfBoundsException with fn static_class_name() {
  Some(b"java/lang/ArrayIndexOutOfBoundsException")
}

///|
pub impl Eq for ArrayIndexOutOfBoundsException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ArrayIndexOutOfBoundsException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ArrayIndexOutOfBoundsException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArrayIndexOutOfBoundsException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArrayIndexOutOfBoundsException with Eq::{equal, not_equal}

///|
pub extend ArrayIndexOutOfBoundsException with Hash::{hash_combine, hash}

///|
pub extend ArrayIndexOutOfBoundsException with Show::{output, to_string}

///|
pub impl @debug.Debug for ArrayIndexOutOfBoundsException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ArrayIndexOutOfBoundsException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ArrayIndexOutOfBoundsException with @debug.Debug::{to_repr}

///|
pub(open) trait IsArrayIndexOutOfBoundsException {
  fn as_array_index_out_of_bounds_exception(Self) -> ArrayIndexOutOfBoundsException
}

///|
pub impl IsArrayIndexOutOfBoundsException for ArrayIndexOutOfBoundsException with fn as_array_index_out_of_bounds_exception(
  self,
) {
  self
}

///|
pub extend ArrayIndexOutOfBoundsException with IsArrayIndexOutOfBoundsException::{
  as_array_index_out_of_bounds_exception,
}

///|
pub fn ArrayIndexOutOfBoundsException::as_serializable(
  self : ArrayIndexOutOfBoundsException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for ArrayIndexOutOfBoundsException with fn as_exception(
  self,
) {
  Exception::from_jobject(self.0)
}

///|
pub extend ArrayIndexOutOfBoundsException with IsException::{as_exception}

///|
pub impl IsIndexOutOfBoundsException for ArrayIndexOutOfBoundsException with fn as_index_out_of_bounds_exception(
  self,
) {
  IndexOutOfBoundsException::from_jobject(self.0)
}

///|
pub extend ArrayIndexOutOfBoundsException with IsIndexOutOfBoundsException::{
  as_index_out_of_bounds_exception,
}

///|
pub impl IsObject for ArrayIndexOutOfBoundsException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ArrayIndexOutOfBoundsException with IsObject::{as_object}

///|
pub impl IsRuntimeException for ArrayIndexOutOfBoundsException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend ArrayIndexOutOfBoundsException with IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl IsThrowable for ArrayIndexOutOfBoundsException with fn as_throwable(
  self,
) {
  Throwable::from_jobject(self.0)
}

///|
pub extend ArrayIndexOutOfBoundsException with IsThrowable::{as_throwable}

///|
let m_array_index_out_of_bounds_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ArrayIndexOutOfBoundsException", b"<init>", b"()V", false,
)

///|
/// Constructs an `ArrayIndexOutOfBoundsException` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ArrayIndexOutOfBoundsException#ArrayIndexOutOfBoundsException()>
pub fn ArrayIndexOutOfBoundsException::new() -> ArrayIndexOutOfBoundsException {
  let made = m_array_index_out_of_bounds_exception__new.invoke_new_0()
  match made {
    Some(obj) => ArrayIndexOutOfBoundsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayIndexOutOfBoundsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_index_out_of_bounds_exception__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ArrayIndexOutOfBoundsException", b"<init>", b"(I)V", false,
)

///|
/// Constructs a new `ArrayIndexOutOfBoundsException` class with an argument indicating the illegal index.
/// Docs: <https://developer.android.com/reference/java/lang/ArrayIndexOutOfBoundsException#ArrayIndexOutOfBoundsException(int)>
pub fn ArrayIndexOutOfBoundsException::new_int(
  index : Int32,
) -> ArrayIndexOutOfBoundsException {
  let made = m_array_index_out_of_bounds_exception__new_int.invoke_new_i32(
    index,
  )
  match made {
    Some(obj) => ArrayIndexOutOfBoundsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayIndexOutOfBoundsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_index_out_of_bounds_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ArrayIndexOutOfBoundsException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an `ArrayIndexOutOfBoundsException` class with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ArrayIndexOutOfBoundsException#ArrayIndexOutOfBoundsException(java.lang.String)>
pub fn ArrayIndexOutOfBoundsException::new_string(
  s : String,
) -> ArrayIndexOutOfBoundsException {
  let args = m_array_index_out_of_bounds_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_array_index_out_of_bounds_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_array_index_out_of_bounds_exception__new_string.release_args()
  match made {
    Some(obj) => ArrayIndexOutOfBoundsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayIndexOutOfBoundsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ArrayIndexOutOfBoundsException::cast(
  obj : T,
) -> ArrayIndexOutOfBoundsException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ArrayIndexOutOfBoundsException::message(
  self : ArrayIndexOutOfBoundsException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ArrayIndexOutOfBoundsException::localized_message(
  self : ArrayIndexOutOfBoundsException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ArrayIndexOutOfBoundsException::cause(
  self : ArrayIndexOutOfBoundsException,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] ArrayIndexOutOfBoundsException::init_cause(
  self : ArrayIndexOutOfBoundsException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ArrayIndexOutOfBoundsException::to_string_(
  self : ArrayIndexOutOfBoundsException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ArrayIndexOutOfBoundsException::print_stack_trace(
  self : ArrayIndexOutOfBoundsException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn ArrayIndexOutOfBoundsException::print_stack_trace_print_stream(
  self : ArrayIndexOutOfBoundsException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn ArrayIndexOutOfBoundsException::print_stack_trace_print_writer(
  self : ArrayIndexOutOfBoundsException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ArrayIndexOutOfBoundsException::fill_in_stack_trace(
  self : ArrayIndexOutOfBoundsException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ArrayIndexOutOfBoundsException::stack_trace(
  self : ArrayIndexOutOfBoundsException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ArrayIndexOutOfBoundsException::set_stack_trace(
  self : ArrayIndexOutOfBoundsException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] ArrayIndexOutOfBoundsException::add_suppressed(
  self : ArrayIndexOutOfBoundsException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ArrayIndexOutOfBoundsException::suppressed(
  self : ArrayIndexOutOfBoundsException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
