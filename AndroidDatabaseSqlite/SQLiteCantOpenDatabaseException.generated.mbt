///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCantOpenDatabaseException>
/// java: android.database.sqlite.SQLiteCantOpenDatabaseException
pub struct SQLiteCantOpenDatabaseException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteCantOpenDatabaseException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteCantOpenDatabaseException with fn from_jobject(
  obj,
) {
  SQLiteCantOpenDatabaseException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteCantOpenDatabaseException with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteCantOpenDatabaseException")
}

///|
pub impl Eq for SQLiteCantOpenDatabaseException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteCantOpenDatabaseException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteCantOpenDatabaseException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteCantOpenDatabaseException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteCantOpenDatabaseException with Eq::{equal, not_equal}

///|
pub extend SQLiteCantOpenDatabaseException with Hash::{hash_combine, hash}

///|
pub extend SQLiteCantOpenDatabaseException with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteCantOpenDatabaseException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteCantOpenDatabaseException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteCantOpenDatabaseException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteCantOpenDatabaseException {
  fn as_sq_lite_cant_open_database_exception(Self) -> SQLiteCantOpenDatabaseException
}

///|
pub impl IsSQLiteCantOpenDatabaseException for SQLiteCantOpenDatabaseException with fn as_sq_lite_cant_open_database_exception(
  self,
) {
  self
}

///|
pub extend SQLiteCantOpenDatabaseException with IsSQLiteCantOpenDatabaseException::{
  as_sq_lite_cant_open_database_exception,
}

///|
pub impl @AndroidDatabase.IsSQLException for SQLiteCantOpenDatabaseException with fn as_sql_exception(
  self,
) {
  @AndroidDatabase.SQLException::from_jobject(self.0)
}

///|
pub extend SQLiteCantOpenDatabaseException with @AndroidDatabase.IsSQLException::{
  as_sql_exception,
}

///|
pub impl IsSQLiteException for SQLiteCantOpenDatabaseException with fn as_sq_lite_exception(
  self,
) {
  SQLiteException::from_jobject(self.0)
}

///|
pub extend SQLiteCantOpenDatabaseException with IsSQLiteException::{
  as_sq_lite_exception,
}

///|
pub impl @JavaIo.IsSerializable for SQLiteCantOpenDatabaseException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SQLiteCantOpenDatabaseException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for SQLiteCantOpenDatabaseException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend SQLiteCantOpenDatabaseException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for SQLiteCantOpenDatabaseException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteCantOpenDatabaseException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for SQLiteCantOpenDatabaseException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend SQLiteCantOpenDatabaseException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for SQLiteCantOpenDatabaseException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend SQLiteCantOpenDatabaseException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_sq_lite_cant_open_database_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCantOpenDatabaseException", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCantOpenDatabaseException#SQLiteCantOpenDatabaseException()>
pub fn SQLiteCantOpenDatabaseException::new() -> SQLiteCantOpenDatabaseException {
  let made = m_sq_lite_cant_open_database_exception__new.invoke_new_0()
  match made {
    Some(obj) => SQLiteCantOpenDatabaseException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteCantOpenDatabaseException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sq_lite_cant_open_database_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteCantOpenDatabaseException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteCantOpenDatabaseException#SQLiteCantOpenDatabaseException(java.lang.String)>
pub fn SQLiteCantOpenDatabaseException::new_string(
  error : String,
) -> SQLiteCantOpenDatabaseException {
  let args = m_sq_lite_cant_open_database_exception__new_string.borrow_args(1)
  args.set_string(0, error)
  let made = m_sq_lite_cant_open_database_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_sq_lite_cant_open_database_exception__new_string.release_args()
  match made {
    Some(obj) => SQLiteCantOpenDatabaseException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteCantOpenDatabaseException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteCantOpenDatabaseException::cast(
  obj : T,
) -> SQLiteCantOpenDatabaseException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SQLiteCantOpenDatabaseException::message(
  self : SQLiteCantOpenDatabaseException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SQLiteCantOpenDatabaseException::localized_message(
  self : SQLiteCantOpenDatabaseException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SQLiteCantOpenDatabaseException::cause(
  self : SQLiteCantOpenDatabaseException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLiteCantOpenDatabaseException::init_cause(
  self : SQLiteCantOpenDatabaseException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SQLiteCantOpenDatabaseException::to_string_(
  self : SQLiteCantOpenDatabaseException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SQLiteCantOpenDatabaseException::print_stack_trace(
  self : SQLiteCantOpenDatabaseException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SQLiteCantOpenDatabaseException::fill_in_stack_trace(
  self : SQLiteCantOpenDatabaseException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SQLiteCantOpenDatabaseException::stack_trace(
  self : SQLiteCantOpenDatabaseException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SQLiteCantOpenDatabaseException::set_stack_trace(
  self : SQLiteCantOpenDatabaseException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLiteCantOpenDatabaseException::add_suppressed(
  self : SQLiteCantOpenDatabaseException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SQLiteCantOpenDatabaseException::suppressed(
  self : SQLiteCantOpenDatabaseException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
