///|
/// This exception is thrown by the resource APIs when a requested resource can not be found.
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.NotFoundException>
/// java: android.content.res.Resources$NotFoundException
pub struct Resources_NotFoundException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Resources_NotFoundException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Resources_NotFoundException with fn from_jobject(
  obj,
) {
  Resources_NotFoundException(obj)
}

///|
pub impl @JniRuntime.JavaObject for Resources_NotFoundException with fn static_class_name() {
  Some(b"android/content/res/Resources$NotFoundException")
}

///|
pub impl Eq for Resources_NotFoundException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Resources_NotFoundException with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Resources_NotFoundException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Resources_NotFoundException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Resources_NotFoundException with Eq::{equal, not_equal}

///|
pub extend Resources_NotFoundException with Hash::{hash_combine, hash}

///|
pub extend Resources_NotFoundException with Show::{output, to_string}

///|
pub impl @debug.Debug for Resources_NotFoundException with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Resources_NotFoundException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Resources_NotFoundException with @debug.Debug::{to_repr}

///|
pub(open) trait IsResources_NotFoundException {
  fn as_resources_not_found_exception(Self) -> Resources_NotFoundException
}

///|
pub impl IsResources_NotFoundException for Resources_NotFoundException with fn as_resources_not_found_exception(
  self,
) {
  self
}

///|
pub extend Resources_NotFoundException with IsResources_NotFoundException::{
  as_resources_not_found_exception,
}

///|
pub impl @JavaIo.IsSerializable for Resources_NotFoundException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Resources_NotFoundException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for Resources_NotFoundException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend Resources_NotFoundException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for Resources_NotFoundException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Resources_NotFoundException with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRuntimeException for Resources_NotFoundException with fn as_runtime_exception(
  self,
) {
  @JavaLang.RuntimeException::from_jobject(self.0)
}

///|
pub extend Resources_NotFoundException with @JavaLang.IsRuntimeException::{
  as_runtime_exception,
}

///|
pub impl @JavaLang.IsThrowable for Resources_NotFoundException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend Resources_NotFoundException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_resources_not_found_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$NotFoundException", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.NotFoundException#NotFoundException()>
pub fn Resources_NotFoundException::new() -> Resources_NotFoundException {
  let made = m_resources_not_found_exception__new.invoke_new_0()
  match made {
    Some(obj) => Resources_NotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Resources_NotFoundException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resources_not_found_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$NotFoundException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.NotFoundException#NotFoundException(java.lang.String)>
pub fn Resources_NotFoundException::new_string(
  name : String,
) -> Resources_NotFoundException {
  let args = m_resources_not_found_exception__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_resources_not_found_exception__new_string.invoke_new(args)
  args.drop_locals()
  m_resources_not_found_exception__new_string.release_args()
  match made {
    Some(obj) => Resources_NotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Resources_NotFoundException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_resources_not_found_exception__new_string_exception : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/Resources$NotFoundException", b"<init>", b"(Ljava/lang/String;Ljava/lang/Exception;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/Resources.NotFoundException#NotFoundException(java.lang.String,%20java.lang.Exception)>
pub fn[T : @JavaLang.IsException] Resources_NotFoundException::new_string_exception(
  name : String,
  cause : T,
) -> Resources_NotFoundException {
  let args = m_resources_not_found_exception__new_string_exception.borrow_args(
    2,
  )
  args.set_string(0, name)
  let held1 = cause.as_exception().as_jobject()
  args.set_obj(1, held1)
  let made = m_resources_not_found_exception__new_string_exception.invoke_new(
    args,
  )
  args.drop_locals()
  m_resources_not_found_exception__new_string_exception.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Resources_NotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Resources_NotFoundException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Resources_NotFoundException::cast(
  obj : T,
) -> Resources_NotFoundException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn Resources_NotFoundException::message(
  self : Resources_NotFoundException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn Resources_NotFoundException::localized_message(
  self : Resources_NotFoundException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn Resources_NotFoundException::cause(
  self : Resources_NotFoundException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Resources_NotFoundException::init_cause(
  self : Resources_NotFoundException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn Resources_NotFoundException::to_string_(
  self : Resources_NotFoundException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn Resources_NotFoundException::print_stack_trace(
  self : Resources_NotFoundException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn Resources_NotFoundException::fill_in_stack_trace(
  self : Resources_NotFoundException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn Resources_NotFoundException::stack_trace(
  self : Resources_NotFoundException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn Resources_NotFoundException::set_stack_trace(
  self : Resources_NotFoundException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Resources_NotFoundException::add_suppressed(
  self : Resources_NotFoundException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn Resources_NotFoundException::suppressed(
  self : Resources_NotFoundException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
