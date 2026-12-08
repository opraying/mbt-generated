///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket>
/// java: java.net.DatagramSocket
pub struct DatagramSocket(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DatagramSocket with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DatagramSocket with fn from_jobject(obj) {
  DatagramSocket(obj)
}

///|
pub impl @JniRuntime.JavaObject for DatagramSocket with fn static_class_name() {
  Some(b"java/net/DatagramSocket")
}

///|
pub impl Eq for DatagramSocket with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DatagramSocket with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DatagramSocket with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DatagramSocket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DatagramSocket with Eq::{equal, not_equal}

///|
pub extend DatagramSocket with Hash::{hash_combine, hash}

///|
pub extend DatagramSocket with Show::{output, to_string}

///|
pub impl @debug.Debug for DatagramSocket with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DatagramSocket",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DatagramSocket with @debug.Debug::{to_repr}

///|
pub(open) trait IsDatagramSocket {
  fn as_datagram_socket(Self) -> DatagramSocket
}

///|
pub impl IsDatagramSocket for DatagramSocket with fn as_datagram_socket(self) {
  self
}

///|
pub extend DatagramSocket with IsDatagramSocket::{as_datagram_socket}

///|
pub impl @JavaIo.IsCloseable for DatagramSocket with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend DatagramSocket with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for DatagramSocket with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend DatagramSocket with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for DatagramSocket with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DatagramSocket with @JavaLang.IsObject::{as_object}

///|
let m_datagram_socket__bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"bind", b"(Ljava/net/SocketAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#bind(java.net.SocketAddress)>
pub fn[T : IsSocketAddress] DatagramSocket::bind(
  self : DatagramSocket,
  addr : T,
) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket__bind.invoke_void_obj(
    self.0,
    addr.as_socket_address().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_datagram_socket__broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getBroadcast", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getBroadcast()>
pub fn DatagramSocket::broadcast(
  self : DatagramSocket,
) -> Bool raise @JniRuntime.JniError {
  let value = m_datagram_socket__broadcast.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_datagram_socket__channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getChannel", b"()Ljava/nio/channels/DatagramChannel;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getChannel()>
pub fn DatagramSocket::channel(
  self : DatagramSocket,
) -> @JavaNioChannels.DatagramChannel? {
  let value = m_datagram_socket__channel.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNioChannels.DatagramChannel::from_jobject(obj))
  }
}

///|
let m_datagram_socket__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#close()>
pub fn DatagramSocket::close(self : DatagramSocket) -> Unit {
  m_datagram_socket__close.invoke_void_0(self.0)
}

///|
let m_datagram_socket__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"connect", b"(Ljava/net/SocketAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#connect(java.net.SocketAddress)>
pub fn[T : IsSocketAddress] DatagramSocket::connect(
  self : DatagramSocket,
  addr : T,
) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket__connect.invoke_void_obj(
    self.0,
    addr.as_socket_address().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_datagram_socket__connect_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"connect", b"(Ljava/net/InetAddress;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#connect(java.net.InetAddress,%20int)>
pub fn[T : IsInetAddress] DatagramSocket::connect_inet_address_int(
  self : DatagramSocket,
  address : T,
  port : Int32,
) -> Unit {
  m_datagram_socket__connect_inet_address_int.invoke_void_obj_i32(
    self.0,
    address.as_inet_address().as_jobject(),
    port,
  )
}

///|
let m_datagram_socket__disconnect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"disconnect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#disconnect()>
pub fn DatagramSocket::disconnect(self : DatagramSocket) -> Unit {
  m_datagram_socket__disconnect.invoke_void_0(self.0)
}

///|
let m_datagram_socket__get_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getOption", b"(Ljava/net/SocketOption;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getOption(java.net.SocketOption)>
pub fn[T : @JniRuntime.JavaObject] DatagramSocket::get_option(
  self : DatagramSocket,
  name : SocketOption[T],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_datagram_socket__get_option.invoke_obj_obj(
    self.0,
    name.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn DatagramSocket::get_option_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_datagram_socket__inet_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getInetAddress", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getInetAddress()>
pub fn DatagramSocket::inet_address(self : DatagramSocket) -> InetAddress? {
  let value = m_datagram_socket__inet_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_datagram_socket__is_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"isBound", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#isBound()>
pub fn DatagramSocket::is_bound(self : DatagramSocket) -> Bool {
  let value = m_datagram_socket__is_bound.invoke_bool_0(self.0)
  value
}

///|
let m_datagram_socket__is_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"isClosed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#isClosed()>
pub fn DatagramSocket::is_closed(self : DatagramSocket) -> Bool {
  let value = m_datagram_socket__is_closed.invoke_bool_0(self.0)
  value
}

///|
let m_datagram_socket__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"isConnected", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#isConnected()>
pub fn DatagramSocket::is_connected(self : DatagramSocket) -> Bool {
  let value = m_datagram_socket__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_datagram_socket__local_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getLocalAddress", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getLocalAddress()>
pub fn DatagramSocket::local_address(self : DatagramSocket) -> InetAddress? {
  let value = m_datagram_socket__local_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_datagram_socket__local_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getLocalPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getLocalPort()>
pub fn DatagramSocket::local_port(self : DatagramSocket) -> Int32 {
  let value = m_datagram_socket__local_port.invoke_i32_0(self.0)
  value
}

///|
let m_datagram_socket__local_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getLocalSocketAddress", b"()Ljava/net/SocketAddress;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getLocalSocketAddress()>
pub fn DatagramSocket::local_socket_address(
  self : DatagramSocket,
) -> SocketAddress? {
  let value = m_datagram_socket__local_socket_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SocketAddress::from_jobject(obj))
  }
}

///|
let m_datagram_socket__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#DatagramSocket()>
pub fn DatagramSocket::new() -> DatagramSocket raise @JniRuntime.JniError {
  let made = m_datagram_socket__new.invoke_new_0()
  match made {
    Some(obj) => DatagramSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_datagram_socket__new_datagram_socket_impl : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"<init>", b"(Ljava/net/DatagramSocketImpl;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#DatagramSocket(java.net.DatagramSocketImpl)>
pub fn[T : IsDatagramSocketImpl] DatagramSocket::new_datagram_socket_impl(
  impl_ : T,
) -> DatagramSocket {
  let made = m_datagram_socket__new_datagram_socket_impl.invoke_new_obj(
    impl_.as_datagram_socket_impl().as_jobject(),
  )
  match made {
    Some(obj) => DatagramSocket::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DatagramSocket::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_datagram_socket__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#DatagramSocket(int)>
pub fn DatagramSocket::new_int(
  port : Int32,
) -> DatagramSocket raise @JniRuntime.JniError {
  let made = m_datagram_socket__new_int.invoke_new_i32(port)
  match made {
    Some(obj) => DatagramSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_datagram_socket__new_int_inet_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"<init>", b"(ILjava/net/InetAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#DatagramSocket(int,%20java.net.InetAddress)>
pub fn[T : IsInetAddress] DatagramSocket::new_int_inet_address(
  port : Int32,
  laddr : T,
) -> DatagramSocket raise @JniRuntime.JniError {
  let args = m_datagram_socket__new_int_inet_address.borrow_args(2)
  args.set_i32(0, port)
  let held1 = laddr.as_inet_address().as_jobject()
  args.set_obj(1, held1)
  let made = m_datagram_socket__new_int_inet_address.invoke_new(args)
  m_datagram_socket__new_int_inet_address.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => DatagramSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_datagram_socket__new_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"<init>", b"(Ljava/net/SocketAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#DatagramSocket(java.net.SocketAddress)>
pub fn[T : IsSocketAddress] DatagramSocket::new_socket_address(
  bindaddr : T,
) -> DatagramSocket raise @JniRuntime.JniError {
  let made = m_datagram_socket__new_socket_address.invoke_new_obj(
    bindaddr.as_socket_address().as_jobject(),
  )
  match made {
    Some(obj) => DatagramSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_datagram_socket__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getPort()>
pub fn DatagramSocket::port(self : DatagramSocket) -> Int32 {
  let value = m_datagram_socket__port.invoke_i32_0(self.0)
  value
}

///|
let m_datagram_socket__receive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"receive", b"(Ljava/net/DatagramPacket;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#receive(java.net.DatagramPacket)>
pub fn[T : IsDatagramPacket] DatagramSocket::receive(
  self : DatagramSocket,
  p : T,
) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket__receive.invoke_void_obj(
    self.0,
    p.as_datagram_packet().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_datagram_socket__receive_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getReceiveBufferSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getReceiveBufferSize()>
pub fn DatagramSocket::receive_buffer_size(
  self : DatagramSocket,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_datagram_socket__receive_buffer_size.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_datagram_socket__remote_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getRemoteSocketAddress", b"()Ljava/net/SocketAddress;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getRemoteSocketAddress()>
pub fn DatagramSocket::remote_socket_address(
  self : DatagramSocket,
) -> SocketAddress? {
  let value = m_datagram_socket__remote_socket_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SocketAddress::from_jobject(obj))
  }
}

///|
let m_datagram_socket__reuse_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getReuseAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getReuseAddress()>
pub fn DatagramSocket::reuse_address(
  self : DatagramSocket,
) -> Bool raise @JniRuntime.JniError {
  let value = m_datagram_socket__reuse_address.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_datagram_socket__send : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"send", b"(Ljava/net/DatagramPacket;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#send(java.net.DatagramPacket)>
pub fn[T : IsDatagramPacket] DatagramSocket::send(
  self : DatagramSocket,
  p : T,
) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket__send.invoke_void_obj(
    self.0,
    p.as_datagram_packet().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_datagram_socket__send_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getSendBufferSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getSendBufferSize()>
pub fn DatagramSocket::send_buffer_size(
  self : DatagramSocket,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_datagram_socket__send_buffer_size.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_datagram_socket__set_broadcast : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"setBroadcast", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setBroadcast(boolean)>
pub fn DatagramSocket::set_broadcast(
  self : DatagramSocket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket__set_broadcast.invoke_void_bool(self.0, on)
  @JniRuntime.check_jni()
}

///|
let m_datagram_socket__set_datagram_socket_impl_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"setDatagramSocketImplFactory", b"(Ljava/net/DatagramSocketImplFactory;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setDatagramSocketImplFactory(java.net.DatagramSocketImplFactory)>
pub fn[T : IsDatagramSocketImplFactory] DatagramSocket::set_datagram_socket_impl_factory(
  fac : T,
) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket__set_datagram_socket_impl_factory.invoke_static_void_obj(
    fac.as_datagram_socket_impl_factory().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_datagram_socket__set_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"setOption", b"(Ljava/net/SocketOption;Ljava/lang/Object;)Ljava/net/DatagramSocket;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;TT;)Ljava/net/DatagramSocket;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setOption(java.net.SocketOption,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsSocketOption] DatagramSocket::set_option(
  self : DatagramSocket,
  name : W,
  value : T,
) -> DatagramSocket? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_datagram_socket__set_option.invoke_obj_obj_obj(
    self.0,
    name.as_socket_option().as_jobject(),
    value.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(DatagramSocket::from_jobject(obj))
  }
}

///|
pub fn DatagramSocket::set_option_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_datagram_socket__set_receive_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"setReceiveBufferSize", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setReceiveBufferSize(int)>
pub fn DatagramSocket::set_receive_buffer_size(
  self : DatagramSocket,
  size : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket__set_receive_buffer_size.invoke_void_i32(self.0, size)
  @JniRuntime.check_jni()
}

///|
let m_datagram_socket__set_reuse_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"setReuseAddress", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setReuseAddress(boolean)>
pub fn DatagramSocket::set_reuse_address(
  self : DatagramSocket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket__set_reuse_address.invoke_void_bool(self.0, on)
  @JniRuntime.check_jni()
}

///|
let m_datagram_socket__set_send_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"setSendBufferSize", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setSendBufferSize(int)>
pub fn DatagramSocket::set_send_buffer_size(
  self : DatagramSocket,
  size : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket__set_send_buffer_size.invoke_void_i32(self.0, size)
  @JniRuntime.check_jni()
}

///|
let m_datagram_socket__set_so_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"setSoTimeout", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setSoTimeout(int)>
pub fn DatagramSocket::set_so_timeout(
  self : DatagramSocket,
  timeout : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket__set_so_timeout.invoke_void_i32(self.0, timeout)
  @JniRuntime.check_jni()
}

///|
let m_datagram_socket__set_traffic_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"setTrafficClass", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#setTrafficClass(int)>
pub fn DatagramSocket::set_traffic_class(
  self : DatagramSocket,
  tc : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_datagram_socket__set_traffic_class.invoke_void_i32(self.0, tc)
  @JniRuntime.check_jni()
}

///|
let m_datagram_socket__so_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getSoTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getSoTimeout()>
pub fn DatagramSocket::so_timeout(
  self : DatagramSocket,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_datagram_socket__so_timeout.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_datagram_socket__supported_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"supportedOptions", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/net/SocketOption<*>;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#supportedOptions()>
pub fn DatagramSocket::supported_options(
  self : DatagramSocket,
) -> @JavaUtil.Set[SocketOption[@JniRuntime.JObject]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_datagram_socket__supported_options.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn DatagramSocket::supported_options_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_datagram_socket__traffic_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/DatagramSocket", b"getTrafficClass", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/DatagramSocket#getTrafficClass()>
pub fn DatagramSocket::traffic_class(
  self : DatagramSocket,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_datagram_socket__traffic_class.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] DatagramSocket::cast(
  obj : T,
) -> DatagramSocket? {
  @JniRuntime.cast(obj.as_jobject())
}
