///|
/// Thrown when a thread is waiting, sleeping, or otherwise occupied, and the thread is interrupted, either before or during the activity.
/// Docs: <https://developer.android.com/reference/java/lang/InterruptedException>
/// java: java.lang.InterruptedException
pub struct InterruptedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InterruptedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InterruptedException with fn from_jobject(
  obj,
) {
  InterruptedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InterruptedException with fn static_class_name() {
  Some(b"java/lang/InterruptedException")
}

///|
pub impl Eq for InterruptedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InterruptedException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InterruptedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InterruptedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InterruptedException with Eq::{equal, not_equal}

///|
pub extend InterruptedException with Hash::{hash_combine, hash}

///|
pub extend InterruptedException with Show::{output, to_string}

///|
pub impl @debug.Debug for InterruptedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InterruptedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InterruptedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInterruptedException {
  fn as_interrupted_exception(Self) -> InterruptedException
}

///|
pub impl IsInterruptedException for InterruptedException with fn as_interrupted_exception(
  self,
) {
  self
}

///|
pub extend InterruptedException with IsInterruptedException::{
  as_interrupted_exception,
}

///|
pub fn InterruptedException::as_serializable(
  self : InterruptedException,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsException for InterruptedException with fn as_exception(self) {
  Exception::from_jobject(self.0)
}

///|
pub extend InterruptedException with IsException::{as_exception}

///|
pub impl IsObject for InterruptedException with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend InterruptedException with IsObject::{as_object}

///|
pub impl IsThrowable for InterruptedException with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend InterruptedException with IsThrowable::{as_throwable}

///|
let m_interrupted_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/InterruptedException", b"<init>", b"()V", false,
)

///|
/// Constructs an `InterruptedException` with no detail message.
/// Docs: <https://developer.android.com/reference/java/lang/InterruptedException#InterruptedException()>
pub fn InterruptedException::new() -> InterruptedException {
  let made = m_interrupted_exception__new.invoke_new_0()
  match made {
    Some(obj) => InterruptedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InterruptedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_interrupted_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/InterruptedException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs an `InterruptedException` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/lang/InterruptedException#InterruptedException(java.lang.String)>
pub fn InterruptedException::new_string(s : String) -> InterruptedException {
  let args = m_interrupted_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_interrupted_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_interrupted_exception__new_string.release_args()
  match made {
    Some(obj) => InterruptedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InterruptedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] InterruptedException::cast(
  obj : T,
) -> InterruptedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn InterruptedException::message(self : InterruptedException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn InterruptedException::localized_message(
  self : InterruptedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn InterruptedException::cause(self : InterruptedException) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] InterruptedException::init_cause(
  self : InterruptedException,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn InterruptedException::to_string_(self : InterruptedException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn InterruptedException::print_stack_trace(
  self : InterruptedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn InterruptedException::print_stack_trace_print_stream(
  self : InterruptedException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn InterruptedException::print_stack_trace_print_writer(
  self : InterruptedException,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn InterruptedException::fill_in_stack_trace(
  self : InterruptedException,
) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn InterruptedException::stack_trace(
  self : InterruptedException,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn InterruptedException::set_stack_trace(
  self : InterruptedException,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] InterruptedException::add_suppressed(
  self : InterruptedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn InterruptedException::suppressed(
  self : InterruptedException,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
