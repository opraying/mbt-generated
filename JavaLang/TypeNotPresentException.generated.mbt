///|
/// Thrown when an application tries to access a type using a string representing the type's name, but no definition for the type with the specified name can be found.
/// Docs: <https://developer.android.com/reference/java/lang/TypeNotPresentException>
/// java: java.lang.TypeNotPresentException
pub struct TypeNotPresentException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TypeNotPresentException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TypeNotPresentException with fn from_jobject(
  obj,
) {
  TypeNotPresentException(obj)
}

///|
pub impl @JniRuntime.JavaObject for TypeNotPresentException with fn static_class_name() {
  Some(b"java/lang/TypeNotPresentException")
}

///|
pub impl Eq for TypeNotPresentException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TypeNotPresentException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TypeNotPresentException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TypeNotPresentException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TypeNotPresentException with Eq::{equal, not_equal}

///|
pub extend TypeNotPresentException with Hash::{hash_combine, hash}

///|
pub extend TypeNotPresentException with Show::{output, to_string}

///|
pub impl @debug.Debug for TypeNotPresentException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TypeNotPresentException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TypeNotPresentException with @debug.Debug::{to_repr}

///|
pub(open) trait IsTypeNotPresentException {
  fn as_type_not_present_exception(Self) -> TypeNotPresentException
}

///|
pub impl IsTypeNotPresentException for TypeNotPresentException with fn as_type_not_present_exception(
  self,
) {
  self
}

///|
pub extend TypeNotPresentException with IsTypeNotPresentException::{
  as_type_not_present_exception,
}

///|
pub fn TypeNotPresentException::as_serializable(
  self : TypeNotPresentException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for TypeNotPresentException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend TypeNotPresentException with IsException::{as_exception}

///|
pub impl IsObject for TypeNotPresentException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend TypeNotPresentException with IsObject::{as_object}

///|
pub impl IsRuntimeException for TypeNotPresentException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend TypeNotPresentException with IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl IsThrowable for TypeNotPresentException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend TypeNotPresentException with IsThrowable::{as_throwable}

///|
let m_type_not_present_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/TypeNotPresentException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a `TypeNotPresentException` for the named type with the specified cause.
/// Docs: <https://developer.android.com/reference/java/lang/TypeNotPresentException#TypeNotPresentException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] TypeNotPresentException::new(
  type_name : String,
  cause : T,
) -> TypeNotPresentException {
  let args = m_type_not_present_exception__new.borrow_args(2)
  args.set_string(0, type_name)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_type_not_present_exception__new.invoke_new(args)
  args.drop_locals()
  m_type_not_present_exception__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => TypeNotPresentException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TypeNotPresentException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_type_not_present_exception__type_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/TypeNotPresentException", b"typeName", b"()Ljava/lang/String;", false,
)

///|
/// Returns the fully qualified name of the unavailable type.
/// Docs: <https://developer.android.com/reference/java/lang/TypeNotPresentException#typeName()>
pub fn TypeNotPresentException::type_name(
  self : TypeNotPresentException,
) -> String? {
  let value = m_type_not_present_exception__type_name.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TypeNotPresentException::cast(
  obj : T,
) -> TypeNotPresentException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn TypeNotPresentException::message(
  self : TypeNotPresentException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn TypeNotPresentException::localized_message(
  self : TypeNotPresentException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn TypeNotPresentException::cause(
  self : TypeNotPresentException,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] TypeNotPresentException::init_cause(
  self : TypeNotPresentException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn TypeNotPresentException::to_string_(
  self : TypeNotPresentException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn TypeNotPresentException::print_stack_trace(
  self : TypeNotPresentException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn TypeNotPresentException::print_stack_trace_print_stream(
  self : TypeNotPresentException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn TypeNotPresentException::print_stack_trace_print_writer(
  self : TypeNotPresentException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn TypeNotPresentException::fill_in_stack_trace(
  self : TypeNotPresentException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn TypeNotPresentException::stack_trace(
  self : TypeNotPresentException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn TypeNotPresentException::set_stack_trace(
  self : TypeNotPresentException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] TypeNotPresentException::add_suppressed(
  self : TypeNotPresentException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn TypeNotPresentException::suppressed(
  self : TypeNotPresentException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
