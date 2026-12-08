///|
/// Docs: <https://developer.android.com/reference/android/database/CursorIndexOutOfBoundsException>
/// java: android.database.CursorIndexOutOfBoundsException
pub struct CursorIndexOutOfBoundsException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CursorIndexOutOfBoundsException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CursorIndexOutOfBoundsException with fn from_jobject(
  obj,
) {
  CursorIndexOutOfBoundsException(obj)
}

///|
pub impl @JniRuntime.JavaObject for CursorIndexOutOfBoundsException with fn static_class_name() {
  Some(b"android/database/CursorIndexOutOfBoundsException")
}

///|
pub impl Eq for CursorIndexOutOfBoundsException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CursorIndexOutOfBoundsException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CursorIndexOutOfBoundsException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CursorIndexOutOfBoundsException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CursorIndexOutOfBoundsException with Eq::{equal, not_equal}

///|
pub extend CursorIndexOutOfBoundsException with Hash::{hash_combine, hash}

///|
pub extend CursorIndexOutOfBoundsException with Show::{output, to_string}

///|
pub impl @debug.Debug for CursorIndexOutOfBoundsException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CursorIndexOutOfBoundsException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CursorIndexOutOfBoundsException with @debug.Debug::{to_repr}

///|
pub(open) trait IsCursorIndexOutOfBoundsException {
  fn as_cursor_index_out_of_bounds_exception(Self) -> CursorIndexOutOfBoundsException
}

///|
pub impl IsCursorIndexOutOfBoundsException for CursorIndexOutOfBoundsException with fn as_cursor_index_out_of_bounds_exception(
  self,
) {
  self
}

///|
pub extend CursorIndexOutOfBoundsException with IsCursorIndexOutOfBoundsException::{
  as_cursor_index_out_of_bounds_exception,
}

///|
pub impl @JavaIo.IsSerializable for CursorIndexOutOfBoundsException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend CursorIndexOutOfBoundsException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for CursorIndexOutOfBoundsException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend CursorIndexOutOfBoundsException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsIndexOutOfBoundsException for CursorIndexOutOfBoundsException with fn as_index_out_of_bounds_exception(
  self,
) {
  @JavaLang.IndexOutOfBoundsException::from_jobject(self.0)
}

///|
pub extend CursorIndexOutOfBoundsException with @JavaLang.IsIndexOutOfBoundsException::{
  as_index_out_of_bounds_exception,
}

///|
pub impl @JavaLang.IsObject for CursorIndexOutOfBoundsException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CursorIndexOutOfBoundsException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for CursorIndexOutOfBoundsException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend CursorIndexOutOfBoundsException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for CursorIndexOutOfBoundsException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend CursorIndexOutOfBoundsException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_cursor_index_out_of_bounds_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorIndexOutOfBoundsException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorIndexOutOfBoundsException#CursorIndexOutOfBoundsException(java.lang.String)>
pub fn CursorIndexOutOfBoundsException::new(
  message : String,
) -> CursorIndexOutOfBoundsException {
  let args = m_cursor_index_out_of_bounds_exception__new.borrow_args(1)
  args.set_string(0, message)
  let made = m_cursor_index_out_of_bounds_exception__new.invoke_new(args)
  args.drop_locals()
  m_cursor_index_out_of_bounds_exception__new.release_args()
  match made {
    Some(obj) => CursorIndexOutOfBoundsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorIndexOutOfBoundsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cursor_index_out_of_bounds_exception__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/database/CursorIndexOutOfBoundsException", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/database/CursorIndexOutOfBoundsException#CursorIndexOutOfBoundsException(int,%20int)>
pub fn CursorIndexOutOfBoundsException::new_int_int(
  index : Int32,
  size : Int32,
) -> CursorIndexOutOfBoundsException {
  let args = m_cursor_index_out_of_bounds_exception__new_int_int.borrow_args(2)
  args.set_i32(0, index)
  args.set_i32(1, size)
  let made = m_cursor_index_out_of_bounds_exception__new_int_int.invoke_new(
    args,
  )
  m_cursor_index_out_of_bounds_exception__new_int_int.release_args()
  match made {
    Some(obj) => CursorIndexOutOfBoundsException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CursorIndexOutOfBoundsException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CursorIndexOutOfBoundsException::cast(
  obj : T,
) -> CursorIndexOutOfBoundsException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn CursorIndexOutOfBoundsException::message(
  self : CursorIndexOutOfBoundsException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn CursorIndexOutOfBoundsException::localized_message(
  self : CursorIndexOutOfBoundsException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn CursorIndexOutOfBoundsException::cause(
  self : CursorIndexOutOfBoundsException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CursorIndexOutOfBoundsException::init_cause(
  self : CursorIndexOutOfBoundsException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn CursorIndexOutOfBoundsException::to_string_(
  self : CursorIndexOutOfBoundsException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn CursorIndexOutOfBoundsException::print_stack_trace(
  self : CursorIndexOutOfBoundsException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn CursorIndexOutOfBoundsException::fill_in_stack_trace(
  self : CursorIndexOutOfBoundsException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn CursorIndexOutOfBoundsException::stack_trace(
  self : CursorIndexOutOfBoundsException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn CursorIndexOutOfBoundsException::set_stack_trace(
  self : CursorIndexOutOfBoundsException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] CursorIndexOutOfBoundsException::add_suppressed(
  self : CursorIndexOutOfBoundsException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn CursorIndexOutOfBoundsException::suppressed(
  self : CursorIndexOutOfBoundsException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
