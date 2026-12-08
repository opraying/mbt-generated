///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabaseLockedException>
/// java: android.database.sqlite.SQLiteDatabaseLockedException
pub struct SQLiteDatabaseLockedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabaseLockedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabaseLockedException with fn from_jobject(
  obj,
) {
  SQLiteDatabaseLockedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteDatabaseLockedException with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteDatabaseLockedException")
}

///|
pub impl Eq for SQLiteDatabaseLockedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteDatabaseLockedException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteDatabaseLockedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteDatabaseLockedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteDatabaseLockedException with Eq::{equal, not_equal}

///|
pub extend SQLiteDatabaseLockedException with Hash::{hash_combine, hash}

///|
pub extend SQLiteDatabaseLockedException with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteDatabaseLockedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteDatabaseLockedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteDatabaseLockedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteDatabaseLockedException {
  fn as_sq_lite_database_locked_exception(Self) -> SQLiteDatabaseLockedException
}

///|
pub impl IsSQLiteDatabaseLockedException for SQLiteDatabaseLockedException with fn as_sq_lite_database_locked_exception(
  self,
) {
  self
}

///|
pub extend SQLiteDatabaseLockedException with IsSQLiteDatabaseLockedException::{
  as_sq_lite_database_locked_exception,
}

///|
pub impl @AndroidDatabase.IsSQLException for SQLiteDatabaseLockedException with fn as_sql_exception(
  self,
) {
  @AndroidDatabase.SQLException::from_jobject(self.0)
}

///|
pub extend SQLiteDatabaseLockedException with @AndroidDatabase.IsSQLException::{
  as_sql_exception,
}

///|
pub impl IsSQLiteException for SQLiteDatabaseLockedException with fn as_sq_lite_exception(
  self,
) {
  SQLiteException::from_jobject(self.0)
}

///|
pub extend SQLiteDatabaseLockedException with IsSQLiteException::{
  as_sq_lite_exception,
}

///|
pub impl @JavaIo.IsSerializable for SQLiteDatabaseLockedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SQLiteDatabaseLockedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for SQLiteDatabaseLockedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend SQLiteDatabaseLockedException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for SQLiteDatabaseLockedException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteDatabaseLockedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for SQLiteDatabaseLockedException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend SQLiteDatabaseLockedException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for SQLiteDatabaseLockedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend SQLiteDatabaseLockedException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_sq_lite_database_locked_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabaseLockedException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabaseLockedException#SQLiteDatabaseLockedException()>
pub fn SQLiteDatabaseLockedException::new() -> SQLiteDatabaseLockedException {
  let made = m_sq_lite_database_locked_exception__new.invoke_new_0()
  match made {
    Some(obj) => SQLiteDatabaseLockedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabaseLockedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sq_lite_database_locked_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteDatabaseLockedException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteDatabaseLockedException#SQLiteDatabaseLockedException(java.lang.String)>
pub fn SQLiteDatabaseLockedException::new_string(
  error : String,
) -> SQLiteDatabaseLockedException {
  let args = m_sq_lite_database_locked_exception__new_string.borrow_args(1)
  args.set_string(0, error)
  let made = m_sq_lite_database_locked_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_sq_lite_database_locked_exception__new_string.release_args()
  match made {
    Some(obj) => SQLiteDatabaseLockedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteDatabaseLockedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteDatabaseLockedException::cast(
  obj : T,
) -> SQLiteDatabaseLockedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SQLiteDatabaseLockedException::message(
  self : SQLiteDatabaseLockedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SQLiteDatabaseLockedException::localized_message(
  self : SQLiteDatabaseLockedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SQLiteDatabaseLockedException::cause(
  self : SQLiteDatabaseLockedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLiteDatabaseLockedException::init_cause(
  self : SQLiteDatabaseLockedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SQLiteDatabaseLockedException::to_string_(
  self : SQLiteDatabaseLockedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SQLiteDatabaseLockedException::print_stack_trace(
  self : SQLiteDatabaseLockedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SQLiteDatabaseLockedException::fill_in_stack_trace(
  self : SQLiteDatabaseLockedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SQLiteDatabaseLockedException::stack_trace(
  self : SQLiteDatabaseLockedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SQLiteDatabaseLockedException::set_stack_trace(
  self : SQLiteDatabaseLockedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLiteDatabaseLockedException::add_suppressed(
  self : SQLiteDatabaseLockedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SQLiteDatabaseLockedException::suppressed(
  self : SQLiteDatabaseLockedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
