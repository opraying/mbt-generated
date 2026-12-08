///|
/// The class `Exception` and its subclasses are a form of `Throwable` that indicates conditions that a reasonable application might want to catch.
/// Docs: <https://developer.android.com/reference/java/lang/Exception>
/// java: java.lang.Exception
pub struct Exception(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Exception with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Exception with fn from_jobject(obj) {
  Exception(obj)
}

///|
pub impl @JniRuntime.JavaObject for Exception with fn static_class_name() {
  Some(b"java/lang/Exception")
}

///|
pub impl Eq for Exception with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Exception with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Exception with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Exception with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Exception with Eq::{equal, not_equal}

///|
pub extend Exception with Hash::{hash_combine, hash}

///|
pub extend Exception with Show::{output, to_string}

///|
pub impl @debug.Debug for Exception with fn to_repr(self) {
  @debug.Repr::opaque_("Exception", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Exception with @debug.Debug::{to_repr}

///|
pub(open) trait IsException {
  fn as_exception(Self) -> Exception
}

///|
pub impl IsException for Exception with fn as_exception(self) {
  self
}

///|
pub extend Exception with IsException::{as_exception}

///|
pub fn Exception::as_serializable(self : Exception) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsObject for Exception with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend Exception with IsObject::{as_object}

///|
pub impl IsThrowable for Exception with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend Exception with IsThrowable::{as_throwable}

///|
let m_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Exception", b"<init>", b"()V", false,
)

///|
/// Constructs a new exception with `null` as its detail message.
/// Docs: <https://developer.android.com/reference/java/lang/Exception#Exception()>
pub fn Exception::new() -> Exception {
  let made = m_exception__new.invoke_new_0()
  match made {
    Some(obj) => Exception::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Exception::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Exception", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a new exception with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/Exception#Exception(java.lang.String)>
pub fn Exception::new_string(message : String) -> Exception {
  let args = m_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_exception__new_string.release_args()
  match made {
    Some(obj) => Exception::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Exception::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Exception", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new exception with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/Exception#Exception(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] Exception::new_string_throwable(
  message : String,
  cause : T,
) -> Exception {
  let args = m_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Exception::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Exception::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_exception__new_string_throwable_bool_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Exception", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;ZZ)V",
  false,
)

///|
/// Constructs a new exception with the specified detail message, cause, suppression enabled or disabled, and writable stack trace enabled or disabled.
/// Docs: <https://developer.android.com/reference/java/lang/Exception#Exception(java.lang.String,%20java.lang.Throwable,%20boolean,%20boolean)>
pub fn[T : IsThrowable] Exception::new_string_throwable_bool_bool(
  message : String,
  cause : T,
  enable_suppression : Bool,
  writable_stack_trace : Bool,
) -> Exception {
  let args = m_exception__new_string_throwable_bool_bool.borrow_args(4)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, enable_suppression)
  args.set_bool(3, writable_stack_trace)
  let made = m_exception__new_string_throwable_bool_bool.invoke_new(args)
  args.drop_locals()
  m_exception__new_string_throwable_bool_bool.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Exception::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Exception::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/Exception", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Constructs a new exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`).
/// Docs: <https://developer.android.com/reference/java/lang/Exception#Exception(java.lang.Throwable)>
pub fn[T : IsThrowable] Exception::new_throwable(cause : T) -> Exception {
  let made = m_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => Exception::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Exception::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Exception::cast(obj : T) -> Exception? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn Exception::message(self : Exception) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn Exception::localized_message(self : Exception) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn Exception::cause(self : Exception) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] Exception::init_cause(
  self : Exception,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn Exception::to_string_(self : Exception) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn Exception::print_stack_trace(self : Exception) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn Exception::print_stack_trace_print_stream(
  self : Exception,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn Exception::print_stack_trace_print_writer(
  self : Exception,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn Exception::fill_in_stack_trace(self : Exception) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn Exception::stack_trace(
  self : Exception,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn Exception::set_stack_trace(
  self : Exception,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] Exception::add_suppressed(
  self : Exception,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn Exception::suppressed(
  self : Exception,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
