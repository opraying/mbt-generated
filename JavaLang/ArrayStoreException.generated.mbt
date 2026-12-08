///|
/// Thrown to indicate that an attempt has been made to store the wrong type of object into an array of objects.
/// Docs: <https://developer.android.com/reference/java/lang/ArrayStoreException>
/// java: java.lang.ArrayStoreException
pub struct ArrayStoreException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ArrayStoreException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ArrayStoreException with fn from_jobject(
  obj,
) {
  ArrayStoreException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ArrayStoreException with fn static_class_name() {
  Some(b"java/lang/ArrayStoreException")
}

///|
pub impl Eq for ArrayStoreException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ArrayStoreException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ArrayStoreException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArrayStoreException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArrayStoreException with Eq::{equal, not_equal}

///|
pub extend ArrayStoreException with Hash::{hash_combine, hash}

///|
pub extend ArrayStoreException with Show::{output, to_string}

///|
pub impl @debug.Debug for ArrayStoreException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ArrayStoreException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ArrayStoreException with @debug.Debug::{to_repr}

///|
pub(open) trait IsArrayStoreException {
  fn as_array_store_exception(Self) -> ArrayStoreException
}

///|
pub impl IsArrayStoreException for ArrayStoreException with fn as_array_store_exception(
  self,
) {
  self
}

///|
pub extend ArrayStoreException with IsArrayStoreException::{
  as_array_store_exception,
}

///|
pub fn ArrayStoreException::as_serializable(
  self : ArrayStoreException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for ArrayStoreException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend ArrayStoreException with IsException::{as_exception}

///|
pub impl IsObject for ArrayStoreException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ArrayStoreException with IsObject::{as_object}

///|
pub impl IsRuntimeException for ArrayStoreException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend ArrayStoreException with IsRuntimeException::{as_runtime_exception}

///|
pub impl IsThrowable for ArrayStoreException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend ArrayStoreException with IsThrowable::{as_throwable}

///|
let m_array_store_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ArrayStoreException", b"<init>", b"()V", false,
)

///|
/// Constructs an `ArrayStoreException` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ArrayStoreException#ArrayStoreException()>
pub fn ArrayStoreException::new() -> ArrayStoreException {
  let made = m_array_store_exception__new.invoke_new_0()
  match made {
    Some(obj) => ArrayStoreException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayStoreException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_array_store_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ArrayStoreException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `ArrayStoreException` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ArrayStoreException#ArrayStoreException(java.lang.String)>
pub fn ArrayStoreException::new_string(s : String) -> ArrayStoreException {
  let args = m_array_store_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_array_store_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_array_store_exception__new_string.release_args()
  match made {
    Some(obj) => ArrayStoreException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ArrayStoreException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ArrayStoreException::cast(
  obj : T,
) -> ArrayStoreException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ArrayStoreException::message(self : ArrayStoreException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ArrayStoreException::localized_message(
  self : ArrayStoreException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ArrayStoreException::cause(self : ArrayStoreException) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] ArrayStoreException::init_cause(
  self : ArrayStoreException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ArrayStoreException::to_string_(self : ArrayStoreException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ArrayStoreException::print_stack_trace(
  self : ArrayStoreException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn ArrayStoreException::print_stack_trace_print_stream(
  self : ArrayStoreException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn ArrayStoreException::print_stack_trace_print_writer(
  self : ArrayStoreException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ArrayStoreException::fill_in_stack_trace(
  self : ArrayStoreException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ArrayStoreException::stack_trace(
  self : ArrayStoreException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ArrayStoreException::set_stack_trace(
  self : ArrayStoreException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] ArrayStoreException::add_suppressed(
  self : ArrayStoreException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ArrayStoreException::suppressed(
  self : ArrayStoreException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
