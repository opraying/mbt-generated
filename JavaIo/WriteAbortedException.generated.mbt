///|
/// Docs: <https://developer.android.com/reference/java/io/WriteAbortedException>
/// java: java.io.WriteAbortedException
pub struct WriteAbortedException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WriteAbortedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WriteAbortedException with fn from_jobject(
  obj,
) {
  WriteAbortedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for WriteAbortedException with fn static_class_name() {
  Some(b"java/io/WriteAbortedException")
}

///|
pub impl Eq for WriteAbortedException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WriteAbortedException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WriteAbortedException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WriteAbortedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WriteAbortedException with Eq::{equal, not_equal}

///|
pub extend WriteAbortedException with Hash::{hash_combine, hash}

///|
pub extend WriteAbortedException with Show::{output, to_string}

///|
pub impl @debug.Debug for WriteAbortedException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WriteAbortedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WriteAbortedException with @debug.Debug::{to_repr}

///|
pub(open) trait IsWriteAbortedException {
  fn as_write_aborted_exception(Self) -> WriteAbortedException
}

///|
pub impl IsWriteAbortedException for WriteAbortedException with fn as_write_aborted_exception(
  self,
) {
  self
}

///|
pub extend WriteAbortedException with IsWriteAbortedException::{
  as_write_aborted_exception,
}

///|
pub impl IsIOException for WriteAbortedException with fn as_io_exception(self) {
  IOException::from_jobject(self.0)
}

///|
pub extend WriteAbortedException with IsIOException::{as_io_exception}

///|
pub impl IsObjectStreamException for WriteAbortedException with fn as_object_stream_exception(
  self,
) {
  ObjectStreamException::from_jobject(self.0)
}

///|
pub extend WriteAbortedException with IsObjectStreamException::{
  as_object_stream_exception,
}

///|
pub impl IsSerializable for WriteAbortedException with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend WriteAbortedException with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsException for WriteAbortedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend WriteAbortedException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for WriteAbortedException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WriteAbortedException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsThrowable for WriteAbortedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend WriteAbortedException with @JavaLang.IsThrowable::{as_throwable}

///|
let f_write_aborted_exception__detail : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/WriteAbortedException", b"detail", b"Ljava/lang/Exception;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/WriteAbortedException#detail>
pub fn WriteAbortedException::get_detail(
  self : WriteAbortedException,
) -> @JavaLang.Exception? {
  match f_write_aborted_exception__detail.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Exception::from_jobject(obj))
  }
}

///|
pub fn WriteAbortedException::set_detail(
  self : WriteAbortedException,
  value : @JavaLang.Exception,
) -> Unit {
  f_write_aborted_exception__detail.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_write_aborted_exception__cause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/WriteAbortedException", b"getCause", b"()Ljava/lang/Throwable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/WriteAbortedException#getCause()>
pub fn WriteAbortedException::cause(
  self : WriteAbortedException,
) -> @JavaLang.Throwable? {
  let value = m_write_aborted_exception__cause.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Throwable::from_jobject(obj))
  }
}

///|
let m_write_aborted_exception__message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/WriteAbortedException", b"getMessage", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/WriteAbortedException#getMessage()>
pub fn WriteAbortedException::message(self : WriteAbortedException) -> String? {
  let value = m_write_aborted_exception__message.invoke_string_0(self.0)
  value
}

///|
let m_write_aborted_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/WriteAbortedException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Exception;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/WriteAbortedException#WriteAbortedException(java.lang.String,%20java.lang.Exception)>
pub fn[T : @JavaLang.IsException] WriteAbortedException::new(
  s : String,
  ex : T,
) -> WriteAbortedException {
  let args = m_write_aborted_exception__new.borrow_args(2)
  args.set_string(0, s)
  let held1 = ex.as_exception().as_jobject()
  args.set_obj(1, held1)
  let made = m_write_aborted_exception__new.invoke_new(args)
  args.drop_locals()
  m_write_aborted_exception__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => WriteAbortedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WriteAbortedException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WriteAbortedException::cast(
  obj : T,
) -> WriteAbortedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn WriteAbortedException::localized_message(
  self : WriteAbortedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] WriteAbortedException::init_cause(
  self : WriteAbortedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn WriteAbortedException::to_string_(
  self : WriteAbortedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn WriteAbortedException::print_stack_trace(
  self : WriteAbortedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn WriteAbortedException::fill_in_stack_trace(
  self : WriteAbortedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn WriteAbortedException::stack_trace(
  self : WriteAbortedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn WriteAbortedException::set_stack_trace(
  self : WriteAbortedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] WriteAbortedException::add_suppressed(
  self : WriteAbortedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn WriteAbortedException::suppressed(
  self : WriteAbortedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
