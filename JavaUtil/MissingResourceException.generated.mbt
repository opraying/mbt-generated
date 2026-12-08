///|
/// Signals that a resource is missing.
/// Docs: <https://developer.android.com/reference/java/util/MissingResourceException>
/// java: java.util.MissingResourceException
pub struct MissingResourceException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MissingResourceException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MissingResourceException with fn from_jobject(
  obj,
) {
  MissingResourceException(obj)
}

///|
pub impl @JniRuntime.JavaObject for MissingResourceException with fn static_class_name() {
  Some(b"java/util/MissingResourceException")
}

///|
pub impl Eq for MissingResourceException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MissingResourceException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MissingResourceException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MissingResourceException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MissingResourceException with Eq::{equal, not_equal}

///|
pub extend MissingResourceException with Hash::{hash_combine, hash}

///|
pub extend MissingResourceException with Show::{output, to_string}

///|
pub impl @debug.Debug for MissingResourceException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MissingResourceException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MissingResourceException with @debug.Debug::{to_repr}

///|
pub(open) trait IsMissingResourceException {
  fn as_missing_resource_exception(Self) -> MissingResourceException
}

///|
pub impl IsMissingResourceException for MissingResourceException with fn as_missing_resource_exception(
  self,
) {
  self
}

///|
pub extend MissingResourceException with IsMissingResourceException::{
  as_missing_resource_exception,
}

///|
pub impl @JavaIo.IsSerializable for MissingResourceException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend MissingResourceException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for MissingResourceException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend MissingResourceException with @JavaLang.IsException::{as_exception}

///|
pub impl @JavaLang.IsObject for MissingResourceException with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MissingResourceException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for MissingResourceException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend MissingResourceException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for MissingResourceException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend MissingResourceException with @JavaLang.IsThrowable::{as_throwable}

///|
let m_missing_resource_exception__class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/MissingResourceException", b"getClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets parameter passed by constructor.
/// Docs: <https://developer.android.com/reference/java/util/MissingResourceException#getClassName()>
pub fn MissingResourceException::class_name(
  self : MissingResourceException,
) -> String? {
  let value = m_missing_resource_exception__class_name.invoke_string_0(self.0)
  value
}

///|
let m_missing_resource_exception__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/MissingResourceException", b"getKey", b"()Ljava/lang/String;", false,
)

///|
/// Gets parameter passed by constructor.
/// Docs: <https://developer.android.com/reference/java/util/MissingResourceException#getKey()>
pub fn MissingResourceException::key(
  self : MissingResourceException,
) -> String? {
  let value = m_missing_resource_exception__key.invoke_string_0(self.0)
  value
}

///|
let m_missing_resource_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/MissingResourceException", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a MissingResourceException with the specified information.
/// Docs: <https://developer.android.com/reference/java/util/MissingResourceException#MissingResourceException(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn MissingResourceException::new(
  s : String,
  class_name : String,
  key : String,
) -> MissingResourceException {
  let args = m_missing_resource_exception__new.borrow_args(3)
  args.set_string(0, s)
  args.set_string(1, class_name)
  args.set_string(2, key)
  let made = m_missing_resource_exception__new.invoke_new(args)
  args.drop_locals()
  m_missing_resource_exception__new.release_args()
  match made {
    Some(obj) => MissingResourceException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MissingResourceException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MissingResourceException::cast(
  obj : T,
) -> MissingResourceException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn MissingResourceException::message(
  self : MissingResourceException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn MissingResourceException::localized_message(
  self : MissingResourceException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn MissingResourceException::cause(
  self : MissingResourceException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MissingResourceException::init_cause(
  self : MissingResourceException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn MissingResourceException::to_string_(
  self : MissingResourceException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn MissingResourceException::print_stack_trace(
  self : MissingResourceException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn MissingResourceException::fill_in_stack_trace(
  self : MissingResourceException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn MissingResourceException::stack_trace(
  self : MissingResourceException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn MissingResourceException::set_stack_trace(
  self : MissingResourceException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] MissingResourceException::add_suppressed(
  self : MissingResourceException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn MissingResourceException::suppressed(
  self : MissingResourceException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
