///|
/// Exception thrown when a Canvas couldn't be locked with `Surface#lockCanvas`, or when a SurfaceTexture could not successfully be allocated.
/// Docs: <https://developer.android.com/reference/android/view/Surface.OutOfResourcesException>
/// java: android.view.Surface$OutOfResourcesException
pub struct Surface_OutOfResourcesException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Surface_OutOfResourcesException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Surface_OutOfResourcesException with fn from_jobject(
  obj,
) {
  Surface_OutOfResourcesException(obj)
}

///|
pub impl @JniRuntime.JavaObject for Surface_OutOfResourcesException with fn static_class_name() {
  Some(b"android/view/Surface$OutOfResourcesException")
}

///|
pub impl Eq for Surface_OutOfResourcesException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Surface_OutOfResourcesException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Surface_OutOfResourcesException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Surface_OutOfResourcesException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Surface_OutOfResourcesException with Eq::{equal, not_equal}

///|
pub extend Surface_OutOfResourcesException with Hash::{hash_combine, hash}

///|
pub extend Surface_OutOfResourcesException with Show::{output, to_string}

///|
pub impl @debug.Debug for Surface_OutOfResourcesException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Surface_OutOfResourcesException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Surface_OutOfResourcesException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurface_OutOfResourcesException {
  fn as_surface_out_of_resources_exception(Self) -> Surface_OutOfResourcesException
}

///|
pub impl IsSurface_OutOfResourcesException for Surface_OutOfResourcesException with fn as_surface_out_of_resources_exception(
  self,
) {
  self
}

///|
pub extend Surface_OutOfResourcesException with IsSurface_OutOfResourcesException::{
  as_surface_out_of_resources_exception,
}

///|
pub impl @JavaIo.IsSerializable for Surface_OutOfResourcesException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Surface_OutOfResourcesException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for Surface_OutOfResourcesException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend Surface_OutOfResourcesException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for Surface_OutOfResourcesException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Surface_OutOfResourcesException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for Surface_OutOfResourcesException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend Surface_OutOfResourcesException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for Surface_OutOfResourcesException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend Surface_OutOfResourcesException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_surface_out_of_resources_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface$OutOfResourcesException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface.OutOfResourcesException#OutOfResourcesException()>
pub fn Surface_OutOfResourcesException::new() -> Surface_OutOfResourcesException {
  let made = m_surface_out_of_resources_exception__new.invoke_new_0()
  match made {
    Some(obj) => Surface_OutOfResourcesException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Surface_OutOfResourcesException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_surface_out_of_resources_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Surface$OutOfResourcesException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Surface.OutOfResourcesException#OutOfResourcesException(java.lang.String)>
pub fn Surface_OutOfResourcesException::new_string(
  name : String,
) -> Surface_OutOfResourcesException {
  let args = m_surface_out_of_resources_exception__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_surface_out_of_resources_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_surface_out_of_resources_exception__new_string.release_args()
  match made {
    Some(obj) => Surface_OutOfResourcesException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Surface_OutOfResourcesException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Surface_OutOfResourcesException::cast(
  obj : T,
) -> Surface_OutOfResourcesException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn Surface_OutOfResourcesException::message(
  self : Surface_OutOfResourcesException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn Surface_OutOfResourcesException::localized_message(
  self : Surface_OutOfResourcesException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn Surface_OutOfResourcesException::cause(
  self : Surface_OutOfResourcesException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Surface_OutOfResourcesException::init_cause(
  self : Surface_OutOfResourcesException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn Surface_OutOfResourcesException::to_string_(
  self : Surface_OutOfResourcesException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn Surface_OutOfResourcesException::print_stack_trace(
  self : Surface_OutOfResourcesException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn Surface_OutOfResourcesException::fill_in_stack_trace(
  self : Surface_OutOfResourcesException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn Surface_OutOfResourcesException::stack_trace(
  self : Surface_OutOfResourcesException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn Surface_OutOfResourcesException::set_stack_trace(
  self : Surface_OutOfResourcesException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Surface_OutOfResourcesException::add_suppressed(
  self : Surface_OutOfResourcesException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn Surface_OutOfResourcesException::suppressed(
  self : Surface_OutOfResourcesException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
