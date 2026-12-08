///|
/// Exception that is thrown from `#lockCanvas` when called on a Surface whose type is SURFACE_TYPE_PUSH_BUFFERS.
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.BadSurfaceTypeException>
/// java: android.view.SurfaceHolder$BadSurfaceTypeException
pub struct SurfaceHolder_BadSurfaceTypeException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceHolder_BadSurfaceTypeException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceHolder_BadSurfaceTypeException with fn from_jobject(
  obj,
) {
  SurfaceHolder_BadSurfaceTypeException(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceHolder_BadSurfaceTypeException with fn static_class_name() {
  Some(b"android/view/SurfaceHolder$BadSurfaceTypeException")
}

///|
pub impl Eq for SurfaceHolder_BadSurfaceTypeException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceHolder_BadSurfaceTypeException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceHolder_BadSurfaceTypeException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceHolder_BadSurfaceTypeException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceHolder_BadSurfaceTypeException with Eq::{equal, not_equal}

///|
pub extend SurfaceHolder_BadSurfaceTypeException with Hash::{hash_combine, hash}

///|
pub extend SurfaceHolder_BadSurfaceTypeException with Show::{output, to_string}

///|
pub impl @debug.Debug for SurfaceHolder_BadSurfaceTypeException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SurfaceHolder_BadSurfaceTypeException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceHolder_BadSurfaceTypeException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurfaceHolder_BadSurfaceTypeException {
  fn as_surface_holder_bad_surface_type_exception(Self) -> SurfaceHolder_BadSurfaceTypeException
}

///|
pub impl IsSurfaceHolder_BadSurfaceTypeException for SurfaceHolder_BadSurfaceTypeException with fn as_surface_holder_bad_surface_type_exception(
  self,
) {
  self
}

///|
pub extend SurfaceHolder_BadSurfaceTypeException with IsSurfaceHolder_BadSurfaceTypeException::{
  as_surface_holder_bad_surface_type_exception,
}

///|
pub impl @JavaIo.IsSerializable for SurfaceHolder_BadSurfaceTypeException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SurfaceHolder_BadSurfaceTypeException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for SurfaceHolder_BadSurfaceTypeException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend SurfaceHolder_BadSurfaceTypeException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for SurfaceHolder_BadSurfaceTypeException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceHolder_BadSurfaceTypeException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsRuntimeException for SurfaceHolder_BadSurfaceTypeException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend SurfaceHolder_BadSurfaceTypeException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for SurfaceHolder_BadSurfaceTypeException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend SurfaceHolder_BadSurfaceTypeException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_surface_holder_bad_surface_type_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder$BadSurfaceTypeException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.BadSurfaceTypeException#BadSurfaceTypeException()>
pub fn SurfaceHolder_BadSurfaceTypeException::new() -> SurfaceHolder_BadSurfaceTypeException {
  let made = m_surface_holder_bad_surface_type_exception__new.invoke_new_0()
  match made {
    Some(obj) => SurfaceHolder_BadSurfaceTypeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurfaceHolder_BadSurfaceTypeException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_surface_holder_bad_surface_type_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceHolder$BadSurfaceTypeException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/SurfaceHolder.BadSurfaceTypeException#BadSurfaceTypeException(java.lang.String)>
pub fn SurfaceHolder_BadSurfaceTypeException::new_string(
  name : String,
) -> SurfaceHolder_BadSurfaceTypeException {
  let args = m_surface_holder_bad_surface_type_exception__new_string.borrow_args(
    1,
  )
  args.set_string(0, name)
  let made = m_surface_holder_bad_surface_type_exception__new_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_surface_holder_bad_surface_type_exception__new_string.release_args()
  match made {
    Some(obj) => SurfaceHolder_BadSurfaceTypeException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurfaceHolder_BadSurfaceTypeException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceHolder_BadSurfaceTypeException::cast(
  obj : T,
) -> SurfaceHolder_BadSurfaceTypeException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn SurfaceHolder_BadSurfaceTypeException::message(
  self : SurfaceHolder_BadSurfaceTypeException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn SurfaceHolder_BadSurfaceTypeException::localized_message(
  self : SurfaceHolder_BadSurfaceTypeException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn SurfaceHolder_BadSurfaceTypeException::cause(
  self : SurfaceHolder_BadSurfaceTypeException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SurfaceHolder_BadSurfaceTypeException::init_cause(
  self : SurfaceHolder_BadSurfaceTypeException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn SurfaceHolder_BadSurfaceTypeException::to_string_(
  self : SurfaceHolder_BadSurfaceTypeException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn SurfaceHolder_BadSurfaceTypeException::print_stack_trace(
  self : SurfaceHolder_BadSurfaceTypeException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn SurfaceHolder_BadSurfaceTypeException::fill_in_stack_trace(
  self : SurfaceHolder_BadSurfaceTypeException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn SurfaceHolder_BadSurfaceTypeException::stack_trace(
  self : SurfaceHolder_BadSurfaceTypeException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn SurfaceHolder_BadSurfaceTypeException::set_stack_trace(
  self : SurfaceHolder_BadSurfaceTypeException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] SurfaceHolder_BadSurfaceTypeException::add_suppressed(
  self : SurfaceHolder_BadSurfaceTypeException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn SurfaceHolder_BadSurfaceTypeException::suppressed(
  self : SurfaceHolder_BadSurfaceTypeException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
