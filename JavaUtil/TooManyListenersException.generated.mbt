///|
/// The `TooManyListenersException ` Exception is used as part of the Java Event model to annotate and implement a unicast special case of a multicast Event Source.
/// Docs: <https://developer.android.com/reference/java/util/TooManyListenersException>
/// java: java.util.TooManyListenersException
pub struct TooManyListenersException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TooManyListenersException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TooManyListenersException with fn from_jobject(
  obj,
) {
  TooManyListenersException(obj)
}

///|
pub impl @JniRuntime.JavaObject for TooManyListenersException with fn static_class_name() {
  Some(b"java/util/TooManyListenersException")
}

///|
pub impl Eq for TooManyListenersException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TooManyListenersException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TooManyListenersException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TooManyListenersException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TooManyListenersException with Eq::{equal, not_equal}

///|
pub extend TooManyListenersException with Hash::{hash_combine, hash}

///|
pub extend TooManyListenersException with Show::{output, to_string}

///|
pub impl @debug.Debug for TooManyListenersException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TooManyListenersException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TooManyListenersException with @debug.Debug::{to_repr}

///|
pub(open) trait IsTooManyListenersException {
  fn as_too_many_listeners_exception(Self) -> TooManyListenersException
}

///|
pub impl IsTooManyListenersException for TooManyListenersException with fn as_too_many_listeners_exception(
  self,
) {
  self
}

///|
pub extend TooManyListenersException with IsTooManyListenersException::{
  as_too_many_listeners_exception,
}

///|
pub impl @JavaIo.IsSerializable for TooManyListenersException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend TooManyListenersException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for TooManyListenersException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend TooManyListenersException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for TooManyListenersException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TooManyListenersException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for TooManyListenersException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend TooManyListenersException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_too_many_listeners_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TooManyListenersException", b"<init>", b"()V", false,
)

///|
/// Constructs a TooManyListenersException with no detail message.
/// Docs: <https://developer.android.com/reference/java/util/TooManyListenersException#TooManyListenersException()>
pub fn TooManyListenersException::new() -> TooManyListenersException {
  let made = m_too_many_listeners_exception__new.invoke_new_0()
  match made {
    Some(obj) => TooManyListenersException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TooManyListenersException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_too_many_listeners_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/TooManyListenersException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a TooManyListenersException with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/util/TooManyListenersException#TooManyListenersException(java.lang.String)>
pub fn TooManyListenersException::new_string(
  s : String,
) -> TooManyListenersException {
  let args = m_too_many_listeners_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_too_many_listeners_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_too_many_listeners_exception__new_string.release_args()
  match made {
    Some(obj) => TooManyListenersException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TooManyListenersException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] TooManyListenersException::cast(
  obj : T,
) -> TooManyListenersException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn TooManyListenersException::message(
  self : TooManyListenersException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn TooManyListenersException::localized_message(
  self : TooManyListenersException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn TooManyListenersException::cause(
  self : TooManyListenersException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] TooManyListenersException::init_cause(
  self : TooManyListenersException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn TooManyListenersException::to_string_(
  self : TooManyListenersException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn TooManyListenersException::print_stack_trace(
  self : TooManyListenersException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn TooManyListenersException::fill_in_stack_trace(
  self : TooManyListenersException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn TooManyListenersException::stack_trace(
  self : TooManyListenersException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn TooManyListenersException::set_stack_trace(
  self : TooManyListenersException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] TooManyListenersException::add_suppressed(
  self : TooManyListenersException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn TooManyListenersException::suppressed(
  self : TooManyListenersException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
