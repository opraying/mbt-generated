///|
/// This class contains methods for managing IPsec sessions.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager>
/// java: android.net.IpSecManager
pub struct IpSecManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IpSecManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IpSecManager with fn from_jobject(obj) {
  IpSecManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for IpSecManager with fn static_class_name() {
  Some(b"android/net/IpSecManager")
}

///|
pub impl Eq for IpSecManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IpSecManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IpSecManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IpSecManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IpSecManager with Eq::{equal, not_equal}

///|
pub extend IpSecManager with Hash::{hash_combine, hash}

///|
pub extend IpSecManager with Show::{output, to_string}

///|
pub impl @debug.Debug for IpSecManager with fn to_repr(self) {
  @debug.Repr::opaque_("IpSecManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IpSecManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsIpSecManager {
  fn as_ip_sec_manager(Self) -> IpSecManager
}

///|
pub impl IsIpSecManager for IpSecManager with fn as_ip_sec_manager(self) {
  self
}

///|
pub extend IpSecManager with IsIpSecManager::{as_ip_sec_manager}

///|
pub impl @JavaLang.IsObject for IpSecManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IpSecManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager#DIRECTION_IN>
pub const IpSecManager_DIRECTION_IN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager#DIRECTION_OUT>
pub const IpSecManager_DIRECTION_OUT : Int32 = 1

///|
let m_ip_sec_manager__allocate_security_parameter_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager", b"allocateSecurityParameterIndex", b"(Ljava/net/InetAddress;)Landroid/net/IpSecManager$SecurityParameterIndex;",
  false,
)

///|
/// Reserve a random SPI for traffic bound to or from the specified destination address.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager#allocateSecurityParameterIndex(java.net.InetAddress)>
pub fn[T : @JavaNet.IsInetAddress] IpSecManager::allocate_security_parameter_index(
  self : IpSecManager,
  destination_address : T,
) -> IpSecManager_SecurityParameterIndex raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_manager__allocate_security_parameter_index.invoke_obj_obj(
    self.0,
    destination_address.as_inet_address().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecManager_SecurityParameterIndex::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => IpSecManager_SecurityParameterIndex::from_jobject(obj)
  }
}

///|
pub fn IpSecManager::allocate_security_parameter_index_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager__allocate_security_parameter_index_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager", b"allocateSecurityParameterIndex", b"(Ljava/net/InetAddress;I)Landroid/net/IpSecManager$SecurityParameterIndex;",
  false,
)

///|
/// Reserve the requested SPI for traffic bound to or from the specified destination address.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager#allocateSecurityParameterIndex(java.net.InetAddress,%20int)>
pub fn[T : @JavaNet.IsInetAddress] IpSecManager::allocate_security_parameter_index_int(
  self : IpSecManager,
  destination_address : T,
  requested_spi : Int32,
) -> IpSecManager_SecurityParameterIndex raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_ip_sec_manager__allocate_security_parameter_index_int.borrow_args(
    2,
  )
  let held0 = destination_address.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, requested_spi)
  let value = m_ip_sec_manager__allocate_security_parameter_index_int.invoke_obj(
    self.0,
    args,
  )
  m_ip_sec_manager__allocate_security_parameter_index_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecManager_SecurityParameterIndex::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => IpSecManager_SecurityParameterIndex::from_jobject(obj)
  }
}

///|
pub fn IpSecManager::allocate_security_parameter_index_int_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager__apply_transport_mode_transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager", b"applyTransportModeTransform", b"(Ljava/io/FileDescriptor;ILandroid/net/IpSecTransform;)V",
  false,
)

///|
/// Apply an IPsec transform to a socket.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager#applyTransportModeTransform(java.io.FileDescriptor,%20int,%20android.net.IpSecTransform)>
pub fn[T0 : @JavaIo.IsFileDescriptor, T2 : IsIpSecTransform] IpSecManager::apply_transport_mode_transform(
  self : IpSecManager,
  socket : T0,
  direction : Int32,
  transform : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_ip_sec_manager__apply_transport_mode_transform.borrow_args(3)
  let held0 = socket.as_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let held2 = transform.as_ip_sec_transform().as_jobject()
  args.set_obj(2, held2)
  m_ip_sec_manager__apply_transport_mode_transform.invoke_void(self.0, args)
  m_ip_sec_manager__apply_transport_mode_transform.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn IpSecManager::apply_transport_mode_transform_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager__apply_transport_mode_transform_datagram_socket_int_ip_sec_transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager", b"applyTransportModeTransform", b"(Ljava/net/DatagramSocket;ILandroid/net/IpSecTransform;)V",
  false,
)

