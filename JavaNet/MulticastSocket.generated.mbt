///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket>
/// java: java.net.MulticastSocket
pub struct MulticastSocket(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MulticastSocket with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MulticastSocket with fn from_jobject(obj) {
  MulticastSocket(obj)
}

///|
pub impl @JniRuntime.JavaObject for MulticastSocket with fn static_class_name() {
  Some(b"java/net/MulticastSocket")
}

///|
pub impl Eq for MulticastSocket with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MulticastSocket with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MulticastSocket with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MulticastSocket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MulticastSocket with Eq::{equal, not_equal}

///|
pub extend MulticastSocket with Hash::{hash_combine, hash}

///|
pub extend MulticastSocket with Show::{output, to_string}

///|
pub impl @debug.Debug for MulticastSocket with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MulticastSocket",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MulticastSocket with @debug.Debug::{to_repr}

///|
pub(open) trait IsMulticastSocket {
  fn as_multicast_socket(Self) -> MulticastSocket
}

///|
pub impl IsMulticastSocket for MulticastSocket with fn as_multicast_socket(self) {
  self
}

///|
pub extend MulticastSocket with IsMulticastSocket::{as_multicast_socket}

///|
pub impl @JavaIo.IsCloseable for MulticastSocket with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend MulticastSocket with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for MulticastSocket with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend MulticastSocket with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for MulticastSocket with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MulticastSocket with @JavaLang.IsObject::{as_object}

///|
pub impl IsDatagramSocket for MulticastSocket with fn as_datagram_socket(self) {
  DatagramSocket::from_jobject(self.0)
}

///|
pub extend MulticastSocket with IsDatagramSocket::{as_datagram_socket}

///|
let m_multicast_socket__interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"getInterface", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#getInterface()>
pub fn MulticastSocket::interface(
  self : MulticastSocket,
) -> InetAddress? raise @JniRuntime.JniError {
  let value = m_multicast_socket__interface.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_multicast_socket__join_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"joinGroup", b"(Ljava/net/InetAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#joinGroup(java.net.InetAddress)>
pub fn[T : IsInetAddress] MulticastSocket::join_group(
  self : MulticastSocket,
  mcastaddr : T,
) -> Unit raise @JniRuntime.JniError {
  m_multicast_socket__join_group.invoke_void_obj(
    self.0,
    mcastaddr.as_inet_address().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_multicast_socket__join_group_socket_address_network_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"joinGroup", b"(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#joinGroup(java.net.SocketAddress,%20java.net.NetworkInterface)>
pub fn[T0 : IsSocketAddress, T1 : IsNetworkInterface] MulticastSocket::join_group_socket_address_network_interface(
  self : MulticastSocket,
  mcastaddr : T0,
  net_if : T1,
) -> Unit raise @JniRuntime.JniError {
  m_multicast_socket__join_group_socket_address_network_interface.invoke_void_obj_obj(
    self.0,
    mcastaddr.as_socket_address().as_jobject(),
    net_if.as_network_interface().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_multicast_socket__leave_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"leaveGroup", b"(Ljava/net/InetAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#leaveGroup(java.net.InetAddress)>
pub fn[T : IsInetAddress] MulticastSocket::leave_group(
  self : MulticastSocket,
  mcastaddr : T,
) -> Unit raise @JniRuntime.JniError {
  m_multicast_socket__leave_group.invoke_void_obj(
    self.0,
    mcastaddr.as_inet_address().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_multicast_socket__leave_group_socket_address_network_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"leaveGroup", b"(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#leaveGroup(java.net.SocketAddress,%20java.net.NetworkInterface)>
pub fn[T0 : IsSocketAddress, T1 : IsNetworkInterface] MulticastSocket::leave_group_socket_address_network_interface(
  self : MulticastSocket,
  mcastaddr : T0,
  net_if : T1,
) -> Unit raise @JniRuntime.JniError {
  m_multicast_socket__leave_group_socket_address_network_interface.invoke_void_obj_obj(
    self.0,
    mcastaddr.as_socket_address().as_jobject(),
    net_if.as_network_interface().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_multicast_socket__loopback_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"getLoopbackMode", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#getLoopbackMode()>
pub fn MulticastSocket::loopback_mode(
  self : MulticastSocket,
) -> Bool raise @JniRuntime.JniError {
  let value = m_multicast_socket__loopback_mode.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_multicast_socket__network_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"getNetworkInterface", b"()Ljava/net/NetworkInterface;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#getNetworkInterface()>
pub fn MulticastSocket::network_interface(
  self : MulticastSocket,
) -> NetworkInterface? raise @JniRuntime.JniError {
  let value = m_multicast_socket__network_interface.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(NetworkInterface::from_jobject(obj))
  }
}

///|
let m_multicast_socket__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#MulticastSocket()>
pub fn MulticastSocket::new() -> MulticastSocket raise @JniRuntime.JniError {
  let made = m_multicast_socket__new.invoke_new_0()
  match made {
    Some(obj) => MulticastSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_multicast_socket__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#MulticastSocket(int)>
pub fn MulticastSocket::new_int(
  port : Int32,
) -> MulticastSocket raise @JniRuntime.JniError {
  let made = m_multicast_socket__new_int.invoke_new_i32(port)
  match made {
    Some(obj) => MulticastSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_multicast_socket__new_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"<init>", b"(Ljava/net/SocketAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#MulticastSocket(java.net.SocketAddress)>
pub fn[T : IsSocketAddress] MulticastSocket::new_socket_address(
  bindaddr : T,
) -> MulticastSocket raise @JniRuntime.JniError {
  let made = m_multicast_socket__new_socket_address.invoke_new_obj(
    bindaddr.as_socket_address().as_jobject(),
  )
  match made {
    Some(obj) => MulticastSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_multicast_socket__send_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"send", b"(Ljava/net/DatagramPacket;B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#send(java.net.DatagramPacket,%20byte)>
pub fn[T : IsDatagramPacket] MulticastSocket::send_byte(
  self : MulticastSocket,
  p : T,
  ttl : Byte,
) -> Unit raise @JniRuntime.JniError {
  let args = m_multicast_socket__send_byte.borrow_args(2)
  let held0 = p.as_datagram_packet().as_jobject()
  args.set_obj(0, held0)
  args.set_byte(1, ttl)
  m_multicast_socket__send_byte.invoke_void(self.0, args)
  m_multicast_socket__send_byte.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_multicast_socket__set_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"setInterface", b"(Ljava/net/InetAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#setInterface(java.net.InetAddress)>
pub fn[T : IsInetAddress] MulticastSocket::set_interface(
  self : MulticastSocket,
  inf : T,
) -> Unit raise @JniRuntime.JniError {
  m_multicast_socket__set_interface.invoke_void_obj(
    self.0,
    inf.as_inet_address().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_multicast_socket__set_loopback_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"setLoopbackMode", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#setLoopbackMode(boolean)>
pub fn MulticastSocket::set_loopback_mode(
  self : MulticastSocket,
  disable : Bool,
) -> Unit raise @JniRuntime.JniError {
  m_multicast_socket__set_loopback_mode.invoke_void_bool(self.0, disable)
  @JniRuntime.check_jni()
}

///|
let m_multicast_socket__set_network_interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"setNetworkInterface", b"(Ljava/net/NetworkInterface;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#setNetworkInterface(java.net.NetworkInterface)>
pub fn[T : IsNetworkInterface] MulticastSocket::set_network_interface(
  self : MulticastSocket,
  net_if : T,
) -> Unit raise @JniRuntime.JniError {
  m_multicast_socket__set_network_interface.invoke_void_obj(
    self.0,
    net_if.as_network_interface().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_multicast_socket__set_time_to_live : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"setTimeToLive", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#setTimeToLive(int)>
pub fn MulticastSocket::set_time_to_live(
  self : MulticastSocket,
  ttl : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_multicast_socket__set_time_to_live.invoke_void_i32(self.0, ttl)
  @JniRuntime.check_jni()
}

///|
let m_multicast_socket__set_ttl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"setTTL", b"(B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#setTTL(byte)>
pub fn MulticastSocket::set_ttl(
  self : MulticastSocket,
  ttl : Byte,
) -> Unit raise @JniRuntime.JniError {
  let args = m_multicast_socket__set_ttl.borrow_args(1)
  args.set_byte(0, ttl)
  m_multicast_socket__set_ttl.invoke_void(self.0, args)
  m_multicast_socket__set_ttl.release_args()
  @JniRuntime.check_jni()
}

///|
let m_multicast_socket__supported_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"supportedOptions", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/net/SocketOption<*>;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#supportedOptions()>
pub fn MulticastSocket::supported_options(
  self : MulticastSocket,
) -> @JavaUtil.Set[SocketOption[@JniRuntime.JObject]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_multicast_socket__supported_options.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn MulticastSocket::supported_options_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_multicast_socket__time_to_live : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"getTimeToLive", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#getTimeToLive()>
pub fn MulticastSocket::time_to_live(
  self : MulticastSocket,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_multicast_socket__time_to_live.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_multicast_socket__ttl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/MulticastSocket", b"getTTL", b"()B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/MulticastSocket#getTTL()>
pub fn MulticastSocket::ttl(
  self : MulticastSocket,
) -> Byte raise @JniRuntime.JniError {
  let value = m_multicast_socket__ttl.invoke_byte_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MulticastSocket::cast(
  obj : T,
) -> MulticastSocket? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#bind(java.net.SocketAddress)>
pub fn[T : IsSocketAddress] MulticastSocket::bind(
  self : MulticastSocket,
  addr : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_datagram_socket().bind(addr)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#connect(java.net.InetAddress,%20int)>
pub fn[T : IsInetAddress] MulticastSocket::connect_inet_address_int(
  self : MulticastSocket,
  address : T,
  port : Int32,
) -> Unit {
  self.as_datagram_socket().connect_inet_address_int(address, port)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#connect(java.net.SocketAddress)>
pub fn[T : IsSocketAddress] MulticastSocket::connect(
  self : MulticastSocket,
  addr : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_datagram_socket().connect(addr)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#disconnect()>
pub fn MulticastSocket::disconnect(self : MulticastSocket) -> Unit {
  self.as_datagram_socket().disconnect()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#isBound()>
pub fn MulticastSocket::is_bound(self : MulticastSocket) -> Bool {
  self.as_datagram_socket().is_bound()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#isConnected()>
pub fn MulticastSocket::is_connected(self : MulticastSocket) -> Bool {
  self.as_datagram_socket().is_connected()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getInetAddress()>
pub fn MulticastSocket::inet_address(self : MulticastSocket) -> InetAddress? {
  self.as_datagram_socket().inet_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getPort()>
pub fn MulticastSocket::port(self : MulticastSocket) -> Int32 {
  self.as_datagram_socket().port()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getRemoteSocketAddress()>
pub fn MulticastSocket::remote_socket_address(
  self : MulticastSocket,
) -> SocketAddress? {
  self.as_datagram_socket().remote_socket_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getLocalSocketAddress()>
pub fn MulticastSocket::local_socket_address(
  self : MulticastSocket,
) -> SocketAddress? {
  self.as_datagram_socket().local_socket_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#send(java.net.DatagramPacket)>
pub fn[T : IsDatagramPacket] MulticastSocket::send(
  self : MulticastSocket,
  p : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_datagram_socket().send(p)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#receive(java.net.DatagramPacket)>
pub fn[T : IsDatagramPacket] MulticastSocket::receive(
  self : MulticastSocket,
  p : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_datagram_socket().receive(p)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getLocalAddress()>
pub fn MulticastSocket::local_address(self : MulticastSocket) -> InetAddress? {
  self.as_datagram_socket().local_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getLocalPort()>
pub fn MulticastSocket::local_port(self : MulticastSocket) -> Int32 {
  self.as_datagram_socket().local_port()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setSoTimeout(int)>
pub fn MulticastSocket::set_so_timeout(
  self : MulticastSocket,
  timeout : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_datagram_socket().set_so_timeout(timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getSoTimeout()>
pub fn MulticastSocket::so_timeout(
  self : MulticastSocket,
) -> Int32 raise @JniRuntime.JniError {
  self.as_datagram_socket().so_timeout()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setSendBufferSize(int)>
pub fn MulticastSocket::set_send_buffer_size(
  self : MulticastSocket,
  size : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_datagram_socket().set_send_buffer_size(size)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getSendBufferSize()>
pub fn MulticastSocket::send_buffer_size(
  self : MulticastSocket,
) -> Int32 raise @JniRuntime.JniError {
  self.as_datagram_socket().send_buffer_size()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setReceiveBufferSize(int)>
pub fn MulticastSocket::set_receive_buffer_size(
  self : MulticastSocket,
  size : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_datagram_socket().set_receive_buffer_size(size)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getReceiveBufferSize()>
pub fn MulticastSocket::receive_buffer_size(
  self : MulticastSocket,
) -> Int32 raise @JniRuntime.JniError {
  self.as_datagram_socket().receive_buffer_size()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setReuseAddress(boolean)>
pub fn MulticastSocket::set_reuse_address(
  self : MulticastSocket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_datagram_socket().set_reuse_address(on)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getReuseAddress()>
pub fn MulticastSocket::reuse_address(
  self : MulticastSocket,
) -> Bool raise @JniRuntime.JniError {
  self.as_datagram_socket().reuse_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setBroadcast(boolean)>
pub fn MulticastSocket::set_broadcast(
  self : MulticastSocket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_datagram_socket().set_broadcast(on)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getBroadcast()>
pub fn MulticastSocket::broadcast(
  self : MulticastSocket,
) -> Bool raise @JniRuntime.JniError {
  self.as_datagram_socket().broadcast()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setTrafficClass(int)>
pub fn MulticastSocket::set_traffic_class(
  self : MulticastSocket,
  tc : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_datagram_socket().set_traffic_class(tc)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getTrafficClass()>
pub fn MulticastSocket::traffic_class(
  self : MulticastSocket,
) -> Int32 raise @JniRuntime.JniError {
  self.as_datagram_socket().traffic_class()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#close()>
pub fn MulticastSocket::close(self : MulticastSocket) -> Unit {
  self.as_datagram_socket().close()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#isClosed()>
pub fn MulticastSocket::is_closed(self : MulticastSocket) -> Bool {
  self.as_datagram_socket().is_closed()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getChannel()>
pub fn MulticastSocket::channel(
  self : MulticastSocket,
) -> @JavaNioChannels.DatagramChannel? {
  self.as_datagram_socket().channel()
}

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;TT;)Ljava/net/DatagramSocket;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setOption(java.net.SocketOption,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsSocketOption] MulticastSocket::set_option(
  self : MulticastSocket,
  name : W,
  value : T,
) -> DatagramSocket? raise @JniRuntime.JniError {
  self.as_datagram_socket().set_option(name, value)
}

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getOption(java.net.SocketOption)>
pub fn[T : @JniRuntime.JavaObject] MulticastSocket::get_option(
  self : MulticastSocket,
  name : SocketOption[T],
) -> T? raise @JniRuntime.JniError {
  self.as_datagram_socket().get_option(name)
}
