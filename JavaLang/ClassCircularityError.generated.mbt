///|
/// Thrown when the Java Virtual Machine detects a circularity in the superclass hierarchy of a class being loaded.
/// Docs: <https://developer.android.com/reference/java/lang/ClassCircularityError>
/// java: java.lang.ClassCircularityError
pub struct ClassCircularityError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClassCircularityError with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClassCircularityError with fn from_jobject(
  obj,
) {
  ClassCircularityError(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClassCircularityError with fn static_class_name() {
  Some(b"java/lang/ClassCircularityError")
}

///|
pub impl Eq for ClassCircularityError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClassCircularityError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClassCircularityError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClassCircularityError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClassCircularityError with Eq::{equal, not_equal}

///|
pub extend ClassCircularityError with Hash::{hash_combine, hash}

///|
pub extend ClassCircularityError with Show::{output, to_string}

///|
pub impl @debug.Debug for ClassCircularityError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ClassCircularityError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClassCircularityError with @debug.Debug::{to_repr}

///|
pub(open) trait IsClassCircularityError {
  fn as_class_circularity_error(Self) -> ClassCircularityError
}

///|
pub impl IsClassCircularityError for ClassCircularityError with fn as_class_circularity_error(
  self,
) {
  self
}

///|
pub extend ClassCircularityError with IsClassCircularityError::{
  as_class_circularity_error,
}

///|
pub fn ClassCircularityError::as_serializable(
  self : ClassCircularityError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for ClassCircularityError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend ClassCircularityError with IsJError::{as_j_error}

///|
pub impl IsLinkageError for ClassCircularityError with fn as_linkage_error(self) {
  LinkageError::from_jobject(self.0)
}

///|
pub extend ClassCircularityError with IsLinkageError::{as_linkage_error}

///|
pub impl IsObject for ClassCircularityError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ClassCircularityError with IsObject::{as_object}

///|
pub impl IsThrowable for ClassCircularityError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend ClassCircularityError with IsThrowable::{as_throwable}

///|
let m_class_circularity_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassCircularityError", b"<init>", b"()V", false,
)

///|
/// Constructs a `ClassCircularityError` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ClassCircularityError#ClassCircularityError()>
pub fn ClassCircularityError::new() -> ClassCircularityError {
  let made = m_class_circularity_error__new.invoke_new_0()
  match made {
    Some(obj) => ClassCircularityError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClassCircularityError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_class_circularity_error__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassCircularityError", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `ClassCircularityError` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ClassCircularityError#ClassCircularityError(java.lang.String)>
pub fn ClassCircularityError::new_string(s : String) -> ClassCircularityError {
  let args = m_class_circularity_error__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_class_circularity_error__new_string.invoke_new(args)
  args.drop_locals()
  m_class_circularity_error__new_string.release_args()
  match made {
    Some(obj) => ClassCircularityError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClassCircularityError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ClassCircularityError::cast(
  obj : T,
) -> ClassCircularityError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ClassCircularityError::message(self : ClassCircularityError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ClassCircularityError::localized_message(
  self : ClassCircularityError,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ClassCircularityError::cause(self : ClassCircularityError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] ClassCircularityError::init_cause(
  self : ClassCircularityError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ClassCircularityError::to_string_(
  self : ClassCircularityError,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ClassCircularityError::print_stack_trace(
  self : ClassCircularityError,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn ClassCircularityError::print_stack_trace_print_stream(
  self : ClassCircularityError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn ClassCircularityError::print_stack_trace_print_writer(
  self : ClassCircularityError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ClassCircularityError::fill_in_stack_trace(
  self : ClassCircularityError,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ClassCircularityError::stack_trace(
  self : ClassCircularityError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ClassCircularityError::set_stack_trace(
  self : ClassCircularityError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] ClassCircularityError::add_suppressed(
  self : ClassCircularityError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ClassCircularityError::suppressed(
  self : ClassCircularityError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
