///|
/// This exception may be thrown by methods that have detected concurrent modification of an object when such modification is not permissible.
/// Docs: <https://developer.android.com/reference/java/util/ConcurrentModificationException>
/// java: java.util.ConcurrentModificationException
pub struct ConcurrentModificationException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConcurrentModificationException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConcurrentModificationException with fn from_jobject(
  obj,
) {
  ConcurrentModificationException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConcurrentModificationException with fn static_class_name() {
  Some(b"java/util/ConcurrentModificationException")
}

///|
pub impl Eq for ConcurrentModificationException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConcurrentModificationException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConcurrentModificationException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConcurrentModificationException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConcurrentModificationException with Eq::{equal, not_equal}

///|
pub extend ConcurrentModificationException with Hash::{hash_combine, hash}

///|
pub extend ConcurrentModificationException with Show::{output, to_string}

///|
pub impl @debug.Debug for ConcurrentModificationException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConcurrentModificationException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConcurrentModificationException with @debug.Debug::{to_repr}

///|
pub(open) trait IsConcurrentModificationException {
  fn as_concurrent_modification_exception(Self) -> ConcurrentModificationException
}

///|
pub impl IsConcurrentModificationException for ConcurrentModificationException with fn as_concurrent_modification_exception(
  self,
) {
  self
}

///|
pub extend ConcurrentModificationException with IsConcurrentModificationException::{
  as_concurrent_modification_exception,
}

///|
pub impl @JavaIo.IsSerializable for ConcurrentModificationException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ConcurrentModificationException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ConcurrentModificationException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ConcurrentModificationException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for ConcurrentModificationException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConcurrentModificationException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for ConcurrentModificationException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend ConcurrentModificationException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for ConcurrentModificationException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ConcurrentModificationException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_concurrent_modification_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ConcurrentModificationException", b"<init>", b"()V", false,
)

///|
/// Constructs a ConcurrentModificationException with no detail message.
/// Docs: <https://developer.android.com/reference/java/util/ConcurrentModificationException#ConcurrentModificationException()>
pub fn ConcurrentModificationException::new() -> ConcurrentModificationException {
  let made = m_concurrent_modification_exception__new.invoke_new_0()
  match made {
    Some(obj) => ConcurrentModificationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConcurrentModificationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_concurrent_modification_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ConcurrentModificationException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a `ConcurrentModificationException` with the specified detail message.
/// Docs: <https://developer.android.com/reference/java/util/ConcurrentModificationException#ConcurrentModificationException(java.lang.String)>
pub fn ConcurrentModificationException::new_string(
  message : String,
) -> ConcurrentModificationException {
  let args = m_concurrent_modification_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_concurrent_modification_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_concurrent_modification_exception__new_string.release_args()
  match made {
    Some(obj) => ConcurrentModificationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConcurrentModificationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_concurrent_modification_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ConcurrentModificationException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new exception with the specified detail message and cause.
/// Docs: <https://developer.android.com/reference/java/util/ConcurrentModificationException#ConcurrentModificationException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ConcurrentModificationException::new_string_throwable(
  message : String,
  cause : T,
) -> ConcurrentModificationException {
  let args = m_concurrent_modification_exception__new_string_throwable.borrow_args(
    2,
  )
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_concurrent_modification_exception__new_string_throwable.invoke_new(
    args,
  )
  args.drop_locals()
  m_concurrent_modification_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ConcurrentModificationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConcurrentModificationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_concurrent_modification_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/ConcurrentModificationException", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Constructs a new exception with the specified cause and a detail message of `(cause==null ? null : cause.toString())` (which typically contains the class and detail message of `cause`.
/// Docs: <https://developer.android.com/reference/java/util/ConcurrentModificationException#ConcurrentModificationException(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ConcurrentModificationException::new_throwable(
  cause : T,
) -> ConcurrentModificationException {
  let made = m_concurrent_modification_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => ConcurrentModificationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConcurrentModificationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConcurrentModificationException::cast(
  obj : T,
) -> ConcurrentModificationException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ConcurrentModificationException::message(
  self : ConcurrentModificationException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ConcurrentModificationException::localized_message(
  self : ConcurrentModificationException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ConcurrentModificationException::cause(
  self : ConcurrentModificationException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ConcurrentModificationException::init_cause(
  self : ConcurrentModificationException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ConcurrentModificationException::to_string_(
  self : ConcurrentModificationException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ConcurrentModificationException::print_stack_trace(
  self : ConcurrentModificationException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ConcurrentModificationException::fill_in_stack_trace(
  self : ConcurrentModificationException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ConcurrentModificationException::stack_trace(
  self : ConcurrentModificationException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ConcurrentModificationException::set_stack_trace(
  self : ConcurrentModificationException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ConcurrentModificationException::add_suppressed(
  self : ConcurrentModificationException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ConcurrentModificationException::suppressed(
  self : ConcurrentModificationException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
