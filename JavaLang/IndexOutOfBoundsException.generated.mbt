///|
/// Thrown to indicate that an index of some sort (such as to an array, to a string, or to a vector) is out of range.
/// Docs: <https://developer.android.com/reference/java/lang/IndexOutOfBoundsException>
/// java: java.lang.IndexOutOfBoundsException
pub struct IndexOutOfBoundsException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IndexOutOfBoundsException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IndexOutOfBoundsException with fn from_jobject(
  obj,
) {
  IndexOutOfBoundsException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IndexOutOfBoundsException with fn static_class_name() {
  Some(b"java/lang/IndexOutOfBoundsException")
}

///|
pub impl Eq for IndexOutOfBoundsException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IndexOutOfBoundsException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IndexOutOfBoundsException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IndexOutOfBoundsException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IndexOutOfBoundsException with Eq::{equal, not_equal}

///|
pub extend IndexOutOfBoundsException with Hash::{hash_combine, hash}

///|
pub extend IndexOutOfBoundsException with Show::{output, to_string}

///|
pub impl @debug.Debug for IndexOutOfBoundsException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IndexOutOfBoundsException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IndexOutOfBoundsException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIndexOutOfBoundsException {
  fn as_index_out_of_bounds_exception(Self) -> IndexOutOfBoundsException
}

///|
pub impl IsIndexOutOfBoundsException for IndexOutOfBoundsException with fn as_index_out_of_bounds_exception(
  self,
) {
  self
}

///|
pub extend IndexOutOfBoundsException with IsIndexOutOfBoundsException::{
  as_index_out_of_bounds_exception,
}

///|
pub fn IndexOutOfBoundsException::as_serializable(
  self : IndexOutOfBoundsException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for IndexOutOfBoundsException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend IndexOutOfBoundsException with IsException::{as_exception}

///|
pub impl IsObject for IndexOutOfBoundsException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend IndexOutOfBoundsException with IsObject::{as_object}

///|
pub impl IsRuntimeException for IndexOutOfBoundsException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend IndexOutOfBoundsException with IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl IsThrowable for IndexOutOfBoundsException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend IndexOutOfBoundsException with IsThrowable::{as_throwable}

///|
let m_index_out_of_bounds_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IndexOutOfBoundsException", b"<init>", b"()V", false,
)

///|
/// Constructs an `IndexOutOfBoundsException` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IndexOutOfBoundsException#IndexOutOfBoundsException()>
pub fn IndexOutOfBoundsException::new() -> IndexOutOfBoundsException {
  let made = m_index_out_of_bounds_exception__new.invoke_new_0()
  match made {
    Some(obj) => IndexOutOfBoundsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IndexOutOfBoundsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_index_out_of_bounds_exception__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IndexOutOfBoundsException", b"<init>", b"(I)V", false,
)

///|
/// Constructs a new `IndexOutOfBoundsException` class with an argument indicating the illegal index.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/IndexOutOfBoundsException#IndexOutOfBoundsException(int)>
pub fn IndexOutOfBoundsException::new_int(
  index : Int32,
) -> IndexOutOfBoundsException raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let made = m_index_out_of_bounds_exception__new_int.invoke_new_i32(index)
  match made {
    Some(obj) => IndexOutOfBoundsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IndexOutOfBoundsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn IndexOutOfBoundsException::new_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_index_out_of_bounds_exception__new_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IndexOutOfBoundsException", b"<init>", b"(J)V", false,
)

///|
/// Constructs a new `IndexOutOfBoundsException` class with an argument indicating the illegal index.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/lang/IndexOutOfBoundsException#IndexOutOfBoundsException(long)>
pub fn IndexOutOfBoundsException::new_long(
  index : Int64,
) -> IndexOutOfBoundsException raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_index_out_of_bounds_exception__new_long.borrow_args(1)
  args.set_i64(0, index)
  let made = m_index_out_of_bounds_exception__new_long.invoke_new(args)
  m_index_out_of_bounds_exception__new_long.release_args()
  match made {
    Some(obj) => IndexOutOfBoundsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IndexOutOfBoundsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn IndexOutOfBoundsException::new_long_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_index_out_of_bounds_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/IndexOutOfBoundsException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `IndexOutOfBoundsException` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/IndexOutOfBoundsException#IndexOutOfBoundsException(java.lang.String)>
pub fn IndexOutOfBoundsException::new_string(
  s : String,
) -> IndexOutOfBoundsException {
  let args = m_index_out_of_bounds_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_index_out_of_bounds_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_index_out_of_bounds_exception__new_string.release_args()
  match made {
    Some(obj) => IndexOutOfBoundsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IndexOutOfBoundsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] IndexOutOfBoundsException::cast(
  obj : T,
) -> IndexOutOfBoundsException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IndexOutOfBoundsException::message(
  self : IndexOutOfBoundsException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IndexOutOfBoundsException::localized_message(
  self : IndexOutOfBoundsException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IndexOutOfBoundsException::cause(
  self : IndexOutOfBoundsException,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] IndexOutOfBoundsException::init_cause(
  self : IndexOutOfBoundsException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IndexOutOfBoundsException::to_string_(
  self : IndexOutOfBoundsException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IndexOutOfBoundsException::print_stack_trace(
  self : IndexOutOfBoundsException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn IndexOutOfBoundsException::print_stack_trace_print_stream(
  self : IndexOutOfBoundsException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn IndexOutOfBoundsException::print_stack_trace_print_writer(
  self : IndexOutOfBoundsException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IndexOutOfBoundsException::fill_in_stack_trace(
  self : IndexOutOfBoundsException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IndexOutOfBoundsException::stack_trace(
  self : IndexOutOfBoundsException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IndexOutOfBoundsException::set_stack_trace(
  self : IndexOutOfBoundsException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] IndexOutOfBoundsException::add_suppressed(
  self : IndexOutOfBoundsException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IndexOutOfBoundsException::suppressed(
  self : IndexOutOfBoundsException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
