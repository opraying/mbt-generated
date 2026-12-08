///|
/// SSLSocketFactory implementation with several extra features: Timeout specification for SSL handshake operations Hostname verification in most cases (see WARNINGs below) Optional SSL
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory>
/// java: android.net.SSLCertificateSocketFactory
pub struct SSLCertificateSocketFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLCertificateSocketFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLCertificateSocketFactory with fn from_jobject(
  obj,
) {
  SSLCertificateSocketFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLCertificateSocketFactory with fn static_class_name() {
  Some(b"android/net/SSLCertificateSocketFactory")
}

///|
pub impl Eq for SSLCertificateSocketFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLCertificateSocketFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLCertificateSocketFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLCertificateSocketFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLCertificateSocketFactory with Eq::{equal, not_equal}

///|
pub extend SSLCertificateSocketFactory with Hash::{hash_combine, hash}

///|
pub extend SSLCertificateSocketFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLCertificateSocketFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLCertificateSocketFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLCertificateSocketFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLCertificateSocketFactory {
  fn as_ssl_certificate_socket_factory(Self) -> SSLCertificateSocketFactory
}

///|
pub impl IsSSLCertificateSocketFactory for SSLCertificateSocketFactory with fn as_ssl_certificate_socket_factory(
  self,
) {
  self
}

///|
pub extend SSLCertificateSocketFactory with IsSSLCertificateSocketFactory::{
  as_ssl_certificate_socket_factory,
}

///|
pub impl @JavaLang.IsObject for SSLCertificateSocketFactory with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLCertificateSocketFactory with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaxNet.IsSocketFactory for SSLCertificateSocketFactory with fn as_socket_factory(
  self,
) {
  @JavaxNet.SocketFactory::from_jobject(self.0)
}

///|
pub extend SSLCertificateSocketFactory with @JavaxNet.IsSocketFactory::{
  as_socket_factory,
}

///|
pub fn SSLCertificateSocketFactory::as_ssl_socket_factory(
  self : SSLCertificateSocketFactory,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_ssl_certificate_socket_factory__create_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"createSocket", b"()Ljava/net/Socket;",
  false,
)

///|
/// Creates a new socket which is not connected to any remote host.
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#createSocket()>
pub fn SSLCertificateSocketFactory::create_socket(
  self : SSLCertificateSocketFactory,
) -> @JavaNet.Socket? raise @JniRuntime.JniError {
  let value = m_ssl_certificate_socket_factory__create_socket.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNet.Socket::from_jobject(obj))
  }
}

///|
let m_ssl_certificate_socket_factory__create_socket_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"createSocket", b"(Ljava/net/InetAddress;I)Ljava/net/Socket;",
  false,
)

///|
/// This method returns a socket that is not connected.
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#createSocket(java.net.InetAddress,%20int)>
pub fn[T : @JavaNet.IsInetAddress] SSLCertificateSocketFactory::create_socket_inet_address_int(
  self : SSLCertificateSocketFactory,
  addr : T,
  port : Int32,
) -> @JavaNet.Socket? raise @JniRuntime.JniError {
  let args = m_ssl_certificate_socket_factory__create_socket_inet_address_int.borrow_args(
    2,
  )
  let held0 = addr.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, port)
  let value = m_ssl_certificate_socket_factory__create_socket_inet_address_int.invoke_obj(
    self.0,
    args,
  )
  m_ssl_certificate_socket_factory__create_socket_inet_address_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNet.Socket::from_jobject(obj))
  }
}

///|
let m_ssl_certificate_socket_factory__create_socket_inet_address_int_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"createSocket", b"(Ljava/net/InetAddress;ILjava/net/InetAddress;I)Ljava/net/Socket;",
  false,
)

