///|
/// Thrown when an application tries to load in a class through its string name using: The `forName` method in class `Class`.
/// Docs: <https://developer.android.com/reference/java/lang/ClassNotFoundException>
/// java: java.lang.ClassNotFoundException
pub struct ClassNotFoundException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClassNotFoundException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClassNotFoundException with fn from_jobject(
  obj,
) {
  ClassNotFoundException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClassNotFoundException with fn static_class_name() {
  Some(b"java/lang/ClassNotFoundException")
}

///|
pub impl Eq for ClassNotFoundException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClassNotFoundException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClassNotFoundException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClassNotFoundException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClassNotFoundException with Eq::{equal, not_equal}

///|
pub extend ClassNotFoundException with Hash::{hash_combine, hash}

///|
pub extend ClassNotFoundException with Show::{output, to_string}

///|
pub impl @debug.Debug for ClassNotFoundException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ClassNotFoundException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClassNotFoundException with @debug.Debug::{to_repr}

///|
pub(open) trait IsClassNotFoundException {
  fn as_class_not_found_exception(Self) -> ClassNotFoundException
}

///|
pub impl IsClassNotFoundException for ClassNotFoundException with fn as_class_not_found_exception(
  self,
) {
  self
}

///|
pub extend ClassNotFoundException with IsClassNotFoundException::{
  as_class_not_found_exception,
}

///|
pub fn ClassNotFoundException::as_serializable(
  self : ClassNotFoundException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for ClassNotFoundException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend ClassNotFoundException with IsException::{as_exception}

///|
pub impl IsObject for ClassNotFoundException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ClassNotFoundException with IsObject::{as_object}

///|
pub impl IsReflectiveOperationException for ClassNotFoundException with fn as_reflective_operation_exception(
  self,
) {
  ReflectiveOperationException::from_jobject(self.0)
}

///|
pub extend ClassNotFoundException with IsReflectiveOperationException::{
  as_reflective_operation_exception,
}

///|
pub impl IsThrowable for ClassNotFoundException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend ClassNotFoundException with IsThrowable::{as_throwable}

///|
let m_class_not_found_exception__exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassNotFoundException", b"getException", b"()Ljava/lang/Throwable;",
  false,
)

///|
/// Returns the exception that was raised if an error occurred while attempting to load the class.
/// Docs: <https://developer.android.com/reference/java/lang/ClassNotFoundException#getException()>
pub fn ClassNotFoundException::exception(
  self : ClassNotFoundException,
) -> Throwable? {
  let value = m_class_not_found_exception__exception.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Throwable::from_jobject(obj))
  }
}

///|
let m_class_not_found_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassNotFoundException", b"<init>", b"()V", false,
)

///|
/// Constructs a `ClassNotFoundException` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ClassNotFoundException#ClassNotFoundException()>
pub fn ClassNotFoundException::new() -> ClassNotFoundException {
  let made = m_class_not_found_exception__new.invoke_new_0()
  match made {
    Some(obj) => ClassNotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClassNotFoundException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_class_not_found_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassNotFoundException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `ClassNotFoundException` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/ClassNotFoundException#ClassNotFoundException(java.lang.String)>
pub fn ClassNotFoundException::new_string(s : String) -> ClassNotFoundException {
  let args = m_class_not_found_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_class_not_found_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_class_not_found_exception__new_string.release_args()
  match made {
    Some(obj) => ClassNotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClassNotFoundException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_class_not_found_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ClassNotFoundException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a `ClassNotFoundException` with the specified detail message and optional exception that was raised while loading the class.
/// Docs: <https://developer.android.com/reference/java/lang/ClassNotFoundException#ClassNotFoundException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] ClassNotFoundException::new_string_throwable(
  s : String,
  ex : T,
) -> ClassNotFoundException {
  let args = m_class_not_found_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, s)
  let held1 = ex.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_class_not_found_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_class_not_found_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ClassNotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClassNotFoundException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ClassNotFoundException::cast(
  obj : T,
) -> ClassNotFoundException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ClassNotFoundException::message(
  self : ClassNotFoundException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ClassNotFoundException::localized_message(
  self : ClassNotFoundException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ClassNotFoundException::cause(
  self : ClassNotFoundException,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] ClassNotFoundException::init_cause(
  self : ClassNotFoundException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ClassNotFoundException::to_string_(
  self : ClassNotFoundException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ClassNotFoundException::print_stack_trace(
  self : ClassNotFoundException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn ClassNotFoundException::print_stack_trace_print_stream(
  self : ClassNotFoundException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn ClassNotFoundException::print_stack_trace_print_writer(
  self : ClassNotFoundException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ClassNotFoundException::fill_in_stack_trace(
  self : ClassNotFoundException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ClassNotFoundException::stack_trace(
  self : ClassNotFoundException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ClassNotFoundException::set_stack_trace(
  self : ClassNotFoundException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] ClassNotFoundException::add_suppressed(
  self : ClassNotFoundException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ClassNotFoundException::suppressed(
  self : ClassNotFoundException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
