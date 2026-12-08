///|
/// Thrown when an application of a `ContentProviderOperation` fails due the specified constraints.
/// Docs: <https://developer.android.com/reference/android/content/OperationApplicationException>
/// java: android.content.OperationApplicationException
pub struct OperationApplicationException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OperationApplicationException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OperationApplicationException with fn from_jobject(
  obj,
) {
  OperationApplicationException(obj)
}

///|
pub impl @JniRuntime.JavaObject for OperationApplicationException with fn static_class_name() {
  Some(b"android/content/OperationApplicationException")
}

///|
pub impl Eq for OperationApplicationException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OperationApplicationException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OperationApplicationException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OperationApplicationException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OperationApplicationException with Eq::{equal, not_equal}

///|
pub extend OperationApplicationException with Hash::{hash_combine, hash}

///|
pub extend OperationApplicationException with Show::{output, to_string}

///|
pub impl @debug.Debug for OperationApplicationException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OperationApplicationException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OperationApplicationException with @debug.Debug::{to_repr}

///|
pub(open) trait IsOperationApplicationException {
  fn as_operation_application_exception(Self) -> OperationApplicationException
}

///|
pub impl IsOperationApplicationException for OperationApplicationException with fn as_operation_application_exception(
  self,
) {
  self
}

///|
pub extend OperationApplicationException with IsOperationApplicationException::{
  as_operation_application_exception,
}

///|
pub impl @JavaIo.IsSerializable for OperationApplicationException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend OperationApplicationException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for OperationApplicationException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend OperationApplicationException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for OperationApplicationException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OperationApplicationException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for OperationApplicationException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend OperationApplicationException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_operation_application_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/OperationApplicationException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/OperationApplicationException#OperationApplicationException()>
pub fn OperationApplicationException::new() -> OperationApplicationException {
  let made = m_operation_application_exception__new.invoke_new_0()
  match made {
    Some(obj) => OperationApplicationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OperationApplicationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_operation_application_exception__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/OperationApplicationException", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/OperationApplicationException#OperationApplicationException(int)>
pub fn OperationApplicationException::new_int(
  num_successful_yield_points : Int32,
) -> OperationApplicationException {
  let made = m_operation_application_exception__new_int.invoke_new_i32(
    num_successful_yield_points,
  )
  match made {
    Some(obj) => OperationApplicationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OperationApplicationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_operation_application_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/OperationApplicationException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/OperationApplicationException#OperationApplicationException(java.lang.String)>
pub fn OperationApplicationException::new_string(
  message : String,
) -> OperationApplicationException {
  let args = m_operation_application_exception__new_string.borrow_args(1)
  args.set_string(0, message)
  let made = m_operation_application_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_operation_application_exception__new_string.release_args()
  match made {
    Some(obj) => OperationApplicationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OperationApplicationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_operation_application_exception__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/OperationApplicationException", b"<init>", b"(Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/OperationApplicationException#OperationApplicationException(java.lang.String,%20int)>
pub fn OperationApplicationException::new_string_int(
  message : String,
  num_successful_yield_points : Int32,
) -> OperationApplicationException {
  let args = m_operation_application_exception__new_string_int.borrow_args(2)
  args.set_string(0, message)
  args.set_i32(1, num_successful_yield_points)
  let made = m_operation_application_exception__new_string_int.invoke_new(args)
  args.drop_locals()
  m_operation_application_exception__new_string_int.release_args()
  match made {
    Some(obj) => OperationApplicationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OperationApplicationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_operation_application_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/OperationApplicationException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/OperationApplicationException#OperationApplicationException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] OperationApplicationException::new_string_throwable(
  message : String,
  cause : T,
) -> OperationApplicationException {
  let args = m_operation_application_exception__new_string_throwable.borrow_args(
    2,
  )
  args.set_string(0, message)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_operation_application_exception__new_string_throwable.invoke_new(
    args,
  )
  args.drop_locals()
  m_operation_application_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => OperationApplicationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OperationApplicationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_operation_application_exception__new_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/OperationApplicationException", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/OperationApplicationException#OperationApplicationException(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] OperationApplicationException::new_throwable(
  cause : T,
) -> OperationApplicationException {
  let made = m_operation_application_exception__new_throwable.invoke_new_obj(
    cause.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => OperationApplicationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OperationApplicationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_operation_application_exception__num_successful_yield_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/OperationApplicationException", b"getNumSuccessfulYieldPoints",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/OperationApplicationException#getNumSuccessfulYieldPoints()>
pub fn OperationApplicationException::num_successful_yield_points(
  self : OperationApplicationException,
) -> Int32 {
  let value = m_operation_application_exception__num_successful_yield_points.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] OperationApplicationException::cast(
  obj : T,
) -> OperationApplicationException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn OperationApplicationException::message(
  self : OperationApplicationException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn OperationApplicationException::localized_message(
  self : OperationApplicationException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn OperationApplicationException::cause(
  self : OperationApplicationException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] OperationApplicationException::init_cause(
  self : OperationApplicationException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn OperationApplicationException::to_string_(
  self : OperationApplicationException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn OperationApplicationException::print_stack_trace(
  self : OperationApplicationException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn OperationApplicationException::fill_in_stack_trace(
  self : OperationApplicationException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn OperationApplicationException::stack_trace(
  self : OperationApplicationException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn OperationApplicationException::set_stack_trace(
  self : OperationApplicationException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] OperationApplicationException::add_suppressed(
  self : OperationApplicationException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn OperationApplicationException::suppressed(
  self : OperationApplicationException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
