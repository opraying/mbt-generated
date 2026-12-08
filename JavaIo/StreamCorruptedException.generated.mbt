///|
/// Docs: <https://developer.android.com/reference/java/io/StreamCorruptedException>
/// java: java.io.StreamCorruptedException
pub struct StreamCorruptedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StreamCorruptedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StreamCorruptedException with fn from_jobject(
  obj,
) {
  StreamCorruptedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for StreamCorruptedException with fn static_class_name() {
  Some(b"java/io/StreamCorruptedException")
}

///|
pub impl Eq for StreamCorruptedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StreamCorruptedException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StreamCorruptedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StreamCorruptedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StreamCorruptedException with Eq::{equal, not_equal}

///|
pub extend StreamCorruptedException with Hash::{hash_combine, hash}

///|
pub extend StreamCorruptedException with Show::{output, to_string}

///|
pub impl @debug.Debug for StreamCorruptedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StreamCorruptedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StreamCorruptedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsStreamCorruptedException {
  fn as_stream_corrupted_exception(Self) -> StreamCorruptedException
}

///|
pub impl IsStreamCorruptedException for StreamCorruptedException with fn as_stream_corrupted_exception(
  self,
) {
  self
}

///|
pub extend StreamCorruptedException with IsStreamCorruptedException::{
  as_stream_corrupted_exception,
}

///|
pub impl IsIOException for StreamCorruptedException with fn as_io_exception(
  self,
) {
  IOException::from_jobject(self.0)
}

///|
pub extend StreamCorruptedException with IsIOException::{as_io_exception}

///|
pub impl IsObjectStreamException for StreamCorruptedException with fn as_object_stream_exception(
  self,
) {
  ObjectStreamException::from_jobject(self.0)
}

///|
pub extend StreamCorruptedException with IsObjectStreamException::{
  as_object_stream_exception,
}

///|
pub impl IsSerializable for StreamCorruptedException with fn as_serializable(
  self,
) {
  Serializable::from_jobject(self.0)
}

///|
pub extend StreamCorruptedException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for StreamCorruptedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend StreamCorruptedException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for StreamCorruptedException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StreamCorruptedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for StreamCorruptedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend StreamCorruptedException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_stream_corrupted_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamCorruptedException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamCorruptedException#StreamCorruptedException()>
pub fn StreamCorruptedException::new() -> StreamCorruptedException {
  let made = m_stream_corrupted_exception__new.invoke_new_0()
  match made {
    Some(obj) => StreamCorruptedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StreamCorruptedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_stream_corrupted_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StreamCorruptedException", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StreamCorruptedException#StreamCorruptedException(java.lang.String)>
pub fn StreamCorruptedException::new_string(
  reason : String,
) -> StreamCorruptedException {
  let args = m_stream_corrupted_exception__new_string.borrow_args(1)
  args.set_string(0, reason)
  let made = m_stream_corrupted_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_stream_corrupted_exception__new_string.release_args()
  match made {
    Some(obj) => StreamCorruptedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StreamCorruptedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StreamCorruptedException::cast(
  obj : T,
) -> StreamCorruptedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn StreamCorruptedException::message(
  self : StreamCorruptedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn StreamCorruptedException::localized_message(
  self : StreamCorruptedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn StreamCorruptedException::cause(
  self : StreamCorruptedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] StreamCorruptedException::init_cause(
  self : StreamCorruptedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn StreamCorruptedException::to_string_(
  self : StreamCorruptedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn StreamCorruptedException::print_stack_trace(
  self : StreamCorruptedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn StreamCorruptedException::fill_in_stack_trace(
  self : StreamCorruptedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn StreamCorruptedException::stack_trace(
  self : StreamCorruptedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn StreamCorruptedException::set_stack_trace(
  self : StreamCorruptedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] StreamCorruptedException::add_suppressed(
  self : StreamCorruptedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn StreamCorruptedException::suppressed(
  self : StreamCorruptedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
