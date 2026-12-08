///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer.GlesException>
/// java: androidx.wear.watchface.Renderer$GlesRenderer$GlesException
pub struct Renderer_GlesRenderer_GlesException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Renderer_GlesRenderer_GlesException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Renderer_GlesRenderer_GlesException with fn from_jobject(
  obj,
) {
  Renderer_GlesRenderer_GlesException(obj)
}

///|
pub impl @JniRuntime.JavaObject for Renderer_GlesRenderer_GlesException with fn static_class_name() {
  Some(b"androidx/wear/watchface/Renderer$GlesRenderer$GlesException")
}

///|
pub impl Eq for Renderer_GlesRenderer_GlesException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Renderer_GlesRenderer_GlesException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Renderer_GlesRenderer_GlesException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Renderer_GlesRenderer_GlesException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Renderer_GlesRenderer_GlesException with Eq::{equal, not_equal}

///|
pub extend Renderer_GlesRenderer_GlesException with Hash::{hash_combine, hash}

///|
pub extend Renderer_GlesRenderer_GlesException with Show::{output, to_string}

///|
pub impl @debug.Debug for Renderer_GlesRenderer_GlesException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Renderer_GlesRenderer_GlesException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Renderer_GlesRenderer_GlesException with @debug.Debug::{to_repr}

///|
pub(open) trait IsRenderer_GlesRenderer_GlesException {
  fn as_renderer_gles_renderer_gles_exception(Self) -> Renderer_GlesRenderer_GlesException
}

///|
pub impl IsRenderer_GlesRenderer_GlesException for Renderer_GlesRenderer_GlesException with fn as_renderer_gles_renderer_gles_exception(
  self,
) {
  self
}

///|
pub extend Renderer_GlesRenderer_GlesException with IsRenderer_GlesRenderer_GlesException::{
  as_renderer_gles_renderer_gles_exception,
}

///|
pub impl @JavaIo.IsSerializable for Renderer_GlesRenderer_GlesException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Renderer_GlesRenderer_GlesException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for Renderer_GlesRenderer_GlesException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend Renderer_GlesRenderer_GlesException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for Renderer_GlesRenderer_GlesException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Renderer_GlesRenderer_GlesException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsThrowable for Renderer_GlesRenderer_GlesException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend Renderer_GlesRenderer_GlesException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_renderer_gles_renderer_gles_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/Renderer$GlesRenderer$GlesException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/Renderer.GlesRenderer.GlesException#GlesException(java.lang.String)>
pub fn Renderer_GlesRenderer_GlesException::new(
  message : String,
) -> Renderer_GlesRenderer_GlesException {
  let args = m_renderer_gles_renderer_gles_exception__new.borrow_args(1)
  args.set_string(0, message)
  let made = m_renderer_gles_renderer_gles_exception__new.invoke_new(args)
  args.drop_locals()
  m_renderer_gles_renderer_gles_exception__new.release_args()
  match made {
    Some(obj) => Renderer_GlesRenderer_GlesException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Renderer_GlesRenderer_GlesException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Renderer_GlesRenderer_GlesException::cast(
  obj : T,
) -> Renderer_GlesRenderer_GlesException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn Renderer_GlesRenderer_GlesException::message(
  self : Renderer_GlesRenderer_GlesException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn Renderer_GlesRenderer_GlesException::localized_message(
  self : Renderer_GlesRenderer_GlesException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn Renderer_GlesRenderer_GlesException::cause(
  self : Renderer_GlesRenderer_GlesException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Renderer_GlesRenderer_GlesException::init_cause(
  self : Renderer_GlesRenderer_GlesException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn Renderer_GlesRenderer_GlesException::to_string_(
  self : Renderer_GlesRenderer_GlesException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn Renderer_GlesRenderer_GlesException::print_stack_trace(
  self : Renderer_GlesRenderer_GlesException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn Renderer_GlesRenderer_GlesException::fill_in_stack_trace(
  self : Renderer_GlesRenderer_GlesException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn Renderer_GlesRenderer_GlesException::stack_trace(
  self : Renderer_GlesRenderer_GlesException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn Renderer_GlesRenderer_GlesException::set_stack_trace(
  self : Renderer_GlesRenderer_GlesException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Renderer_GlesRenderer_GlesException::add_suppressed(
  self : Renderer_GlesRenderer_GlesException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn Renderer_GlesRenderer_GlesException::suppressed(
  self : Renderer_GlesRenderer_GlesException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
