///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket>
/// java: javax.net.ssl.SSLServerSocket
pub struct SSLServerSocket(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLServerSocket with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLServerSocket with fn from_jobject(obj) {
  SSLServerSocket(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLServerSocket with fn static_class_name() {
  Some(b"javax/net/ssl/SSLServerSocket")
}

///|
pub impl Eq for SSLServerSocket with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLServerSocket with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLServerSocket with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLServerSocket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLServerSocket with Eq::{equal, not_equal}

///|
pub extend SSLServerSocket with Hash::{hash_combine, hash}

///|
pub extend SSLServerSocket with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLServerSocket with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLServerSocket",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLServerSocket with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLServerSocket {
  fn as_ssl_server_socket(Self) -> SSLServerSocket
}

///|
pub impl IsSSLServerSocket for SSLServerSocket with fn as_ssl_server_socket(
  self,
) {
  self
}

///|
pub extend SSLServerSocket with IsSSLServerSocket::{as_ssl_server_socket}

///|
pub impl @JavaIo.IsCloseable for SSLServerSocket with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend SSLServerSocket with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for SSLServerSocket with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SSLServerSocket with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for SSLServerSocket with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLServerSocket with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaNet.IsServerSocket for SSLServerSocket with fn as_server_socket(
  self,
) {
  @JavaNet.ServerSocket::from_jobject(self.0)
}

///|
pub extend SSLServerSocket with @JavaNet.IsServerSocket::{as_server_socket}

///|
let m_ssl_server_socket__enable_session_creation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"getEnableSessionCreation", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#getEnableSessionCreation()>
pub fn SSLServerSocket::enable_session_creation(self : SSLServerSocket) -> Bool {
  let value = m_ssl_server_socket__enable_session_creation.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_server_socket__enabled_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"getEnabledCipherSuites", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#getEnabledCipherSuites()>
pub fn SSLServerSocket::enabled_cipher_suites(
  self : SSLServerSocket,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_server_socket__enabled_cipher_suites.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_server_socket__enabled_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"getEnabledProtocols", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#getEnabledProtocols()>
pub fn SSLServerSocket::enabled_protocols(
  self : SSLServerSocket,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_server_socket__enabled_protocols.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_server_socket__need_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"getNeedClientAuth", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#getNeedClientAuth()>
pub fn SSLServerSocket::need_client_auth(self : SSLServerSocket) -> Bool {
  let value = m_ssl_server_socket__need_client_auth.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_server_socket__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#SSLServerSocket()>
pub fn SSLServerSocket::new() -> SSLServerSocket raise @JniRuntime.JniError {
  let made = m_ssl_server_socket__new.invoke_new_0()
  match made {
    Some(obj) => SSLServerSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_ssl_server_socket__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#SSLServerSocket(int)>
pub fn SSLServerSocket::new_int(
  port : Int32,
) -> SSLServerSocket raise @JniRuntime.JniError {
  let made = m_ssl_server_socket__new_int.invoke_new_i32(port)
  match made {
    Some(obj) => SSLServerSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_ssl_server_socket__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"<init>", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#SSLServerSocket(int,%20int)>
pub fn SSLServerSocket::new_int_int(
  port : Int32,
  backlog : Int32,
) -> SSLServerSocket raise @JniRuntime.JniError {
  let args = m_ssl_server_socket__new_int_int.borrow_args(2)
  args.set_i32(0, port)
  args.set_i32(1, backlog)
  let made = m_ssl_server_socket__new_int_int.invoke_new(args)
  m_ssl_server_socket__new_int_int.release_args()
  match made {
    Some(obj) => SSLServerSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_ssl_server_socket__new_int_int_inet_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"<init>", b"(IILjava/net/InetAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#SSLServerSocket(int,%20int,%20java.net.InetAddress)>
pub fn[T : @JavaNet.IsInetAddress] SSLServerSocket::new_int_int_inet_address(
  port : Int32,
  backlog : Int32,
  address : T,
) -> SSLServerSocket raise @JniRuntime.JniError {
  let args = m_ssl_server_socket__new_int_int_inet_address.borrow_args(3)
  args.set_i32(0, port)
  args.set_i32(1, backlog)
  let held2 = address.as_inet_address().as_jobject()
  args.set_obj(2, held2)
  let made = m_ssl_server_socket__new_int_int_inet_address.invoke_new(args)
  m_ssl_server_socket__new_int_int_inet_address.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SSLServerSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_ssl_server_socket__set_enable_session_creation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"setEnableSessionCreation", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#setEnableSessionCreation(boolean)>
pub fn SSLServerSocket::set_enable_session_creation(
  self : SSLServerSocket,
  arg0 : Bool,
) -> Unit {
  m_ssl_server_socket__set_enable_session_creation.invoke_void_bool(
    self.0,
    arg0,
  )
}

///|
let m_ssl_server_socket__set_enabled_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"setEnabledCipherSuites", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#setEnabledCipherSuites(java.lang.String[])>
pub fn SSLServerSocket::set_enabled_cipher_suites(
  self : SSLServerSocket,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_ssl_server_socket__set_enabled_cipher_suites.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
}

///|
let m_ssl_server_socket__set_enabled_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"setEnabledProtocols", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#setEnabledProtocols(java.lang.String[])>
pub fn SSLServerSocket::set_enabled_protocols(
  self : SSLServerSocket,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_ssl_server_socket__set_enabled_protocols.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
}

///|
let m_ssl_server_socket__set_need_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"setNeedClientAuth", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#setNeedClientAuth(boolean)>
pub fn SSLServerSocket::set_need_client_auth(
  self : SSLServerSocket,
  arg0 : Bool,
) -> Unit {
  m_ssl_server_socket__set_need_client_auth.invoke_void_bool(self.0, arg0)
}

///|
let m_ssl_server_socket__set_ssl_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"setSSLParameters", b"(Ljavax/net/ssl/SSLParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#setSSLParameters(javax.net.ssl.SSLParameters)>
pub fn[T : IsSSLParameters] SSLServerSocket::set_ssl_parameters(
  self : SSLServerSocket,
  params : T,
) -> Unit {
  m_ssl_server_socket__set_ssl_parameters.invoke_void_obj(
    self.0,
    params.as_ssl_parameters().as_jobject(),
  )
}

///|
let m_ssl_server_socket__set_use_client_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"setUseClientMode", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#setUseClientMode(boolean)>
pub fn SSLServerSocket::set_use_client_mode(
  self : SSLServerSocket,
  arg0 : Bool,
) -> Unit {
  m_ssl_server_socket__set_use_client_mode.invoke_void_bool(self.0, arg0)
}

///|
let m_ssl_server_socket__set_want_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"setWantClientAuth", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#setWantClientAuth(boolean)>
pub fn SSLServerSocket::set_want_client_auth(
  self : SSLServerSocket,
  arg0 : Bool,
) -> Unit {
  m_ssl_server_socket__set_want_client_auth.invoke_void_bool(self.0, arg0)
}

///|
let m_ssl_server_socket__ssl_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"getSSLParameters", b"()Ljavax/net/ssl/SSLParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#getSSLParameters()>
pub fn SSLServerSocket::ssl_parameters(
  self : SSLServerSocket,
) -> SSLParameters? {
  let value = m_ssl_server_socket__ssl_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLParameters::from_jobject(obj))
  }
}

///|
let m_ssl_server_socket__supported_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"getSupportedCipherSuites", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#getSupportedCipherSuites()>
pub fn SSLServerSocket::supported_cipher_suites(
  self : SSLServerSocket,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_server_socket__supported_cipher_suites.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_server_socket__supported_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"getSupportedProtocols", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#getSupportedProtocols()>
pub fn SSLServerSocket::supported_protocols(
  self : SSLServerSocket,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_server_socket__supported_protocols.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_server_socket__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#toString()>
pub fn SSLServerSocket::to_string_(self : SSLServerSocket) -> String? {
  let value = m_ssl_server_socket__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_ssl_server_socket__use_client_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"getUseClientMode", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#getUseClientMode()>
pub fn SSLServerSocket::use_client_mode(self : SSLServerSocket) -> Bool {
  let value = m_ssl_server_socket__use_client_mode.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_server_socket__want_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocket", b"getWantClientAuth", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocket#getWantClientAuth()>
pub fn SSLServerSocket::want_client_auth(self : SSLServerSocket) -> Bool {
  let value = m_ssl_server_socket__want_client_auth.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLServerSocket::cast(
  obj : T,
) -> SSLServerSocket? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#bind(java.net.SocketAddress)>
pub fn[T : @JavaNet.IsSocketAddress] SSLServerSocket::bind(
  self : SSLServerSocket,
  endpoint : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_server_socket().bind(endpoint)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#bind(java.net.SocketAddress,%20int)>
pub fn[T : @JavaNet.IsSocketAddress] SSLServerSocket::bind_int(
  self : SSLServerSocket,
  endpoint : T,
  backlog : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_server_socket().bind_int(endpoint, backlog)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getInetAddress()>
pub fn SSLServerSocket::inet_address(
  self : SSLServerSocket,
) -> @JavaNet.InetAddress? {
  self.as_server_socket().inet_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getLocalPort()>
pub fn SSLServerSocket::local_port(self : SSLServerSocket) -> Int32 {
  self.as_server_socket().local_port()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getLocalSocketAddress()>
pub fn SSLServerSocket::local_socket_address(
  self : SSLServerSocket,
) -> @JavaNet.SocketAddress? {
  self.as_server_socket().local_socket_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#accept()>
pub fn SSLServerSocket::accept(
  self : SSLServerSocket,
) -> @JavaNet.Socket? raise @JniRuntime.JniError {
  self.as_server_socket().accept()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#implAccept(java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] SSLServerSocket::impl_accept(
  self : SSLServerSocket,
  s : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_server_socket().impl_accept(s)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#close()>
pub fn SSLServerSocket::close(
  self : SSLServerSocket,
) -> Unit raise @JniRuntime.JniError {
  self.as_server_socket().close()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getChannel()>
pub fn SSLServerSocket::channel(
  self : SSLServerSocket,
) -> @JavaNioChannels.ServerSocketChannel? {
  self.as_server_socket().channel()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#isBound()>
pub fn SSLServerSocket::is_bound(self : SSLServerSocket) -> Bool {
  self.as_server_socket().is_bound()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#isClosed()>
pub fn SSLServerSocket::is_closed(self : SSLServerSocket) -> Bool {
  self.as_server_socket().is_closed()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#setSoTimeout(int)>
pub fn SSLServerSocket::set_so_timeout(
  self : SSLServerSocket,
  timeout : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_server_socket().set_so_timeout(timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getSoTimeout()>
pub fn SSLServerSocket::so_timeout(
  self : SSLServerSocket,
) -> Int32 raise @JniRuntime.JniError {
  self.as_server_socket().so_timeout()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#setReuseAddress(boolean)>
pub fn SSLServerSocket::set_reuse_address(
  self : SSLServerSocket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_server_socket().set_reuse_address(on)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getReuseAddress()>
pub fn SSLServerSocket::reuse_address(
  self : SSLServerSocket,
) -> Bool raise @JniRuntime.JniError {
  self.as_server_socket().reuse_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#setReceiveBufferSize(int)>
pub fn SSLServerSocket::set_receive_buffer_size(
  self : SSLServerSocket,
  size : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_server_socket().set_receive_buffer_size(size)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getReceiveBufferSize()>
pub fn SSLServerSocket::receive_buffer_size(
  self : SSLServerSocket,
) -> Int32 raise @JniRuntime.JniError {
  self.as_server_socket().receive_buffer_size()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#setPerformancePreferences(int,%20int,%20int)>
pub fn SSLServerSocket::set_performance_preferences(
  self : SSLServerSocket,
  connection_time : Int32,
  latency : Int32,
  bandwidth : Int32,
) -> Unit {
  self
  .as_server_socket()
  .set_performance_preferences(connection_time, latency, bandwidth)
}

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;TT;)Ljava/net/ServerSocket;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#setOption(java.net.SocketOption,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaNet.IsSocketOption] SSLServerSocket::set_option(
  self : SSLServerSocket,
  name : W,
  value : T,
) -> @JavaNet.ServerSocket? raise @JniRuntime.JniError {
  self.as_server_socket().set_option(name, value)
}

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#getOption(java.net.SocketOption)>
pub fn[T : @JniRuntime.JavaObject] SSLServerSocket::get_option(
  self : SSLServerSocket,
  name : @JavaNet.SocketOption[T],
) -> T? raise @JniRuntime.JniError {
  self.as_server_socket().get_option(name)
}

///|
/// signature: ()Ljava/util/Set<Ljava/net/SocketOption<*>;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/ServerSocket#supportedOptions()>
pub fn SSLServerSocket::supported_options(
  self : SSLServerSocket,
) -> @JavaUtil.Set[@JavaNet.SocketOption[@JniRuntime.JObject]]? raise @JniRuntime.JniError {
  self.as_server_socket().supported_options()
}
