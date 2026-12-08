///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.SettingNotFoundException>
/// java: android.provider.Settings$SettingNotFoundException
pub struct Settings_SettingNotFoundException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Settings_SettingNotFoundException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Settings_SettingNotFoundException with fn from_jobject(
  obj,
) {
  Settings_SettingNotFoundException(obj)
}

///|
pub impl @JniRuntime.JavaObject for Settings_SettingNotFoundException with fn static_class_name() {
  Some(b"android/provider/Settings$SettingNotFoundException")
}

///|
pub impl Eq for Settings_SettingNotFoundException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Settings_SettingNotFoundException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Settings_SettingNotFoundException with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Settings_SettingNotFoundException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Settings_SettingNotFoundException with Eq::{equal, not_equal}

///|
pub extend Settings_SettingNotFoundException with Hash::{hash_combine, hash}

///|
pub extend Settings_SettingNotFoundException with Show::{output, to_string}

///|
pub impl @debug.Debug for Settings_SettingNotFoundException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "Settings_SettingNotFoundException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Settings_SettingNotFoundException with @debug.Debug::{to_repr}

///|
pub(open) trait IsSettings_SettingNotFoundException {
  fn as_settings_setting_not_found_exception(Self) -> Settings_SettingNotFoundException
}

///|
pub impl IsSettings_SettingNotFoundException for Settings_SettingNotFoundException with fn as_settings_setting_not_found_exception(
  self,
) {
  self
}

///|
pub extend Settings_SettingNotFoundException with IsSettings_SettingNotFoundException::{
  as_settings_setting_not_found_exception,
}

///|
pub impl @AndroidUtil.IsAndroidException for Settings_SettingNotFoundException with fn as_android_exception(
  self,
) {
  @AndroidUtil.AndroidException::from_jobject(self.0)
}

///|
pub extend Settings_SettingNotFoundException with @AndroidUtil.IsAndroidException::{
  as_android_exception,
}

///|
pub impl @JavaIo.IsSerializable for Settings_SettingNotFoundException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend Settings_SettingNotFoundException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for Settings_SettingNotFoundException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend Settings_SettingNotFoundException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for Settings_SettingNotFoundException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Settings_SettingNotFoundException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsThrowable for Settings_SettingNotFoundException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend Settings_SettingNotFoundException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_settings_setting_not_found_exception__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/Settings$SettingNotFoundException", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/provider/Settings.SettingNotFoundException#SettingNotFoundException(java.lang.String)>
pub fn Settings_SettingNotFoundException::new(
  msg : String,
) -> Settings_SettingNotFoundException {
  let args = m_settings_setting_not_found_exception__new.borrow_args(1)
  args.set_string(0, msg)
  let made = m_settings_setting_not_found_exception__new.invoke_new(args)
  args.drop_locals()
  m_settings_setting_not_found_exception__new.release_args()
  match made {
    Some(obj) => Settings_SettingNotFoundException::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Settings_SettingNotFoundException::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Settings_SettingNotFoundException::cast(
  obj : T,
) -> Settings_SettingNotFoundException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn Settings_SettingNotFoundException::message(
  self : Settings_SettingNotFoundException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn Settings_SettingNotFoundException::localized_message(
  self : Settings_SettingNotFoundException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn Settings_SettingNotFoundException::cause(
  self : Settings_SettingNotFoundException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Settings_SettingNotFoundException::init_cause(
  self : Settings_SettingNotFoundException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn Settings_SettingNotFoundException::to_string_(
  self : Settings_SettingNotFoundException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn Settings_SettingNotFoundException::print_stack_trace(
  self : Settings_SettingNotFoundException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn Settings_SettingNotFoundException::fill_in_stack_trace(
  self : Settings_SettingNotFoundException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn Settings_SettingNotFoundException::stack_trace(
  self : Settings_SettingNotFoundException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn Settings_SettingNotFoundException::set_stack_trace(
  self : Settings_SettingNotFoundException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Settings_SettingNotFoundException::add_suppressed(
  self : Settings_SettingNotFoundException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn Settings_SettingNotFoundException::suppressed(
  self : Settings_SettingNotFoundException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
