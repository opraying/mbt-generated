///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.NameNotFoundException>
/// java: android.content.pm.PackageManager$NameNotFoundException
pub struct PackageManager_NameNotFoundException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PackageManager_NameNotFoundException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PackageManager_NameNotFoundException with fn from_jobject(
  obj,
) {
  PackageManager_NameNotFoundException(obj)
}

///|
pub impl @JniRuntime.JavaObject for PackageManager_NameNotFoundException with fn static_class_name() {
  Some(b"android/content/pm/PackageManager$NameNotFoundException")
}

///|
pub impl Eq for PackageManager_NameNotFoundException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PackageManager_NameNotFoundException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PackageManager_NameNotFoundException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PackageManager_NameNotFoundException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PackageManager_NameNotFoundException with Eq::{equal, not_equal}

///|
pub extend PackageManager_NameNotFoundException with Hash::{hash_combine, hash}

///|
pub extend PackageManager_NameNotFoundException with Show::{output, to_string}

///|
pub impl @debug.Debug for PackageManager_NameNotFoundException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PackageManager_NameNotFoundException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PackageManager_NameNotFoundException with @debug.Debug::{to_repr}

///|
pub(open) trait IsPackageManager_NameNotFoundException {
  fn as_package_manager_name_not_found_exception(Self) -> PackageManager_NameNotFoundException
}

///|
pub impl IsPackageManager_NameNotFoundException for PackageManager_NameNotFoundException with fn as_package_manager_name_not_found_exception(
  self,
) {
  self
}

///|
pub extend PackageManager_NameNotFoundException with IsPackageManager_NameNotFoundException::{
  as_package_manager_name_not_found_exception,
}

///|
pub impl @AndroidUtil.IsAndroidException for PackageManager_NameNotFoundException with fn as_android_exception(
  self,
) {
  @AndroidUtil.AndroidException::from_jobject(self.0)
}

///|
pub extend PackageManager_NameNotFoundException with @AndroidUtil.IsAndroidException::{
  as_android_exception,
}

///|
pub impl @JavaIo.IsSerializable for PackageManager_NameNotFoundException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PackageManager_NameNotFoundException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for PackageManager_NameNotFoundException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend PackageManager_NameNotFoundException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for PackageManager_NameNotFoundException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PackageManager_NameNotFoundException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsThrowable for PackageManager_NameNotFoundException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend PackageManager_NameNotFoundException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_package_manager_name_not_found_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$NameNotFoundException", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.NameNotFoundException#NameNotFoundException()>
pub fn PackageManager_NameNotFoundException::new() -> PackageManager_NameNotFoundException {
  let made = m_package_manager_name_not_found_exception__new.invoke_new_0()
  match made {
    Some(obj) => PackageManager_NameNotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageManager_NameNotFoundException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_package_manager_name_not_found_exception__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/PackageManager$NameNotFoundException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/PackageManager.NameNotFoundException#NameNotFoundException(java.lang.String)>
pub fn PackageManager_NameNotFoundException::new_string(
  name : String,
) -> PackageManager_NameNotFoundException {
  let args = m_package_manager_name_not_found_exception__new_string.borrow_args(
    1,
  )
  args.set_string(0, name)
  let made = m_package_manager_name_not_found_exception__new_string.invoke_new(
    args,
  )
  args.drop_locals()
  m_package_manager_name_not_found_exception__new_string.release_args()
  match made {
    Some(obj) => PackageManager_NameNotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PackageManager_NameNotFoundException::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PackageManager_NameNotFoundException::cast(
  obj : T,
) -> PackageManager_NameNotFoundException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn PackageManager_NameNotFoundException::message(
  self : PackageManager_NameNotFoundException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn PackageManager_NameNotFoundException::localized_message(
  self : PackageManager_NameNotFoundException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn PackageManager_NameNotFoundException::cause(
  self : PackageManager_NameNotFoundException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PackageManager_NameNotFoundException::init_cause(
  self : PackageManager_NameNotFoundException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn PackageManager_NameNotFoundException::to_string_(
  self : PackageManager_NameNotFoundException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn PackageManager_NameNotFoundException::print_stack_trace(
  self : PackageManager_NameNotFoundException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn PackageManager_NameNotFoundException::fill_in_stack_trace(
  self : PackageManager_NameNotFoundException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn PackageManager_NameNotFoundException::stack_trace(
  self : PackageManager_NameNotFoundException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn PackageManager_NameNotFoundException::set_stack_trace(
  self : PackageManager_NameNotFoundException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] PackageManager_NameNotFoundException::add_suppressed(
  self : PackageManager_NameNotFoundException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn PackageManager_NameNotFoundException::suppressed(
  self : PackageManager_NameNotFoundException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
