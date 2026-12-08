///|
/// Docs: <https://developer.android.com/reference/android/database/SQLException>
/// java: android.database.SQLException
pub struct SQLException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLException with fn from_jobject(obj) {
  SQLException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLException with fn static_class_name() {
  Some(b"android/database/SQLException")
}

///|
pub impl Eq for SQLException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLException with Eq::{equal, not_equal}

///|
pub extend SQLException with Hash::{hash_combine, hash}

///|
pub extend SQLException with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLException with fn to_repr(self) {
  @debug.Repr::opaque_("SQLException", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SQLException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLException {
  fn as_sql_exception(Self) -> SQLException
}

///|
pub impl IsSQLException for SQLException with fn as_sql_exception(self) {
  self
}

///|
pub extend SQLException with IsSQLException::{as_sql_exception}

///|
pub impl @JavaIo.IsSerializable for SQLException with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SQLException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for SQLException with fn as_exception(self) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend SQLException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for SQLException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for SQLException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend SQLException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for SQLException with fn as_throwable(self) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend SQLException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_sql_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/SQLException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/SQLException#SQLException()>
pub fn SQLException::new() -> SQLException {
  let made = m_sql_exception__new.invoke_new_0()
  match made {
    Some(obj) => SQLException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sql_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/SQLException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/SQLException#SQLException(java.lang.String)>
pub fn SQLException::new_string(error : String) -> SQLException {
  let args = m_sql_exception__new_string.borrow_args(1)
  args.set_string(0, error)
  let made = m_sql_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_sql_exception__new_string.release_args()
  match made {
    Some(obj) => SQLException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sql_exception__new_string_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/SQLException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/SQLException#SQLException(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLException::new_string_throwable(
  error : String,
  cause : T,
) -> SQLException {
  let args = m_sql_exception__new_string_throwable.borrow_args(2)
  args.set_string(0, error)
  let held1 = cause.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let made = m_sql_exception__new_string_throwable.invoke_new(args)
  args.drop_locals()
  m_sql_exception__new_string_throwable.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SQLException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLException::cast(obj : T) -> SQLException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SQLException::message(self : SQLException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SQLException::localized_message(self : SQLException) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SQLException::cause(self : SQLException) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLException::init_cause(
  self : SQLException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SQLException::to_string_(self : SQLException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SQLException::print_stack_trace(self : SQLException) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SQLException::fill_in_stack_trace(
  self : SQLException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SQLException::stack_trace(
  self : SQLException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SQLException::set_stack_trace(
  self : SQLException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLException::add_suppressed(
  self : SQLException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SQLException::suppressed(
  self : SQLException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
