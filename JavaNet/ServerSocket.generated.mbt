///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket>
/// java: java.net.ServerSocket
pub struct ServerSocket(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ServerSocket with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ServerSocket with fn from_jobject(obj) {
  ServerSocket(obj)
}

///|
pub impl @JniRuntime.JavaObject for ServerSocket with fn static_class_name() {
  Some(b"java/net/ServerSocket")
}

///|
pub impl Eq for ServerSocket with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ServerSocket with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ServerSocket with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ServerSocket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ServerSocket with Eq::{equal, not_equal}

///|
pub extend ServerSocket with Hash::{hash_combine, hash}

///|
pub extend ServerSocket with Show::{output, to_string}

///|
pub impl @debug.Debug for ServerSocket with fn to_repr(self) {
  @debug.Repr::opaque_("ServerSocket", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ServerSocket with @debug.Debug::{to_repr}

///|
pub(open) trait IsServerSocket {
  fn as_server_socket(Self) -> ServerSocket
}

///|
pub impl IsServerSocket for ServerSocket with fn as_server_socket(self) {
  self
}

///|
pub extend ServerSocket with IsServerSocket::{as_server_socket}

///|
pub impl @JavaIo.IsCloseable for ServerSocket with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend ServerSocket with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for ServerSocket with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ServerSocket with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for ServerSocket with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ServerSocket with @JavaLang.IsObject::{as_object}

///|
let m_server_socket__accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"accept", b"()Ljava/net/Socket;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#accept()>
pub fn ServerSocket::accept(
  self : ServerSocket,
) -> Socket? raise @JniRuntime.JniError {
  let value = m_server_socket__accept.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Socket::from_jobject(obj))
  }
}

///|
let m_server_socket__bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"bind", b"(Ljava/net/SocketAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#bind(java.net.SocketAddress)>
pub fn[T : IsSocketAddress] ServerSocket::bind(
  self : ServerSocket,
  endpoint : T,
) -> Unit raise @JniRuntime.JniError {
  m_server_socket__bind.invoke_void_obj(
    self.0,
    endpoint.as_socket_address().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_server_socket__bind_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"bind", b"(Ljava/net/SocketAddress;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#bind(java.net.SocketAddress,%20int)>
pub fn[T : IsSocketAddress] ServerSocket::bind_int(
  self : ServerSocket,
  endpoint : T,
  backlog : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_server_socket__bind_int.invoke_void_obj_i32(
    self.0,
    endpoint.as_socket_address().as_jobject(),
    backlog,
  )
  @JniRuntime.check_jni()
}

///|
let m_server_socket__channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"getChannel", b"()Ljava/nio/channels/ServerSocketChannel;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getChannel()>
pub fn ServerSocket::channel(
  self : ServerSocket,
) -> @JavaNioChannels.ServerSocketChannel? {
  let value = m_server_socket__channel.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNioChannels.ServerSocketChannel::from_jobject(obj))
  }
}

///|
let m_server_socket__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#close()>
pub fn ServerSocket::close(
  self : ServerSocket,
) -> Unit raise @JniRuntime.JniError {
  m_server_socket__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_server_socket__get_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"getOption", b"(Ljava/net/SocketOption;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getOption(java.net.SocketOption)>
pub fn[T : @JniRuntime.JavaObject] ServerSocket::get_option(
  self : ServerSocket,
  name : SocketOption[T],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_server_socket__get_option.invoke_obj_obj(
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
pub fn ServerSocket::get_option_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_server_socket__impl_accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"implAccept", b"(Ljava/net/Socket;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#implAccept(java.net.Socket)>
pub fn[T : IsSocket] ServerSocket::impl_accept(
  self : ServerSocket,
  s : T,
) -> Unit raise @JniRuntime.JniError {
  m_server_socket__impl_accept.invoke_void_obj(
    self.0,
    s.as_socket().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_server_socket__inet_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"getInetAddress", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getInetAddress()>
pub fn ServerSocket::inet_address(self : ServerSocket) -> InetAddress? {
  let value = m_server_socket__inet_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_server_socket__is_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"isBound", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#isBound()>
pub fn ServerSocket::is_bound(self : ServerSocket) -> Bool {
  let value = m_server_socket__is_bound.invoke_bool_0(self.0)
  value
}

///|
let m_server_socket__is_closed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"isClosed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#isClosed()>
pub fn ServerSocket::is_closed(self : ServerSocket) -> Bool {
  let value = m_server_socket__is_closed.invoke_bool_0(self.0)
  value
}

///|
let m_server_socket__local_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"getLocalPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getLocalPort()>
pub fn ServerSocket::local_port(self : ServerSocket) -> Int32 {
  let value = m_server_socket__local_port.invoke_i32_0(self.0)
  value
}

///|
let m_server_socket__local_socket_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"getLocalSocketAddress", b"()Ljava/net/SocketAddress;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getLocalSocketAddress()>
pub fn ServerSocket::local_socket_address(
  self : ServerSocket,
) -> SocketAddress? {
  let value = m_server_socket__local_socket_address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SocketAddress::from_jobject(obj))
  }
}

///|
let m_server_socket__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#ServerSocket()>
pub fn ServerSocket::new() -> ServerSocket raise @JniRuntime.JniError {
  let made = m_server_socket__new.invoke_new_0()
  match made {
    Some(obj) => ServerSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_server_socket__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#ServerSocket(int)>
pub fn ServerSocket::new_int(
  port : Int32,
) -> ServerSocket raise @JniRuntime.JniError {
  let made = m_server_socket__new_int.invoke_new_i32(port)
  match made {
    Some(obj) => ServerSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_server_socket__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#ServerSocket(int,%20int)>
pub fn ServerSocket::new_int_int(
  port : Int32,
  backlog : Int32,
) -> ServerSocket raise @JniRuntime.JniError {
  let args = m_server_socket__new_int_int.borrow_args(2)
  args.set_i32(0, port)
  args.set_i32(1, backlog)
  let made = m_server_socket__new_int_int.invoke_new(args)
  m_server_socket__new_int_int.release_args()
  match made {
    Some(obj) => ServerSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_server_socket__new_int_int_inet_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"<init>", b"(IILjava/net/InetAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#ServerSocket(int,%20int,%20java.net.InetAddress)>
pub fn[T : IsInetAddress] ServerSocket::new_int_int_inet_address(
  port : Int32,
  backlog : Int32,
  bind_addr : T,
) -> ServerSocket raise @JniRuntime.JniError {
  let args = m_server_socket__new_int_int_inet_address.borrow_args(3)
  args.set_i32(0, port)
  args.set_i32(1, backlog)
  let held2 = bind_addr.as_inet_address().as_jobject()
  args.set_obj(2, held2)
  let made = m_server_socket__new_int_int_inet_address.invoke_new(args)
  m_server_socket__new_int_int_inet_address.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => ServerSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_server_socket__receive_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"getReceiveBufferSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getReceiveBufferSize()>
pub fn ServerSocket::receive_buffer_size(
  self : ServerSocket,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_server_socket__receive_buffer_size.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_server_socket__reuse_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"getReuseAddress", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getReuseAddress()>
pub fn ServerSocket::reuse_address(
  self : ServerSocket,
) -> Bool raise @JniRuntime.JniError {
  let value = m_server_socket__reuse_address.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_server_socket__set_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"setOption", b"(Ljava/net/SocketOption;Ljava/lang/Object;)Ljava/net/ServerSocket;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;TT;)Ljava/net/ServerSocket;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#setOption(java.net.SocketOption,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : IsSocketOption] ServerSocket::set_option(
  self : ServerSocket,
  name : W,
  value : T,
) -> ServerSocket? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_server_socket__set_option.invoke_obj_obj_obj(
    self.0,
    name.as_socket_option().as_jobject(),
    value.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(ServerSocket::from_jobject(obj))
  }
}

///|
pub fn ServerSocket::set_option_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_server_socket__set_performance_preferences : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"setPerformancePreferences", b"(III)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#setPerformancePreferences(int,%20int,%20int)>
pub fn ServerSocket::set_performance_preferences(
  self : ServerSocket,
  connection_time : Int32,
  latency : Int32,
  bandwidth : Int32,
) -> Unit {
  let args = m_server_socket__set_performance_preferences.borrow_args(3)
  args.set_i32(0, connection_time)
  args.set_i32(1, latency)
  args.set_i32(2, bandwidth)
  m_server_socket__set_performance_preferences.invoke_void(self.0, args)
  m_server_socket__set_performance_preferences.release_args()
}

///|
let m_server_socket__set_receive_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"setReceiveBufferSize", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#setReceiveBufferSize(int)>
pub fn ServerSocket::set_receive_buffer_size(
  self : ServerSocket,
  size : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_server_socket__set_receive_buffer_size.invoke_void_i32(self.0, size)
  @JniRuntime.check_jni()
}

///|
let m_server_socket__set_reuse_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"setReuseAddress", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#setReuseAddress(boolean)>
pub fn ServerSocket::set_reuse_address(
  self : ServerSocket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  m_server_socket__set_reuse_address.invoke_void_bool(self.0, on)
  @JniRuntime.check_jni()
}

///|
let m_server_socket__set_so_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"setSoTimeout", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#setSoTimeout(int)>
pub fn ServerSocket::set_so_timeout(
  self : ServerSocket,
  timeout : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_server_socket__set_so_timeout.invoke_void_i32(self.0, timeout)
  @JniRuntime.check_jni()
}

///|
let m_server_socket__set_socket_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"setSocketFactory", b"(Ljava/net/SocketImplFactory;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#setSocketFactory(java.net.SocketImplFactory)>
pub fn[T : IsSocketImplFactory] ServerSocket::set_socket_factory(
  fac : T,
) -> Unit raise @JniRuntime.JniError {
  m_server_socket__set_socket_factory.invoke_static_void_obj(
    fac.as_socket_impl_factory().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_server_socket__so_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"getSoTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getSoTimeout()>
pub fn ServerSocket::so_timeout(
  self : ServerSocket,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_server_socket__so_timeout.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_server_socket__supported_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"supportedOptions", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/net/SocketOption<*>;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#supportedOptions()>
pub fn ServerSocket::supported_options(
  self : ServerSocket,
) -> @JavaUtil.Set[SocketOption[@JniRuntime.JObject]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_server_socket__supported_options.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn ServerSocket::supported_options_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_server_socket__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ServerSocket", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#toString()>
pub fn ServerSocket::to_string_(self : ServerSocket) -> String? {
  let value = m_server_socket__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ServerSocket::cast(obj : T) -> ServerSocket? {
  @JniRuntime.cast(obj.as_jobject())
}
