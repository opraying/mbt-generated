///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteConstraintException>
/// java: android.database.sqlite.SQLiteConstraintException
pub struct SQLiteConstraintException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteConstraintException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteConstraintException with fn from_jobject(
  obj,
) {
  SQLiteConstraintException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteConstraintException with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteConstraintException")
}

///|
pub impl Eq for SQLiteConstraintException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteConstraintException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteConstraintException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteConstraintException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteConstraintException with Eq::{equal, not_equal}

///|
pub extend SQLiteConstraintException with Hash::{hash_combine, hash}

///|
pub extend SQLiteConstraintException with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteConstraintException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteConstraintException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteConstraintException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteConstraintException {
  fn as_sq_lite_constraint_exception(Self) -> SQLiteConstraintException
}

///|
pub impl IsSQLiteConstraintException for SQLiteConstraintException with fn as_sq_lite_constraint_exception(
  self,
) {
  self
}

///|
pub extend SQLiteConstraintException with IsSQLiteConstraintException::{
  as_sq_lite_constraint_exception,
}

///|
pub impl @AndroidDatabase.IsSQLException for SQLiteConstraintException with fn as_sql_exception(
  self,
) {
  @AndroidDatabase.SQLException::from_jobject(self.0)
}

///|
pub extend SQLiteConstraintException with @AndroidDatabase.IsSQLException::{
  as_sql_exception,
}

///|
pub impl IsSQLiteException for SQLiteConstraintException with fn as_sq_lite_exception(
  self,
) {
  SQLiteException::from_jobject(self.0)
}

///|
pub extend SQLiteConstraintException with IsSQLiteException::{
  as_sq_lite_exception,
}

///|
pub impl @JavaIo.IsSerializable for SQLiteConstraintException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SQLiteConstraintException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for SQLiteConstraintException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend SQLiteConstraintException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for SQLiteConstraintException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteConstraintException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for SQLiteConstraintException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend SQLiteConstraintException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for SQLiteConstraintException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend SQLiteConstraintException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_sq_lite_constraint_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteConstraintException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteConstraintException#SQLiteConstraintException()>
pub fn SQLiteConstraintException::new() -> SQLiteConstraintException {
  let made = m_sq_lite_constraint_exception__new.invoke_new_0()
  match made {
    Some(obj) => SQLiteConstraintException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteConstraintException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sq_lite_constraint_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteConstraintException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteConstraintException#SQLiteConstraintException(java.lang.String)>
pub fn SQLiteConstraintException::new_string(
  error : String,
) -> SQLiteConstraintException {
  let args = m_sq_lite_constraint_exception__new_string.borrow_args(1)
  args.set_string(0, error)
  let made = m_sq_lite_constraint_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_sq_lite_constraint_exception__new_string.release_args()
  match made {
    Some(obj) => SQLiteConstraintException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteConstraintException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteConstraintException::cast(
  obj : T,
) -> SQLiteConstraintException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SQLiteConstraintException::message(
  self : SQLiteConstraintException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SQLiteConstraintException::localized_message(
  self : SQLiteConstraintException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SQLiteConstraintException::cause(
  self : SQLiteConstraintException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLiteConstraintException::init_cause(
  self : SQLiteConstraintException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SQLiteConstraintException::to_string_(
  self : SQLiteConstraintException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SQLiteConstraintException::print_stack_trace(
  self : SQLiteConstraintException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SQLiteConstraintException::fill_in_stack_trace(
  self : SQLiteConstraintException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SQLiteConstraintException::stack_trace(
  self : SQLiteConstraintException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SQLiteConstraintException::set_stack_trace(
  self : SQLiteConstraintException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLiteConstraintException::add_suppressed(
  self : SQLiteConstraintException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SQLiteConstraintException::suppressed(
  self : SQLiteConstraintException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
