///|
/// Thrown when an application tries to access an enum constant by name and the enum type contains no constant with the specified name.
/// Docs: <https://developer.android.com/reference/java/lang/EnumConstantNotPresentException>
/// java: java.lang.EnumConstantNotPresentException
pub struct EnumConstantNotPresentException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EnumConstantNotPresentException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EnumConstantNotPresentException with fn from_jobject(
  obj,
) {
  EnumConstantNotPresentException(obj)
}

///|
pub impl @JniRuntime.JavaObject for EnumConstantNotPresentException with fn static_class_name() {
  Some(b"java/lang/EnumConstantNotPresentException")
}

///|
pub impl Eq for EnumConstantNotPresentException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EnumConstantNotPresentException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EnumConstantNotPresentException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EnumConstantNotPresentException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EnumConstantNotPresentException with Eq::{equal, not_equal}

///|
pub extend EnumConstantNotPresentException with Hash::{hash_combine, hash}

///|
pub extend EnumConstantNotPresentException with Show::{output, to_string}

///|
pub impl @debug.Debug for EnumConstantNotPresentException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EnumConstantNotPresentException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EnumConstantNotPresentException with @debug.Debug::{to_repr}

///|
pub(open) trait IsEnumConstantNotPresentException {
  fn as_enum_constant_not_present_exception(Self) -> EnumConstantNotPresentException
}

///|
pub impl IsEnumConstantNotPresentException for EnumConstantNotPresentException with fn as_enum_constant_not_present_exception(
  self,
) {
  self
}

///|
pub extend EnumConstantNotPresentException with IsEnumConstantNotPresentException::{
  as_enum_constant_not_present_exception,
}

///|
pub fn EnumConstantNotPresentException::as_serializable(
  self : EnumConstantNotPresentException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for EnumConstantNotPresentException with fn as_exception(
  self,
) {
  Exception::from_jobject(self.0)
}

///|
pub extend EnumConstantNotPresentException with IsException::{as_exception}

///|
pub impl IsObject for EnumConstantNotPresentException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend EnumConstantNotPresentException with IsObject::{as_object}

///|
pub impl IsRuntimeException for EnumConstantNotPresentException with fn as_runtime_exception(
  self,
) {
  RuntimeException::from_jobject(self.0)
}

///|
pub extend EnumConstantNotPresentException with IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl IsThrowable for EnumConstantNotPresentException with fn as_throwable(
  self,
) {
  Throwable::from_jobject(self.0)
}

///|
pub extend EnumConstantNotPresentException with IsThrowable::{as_throwable}

///|
let m_enum_constant_not_present_exception__constant_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/EnumConstantNotPresentException", b"constantName", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the name of the missing enum constant.
/// Docs: <https://developer.android.com/reference/java/lang/EnumConstantNotPresentException#constantName()>
pub fn EnumConstantNotPresentException::constant_name(
  self : EnumConstantNotPresentException,
) -> String? {
  let value = m_enum_constant_not_present_exception__constant_name.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_enum_constant_not_present_exception__enum_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/EnumConstantNotPresentException", b"enumType", b"()Ljava/lang/Class;",
  false,
)

///|
/// Returns the type of the missing enum constant.
/// signature: ()Ljava/lang/Class<+Ljava/lang/Enum;>;
/// Docs: <https://developer.android.com/reference/java/lang/EnumConstantNotPresentException#enumType()>
pub fn EnumConstantNotPresentException::enum_type(
  self : EnumConstantNotPresentException,
) -> Class[Enum[@JniRuntime.JObject]]? {
  let value = m_enum_constant_not_present_exception__enum_type.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Class::from_jobject(obj))
  }
}

///|
let m_enum_constant_not_present_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/EnumConstantNotPresentException", b"<init>", b"(Ljava/lang/Class;Ljava/lang/String;)V",
  false,
)

///|
/// Constructs an `EnumConstantNotPresentException` for the specified constant.
/// signature: (Ljava/lang/Class<+Ljava/lang/Enum;>;Ljava/lang/String;)V
/// Docs: <https://developer.android.com/reference/java/lang/EnumConstantNotPresentException#EnumConstantNotPresentException(java.lang.Class,%20java.lang.String)>
pub fn[T : IsClass] EnumConstantNotPresentException::new(
  enum_type : T,
  constant_name : String,
) -> EnumConstantNotPresentException {
  let args = m_enum_constant_not_present_exception__new.borrow_args(2)
  let held0 = enum_type.as_class().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, constant_name)
  let made = m_enum_constant_not_present_exception__new.invoke_new(args)
  args.drop_locals()
  m_enum_constant_not_present_exception__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => EnumConstantNotPresentException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EnumConstantNotPresentException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] EnumConstantNotPresentException::cast(
  obj : T,
) -> EnumConstantNotPresentException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn EnumConstantNotPresentException::message(
  self : EnumConstantNotPresentException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn EnumConstantNotPresentException::localized_message(
  self : EnumConstantNotPresentException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn EnumConstantNotPresentException::cause(
  self : EnumConstantNotPresentException,
) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] EnumConstantNotPresentException::init_cause(
  self : EnumConstantNotPresentException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn EnumConstantNotPresentException::to_string_(
  self : EnumConstantNotPresentException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn EnumConstantNotPresentException::print_stack_trace(
  self : EnumConstantNotPresentException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn EnumConstantNotPresentException::print_stack_trace_print_stream(
  self : EnumConstantNotPresentException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn EnumConstantNotPresentException::print_stack_trace_print_writer(
  self : EnumConstantNotPresentException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn EnumConstantNotPresentException::fill_in_stack_trace(
  self : EnumConstantNotPresentException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn EnumConstantNotPresentException::stack_trace(
  self : EnumConstantNotPresentException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn EnumConstantNotPresentException::set_stack_trace(
  self : EnumConstantNotPresentException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] EnumConstantNotPresentException::add_suppressed(
  self : EnumConstantNotPresentException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn EnumConstantNotPresentException::suppressed(
  self : EnumConstantNotPresentException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
