///|
/// Thrown to indicate that an assertion has failed.
/// Docs: <https://developer.android.com/reference/java/lang/AssertionError>
/// java: java.lang.AssertionError
pub struct AssertionError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AssertionError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AssertionError with fn from_jobject(obj) {
  AssertionError(obj)
}

///|
pub impl @JniRuntime.JavaObject for AssertionError with fn static_class_name() {
  Some(b"java/lang/AssertionError")
}

///|
pub impl Eq for AssertionError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AssertionError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AssertionError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AssertionError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AssertionError with Eq::{equal, not_equal}

///|
pub extend AssertionError with Hash::{hash_combine, hash}

///|
pub extend AssertionError with Show::{output, to_string}

///|
pub impl @debug.Debug for AssertionError with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AssertionError",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AssertionError with @debug.Debug::{to_repr}

///|
pub(open) trait IsAssertionError {
  fn as_assertion_error(Self) -> AssertionError
}

///|
pub impl IsAssertionError for AssertionError with fn as_assertion_error(self) {
  self
}

///|
pub extend AssertionError with IsAssertionError::{as_assertion_error}

///|
pub fn AssertionError::as_serializable(
  self : AssertionError,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for AssertionError with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend AssertionError with IsJError::{as_j_error}

///|
pub impl IsObject for AssertionError with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend AssertionError with IsObject::{as_object}

///|
pub impl IsThrowable for AssertionError with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend AssertionError with IsThrowable::{as_throwable}

///|
let m_assertion_error__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/AssertionError", b"<init>", b"()V", false,
)

