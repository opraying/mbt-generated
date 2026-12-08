///|
/// Docs: <https://developer.android.com/reference/java/nio/file/InvalidPathException>
/// java: java.nio.file.InvalidPathException
pub struct InvalidPathException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InvalidPathException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InvalidPathException with fn from_jobject(
  obj,
) {
  InvalidPathException(obj)
}

///|
pub impl @JniRuntime.JavaObject for InvalidPathException with fn static_class_name() {
  Some(b"java/nio/file/InvalidPathException")
}

///|
pub impl Eq for InvalidPathException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InvalidPathException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InvalidPathException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InvalidPathException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InvalidPathException with Eq::{equal, not_equal}

///|
pub extend InvalidPathException with Hash::{hash_combine, hash}

///|
pub extend InvalidPathException with Show::{output, to_string}

///|
pub impl @debug.Debug for InvalidPathException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InvalidPathException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InvalidPathException with @debug.Debug::{to_repr}

///|
pub(open) trait IsInvalidPathException {
  fn as_invalid_path_exception(Self) -> InvalidPathException
}

///|
pub impl IsInvalidPathException for InvalidPathException with fn as_invalid_path_exception(
  self,
) {
  self
}

///|
pub extend InvalidPathException with IsInvalidPathException::{
  as_invalid_path_exception,
}

///|
pub impl @JavaIo.IsSerializable for InvalidPathException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend InvalidPathException with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for InvalidPathException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend InvalidPathException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsIllegalArgumentException for InvalidPathException with fn as_illegal_argument_exception(
  self,
) {
  @JavaLang.IllegalArgumentException::from_jobject(self.0)
}

///|
pub extend InvalidPathException with @JavaLang.IsIllegalArgumentException::{
  as_illegal_argument_exception,
}

///|
pub impl @JavaLang.IsObject for InvalidPathException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InvalidPathException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for InvalidPathException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend InvalidPathException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for InvalidPathException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend InvalidPathException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_invalid_path_exception__index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/InvalidPathException", b"getIndex", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/InvalidPathException#getIndex()>
pub fn InvalidPathException::index(self : InvalidPathException) -> Int32 {
  let value = m_invalid_path_exception__index.invoke_i32_0(self.0)
  value
}

///|
let m_invalid_path_exception__input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/InvalidPathException", b"getInput", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/InvalidPathException#getInput()>
pub fn InvalidPathException::input(self : InvalidPathException) -> String? {
  let value = m_invalid_path_exception__input.invoke_string_0(self.0)
  value
}

///|
let m_invalid_path_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/InvalidPathException", b"getMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/InvalidPathException#getMessage()>
pub fn InvalidPathException::message(self : InvalidPathException) -> String? {
  let value = m_invalid_path_exception__message.invoke_string_0(self.0)
  value
}

///|
let m_invalid_path_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/InvalidPathException", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/InvalidPathException#InvalidPathException(java.lang.String,%20java.lang.String)>
pub fn InvalidPathException::new(
  input : String,
  reason : String,
) -> InvalidPathException {
  let args = m_invalid_path_exception__new.borrow_args(2)
  args.set_string(0, input)
  args.set_string(1, reason)
  let made = m_invalid_path_exception__new.invoke_new(args)
  args.drop_locals()
  m_invalid_path_exception__new.release_args()
  match made {
    Some(obj) => InvalidPathException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidPathException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_invalid_path_exception__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/InvalidPathException", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/InvalidPathException#InvalidPathException(java.lang.String,%20java.lang.String,%20int)>
pub fn InvalidPathException::new_int(
  input : String,
  reason : String,
  index : Int32,
) -> InvalidPathException {
  let args = m_invalid_path_exception__new_int.borrow_args(3)
  args.set_string(0, input)
  args.set_string(1, reason)
  args.set_i32(2, index)
  let made = m_invalid_path_exception__new_int.invoke_new(args)
  args.drop_locals()
  m_invalid_path_exception__new_int.release_args()
  match made {
    Some(obj) => InvalidPathException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InvalidPathException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_invalid_path_exception__reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/InvalidPathException", b"getReason", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/InvalidPathException#getReason()>
pub fn InvalidPathException::reason(self : InvalidPathException) -> String? {
  let value = m_invalid_path_exception__reason.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] InvalidPathException::cast(
  obj : T,
) -> InvalidPathException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn InvalidPathException::localized_message(
  self : InvalidPathException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn InvalidPathException::cause(
  self : InvalidPathException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidPathException::init_cause(
  self : InvalidPathException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn InvalidPathException::to_string_(self : InvalidPathException) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn InvalidPathException::print_stack_trace(
  self : InvalidPathException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn InvalidPathException::fill_in_stack_trace(
  self : InvalidPathException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn InvalidPathException::stack_trace(
  self : InvalidPathException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn InvalidPathException::set_stack_trace(
  self : InvalidPathException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] InvalidPathException::add_suppressed(
  self : InvalidPathException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn InvalidPathException::suppressed(
  self : InvalidPathException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
