///|
/// Thrown by `Fragment#instantiate(Context, String, Bundle)` when there is an instantiation failure.
/// Docs: <https://developer.android.com/reference/android/app/Fragment.InstantiationException>
/// java: android.app.Fragment$InstantiationException
pub struct Fragment_InstantiationException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Fragment_InstantiationException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Fragment_InstantiationException with fn from_jobject(
  obj,
) {
  Fragment_InstantiationException(obj)
}

///|
pub impl @JniRuntime.JavaObject for Fragment_InstantiationException with fn static_class_name() {
  Some(b"android/app/Fragment$InstantiationException")
}

///|
pub impl Eq for Fragment_InstantiationException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Fragment_InstantiationException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Fragment_InstantiationException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Fragment_InstantiationException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Fragment_InstantiationException with Eq::{equal, not_equal}

///|
pub extend Fragment_InstantiationException with Hash::{hash_combine, hash}

///|
pub extend Fragment_InstantiationException with Show::{output, to_string}

///|
pub impl @debug.Debug for Fragment_InstantiationException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Fragment_InstantiationException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Fragment_InstantiationException with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragment_InstantiationException {
  fn as_fragment_instantiation_exception(Self) -> Fragment_InstantiationException
}

///|
pub impl IsFragment_InstantiationException for Fragment_InstantiationException with fn as_fragment_instantiation_exception(
  self,
) {
  self
}

///|
pub extend Fragment_InstantiationException with IsFragment_InstantiationException::{
  as_fragment_instantiation_exception,
}

///|
pub impl @AndroidUtil.IsAndroidRuntimeException for Fragment_InstantiationException with fn as_android_runtime_exception(
  self,
) {
  @AndroidUtil.AndroidRuntimeException::from_jobject(self.0)
}

///|
pub extend Fragment_InstantiationException with @AndroidUtil.IsAndroidRuntimeException::{
  as_android_runtime_exception,
}

///|
pub impl @JavaIo.IsSerializable for Fragment_InstantiationException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Fragment_InstantiationException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for Fragment_InstantiationException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend Fragment_InstantiationException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for Fragment_InstantiationException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Fragment_InstantiationException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for Fragment_InstantiationException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend Fragment_InstantiationException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for Fragment_InstantiationException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend Fragment_InstantiationException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_fragment_instantiation_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Fragment$InstantiationException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Exception;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Fragment.InstantiationException#InstantiationException(java.lang.String,%20java.lang.Exception)>
pub fn[T : @JavaLang.IsException] Fragment_InstantiationException::new(
  msg : String,
  cause : T,
) -> Fragment_InstantiationException {
  let args = m_fragment_instantiation_exception__new.borrow_args(2)
  args.set_string(0, msg)
  let held1 = cause.as_exception().as_jobject()
  args.set_obj(1, held1)
  let made = m_fragment_instantiation_exception__new.invoke_new(args)
  args.drop_locals()
  m_fragment_instantiation_exception__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Fragment_InstantiationException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Fragment_InstantiationException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Fragment_InstantiationException::cast(
  obj : T,
) -> Fragment_InstantiationException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn Fragment_InstantiationException::message(
  self : Fragment_InstantiationException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn Fragment_InstantiationException::localized_message(
  self : Fragment_InstantiationException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn Fragment_InstantiationException::cause(
  self : Fragment_InstantiationException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Fragment_InstantiationException::init_cause(
  self : Fragment_InstantiationException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn Fragment_InstantiationException::to_string_(
  self : Fragment_InstantiationException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn Fragment_InstantiationException::print_stack_trace(
  self : Fragment_InstantiationException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn Fragment_InstantiationException::fill_in_stack_trace(
  self : Fragment_InstantiationException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn Fragment_InstantiationException::stack_trace(
  self : Fragment_InstantiationException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn Fragment_InstantiationException::set_stack_trace(
  self : Fragment_InstantiationException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Fragment_InstantiationException::add_suppressed(
  self : Fragment_InstantiationException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn Fragment_InstantiationException::suppressed(
  self : Fragment_InstantiationException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
