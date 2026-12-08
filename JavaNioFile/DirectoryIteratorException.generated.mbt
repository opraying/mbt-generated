///|
/// Docs: <https://developer.android.com/reference/java/nio/file/DirectoryIteratorException>
/// java: java.nio.file.DirectoryIteratorException
pub struct DirectoryIteratorException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DirectoryIteratorException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DirectoryIteratorException with fn from_jobject(
  obj,
) {
  DirectoryIteratorException(obj)
}

///|
pub impl @JniRuntime.JavaObject for DirectoryIteratorException with fn static_class_name() {
  Some(b"java/nio/file/DirectoryIteratorException")
}

///|
pub impl Eq for DirectoryIteratorException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DirectoryIteratorException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DirectoryIteratorException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DirectoryIteratorException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DirectoryIteratorException with Eq::{equal, not_equal}

///|
pub extend DirectoryIteratorException with Hash::{hash_combine, hash}

///|
pub extend DirectoryIteratorException with Show::{output, to_string}

///|
pub impl @debug.Debug for DirectoryIteratorException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DirectoryIteratorException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DirectoryIteratorException with @debug.Debug::{to_repr}

///|
pub(open) trait IsDirectoryIteratorException {
  fn as_directory_iterator_exception(Self) -> DirectoryIteratorException
}

///|
pub impl IsDirectoryIteratorException for DirectoryIteratorException with fn as_directory_iterator_exception(
  self,
) {
  self
}

///|
pub extend DirectoryIteratorException with IsDirectoryIteratorException::{
  as_directory_iterator_exception,
}

///|
pub impl @JavaIo.IsSerializable for DirectoryIteratorException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend DirectoryIteratorException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for DirectoryIteratorException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend DirectoryIteratorException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for DirectoryIteratorException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DirectoryIteratorException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for DirectoryIteratorException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend DirectoryIteratorException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for DirectoryIteratorException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend DirectoryIteratorException with @JavaLang.IsThrowable::{as_throwable}

///|
pub impl @JavaUtil.IsConcurrentModificationException for DirectoryIteratorException with fn as_concurrent_modification_exception(
  self,
) {
  @JavaUtil.ConcurrentModificationException::from_jobject(self.0)
}

///|
pub extend DirectoryIteratorException with @JavaUtil.IsConcurrentModificationException::{
  as_concurrent_modification_exception,
}

///|
let m_directory_iterator_exception__cause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/DirectoryIteratorException", b"getCause", b"()Ljava/io/IOException;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/DirectoryIteratorException#getCause()>
pub fn DirectoryIteratorException::cause(
  self : DirectoryIteratorException,
) -> @JavaIo.IOException? {
  let value = m_directory_iterator_exception__cause.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.IOException::from_jobject(obj))
  }
}

///|
let m_directory_iterator_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/DirectoryIteratorException", b"<init>", b"(Ljava/io/IOException;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/DirectoryIteratorException#DirectoryIteratorException(java.io.IOException)>
pub fn[T : @JavaIo.IsIOException] DirectoryIteratorException::new(
  cause : T,
) -> DirectoryIteratorException {
  let made = m_directory_iterator_exception__new.invoke_new_obj(
    cause.as_io_exception().as_jobject(),
  )
  match made {
    Some(obj) => DirectoryIteratorException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DirectoryIteratorException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DirectoryIteratorException::cast(
  obj : T,
) -> DirectoryIteratorException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn DirectoryIteratorException::message(
  self : DirectoryIteratorException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn DirectoryIteratorException::localized_message(
  self : DirectoryIteratorException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DirectoryIteratorException::init_cause(
  self : DirectoryIteratorException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn DirectoryIteratorException::to_string_(
  self : DirectoryIteratorException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn DirectoryIteratorException::print_stack_trace(
  self : DirectoryIteratorException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn DirectoryIteratorException::fill_in_stack_trace(
  self : DirectoryIteratorException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn DirectoryIteratorException::stack_trace(
  self : DirectoryIteratorException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn DirectoryIteratorException::set_stack_trace(
  self : DirectoryIteratorException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] DirectoryIteratorException::add_suppressed(
  self : DirectoryIteratorException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn DirectoryIteratorException::suppressed(
  self : DirectoryIteratorException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