///|
/// Apply an IPsec transform to a datagram socket.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager#applyTransportModeTransform(java.net.DatagramSocket,%20int,%20android.net.IpSecTransform)>
pub fn[T0 : @JavaNet.IsDatagramSocket, T2 : IsIpSecTransform] IpSecManager::apply_transport_mode_transform_datagram_socket_int_ip_sec_transform(
  self : IpSecManager,
  socket : T0,
  direction : Int32,
  transform : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_ip_sec_manager__apply_transport_mode_transform_datagram_socket_int_ip_sec_transform.borrow_args(
    3,
  )
  let held0 = socket.as_datagram_socket().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let held2 = transform.as_ip_sec_transform().as_jobject()
  args.set_obj(2, held2)
  m_ip_sec_manager__apply_transport_mode_transform_datagram_socket_int_ip_sec_transform.invoke_void(
    self.0,
    args,
  )
  m_ip_sec_manager__apply_transport_mode_transform_datagram_socket_int_ip_sec_transform.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn IpSecManager::apply_transport_mode_transform_datagram_socket_int_ip_sec_transform_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager__apply_transport_mode_transform_socket_int_ip_sec_transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager", b"applyTransportModeTransform", b"(Ljava/net/Socket;ILandroid/net/IpSecTransform;)V",
  false,
)

///|
/// Apply an IPsec transform to a stream socket.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager#applyTransportModeTransform(java.net.Socket,%20int,%20android.net.IpSecTransform)>
pub fn[T0 : @JavaNet.IsSocket, T2 : IsIpSecTransform] IpSecManager::apply_transport_mode_transform_socket_int_ip_sec_transform(
  self : IpSecManager,
  socket : T0,
  direction : Int32,
  transform : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_ip_sec_manager__apply_transport_mode_transform_socket_int_ip_sec_transform.borrow_args(
    3,
  )
  let held0 = socket.as_socket().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, direction)
  let held2 = transform.as_ip_sec_transform().as_jobject()
  args.set_obj(2, held2)
  m_ip_sec_manager__apply_transport_mode_transform_socket_int_ip_sec_transform.invoke_void(
    self.0,
    args,
  )
  m_ip_sec_manager__apply_transport_mode_transform_socket_int_ip_sec_transform.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn IpSecManager::apply_transport_mode_transform_socket_int_ip_sec_transform_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager__open_udp_encapsulation_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager", b"openUdpEncapsulationSocket", b"()Landroid/net/IpSecManager$UdpEncapsulationSocket;",
  false,
)

///|
/// Open a socket for UDP encapsulation.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager#openUdpEncapsulationSocket()>
pub fn IpSecManager::open_udp_encapsulation_socket(
  self : IpSecManager,
) -> IpSecManager_UdpEncapsulationSocket raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_manager__open_udp_encapsulation_socket.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecManager_UdpEncapsulationSocket::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => IpSecManager_UdpEncapsulationSocket::from_jobject(obj)
  }
}

///|
pub fn IpSecManager::open_udp_encapsulation_socket_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager__open_udp_encapsulation_socket_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager", b"openUdpEncapsulationSocket", b"(I)Landroid/net/IpSecManager$UdpEncapsulationSocket;",
  false,
)

///|
/// Open a socket for UDP encapsulation and bind to the given port.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager#openUdpEncapsulationSocket(int)>
pub fn IpSecManager::open_udp_encapsulation_socket_int(
  self : IpSecManager,
  port : Int32,
) -> IpSecManager_UdpEncapsulationSocket raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_manager__open_udp_encapsulation_socket_int.invoke_obj_i32(
    self.0,
    port,
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecManager_UdpEncapsulationSocket::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => IpSecManager_UdpEncapsulationSocket::from_jobject(obj)
  }
}

///|
pub fn IpSecManager::open_udp_encapsulation_socket_int_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager__remove_transport_mode_transforms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager", b"removeTransportModeTransforms", b"(Ljava/io/FileDescriptor;)V",
  false,
)

///|
/// Remove an IPsec transform from a socket.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager#removeTransportModeTransforms(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] IpSecManager::remove_transport_mode_transforms(
  self : IpSecManager,
  socket : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_ip_sec_manager__remove_transport_mode_transforms.invoke_void_obj(
    self.0,
    socket.as_file_descriptor().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn IpSecManager::remove_transport_mode_transforms_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager__remove_transport_mode_transforms_datagram_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager", b"removeTransportModeTransforms", b"(Ljava/net/DatagramSocket;)V",
  false,
)

///|
/// Remove an IPsec transform from a datagram socket.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager#removeTransportModeTransforms(java.net.DatagramSocket)>
pub fn[T : @JavaNet.IsDatagramSocket] IpSecManager::remove_transport_mode_transforms_datagram_socket(
  self : IpSecManager,
  socket : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_ip_sec_manager__remove_transport_mode_transforms_datagram_socket.invoke_void_obj(
    self.0,
    socket.as_datagram_socket().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn IpSecManager::remove_transport_mode_transforms_datagram_socket_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_manager__remove_transport_mode_transforms_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecManager", b"removeTransportModeTransforms", b"(Ljava/net/Socket;)V",
  false,
)

///|
/// Remove an IPsec transform from a stream socket.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecManager#removeTransportModeTransforms(java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] IpSecManager::remove_transport_mode_transforms_socket(
  self : IpSecManager,
  socket : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_ip_sec_manager__remove_transport_mode_transforms_socket.invoke_void_obj(
    self.0,
    socket.as_socket().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn IpSecManager::remove_transport_mode_transforms_socket_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] IpSecManager::cast(obj : T) -> IpSecManager? {
  @JniRuntime.cast(obj.as_jobject())
}
