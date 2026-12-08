///|
/// Thrown to indicate that a requested SPI is in use.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.SpiUnavailableException>
/// java: android.net.IpSecManager$SpiUnavailableException
pub struct IpSecManager_SpiUnavailableException(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IpSecManager_SpiUnavailableException with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IpSecManager_SpiUnavailableException with fn from_jobject(
  obj,
) {
  IpSecManager_SpiUnavailableException(obj)
}

///|
pub impl @JniRuntime.JavaObject for IpSecManager_SpiUnavailableException with fn static_class_name() {
  Some(b"android/net/IpSecManager$SpiUnavailableException")
}

///|
pub impl Eq for IpSecManager_SpiUnavailableException with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IpSecManager_SpiUnavailableException with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IpSecManager_SpiUnavailableException with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IpSecManager_SpiUnavailableException with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IpSecManager_SpiUnavailableException with Eq::{equal, not_equal}

///|
pub extend IpSecManager_SpiUnavailableException with Hash::{hash_combine, hash}

///|
pub extend IpSecManager_SpiUnavailableException with Show::{output, to_string}

///|
pub impl @debug.Debug for IpSecManager_SpiUnavailableException with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "IpSecManager_SpiUnavailableException",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IpSecManager_SpiUnavailableException with @debug.Debug::{to_repr}

///|
pub(open) trait IsIpSecManager_SpiUnavailableException {
  fn as_ip_sec_manager_spi_unavailable_exception(Self) -> IpSecManager_SpiUnavailableException
}

///|
pub impl IsIpSecManager_SpiUnavailableException for IpSecManager_SpiUnavailableException with fn as_ip_sec_manager_spi_unavailable_exception(
  self,
) {
  self
}

///|
pub extend IpSecManager_SpiUnavailableException with IsIpSecManager_SpiUnavailableException::{
  as_ip_sec_manager_spi_unavailable_exception,
}

///|
pub impl @AndroidUtil.IsAndroidException for IpSecManager_SpiUnavailableException with fn as_android_exception(
  self,
) {
  @AndroidUtil.AndroidException::from_jobject(self.0)
}

///|
pub extend IpSecManager_SpiUnavailableException with @AndroidUtil.IsAndroidException::{
  as_android_exception,
}

///|
pub impl @JavaIo.IsSerializable for IpSecManager_SpiUnavailableException with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend IpSecManager_SpiUnavailableException with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsException for IpSecManager_SpiUnavailableException with fn as_exception(
  self,
) {
  @JavaLang.Exception::from_jobject(self.0)
}

///|
pub extend IpSecManager_SpiUnavailableException with @JavaLang.IsException::{
  as_exception,
}

///|
pub impl @JavaLang.IsObject for IpSecManager_SpiUnavailableException with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IpSecManager_SpiUnavailableException with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLang.IsThrowable for IpSecManager_SpiUnavailableException with fn as_throwable(
  self,
) {
  @JavaLang.Throwable::from_jobject(self.0)
}

///|
pub extend IpSecManager_SpiUnavailableException with @JavaLang.IsThrowable::{
  as_throwable,
}

///|
let m_ip_sec_manager_spi_unavailable_exception__spi : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager$SpiUnavailableException", b"getSpi", b"()I", false,
)

///|
/// Get the SPI that caused a collision.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.SpiUnavailableException#getSpi()>
pub fn IpSecManager_SpiUnavailableException::spi(
  self : IpSecManager_SpiUnavailableException,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_manager_spi_unavailable_exception__spi.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn IpSecManager_SpiUnavailableException::spi_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] IpSecManager_SpiUnavailableException::cast(
  obj : T,
) -> IpSecManager_SpiUnavailableException? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the detail message string of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getMessage()>
pub fn IpSecManager_SpiUnavailableException::message(
  self : IpSecManager_SpiUnavailableException,
) -> String? {
  self.as_throwable().message()
}

///|
/// Creates a localized description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getLocalizedMessage()>
pub fn IpSecManager_SpiUnavailableException::localized_message(
  self : IpSecManager_SpiUnavailableException,
) -> String? {
  self.as_throwable().localized_message()
}

///|
/// Returns the cause of this throwable or `null` if the cause is nonexistent or unknown.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getCause()>
pub fn IpSecManager_SpiUnavailableException::cause(
  self : IpSecManager_SpiUnavailableException,
) -> @JavaLang.Throwable? {
  self.as_throwable().cause()
}

///|
/// Initializes the cause of this throwable to the specified value.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#initCause(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IpSecManager_SpiUnavailableException::init_cause(
  self : IpSecManager_SpiUnavailableException,
  cause : T?,
) -> @JavaLang.Throwable {
  self.as_throwable().init_cause(cause)
}

///|
/// Returns a short description of this throwable.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#toString()>
pub fn IpSecManager_SpiUnavailableException::to_string_(
  self : IpSecManager_SpiUnavailableException,
) -> String {
  self.as_throwable().to_string_()
}

///|
/// Prints this throwable and its backtrace to the standard error stream.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#printStackTrace()>
pub fn IpSecManager_SpiUnavailableException::print_stack_trace(
  self : IpSecManager_SpiUnavailableException,
) -> Unit {
  self.as_throwable().print_stack_trace()
}

///|
/// Fills in the execution stack trace.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#fillInStackTrace()>
pub fn IpSecManager_SpiUnavailableException::fill_in_stack_trace(
  self : IpSecManager_SpiUnavailableException,
) -> @JavaLang.Throwable {
  self.as_throwable().fill_in_stack_trace()
}

///|
/// Provides programmatic access to the stack trace information printed by `#printStackTrace()`.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getStackTrace()>
pub fn IpSecManager_SpiUnavailableException::stack_trace(
  self : IpSecManager_SpiUnavailableException,
) -> @JniRuntime.JObjectArray[@JavaLang.StackTraceElement] {
  self.as_throwable().stack_trace()
}

///|
/// Sets the stack trace elements that will be returned by `#getStackTrace()` and printed by `#printStackTrace()` and related methods.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#setStackTrace(java.lang.StackTraceElement[])>
pub fn IpSecManager_SpiUnavailableException::set_stack_trace(
  self : IpSecManager_SpiUnavailableException,
  stack_trace : @JniRuntime.JObjectArray[@JavaLang.StackTraceElement],
) -> Unit {
  self.as_throwable().set_stack_trace(stack_trace)
}

///|
/// Appends the specified exception to the exceptions that were suppressed in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#addSuppressed(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] IpSecManager_SpiUnavailableException::add_suppressed(
  self : IpSecManager_SpiUnavailableException,
  exception : T,
) -> Unit {
  self.as_throwable().add_suppressed(exception)
}

///|
/// Returns an array containing all of the exceptions that were suppressed, typically by the `try`-with-resources statement, in order to deliver this exception.
/// Docs: <https://developer.android.com/reference/java/lang/Throwable#getSuppressed()>
pub fn IpSecManager_SpiUnavailableException::suppressed(
  self : IpSecManager_SpiUnavailableException,
) -> @JniRuntime.JObjectArray[@JavaLang.Throwable] {
  self.as_throwable().suppressed()
}
