///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOutOfMemoryException>
/// java: android.database.sqlite.SQLiteOutOfMemoryException
pub struct SQLiteOutOfMemoryException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SQLiteOutOfMemoryException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SQLiteOutOfMemoryException with fn from_jobject(
  obj,
) {
  SQLiteOutOfMemoryException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SQLiteOutOfMemoryException with fn static_class_name() {
  Some(b"android/database/sqlite/SQLiteOutOfMemoryException")
}

///|
pub impl Eq for SQLiteOutOfMemoryException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SQLiteOutOfMemoryException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SQLiteOutOfMemoryException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SQLiteOutOfMemoryException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SQLiteOutOfMemoryException with Eq::{equal, not_equal}

///|
pub extend SQLiteOutOfMemoryException with Hash::{hash_combine, hash}

///|
pub extend SQLiteOutOfMemoryException with Show::{output, to_string}

///|
pub impl @debug.Debug for SQLiteOutOfMemoryException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SQLiteOutOfMemoryException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SQLiteOutOfMemoryException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSQLiteOutOfMemoryException {
  fn as_sq_lite_out_of_memory_exception(Self) -> SQLiteOutOfMemoryException
}

///|
pub impl IsSQLiteOutOfMemoryException for SQLiteOutOfMemoryException with fn as_sq_lite_out_of_memory_exception(
  self,
) {
  self
}

///|
pub extend SQLiteOutOfMemoryException with IsSQLiteOutOfMemoryException::{
  as_sq_lite_out_of_memory_exception,
}

///|
pub impl @AndroidDatabase.IsSQLException for SQLiteOutOfMemoryException with fn as_sql_exception(
  self,
) {
  @AndroidDatabase.SQLException::from_jobject(self.0)
}

///|
pub extend SQLiteOutOfMemoryException with @AndroidDatabase.IsSQLException::{
  as_sql_exception,
}

///|
pub impl IsSQLiteException for SQLiteOutOfMemoryException with fn as_sq_lite_exception(
  self,
) {
  SQLiteException::from_jobject(self.0)
}

///|
pub extend SQLiteOutOfMemoryException with IsSQLiteException::{
  as_sq_lite_exception,
}

///|
pub impl @JavaIo.IsSerializable for SQLiteOutOfMemoryException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SQLiteOutOfMemoryException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for SQLiteOutOfMemoryException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend SQLiteOutOfMemoryException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for SQLiteOutOfMemoryException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SQLiteOutOfMemoryException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for SQLiteOutOfMemoryException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend SQLiteOutOfMemoryException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for SQLiteOutOfMemoryException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend SQLiteOutOfMemoryException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_sq_lite_out_of_memory_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOutOfMemoryException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOutOfMemoryException#SQLiteOutOfMemoryException()>
pub fn SQLiteOutOfMemoryException::new() -> SQLiteOutOfMemoryException {
  let made = m_sq_lite_out_of_memory_exception__new.invoke_new_0()
  match made {
    Some(obj) => SQLiteOutOfMemoryException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteOutOfMemoryException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sq_lite_out_of_memory_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/sqlite/SQLiteOutOfMemoryException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/sqlite/SQLiteOutOfMemoryException#SQLiteOutOfMemoryException(java.lang.String)>
pub fn SQLiteOutOfMemoryException::new_string(
  error : String,
) -> SQLiteOutOfMemoryException {
  let args = m_sq_lite_out_of_memory_exception__new_string.borrow_args(1)
  args.set_string(0, error)
  let made = m_sq_lite_out_of_memory_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_sq_lite_out_of_memory_exception__new_string.release_args()
  match made {
    Some(obj) => SQLiteOutOfMemoryException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SQLiteOutOfMemoryException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SQLiteOutOfMemoryException::cast(
  obj : T,
) -> SQLiteOutOfMemoryException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SQLiteOutOfMemoryException::message(
  self : SQLiteOutOfMemoryException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SQLiteOutOfMemoryException::localized_message(
  self : SQLiteOutOfMemoryException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SQLiteOutOfMemoryException::cause(
  self : SQLiteOutOfMemoryException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLiteOutOfMemoryException::init_cause(
  self : SQLiteOutOfMemoryException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SQLiteOutOfMemoryException::to_string_(
  self : SQLiteOutOfMemoryException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SQLiteOutOfMemoryException::print_stack_trace(
  self : SQLiteOutOfMemoryException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SQLiteOutOfMemoryException::fill_in_stack_trace(
  self : SQLiteOutOfMemoryException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SQLiteOutOfMemoryException::stack_trace(
  self : SQLiteOutOfMemoryException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SQLiteOutOfMemoryException::set_stack_trace(
  self : SQLiteOutOfMemoryException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SQLiteOutOfMemoryException::add_suppressed(
  self : SQLiteOutOfMemoryException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SQLiteOutOfMemoryException::suppressed(
  self : SQLiteOutOfMemoryException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