///|
/// This method returns a socket that is not connected.
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#createSocket(java.net.InetAddress,%20int,%20java.net.InetAddress,%20int)>
pub fn[T0 : @JavaNet.IsInetAddress, T2 : @JavaNet.IsInetAddress] SSLCertificateSocketFactory::create_socket_inet_address_int_inet_address_int(
  self : SSLCertificateSocketFactory,
  addr : T0,
  port : Int32,
  local_addr : T2,
  local_port : Int32,
) -> @JavaNet.Socket? raise @JniRuntime.JniError {
  let args = m_ssl_certificate_socket_factory__create_socket_inet_address_int_inet_address_int.borrow_args(
    4,
  )
  let held0 = addr.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, port)
  let held2 = local_addr.as_inet_address().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, local_port)
  let value = m_ssl_certificate_socket_factory__create_socket_inet_address_int_inet_address_int.invoke_obj(
    self.0,
    args,
  )
  m_ssl_certificate_socket_factory__create_socket_inet_address_int_inet_address_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNet.Socket::from_jobject(obj))
  }
}

///|
let m_ssl_certificate_socket_factory__create_socket_socket_string_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"createSocket", b"(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;",
  false,
)

///|
/// By default, this method returns a connected socket and verifies the peer's certificate hostname after connecting using the `HostnameVerifier` obtained from `HttpsURLConnection.getDefaultHostnameVerifier()`;
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#createSocket(java.net.Socket,%20java.lang.String,%20int,%20boolean)>
pub fn[T : @JavaNet.IsSocket] SSLCertificateSocketFactory::create_socket_socket_string_int_bool(
  self : SSLCertificateSocketFactory,
  k : T,
  host : String,
  port : Int32,
  close : Bool,
) -> @JavaNet.Socket? raise @JniRuntime.JniError {
  let args = m_ssl_certificate_socket_factory__create_socket_socket_string_int_bool.borrow_args(
    4,
  )
  let held0 = k.as_socket().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, host)
  args.set_i32(2, port)
  args.set_bool(3, close)
  let value = m_ssl_certificate_socket_factory__create_socket_socket_string_int_bool.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_ssl_certificate_socket_factory__create_socket_socket_string_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNet.Socket::from_jobject(obj))
  }
}

///|
let m_ssl_certificate_socket_factory__create_socket_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"createSocket", b"(Ljava/lang/String;I)Ljava/net/Socket;",
  false,
)

///|
/// By default, this method returns a connected socket and verifies the peer's certificate hostname after connecting using the `HostnameVerifier` obtained from `HttpsURLConnection.getDefaultHostnameVerifier()`;
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#createSocket(java.lang.String,%20int)>
pub fn SSLCertificateSocketFactory::create_socket_string_int(
  self : SSLCertificateSocketFactory,
  host : String,
  port : Int32,
) -> @JavaNet.Socket? raise @JniRuntime.JniError {
  let args = m_ssl_certificate_socket_factory__create_socket_string_int.borrow_args(
    2,
  )
  args.set_string(0, host)
  args.set_i32(1, port)
  let value = m_ssl_certificate_socket_factory__create_socket_string_int.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_ssl_certificate_socket_factory__create_socket_string_int.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNet.Socket::from_jobject(obj))
  }
}

///|
let m_ssl_certificate_socket_factory__create_socket_string_int_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"createSocket", b"(Ljava/lang/String;ILjava/net/InetAddress;I)Ljava/net/Socket;",
  false,
)

///|
/// By default, this method returns a connected socket and verifies the peer's certificate hostname after connecting using the `HostnameVerifier` obtained from `HttpsURLConnection.getDefaultHostnameVerifier()`;
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#createSocket(java.lang.String,%20int,%20java.net.InetAddress,%20int)>
pub fn[T : @JavaNet.IsInetAddress] SSLCertificateSocketFactory::create_socket_string_int_inet_address_int(
  self : SSLCertificateSocketFactory,
  host : String,
  port : Int32,
  local_addr : T,
  local_port : Int32,
) -> @JavaNet.Socket? raise @JniRuntime.JniError {
  let args = m_ssl_certificate_socket_factory__create_socket_string_int_inet_address_int.borrow_args(
    4,
  )
  args.set_string(0, host)
  args.set_i32(1, port)
  let held2 = local_addr.as_inet_address().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, local_port)
  let value = m_ssl_certificate_socket_factory__create_socket_string_int_inet_address_int.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_ssl_certificate_socket_factory__create_socket_string_int_inet_address_int.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNet.Socket::from_jobject(obj))
  }
}

