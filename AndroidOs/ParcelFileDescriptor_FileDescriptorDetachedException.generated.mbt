///|
/// Exception that indicates that the file descriptor was detached.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.FileDescriptorDetachedException>
/// java: android.os.ParcelFileDescriptor$FileDescriptorDetachedException
pub struct ParcelFileDescriptor_FileDescriptorDetachedException(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor_FileDescriptorDetachedException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor_FileDescriptorDetachedException with fn from_jobject(
  obj,
) {
  ParcelFileDescriptor_FileDescriptorDetachedException(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor_FileDescriptorDetachedException with fn static_class_name() {
  Some(b"android/os/ParcelFileDescriptor$FileDescriptorDetachedException")
}

///|
pub impl Eq for ParcelFileDescriptor_FileDescriptorDetachedException with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ParcelFileDescriptor_FileDescriptorDetachedException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParcelFileDescriptor_FileDescriptorDetachedException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelFileDescriptor_FileDescriptorDetachedException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelFileDescriptor_FileDescriptorDetachedException with Eq::{
  equal,
  not_equal,
}

///|
pub extend ParcelFileDescriptor_FileDescriptorDetachedException with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ParcelFileDescriptor_FileDescriptorDetachedException with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ParcelFileDescriptor_FileDescriptorDetachedException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ParcelFileDescriptor_FileDescriptorDetachedException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParcelFileDescriptor_FileDescriptorDetachedException with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsParcelFileDescriptor_FileDescriptorDetachedException {
  fn as_parcel_file_descriptor_file_descriptor_detached_exception(Self) -> ParcelFileDescriptor_FileDescriptorDetachedException
}

///|
pub impl IsParcelFileDescriptor_FileDescriptorDetachedException for ParcelFileDescriptor_FileDescriptorDetachedException with fn as_parcel_file_descriptor_file_descriptor_detached_exception(
  self,
) {
  self
}

///|
pub extend ParcelFileDescriptor_FileDescriptorDetachedException with IsParcelFileDescriptor_FileDescriptorDetachedException::{
  as_parcel_file_descriptor_file_descriptor_detached_exception,
}

///|
pub impl @JavaIo.IsIOException for ParcelFileDescriptor_FileDescriptorDetachedException with fn as_io_exception(
  self,
) {
  @JavaIo.IOException::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_FileDescriptorDetachedException with @JavaIo.IsIOException::{
  as_io_exception,
}

///|
pub impl @JavaIo.IsSerializable for ParcelFileDescriptor_FileDescriptorDetachedException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_FileDescriptorDetachedException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for ParcelFileDescriptor_FileDescriptorDetachedException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_FileDescriptorDetachedException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for ParcelFileDescriptor_FileDescriptorDetachedException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_FileDescriptorDetachedException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsThrowable for ParcelFileDescriptor_FileDescriptorDetachedException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_FileDescriptorDetachedException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_parcel_file_descriptor_file_descriptor_detached_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor$FileDescriptorDetachedException", b"<init>",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.FileDescriptorDetachedException#FileDescriptorDetachedException()>
pub fn ParcelFileDescriptor_FileDescriptorDetachedException::new() -> ParcelFileDescriptor_FileDescriptorDetachedException {
  let made = m_parcel_file_descriptor_file_descriptor_detached_exception__new.invoke_new_0()
  match made {
    Some(obj) =>
      ParcelFileDescriptor_FileDescriptorDetachedException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ParcelFileDescriptor_FileDescriptorDetachedException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ParcelFileDescriptor_FileDescriptorDetachedException::cast(
  obj : T,
) -> ParcelFileDescriptor_FileDescriptorDetachedException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn ParcelFileDescriptor_FileDescriptorDetachedException::message(
  self : ParcelFileDescriptor_FileDescriptorDetachedException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn ParcelFileDescriptor_FileDescriptorDetachedException::localized_message(
  self : ParcelFileDescriptor_FileDescriptorDetachedException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn ParcelFileDescriptor_FileDescriptorDetachedException::cause(
  self : ParcelFileDescriptor_FileDescriptorDetachedException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ParcelFileDescriptor_FileDescriptorDetachedException::init_cause(
  self : ParcelFileDescriptor_FileDescriptorDetachedException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn ParcelFileDescriptor_FileDescriptorDetachedException::to_string_(
  self : ParcelFileDescriptor_FileDescriptorDetachedException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn ParcelFileDescriptor_FileDescriptorDetachedException::print_stack_trace(
  self : ParcelFileDescriptor_FileDescriptorDetachedException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn ParcelFileDescriptor_FileDescriptorDetachedException::fill_in_stack_trace(
  self : ParcelFileDescriptor_FileDescriptorDetachedException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn ParcelFileDescriptor_FileDescriptorDetachedException::stack_trace(
  self : ParcelFileDescriptor_FileDescriptorDetachedException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn ParcelFileDescriptor_FileDescriptorDetachedException::set_stack_trace(
  self : ParcelFileDescriptor_FileDescriptorDetachedException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] ParcelFileDescriptor_FileDescriptorDetachedException::add_suppressed(
  self : ParcelFileDescriptor_FileDescriptorDetachedException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn ParcelFileDescriptor_FileDescriptorDetachedException::suppressed(
  self : ParcelFileDescriptor_FileDescriptorDetachedException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