///|
/// Constructs an AssertionError with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/AssertionError#AssertionError()>
pub fn AssertionError::new() -> AssertionError {
  let made = m_assertion_error__new.invoke_new_0()
  match made {
    Some(obj) => AssertionError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AssertionError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_assertion_error__new_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/AssertionError", b"<init>", b"(Z)V", false,
)

///|
/// Constructs an AssertionError with its detail message derived from the specified `boolean`, which is converted to a string as defined in section `5.1.11` of The Java Language Specification.
/// Docs: <https://developer.android.com/reference/java/lang/AssertionError#AssertionError(boolean)>
pub fn AssertionError::new_bool(detail_message : Bool) -> AssertionError {
  let args = m_assertion_error__new_bool.borrow_args(1)
  args.set_bool(0, detail_message)
  let made = m_assertion_error__new_bool.invoke_new(args)
  m_assertion_error__new_bool.release_args()
  match made {
    Some(obj) => AssertionError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AssertionError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_assertion_error__new_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/AssertionError", b"<init>", b"(C)V", false,
)

///|
/// Constructs an AssertionError with its detail message derived from the specified `char`, which is converted to a string as defined in section `5.1.11` of The Java Language Specification.
/// Docs: <https://developer.android.com/reference/java/lang/AssertionError#AssertionError(char)>
pub fn AssertionError::new_char(detail_message : UInt16) -> AssertionError {
  let args = m_assertion_error__new_char.borrow_args(1)
  args.set_u16(0, detail_message)
  let made = m_assertion_error__new_char.invoke_new(args)
  m_assertion_error__new_char.release_args()
  match made {
    Some(obj) => AssertionError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AssertionError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_assertion_error__new_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/AssertionError", b"<init>", b"(D)V", false,
)

///|
/// Constructs an AssertionError with its detail message derived from the specified `double`, which is converted to a string as defined in section `5.1.11` of The Java Language Specification.
/// Docs: <https://developer.android.com/reference/java/lang/AssertionError#AssertionError(double)>
pub fn AssertionError::new_double(detail_message : Double) -> AssertionError {
  let args = m_assertion_error__new_double.borrow_args(1)
  args.set_f64(0, detail_message)
  let made = m_assertion_error__new_double.invoke_new(args)
  m_assertion_error__new_double.release_args()
  match made {
    Some(obj) => AssertionError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AssertionError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_assertion_error__new_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/AssertionError", b"<init>", b"(F)V", false,
)

///|
/// Constructs an AssertionError with its detail message derived from the specified `float`, which is converted to a string as defined in section `5.1.11` of The Java Language Specification.
/// Docs: <https://developer.android.com/reference/java/lang/AssertionError#AssertionError(float)>
pub fn AssertionError::new_float(detail_message : Float) -> AssertionError {
  let args = m_assertion_error__new_float.borrow_args(1)
  args.set_f32(0, detail_message)
  let made = m_assertion_error__new_float.invoke_new(args)
  m_assertion_error__new_float.release_args()
  match made {
    Some(obj) => AssertionError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AssertionError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_assertion_error__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/AssertionError", b"<init>", b"(I)V", false,
)

///|
/// Constructs an AssertionError with its detail message derived from the specified `int`, which is converted to a string as defined in section `5.1.11` of The Java Language Specification.
/// Docs: <https://developer.android.com/reference/java/lang/AssertionError#AssertionError(int)>
pub fn AssertionError::new_int(detail_message : Int32) -> AssertionError {
  let made = m_assertion_error__new_int.invoke_new_i32(detail_message)
  match made {
    Some(obj) => AssertionError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AssertionError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_assertion_error__new_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/AssertionError", b"<init>", b"(J)V", false,
)

///|
/// Constructs an AssertionError with its detail message derived from the specified `long`, which is converted to a string as defined in section `5.1.11` of The Java Language Specification.
/// Docs: <https://developer.android.com/reference/java/lang/AssertionError#AssertionError(long)>
pub fn AssertionError::new_long(detail_message : Int64) -> AssertionError {
  let args = m_assertion_error__new_long.borrow_args(1)
  args.set_i64(0, detail_message)
  let made = m_assertion_error__new_long.invoke_new(args)
  m_assertion_error__new_long.release_args()
  match made {
    Some(obj) => AssertionError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AssertionError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_assertion_error__new_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/AssertionError", b"<init>", b"(Ljava/lang/Object;)V", false,
)

///|
/// Constructs an AssertionError with its detail message derived from the specified object, which is converted to a string as defined in section `5.1.11` of The Java Language Specification.
/// Docs: <https://developer.android.com/reference/java/lang/AssertionError#AssertionError(java.lang.Object)>
pub fn[T : IsObject] AssertionError::new_object(
  detail_message : T,
) -> AssertionError {
  let made = m_assertion_error__new_object.invoke_new_obj(
    detail_message.as_object().as_jobject(),
  )
  match made {
    Some(obj) => AssertionError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AssertionError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_assertion_error__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/AssertionError", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new `AssertionError` with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/lang/AssertionError#AssertionError(java.lang.String,%20java.lang.Throwable)>
pub fn[T : IsThrowable] AssertionError::new_string_throwable(
  message : String,
  cause : T,
) -> AssertionError {
  let args = m_assertion_error__new_string_throwable.borrow_args(2)
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_assertion_error__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_assertion_error__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => AssertionError::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AssertionError::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AssertionError::cast(
  obj : T,
) -> AssertionError? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn AssertionError::message(self : AssertionError) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn AssertionError::localized_message(self : AssertionError) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn AssertionError::cause(self : AssertionError) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] AssertionError::init_cause(
  self : AssertionError,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn AssertionError::to_string_(self : AssertionError) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn AssertionError::print_stack_trace(self : AssertionError) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn AssertionError::print_stack_trace_print_stream(
  self : AssertionError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn AssertionError::print_stack_trace_print_writer(
  self : AssertionError,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn AssertionError::fill_in_stack_trace(self : AssertionError) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn AssertionError::stack_trace(
  self : AssertionError,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn AssertionError::set_stack_trace(
  self : AssertionError,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] AssertionError::add_suppressed(
  self : AssertionError,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn AssertionError::suppressed(
  self : AssertionError,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