///|
let m_ssl_certificate_socket_factory__default_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"getDefaultCipherSuites", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#getDefaultCipherSuites()>
pub fn SSLCertificateSocketFactory::default_cipher_suites(
  self : SSLCertificateSocketFactory,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_certificate_socket_factory__default_cipher_suites.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_certificate_socket_factory__get_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"getDefault", b"(I)Ljavax/net/SocketFactory;",
  true,
)

///|
/// Returns a new socket factory instance with an optional handshake timeout.
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#getDefault(int)>
pub fn SSLCertificateSocketFactory::get_default(
  handshake_timeout_millis : Int32,
) -> @JavaxNet.SocketFactory? {
  let value = m_ssl_certificate_socket_factory__get_default.invoke_static_obj_i32(
    handshake_timeout_millis,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaxNet.SocketFactory::from_jobject(obj))
  }
}

///|
let m_ssl_certificate_socket_factory__get_default_ssl_session_cache : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"getDefault", b"(ILandroid/net/SSLSessionCache;)Ljavax/net/ssl/SSLSocketFactory;",
  true,
)

///|
/// Returns a new socket factory instance with an optional handshake timeout and SSL session cache.
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#getDefault(int,%20android.net.SSLSessionCache)>
pub fn[T : IsSSLSessionCache] SSLCertificateSocketFactory::get_default_ssl_session_cache(
  handshake_timeout_millis : Int32,
  cache : T,
) -> @JniRuntime.JObject? {
  let args = m_ssl_certificate_socket_factory__get_default_ssl_session_cache.borrow_args(
    2,
  )
  args.set_i32(0, handshake_timeout_millis)
  let held1 = cache.as_ssl_session_cache().as_jobject()
  args.set_obj(1, held1)
  let value = m_ssl_certificate_socket_factory__get_default_ssl_session_cache.invoke_static_obj(
    args,
  )
  m_ssl_certificate_socket_factory__get_default_ssl_session_cache.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_ssl_certificate_socket_factory__get_insecure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"getInsecure", b"(ILandroid/net/SSLSessionCache;)Ljavax/net/ssl/SSLSocketFactory;",
  true,
)

///|
/// Returns a new instance of a socket factory with all SSL security checks disabled, using an optional handshake timeout and SSL session cache.
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#getInsecure(int,%20android.net.SSLSessionCache)>
pub fn[T : IsSSLSessionCache] SSLCertificateSocketFactory::get_insecure(
  handshake_timeout_millis : Int32,
  cache : T,
) -> @JniRuntime.JObject? {
  let args = m_ssl_certificate_socket_factory__get_insecure.borrow_args(2)
  args.set_i32(0, handshake_timeout_millis)
  let held1 = cache.as_ssl_session_cache().as_jobject()
  args.set_obj(1, held1)
  let value = m_ssl_certificate_socket_factory__get_insecure.invoke_static_obj(
    args,
  )
  m_ssl_certificate_socket_factory__get_insecure.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_ssl_certificate_socket_factory__get_npn_selected_protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"getNpnSelectedProtocol", b"(Ljava/net/Socket;)[B",
  false,
)

