///|
/// Thrown by various accessor methods to indicate that the element being requested does not exist.
/// Docs: <https://developer.android.com/reference/java/util/NoSuchElementException>
/// java: java.util.NoSuchElementException
pub struct NoSuchElementException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NoSuchElementException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NoSuchElementException with fn from_jobject(
  obj,
) {
  NoSuchElementException(obj)
}

///|
pub impl @JniRuntime.JavaObject for NoSuchElementException with fn static_class_name() {
  Some(b"java/util/NoSuchElementException")
}

///|
pub impl Eq for NoSuchElementException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NoSuchElementException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NoSuchElementException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NoSuchElementException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NoSuchElementException with Eq::{equal, not_equal}

///|
pub extend NoSuchElementException with Hash::{hash_combine, hash}

///|
pub extend NoSuchElementException with Show::{output, to_string}

///|
pub impl @debug.Debug for NoSuchElementException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NoSuchElementException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NoSuchElementException with @debug.Debug::{to_repr}

///|
pub(open) trait IsNoSuchElementException {
  fn as_no_such_element_exception(Self) -> NoSuchElementException
}

///|
pub impl IsNoSuchElementException for NoSuchElementException with fn as_no_such_element_exception(
  self,
) {
  self
}

///|
pub extend NoSuchElementException with IsNoSuchElementException::{
  as_no_such_element_exception,
}

///|
pub impl @JavaIo.IsSerializable for NoSuchElementException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend NoSuchElementException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for NoSuchElementException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend NoSuchElementException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for NoSuchElementException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NoSuchElementException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for NoSuchElementException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend NoSuchElementException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for NoSuchElementException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend NoSuchElementException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_no_such_element_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NoSuchElementException", b"<init>", b"()V", false,
)

///|
/// Constructs a `NoSuchElementException` with `null` as its error message string.
/// Docs: <https://developer.android.com/reference/java/util/NoSuchElementException#NoSuchElementException()>
pub fn NoSuchElementException::new() -> NoSuchElementException {
  let made = m_no_such_element_exception__new.invoke_new_0()
  match made {
    Some(obj) => NoSuchElementException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchElementException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_such_element_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NoSuchElementException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a `NoSuchElementException`, saving a reference to the error message string `s` for later retrieval by the `getMessage` method.
/// Docs: <https://developer.android.com/reference/java/util/NoSuchElementException#NoSuchElementException(java.lang.String)>
pub fn NoSuchElementException::new_string(s : String) -> NoSuchElementException {
  let args = m_no_such_element_exception__new_string.borrow_args(1)
  args.set_string(0, s)
  let made = m_no_such_element_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_no_such_element_exception__new_string.release_args()
  match made {
    Some(obj) => NoSuchElementException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchElementException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_no_such_element_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NoSuchElementException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a `NoSuchElementException` with the specified detail message and cause.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/NoSuchElementException#NoSuchElementException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NoSuchElementException::new_string_throwable(
  s : String,
  cause : T,
) -> NoSuchElementException raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_no_such_element_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, s)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_no_such_element_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_no_such_element_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NoSuchElementException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchElementException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn NoSuchElementException::new_string_throwable_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_no_such_element_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/NoSuchElementException", b"<init>", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Constructs a `NoSuchElementException` with the specified cause.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/util/NoSuchElementException#NoSuchElementException(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NoSuchElementException::new_throwable(
  cause : T,
) -> NoSuchElementException raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let made = m_no_such_element_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => NoSuchElementException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NoSuchElementException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn NoSuchElementException::new_throwable_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] NoSuchElementException::cast(
  obj : T,
) -> NoSuchElementException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn NoSuchElementException::message(
  self : NoSuchElementException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn NoSuchElementException::localized_message(
  self : NoSuchElementException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn NoSuchElementException::cause(
  self : NoSuchElementException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NoSuchElementException::init_cause(
  self : NoSuchElementException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn NoSuchElementException::to_string_(
  self : NoSuchElementException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn NoSuchElementException::print_stack_trace(
  self : NoSuchElementException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn NoSuchElementException::fill_in_stack_trace(
  self : NoSuchElementException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn NoSuchElementException::stack_trace(
  self : NoSuchElementException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn NoSuchElementException::set_stack_trace(
  self : NoSuchElementException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] NoSuchElementException::add_suppressed(
  self : NoSuchElementException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn NoSuchElementException::suppressed(
  self : NoSuchElementException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
