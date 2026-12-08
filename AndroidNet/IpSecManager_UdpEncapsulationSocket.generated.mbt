///|
/// This class provides access to a UDP encapsulation Socket.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.UdpEncapsulationSocket>
/// java: android.net.IpSecManager$UdpEncapsulationSocket
pub struct IpSecManager_UdpEncapsulationSocket(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IpSecManager_UdpEncapsulationSocket with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IpSecManager_UdpEncapsulationSocket with fn from_jobject(
  obj,
) {
  IpSecManager_UdpEncapsulationSocket(obj)
}

///|
pub impl @JniRuntime.JavaObject for IpSecManager_UdpEncapsulationSocket with fn static_class_name() {
  Some(b"android/net/IpSecManager$UdpEncapsulationSocket")
}

///|
pub impl Eq for IpSecManager_UdpEncapsulationSocket with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IpSecManager_UdpEncapsulationSocket with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IpSecManager_UdpEncapsulationSocket with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IpSecManager_UdpEncapsulationSocket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IpSecManager_UdpEncapsulationSocket with Eq::{equal, not_equal}

///|
pub extend IpSecManager_UdpEncapsulationSocket with Hash::{hash_combine, hash}

///|
pub extend IpSecManager_UdpEncapsulationSocket with Show::{output, to_string}

///|
pub impl @debug.Debug for IpSecManager_UdpEncapsulationSocket with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "IpSecManager_UdpEncapsulationSocket",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IpSecManager_UdpEncapsulationSocket with @debug.Debug::{to_repr}

///|
pub(open) trait IsIpSecManager_UdpEncapsulationSocket {
  fn as_ip_sec_manager_udp_encapsulation_socket(Self) -> IpSecManager_UdpEncapsulationSocket
}

///|
pub impl IsIpSecManager_UdpEncapsulationSocket for IpSecManager_UdpEncapsulationSocket with fn as_ip_sec_manager_udp_encapsulation_socket(
  self,
) {
  self
}

///|
pub extend IpSecManager_UdpEncapsulationSocket with IsIpSecManager_UdpEncapsulationSocket::{
  as_ip_sec_manager_udp_encapsulation_socket,
}

///|
pub impl @JavaLang.IsAutoCloseable for IpSecManager_UdpEncapsulationSocket with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend IpSecManager_UdpEncapsulationSocket with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for IpSecManager_UdpEncapsulationSocket with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IpSecManager_UdpEncapsulationSocket with @JavaLang.IsObject::{
  as_object,
}

///|
let m_ip_sec_manager_udp_encapsulation_socket__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager$UdpEncapsulationSocket", b"close", b"()V", false,
)

///|
/// Close this socket.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.UdpEncapsulationSocket#close()>
pub fn IpSecManager_UdpEncapsulationSocket::close(
  self : IpSecManager_UdpEncapsulationSocket,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_ip_sec_manager_udp_encapsulation_socket__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn IpSecManager_UdpEncapsulationSocket::close_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager_udp_encapsulation_socket__file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager$UdpEncapsulationSocket", b"getFileDescriptor", b"()Ljava/io/FileDescriptor;",
  false,
)

///|
/// Get the encapsulation socket's file descriptor.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.UdpEncapsulationSocket#getFileDescriptor()>
pub fn IpSecManager_UdpEncapsulationSocket::file_descriptor(
  self : IpSecManager_UdpEncapsulationSocket,
) -> @JavaIo.FileDescriptor? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_manager_udp_encapsulation_socket__file_descriptor.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaIo.FileDescriptor::from_jobject(obj))
  }
}

///|
pub fn IpSecManager_UdpEncapsulationSocket::file_descriptor_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager_udp_encapsulation_socket__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager$UdpEncapsulationSocket", b"finalize", b"()V", false,
)

///|
/// Check that the socket was closed properly.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.UdpEncapsulationSocket#finalize()>
pub fn IpSecManager_UdpEncapsulationSocket::finalize(
  self : IpSecManager_UdpEncapsulationSocket,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_ip_sec_manager_udp_encapsulation_socket__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn IpSecManager_UdpEncapsulationSocket::finalize_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager_udp_encapsulation_socket__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager$UdpEncapsulationSocket", b"getPort", b"()I", false,
)

///|
/// Get the bound port of the wrapped socket.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.UdpEncapsulationSocket#getPort()>
pub fn IpSecManager_UdpEncapsulationSocket::port(
  self : IpSecManager_UdpEncapsulationSocket,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_manager_udp_encapsulation_socket__port.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn IpSecManager_UdpEncapsulationSocket::port_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager_udp_encapsulation_socket__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager$UdpEncapsulationSocket", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager.UdpEncapsulationSocket#toString()>
pub fn IpSecManager_UdpEncapsulationSocket::to_string_(
  self : IpSecManager_UdpEncapsulationSocket,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_manager_udp_encapsulation_socket__to_string_.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn IpSecManager_UdpEncapsulationSocket::to_string__available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] IpSecManager_UdpEncapsulationSocket::cast(
  obj : T,
) -> IpSecManager_UdpEncapsulationSocket? {
  @JniRuntime.cast(obj.as_jobject())
}
