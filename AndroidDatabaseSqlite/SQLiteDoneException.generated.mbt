///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDoneException>
/// java: android.database.sqlite.SQLiteDoneException
pub struct SQLiteDoneException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteDoneException with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteDoneException with fn from_jobject(
  obj,
) {
  SQLiteDoneException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteDoneException with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteDoneException")
}

///|
pub impl Eq for SQLiteDoneException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteDoneException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteDoneException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteDoneException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteDoneException with Eq::{equal, not_equal}

///|
pub extend SQLiteDoneException with Hash::{hash_combine, hash}

///|
pub extend SQLiteDoneException with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteDoneException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteDoneException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteDoneException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteDoneException {
  fn as_sq_lite_done_exception(Self) -> SQLiteDoneException
}

///|
pub impl IsSQLiteDoneException for SQLiteDoneException with fn as_sq_lite_done_exception(
  self,
) {
  self
}

///|
pub extend SQLiteDoneException with IsSQLiteDoneException::{
  as_sq_lite_done_exception,
}

///|
pub impl @AndroidDatabase.IsSQLException for SQLiteDoneException with fn as_sql_exception(
  self,
) {
  @AndroidDatabase.SQLException::from_jobject(self.0)
}

///|
pub extend SQLiteDoneException with @AndroidDatabase.IsSQLException::{
  as_sql_exception,
}

///|
pub impl IsSQLiteException for SQLiteDoneException with fn as_sq_lite_exception(
  self,
) {
  SQLiteException::from_jobject(self.0)
}

///|
pub extend SQLiteDoneException with IsSQLiteException::{as_sq_lite_exception}

///|
pub impl @JavaIo.IsSerializable for SQLiteDoneException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SQLiteDoneException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for SQLiteDoneException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend SQLiteDoneException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for SQLiteDoneException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteDoneException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for SQLiteDoneException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend SQLiteDoneException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for SQLiteDoneException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend SQLiteDoneException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_sq_lite_done_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDoneException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDoneException#SQLiteDoneException()>
pub fn SQLiteDoneException::new() -> SQLiteDoneException {
  let made = m_sq_lite_done_exception__new.invoke_new_0()
  match made {
    Some(obj) => SQLiteDoneException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteDoneException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sq_lite_done_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDoneException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDoneException#SQLiteDoneException(java.lang.String)>
pub fn SQLiteDoneException::new_string(error : String) -> SQLiteDoneException {
  let args = m_sq_lite_done_exception__new_string.borrow_args(1)
  args.set_string(0, error)
  let made = m_sq_lite_done_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_sq_lite_done_exception__new_string.release_args()
  match made {
    Some(obj) => SQLiteDoneException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteDoneException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteDoneException::cast(
  obj : T,
) -> SQLiteDoneException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SQLiteDoneException::message(self : SQLiteDoneException) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SQLiteDoneException::localized_message(
  self : SQLiteDoneException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SQLiteDoneException::cause(
  self : SQLiteDoneException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLiteDoneException::init_cause(
  self : SQLiteDoneException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SQLiteDoneException::to_string_(self : SQLiteDoneException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SQLiteDoneException::print_stack_trace(
  self : SQLiteDoneException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SQLiteDoneException::fill_in_stack_trace(
  self : SQLiteDoneException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SQLiteDoneException::stack_trace(
  self : SQLiteDoneException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SQLiteDoneException::set_stack_trace(
  self : SQLiteDoneException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLiteDoneException::add_suppressed(
  self : SQLiteDoneException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SQLiteDoneException::suppressed(
  self : SQLiteDoneException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