///|
/// Returns the Next Protocol Negotiation (NPN) protocol selected by client and server, or null if no protocol was negotiated.
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#getNpnSelectedProtocol(java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] SSLCertificateSocketFactory::get_npn_selected_protocol(
  self : SSLCertificateSocketFactory,
  socket : T,
) -> @JniRuntime.JByteArray? {
  let value = m_ssl_certificate_socket_factory__get_npn_selected_protocol.invoke_obj_obj(
    self.0,
    socket.as_socket().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_ssl_certificate_socket_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#SSLCertificateSocketFactory(int)>
pub fn SSLCertificateSocketFactory::new(
  handshake_timeout_millis : Int32,
) -> SSLCertificateSocketFactory {
  let made = m_ssl_certificate_socket_factory__new.invoke_new_i32(
    handshake_timeout_millis,
  )
  match made {
    Some(obj) => SSLCertificateSocketFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLCertificateSocketFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_certificate_socket_factory__set_hostname : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"setHostname", b"(Ljava/net/Socket;Ljava/lang/String;)V",
  false,
)

///|
/// Turns on Server Name Indication (SNI) on a given socket.
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#setHostname(java.net.Socket,%20java.lang.String)>
pub fn[T : @JavaNet.IsSocket] SSLCertificateSocketFactory::set_hostname(
  self : SSLCertificateSocketFactory,
  socket : T,
  host_name : String,
) -> Unit {
  let args = m_ssl_certificate_socket_factory__set_hostname.borrow_args(2)
  let held0 = socket.as_socket().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, host_name)
  m_ssl_certificate_socket_factory__set_hostname.invoke_void(self.0, args)
  args.drop_locals()
  m_ssl_certificate_socket_factory__set_hostname.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_ssl_certificate_socket_factory__set_key_managers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"setKeyManagers", b"([Ljavax/net/ssl/KeyManager;)V",
  false,
)

///|
/// Sets the `KeyManager`s to be used for connections made by this factory.
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#setKeyManagers(javax.net.ssl.KeyManager[])>
pub fn SSLCertificateSocketFactory::set_key_managers(
  self : SSLCertificateSocketFactory,
  key_managers : @JniRuntime.JObjectArray[@JniRuntime.JObject],
) -> Unit {
  m_ssl_certificate_socket_factory__set_key_managers.invoke_void_obj(
    self.0,
    key_managers.as_jobject(),
  )
}

///|
let m_ssl_certificate_socket_factory__set_npn_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"setNpnProtocols", b"([[B)V", false,
)

///|
/// Sets the Next Protocol Negotiation (NPN) protocols that this peer is interested in.
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#setNpnProtocols(byte[][])>
pub fn SSLCertificateSocketFactory::set_npn_protocols(
  self : SSLCertificateSocketFactory,
  npn_protocols : @JniRuntime.JObjectArray[@JniRuntime.JByteArray],
) -> Unit {
  m_ssl_certificate_socket_factory__set_npn_protocols.invoke_void_obj(
    self.0,
    npn_protocols.as_jobject(),
  )
}

///|
let m_ssl_certificate_socket_factory__set_trust_managers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"setTrustManagers", b"([Ljavax/net/ssl/TrustManager;)V",
  false,
)

///|
/// Sets the `TrustManager`s to be used for connections made by this factory.
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#setTrustManagers(javax.net.ssl.TrustManager[])>
pub fn SSLCertificateSocketFactory::set_trust_managers(
  self : SSLCertificateSocketFactory,
  trust_manager : @JniRuntime.JObjectArray[@JniRuntime.JObject],
) -> Unit {
  m_ssl_certificate_socket_factory__set_trust_managers.invoke_void_obj(
    self.0,
    trust_manager.as_jobject(),
  )
}

///|
let m_ssl_certificate_socket_factory__set_use_session_tickets : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"setUseSessionTickets", b"(Ljava/net/Socket;Z)V",
  false,
)

///|
/// Enables session ticket support on the given socket.
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#setUseSessionTickets(java.net.Socket,%20boolean)>
pub fn[T : @JavaNet.IsSocket] SSLCertificateSocketFactory::set_use_session_tickets(
  self : SSLCertificateSocketFactory,
  socket : T,
  use_session_tickets : Bool,
) -> Unit {
  let args = m_ssl_certificate_socket_factory__set_use_session_tickets.borrow_args(
    2,
  )
  let held0 = socket.as_socket().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, use_session_tickets)
  m_ssl_certificate_socket_factory__set_use_session_tickets.invoke_void(
    self.0,
    args,
  )
  m_ssl_certificate_socket_factory__set_use_session_tickets.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_ssl_certificate_socket_factory__supported_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLCertificateSocketFactory", b"getSupportedCipherSuites", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/SSLCertificateSocketFactory#getSupportedCipherSuites()>
pub fn SSLCertificateSocketFactory::supported_cipher_suites(
  self : SSLCertificateSocketFactory,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_certificate_socket_factory__supported_cipher_suites.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLCertificateSocketFactory::cast(
  obj : T,
) -> SSLCertificateSocketFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
