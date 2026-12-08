///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteReadOnlyDatabaseException>
/// java: android.database.sqlite.SQLiteReadOnlyDatabaseException
pub struct SQLiteReadOnlyDatabaseException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteReadOnlyDatabaseException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteReadOnlyDatabaseException with fn from_jobject(
  obj,
) {
  SQLiteReadOnlyDatabaseException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteReadOnlyDatabaseException with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteReadOnlyDatabaseException")
}

///|
pub impl Eq for SQLiteReadOnlyDatabaseException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteReadOnlyDatabaseException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteReadOnlyDatabaseException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteReadOnlyDatabaseException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteReadOnlyDatabaseException with Eq::{equal, not_equal}

///|
pub extend SQLiteReadOnlyDatabaseException with Hash::{hash_combine, hash}

///|
pub extend SQLiteReadOnlyDatabaseException with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteReadOnlyDatabaseException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteReadOnlyDatabaseException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteReadOnlyDatabaseException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteReadOnlyDatabaseException {
  fn as_sq_lite_read_only_database_exception(Self) -> SQLiteReadOnlyDatabaseException
}

///|
pub impl IsSQLiteReadOnlyDatabaseException for SQLiteReadOnlyDatabaseException with fn as_sq_lite_read_only_database_exception(
  self,
) {
  self
}

///|
pub extend SQLiteReadOnlyDatabaseException with IsSQLiteReadOnlyDatabaseException::{
  as_sq_lite_read_only_database_exception,
}

///|
pub impl @AndroidDatabase.IsSQLException for SQLiteReadOnlyDatabaseException with fn as_sql_exception(
  self,
) {
  @AndroidDatabase.SQLException::from_jobject(self.0)
}

///|
pub extend SQLiteReadOnlyDatabaseException with @AndroidDatabase.IsSQLException::{
  as_sql_exception,
}

///|
pub impl IsSQLiteException for SQLiteReadOnlyDatabaseException with fn as_sq_lite_exception(
  self,
) {
  SQLiteException::from_jobject(self.0)
}

///|
pub extend SQLiteReadOnlyDatabaseException with IsSQLiteException::{
  as_sq_lite_exception,
}

///|
pub impl @JavaIo.IsSerializable for SQLiteReadOnlyDatabaseException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SQLiteReadOnlyDatabaseException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for SQLiteReadOnlyDatabaseException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend SQLiteReadOnlyDatabaseException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for SQLiteReadOnlyDatabaseException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteReadOnlyDatabaseException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for SQLiteReadOnlyDatabaseException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend SQLiteReadOnlyDatabaseException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for SQLiteReadOnlyDatabaseException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend SQLiteReadOnlyDatabaseException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_sq_lite_read_only_database_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteReadOnlyDatabaseException", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteReadOnlyDatabaseException#SQLiteReadOnlyDatabaseException()>
pub fn SQLiteReadOnlyDatabaseException::new() -> SQLiteReadOnlyDatabaseException {
  let made = m_sq_lite_read_only_database_exception__new.invoke_new_0()
  match made {
    Some(obj) => SQLiteReadOnlyDatabaseException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteReadOnlyDatabaseException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sq_lite_read_only_database_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteReadOnlyDatabaseException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteReadOnlyDatabaseException#SQLiteReadOnlyDatabaseException(java.lang.String)>
pub fn SQLiteReadOnlyDatabaseException::new_string(
  error : String,
) -> SQLiteReadOnlyDatabaseException {
  let args = m_sq_lite_read_only_database_exception__new_string.borrow_args(1)
  args.set_string(0, error)
  let made = m_sq_lite_read_only_database_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_sq_lite_read_only_database_exception__new_string.release_args()
  match made {
    Some(obj) => SQLiteReadOnlyDatabaseException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteReadOnlyDatabaseException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteReadOnlyDatabaseException::cast(
  obj : T,
) -> SQLiteReadOnlyDatabaseException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SQLiteReadOnlyDatabaseException::message(
  self : SQLiteReadOnlyDatabaseException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SQLiteReadOnlyDatabaseException::localized_message(
  self : SQLiteReadOnlyDatabaseException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SQLiteReadOnlyDatabaseException::cause(
  self : SQLiteReadOnlyDatabaseException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLiteReadOnlyDatabaseException::init_cause(
  self : SQLiteReadOnlyDatabaseException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SQLiteReadOnlyDatabaseException::to_string_(
  self : SQLiteReadOnlyDatabaseException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SQLiteReadOnlyDatabaseException::print_stack_trace(
  self : SQLiteReadOnlyDatabaseException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SQLiteReadOnlyDatabaseException::fill_in_stack_trace(
  self : SQLiteReadOnlyDatabaseException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SQLiteReadOnlyDatabaseException::stack_trace(
  self : SQLiteReadOnlyDatabaseException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SQLiteReadOnlyDatabaseException::set_stack_trace(
  self : SQLiteReadOnlyDatabaseException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLiteReadOnlyDatabaseException::add_suppressed(
  self : SQLiteReadOnlyDatabaseException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SQLiteReadOnlyDatabaseException::suppressed(
  self : SQLiteReadOnlyDatabaseException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
