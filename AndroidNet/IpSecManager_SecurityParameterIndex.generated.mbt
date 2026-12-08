///|
/// This class represents a reserved SPI.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.SecurityParameterIndex>
/// java: android.net.IpSecManager$SecurityParameterIndex
pub struct IpSecManager_SecurityParameterIndex(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IpSecManager_SecurityParameterIndex with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IpSecManager_SecurityParameterIndex with fn from_jobject(
  obj,
) {
  IpSecManager_SecurityParameterIndex(obj)
}

///|
pub impl @JniRuntime.JavaObject for IpSecManager_SecurityParameterIndex with fn static_class_name() {
  Some(b"android/net/IpSecManager$SecurityParameterIndex")
}

///|
pub impl Eq for IpSecManager_SecurityParameterIndex with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IpSecManager_SecurityParameterIndex with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IpSecManager_SecurityParameterIndex with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IpSecManager_SecurityParameterIndex with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IpSecManager_SecurityParameterIndex with Eq::{equal, not_equal}

///|
pub extend IpSecManager_SecurityParameterIndex with Hash::{hash_combine, hash}

///|
pub extend IpSecManager_SecurityParameterIndex with Show::{output, to_string}

///|
pub impl @debug.Debug for IpSecManager_SecurityParameterIndex with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "IpSecManager_SecurityParameterIndex",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IpSecManager_SecurityParameterIndex with @debug.Debug::{to_repr}

///|
pub(open) trait IsIpSecManager_SecurityParameterIndex {
  fn as_ip_sec_manager_security_parameter_index(Self) -> IpSecManager_SecurityParameterIndex
}

///|
pub impl IsIpSecManager_SecurityParameterIndex for IpSecManager_SecurityParameterIndex with fn as_ip_sec_manager_security_parameter_index(
  self,
) {
  self
}

///|
pub extend IpSecManager_SecurityParameterIndex with IsIpSecManager_SecurityParameterIndex::{
  as_ip_sec_manager_security_parameter_index,
}

///|
pub impl @JavaLang.IsAutoCloseable for IpSecManager_SecurityParameterIndex with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend IpSecManager_SecurityParameterIndex with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for IpSecManager_SecurityParameterIndex with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IpSecManager_SecurityParameterIndex with @JavaLang.IsObject::{
  as_object,
}

///|
let m_ip_sec_manager_security_parameter_index__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager$SecurityParameterIndex", b"close", b"()V", false,
)

///|
/// Release an SPI that was previously reserved.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.SecurityParameterIndex#close()>
pub fn IpSecManager_SecurityParameterIndex::close(
  self : IpSecManager_SecurityParameterIndex,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_ip_sec_manager_security_parameter_index__close.invoke_void_0(self.0)
}

///|
pub fn IpSecManager_SecurityParameterIndex::close_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager_security_parameter_index__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager$SecurityParameterIndex", b"finalize", b"()V", false,
)

///|
/// Check that the SPI was closed properly.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.SecurityParameterIndex#finalize()>
pub fn IpSecManager_SecurityParameterIndex::finalize(
  self : IpSecManager_SecurityParameterIndex,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_ip_sec_manager_security_parameter_index__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn IpSecManager_SecurityParameterIndex::finalize_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager_security_parameter_index__spi : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager$SecurityParameterIndex", b"getSpi", b"()I", false,
)

///|
/// Get the underlying SPI held by this object.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.SecurityParameterIndex#getSpi()>
pub fn IpSecManager_SecurityParameterIndex::spi(
  self : IpSecManager_SecurityParameterIndex,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_manager_security_parameter_index__spi.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn IpSecManager_SecurityParameterIndex::spi_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager_security_parameter_index__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager$SecurityParameterIndex", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.SecurityParameterIndex#toString()>
pub fn IpSecManager_SecurityParameterIndex::to_string_(
  self : IpSecManager_SecurityParameterIndex,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_manager_security_parameter_index__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn IpSecManager_SecurityParameterIndex::to_string__available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] IpSecManager_SecurityParameterIndex::cast(
  obj : T,
) -> IpSecManager_SecurityParameterIndex? {
  @JniRuntime.cast(obj.as_jobject())
}
