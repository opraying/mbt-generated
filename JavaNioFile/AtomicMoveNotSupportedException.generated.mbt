///|
/// Docs: <https://developer.android.com/reference/java/nio/file/AtomicMoveNotSupportedException>
/// java: java.nio.file.AtomicMoveNotSupportedException
pub struct AtomicMoveNotSupportedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AtomicMoveNotSupportedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AtomicMoveNotSupportedException with fn from_jobject(
  obj,
) {
  AtomicMoveNotSupportedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for AtomicMoveNotSupportedException with fn static_class_name() {
  Some(b"java/nio/file/AtomicMoveNotSupportedException")
}

///|
pub impl Eq for AtomicMoveNotSupportedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AtomicMoveNotSupportedException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AtomicMoveNotSupportedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AtomicMoveNotSupportedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AtomicMoveNotSupportedException with Eq::{equal, not_equal}

///|
pub extend AtomicMoveNotSupportedException with Hash::{hash_combine, hash}

///|
pub extend AtomicMoveNotSupportedException with Show::{output, to_string}

///|
pub impl @debug.Debug for AtomicMoveNotSupportedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AtomicMoveNotSupportedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AtomicMoveNotSupportedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsAtomicMoveNotSupportedException {
  fn as_atomic_move_not_supported_exception(Self) -> AtomicMoveNotSupportedException
}

///|
pub impl IsAtomicMoveNotSupportedException for AtomicMoveNotSupportedException with fn as_atomic_move_not_supported_exception(
  self,
) {
  self
}

///|
pub extend AtomicMoveNotSupportedException with IsAtomicMoveNotSupportedException::{
  as_atomic_move_not_supported_exception,
}

///|
pub impl @JavaIo.IsIOException for AtomicMoveNotSupportedException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend AtomicMoveNotSupportedException with @JavaIo.IsIOException::{
  as_io_exception,
}

///|
pub impl @JavaIo.IsSerializable for AtomicMoveNotSupportedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend AtomicMoveNotSupportedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for AtomicMoveNotSupportedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend AtomicMoveNotSupportedException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for AtomicMoveNotSupportedException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AtomicMoveNotSupportedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for AtomicMoveNotSupportedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend AtomicMoveNotSupportedException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
pub impl IsFileSystemException for AtomicMoveNotSupportedException with fn as_file_system_exception(
  self,
) {
  FileSystemException::from_jobject(self.0)
}

///|
pub extend AtomicMoveNotSupportedException with IsFileSystemException::{
  as_file_system_exception,
}

///|
let m_atomic_move_not_supported_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/AtomicMoveNotSupportedException", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/AtomicMoveNotSupportedException#AtomicMoveNotSupportedException(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn AtomicMoveNotSupportedException::new(
  source : String,
  target : String,
  reason : String,
) -> AtomicMoveNotSupportedException {
  let args = m_atomic_move_not_supported_exception__new.borrow_args(3)
  args.set_string(0, source)
  args.set_string(1, target)
  args.set_string(2, reason)
  let made = m_atomic_move_not_supported_exception__new.invoke_new(args)
  args.drop_locals()
  m_atomic_move_not_supported_exception__new.release_args()
  match made {
    Some(obj) => AtomicMoveNotSupportedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AtomicMoveNotSupportedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AtomicMoveNotSupportedException::cast(
  obj : T,
) -> AtomicMoveNotSupportedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getFile()>
pub fn AtomicMoveNotSupportedException::file(
  self : AtomicMoveNotSupportedException,
) -> String? {
  self.as_file_system_exception().file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getOtherFile()>
pub fn AtomicMoveNotSupportedException::other_file(
  self : AtomicMoveNotSupportedException,
) -> String? {
  self.as_file_system_exception().other_file()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getReason()>
pub fn AtomicMoveNotSupportedException::reason(
  self : AtomicMoveNotSupportedException,
) -> String? {
  self.as_file_system_exception().reason()
}

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/FileSystemException#getMessage()>
pub fn AtomicMoveNotSupportedException::message(
  self : AtomicMoveNotSupportedException,
) -> String? {
  self.as_file_system_exception().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn AtomicMoveNotSupportedException::localized_message(
  self : AtomicMoveNotSupportedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn AtomicMoveNotSupportedException::cause(
  self : AtomicMoveNotSupportedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] AtomicMoveNotSupportedException::init_cause(
  self : AtomicMoveNotSupportedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn AtomicMoveNotSupportedException::to_string_(
  self : AtomicMoveNotSupportedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn AtomicMoveNotSupportedException::print_stack_trace(
  self : AtomicMoveNotSupportedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn AtomicMoveNotSupportedException::fill_in_stack_trace(
  self : AtomicMoveNotSupportedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn AtomicMoveNotSupportedException::stack_trace(
  self : AtomicMoveNotSupportedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn AtomicMoveNotSupportedException::set_stack_trace(
  self : AtomicMoveNotSupportedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] AtomicMoveNotSupportedException::add_suppressed(
  self : AtomicMoveNotSupportedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn AtomicMoveNotSupportedException::suppressed(
  self : AtomicMoveNotSupportedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
