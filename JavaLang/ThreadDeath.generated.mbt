///|
/// An instance of `ThreadDeath` is thrown in the victim thread when the (deprecated) `Thread#stop()` method is invoked.
/// Docs: <https://developer.android.com/reference/java/lang/ThreadDeath>
/// java: java.lang.ThreadDeath
pub struct ThreadDeath(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ThreadDeath with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ThreadDeath with fn from_jobject(obj) {
  ThreadDeath(obj)
}

///|
pub impl @JniRuntime.JavaObject for ThreadDeath with fn static_class_name() {
  Some(b"java/lang/ThreadDeath")
}

///|
pub impl Eq for ThreadDeath with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ThreadDeath with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ThreadDeath with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ThreadDeath with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ThreadDeath with Eq::{equal, not_equal}

///|
pub extend ThreadDeath with Hash::{hash_combine, hash}

///|
pub extend ThreadDeath with Show::{output, to_string}

///|
pub impl @debug.Debug for ThreadDeath with fn to_repr(self) {
  @debug.Repr::opaque_("ThreadDeath", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ThreadDeath with @debug.Debug::{to_repr}

///|
pub(open) trait IsThreadDeath {
  fn as_thread_death(Self) -> ThreadDeath
}

///|
pub impl IsThreadDeath for ThreadDeath with fn as_thread_death(self) {
  self
}

///|
pub extend ThreadDeath with IsThreadDeath::{as_thread_death}

///|
pub fn ThreadDeath::as_serializable(self : ThreadDeath) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsJError for ThreadDeath with fn as_j_error(self) {
  JError::from_jobject(self.0)
}

///|
pub extend ThreadDeath with IsJError::{as_j_error}

///|
pub impl IsObject for ThreadDeath with fn as_object(self) {
  Object::from_jobject(self.0)
}

///|
pub extend ThreadDeath with IsObject::{as_object}

///|
pub impl IsThrowable for ThreadDeath with fn as_throwable(self) {
  Throwable::from_jobject(self.0)
}

///|
pub extend ThreadDeath with IsThrowable::{as_throwable}

///|
let m_thread_death__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/lang/ThreadDeath", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/lang/ThreadDeath#ThreadDeath()>
pub fn ThreadDeath::new() -> ThreadDeath {
  let made = m_thread_death__new.invoke_new_0()
  match made {
    Some(obj) => ThreadDeath::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ThreadDeath::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ThreadDeath::cast(obj : T) -> ThreadDeath? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ThreadDeath::message(self : ThreadDeath) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ThreadDeath::localized_message(self : ThreadDeath) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ThreadDeath::cause(self : ThreadDeath) -> Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : IsThrowable] ThreadDeath::init_cause(
  self : ThreadDeath,
  cause : T?,
) -> Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ThreadDeath::to_string_(self : ThreadDeath) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ThreadDeath::print_stack_trace(self : ThreadDeath) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Prints this throwable and its backtrace to the specified print stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintStream)>
pub fn ThreadDeath::print_stack_trace_print_stream(
  self : ThreadDeath,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_stream(s)
}

///|
/// Prints this throwable and its backtrace to the specified print writer.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace(java.io.PrintWriter)>
pub fn ThreadDeath::print_stack_trace_print_writer(
  self : ThreadDeath,
  s : @JniRuntime.JObject,
) -> Unit {
  self.as_throwable().print_stack_trace_print_writer(s)
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ThreadDeath::fill_in_stack_trace(self : ThreadDeath) -> Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ThreadDeath::stack_trace(
  self : ThreadDeath,
) -> @JniRuntime.JObjectArray[StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ThreadDeath::set_stack_trace(
  self : ThreadDeath,
  stack_trace : @JniRuntime.JObjectArray[StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : IsThrowable] ThreadDeath::add_suppressed(
  self : ThreadDeath,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ThreadDeath::suppressed(
  self : ThreadDeath,
) -> @JniRuntime.JObjectArray[Throwable] {
  self.as_throwable().suppressed()
}
