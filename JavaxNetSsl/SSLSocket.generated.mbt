///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket>
/// java: javax.net.ssl.SSLSocket
pub struct SSLSocket(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLSocket with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLSocket with fn from_jobject(obj) {
  SSLSocket(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLSocket with fn static_class_name() {
  Some(b"javax/net/ssl/SSLSocket")
}

///|
pub impl Eq for SSLSocket with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLSocket with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLSocket with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLSocket with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLSocket with Eq::{equal, not_equal}

///|
pub extend SSLSocket with Hash::{hash_combine, hash}

///|
pub extend SSLSocket with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLSocket with fn to_repr(self) {
  @debug.Repr::opaque_("SSLSocket", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SSLSocket with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLSocket {
  fn as_ssl_socket(Self) -> SSLSocket
}

///|
pub impl IsSSLSocket for SSLSocket with fn as_ssl_socket(self) {
  self
}

///|
pub extend SSLSocket with IsSSLSocket::{as_ssl_socket}

///|
pub impl @JavaIo.IsCloseable for SSLSocket with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend SSLSocket with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for SSLSocket with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SSLSocket with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for SSLSocket with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLSocket with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaNet.IsSocket for SSLSocket with fn as_socket(self) {
  @JavaNet.Socket::from_jobject(self.0)
}

///|
pub extend SSLSocket with @JavaNet.IsSocket::{as_socket}

///|
let m_ssl_socket__add_handshake_completed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"addHandshakeCompletedListener", b"(Ljavax/net/ssl/HandshakeCompletedListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#addHandshakeCompletedListener(javax.net.ssl.HandshakeCompletedListener)>
pub fn[T : IsHandshakeCompletedListener] SSLSocket::add_handshake_completed_listener(
  self : SSLSocket,
  arg0 : T,
) -> Unit {
  m_ssl_socket__add_handshake_completed_listener.invoke_void_obj(
    self.0,
    arg0.as_handshake_completed_listener().as_jobject(),
  )
}

///|
let m_ssl_socket__application_protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getApplicationProtocol", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getApplicationProtocol()>
pub fn SSLSocket::application_protocol(
  self : SSLSocket,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_ssl_socket__application_protocol.invoke_string_0(self.0)
  value
}

///|
pub fn SSLSocket::application_protocol_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ssl_socket__enable_session_creation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getEnableSessionCreation", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getEnableSessionCreation()>
pub fn SSLSocket::enable_session_creation(self : SSLSocket) -> Bool {
  let value = m_ssl_socket__enable_session_creation.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_socket__enabled_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getEnabledCipherSuites", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getEnabledCipherSuites()>
pub fn SSLSocket::enabled_cipher_suites(
  self : SSLSocket,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_socket__enabled_cipher_suites.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_socket__enabled_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getEnabledProtocols", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getEnabledProtocols()>
pub fn SSLSocket::enabled_protocols(
  self : SSLSocket,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_socket__enabled_protocols.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_socket__handshake_application_protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getHandshakeApplicationProtocol", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getHandshakeApplicationProtocol()>
pub fn SSLSocket::handshake_application_protocol(
  self : SSLSocket,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_ssl_socket__handshake_application_protocol.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn SSLSocket::handshake_application_protocol_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ssl_socket__handshake_application_protocol_selector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getHandshakeApplicationProtocolSelector", b"()Ljava/util/function/BiFunction;",
  false,
)

///|
/// signature: ()Ljava/util/function/BiFunction<Ljavax/net/ssl/SSLSocket;Ljava/util/List<Ljava/lang/String;>;Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getHandshakeApplicationProtocolSelector()>
pub fn SSLSocket::handshake_application_protocol_selector(
  self : SSLSocket,
) -> @JavaUtilFunction.BiFunction[
  SSLSocket,
  @JavaUtil.List[@JavaLang.JString],
  @JavaLang.JString,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_ssl_socket__handshake_application_protocol_selector.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtilFunction.BiFunction::from_jobject(obj))
  }
}

///|
pub fn SSLSocket::handshake_application_protocol_selector_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ssl_socket__handshake_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getHandshakeSession", b"()Ljavax/net/ssl/SSLSession;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getHandshakeSession()>
pub fn SSLSocket::handshake_session(self : SSLSocket) -> SSLSession? {
  let value = m_ssl_socket__handshake_session.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSession::from_jobject(obj))
  }
}

///|
let m_ssl_socket__need_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getNeedClientAuth", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getNeedClientAuth()>
pub fn SSLSocket::need_client_auth(self : SSLSocket) -> Bool {
  let value = m_ssl_socket__need_client_auth.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_socket__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#SSLSocket()>
pub fn SSLSocket::new() -> SSLSocket {
  let made = m_ssl_socket__new.invoke_new_0()
  match made {
    Some(obj) => SSLSocket::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLSocket::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_socket__new_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"<init>", b"(Ljava/net/InetAddress;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#SSLSocket(java.net.InetAddress,%20int)>
pub fn[T : @JavaNet.IsInetAddress] SSLSocket::new_inet_address_int(
  address : T,
  port : Int32,
) -> SSLSocket raise @JniRuntime.JniError {
  let args = m_ssl_socket__new_inet_address_int.borrow_args(2)
  let held0 = address.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, port)
  let made = m_ssl_socket__new_inet_address_int.invoke_new(args)
  m_ssl_socket__new_inet_address_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => SSLSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_ssl_socket__new_inet_address_int_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"<init>", b"(Ljava/net/InetAddress;ILjava/net/InetAddress;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#SSLSocket(java.net.InetAddress,%20int,%20java.net.InetAddress,%20int)>
pub fn[T0 : @JavaNet.IsInetAddress, T2 : @JavaNet.IsInetAddress] SSLSocket::new_inet_address_int_inet_address_int(
  address : T0,
  port : Int32,
  client_address : T2,
  client_port : Int32,
) -> SSLSocket raise @JniRuntime.JniError {
  let args = m_ssl_socket__new_inet_address_int_inet_address_int.borrow_args(4)
  let held0 = address.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, port)
  let held2 = client_address.as_inet_address().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, client_port)
  let made = m_ssl_socket__new_inet_address_int_inet_address_int.invoke_new(
    args,
  )
  m_ssl_socket__new_inet_address_int_inet_address_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SSLSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_ssl_socket__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#SSLSocket(java.lang.String,%20int)>
pub fn SSLSocket::new_string_int(
  host : String,
  port : Int32,
) -> SSLSocket raise @JniRuntime.JniError {
  let args = m_ssl_socket__new_string_int.borrow_args(2)
  args.set_string(0, host)
  args.set_i32(1, port)
  let made = m_ssl_socket__new_string_int.invoke_new(args)
  args.drop_locals()
  m_ssl_socket__new_string_int.release_args()
  match made {
    Some(obj) => SSLSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_ssl_socket__new_string_int_inet_address_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"<init>", b"(Ljava/lang/String;ILjava/net/InetAddress;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#SSLSocket(java.lang.String,%20int,%20java.net.InetAddress,%20int)>
pub fn[T : @JavaNet.IsInetAddress] SSLSocket::new_string_int_inet_address_int(
  host : String,
  port : Int32,
  client_address : T,
  client_port : Int32,
) -> SSLSocket raise @JniRuntime.JniError {
  let args = m_ssl_socket__new_string_int_inet_address_int.borrow_args(4)
  args.set_string(0, host)
  args.set_i32(1, port)
  let held2 = client_address.as_inet_address().as_jobject()
  args.set_obj(2, held2)
  args.set_i32(3, client_port)
  let made = m_ssl_socket__new_string_int_inet_address_int.invoke_new(args)
  args.drop_locals()
  m_ssl_socket__new_string_int_inet_address_int.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SSLSocket::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_ssl_socket__remove_handshake_completed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"removeHandshakeCompletedListener", b"(Ljavax/net/ssl/HandshakeCompletedListener;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#removeHandshakeCompletedListener(javax.net.ssl.HandshakeCompletedListener)>
pub fn[T : IsHandshakeCompletedListener] SSLSocket::remove_handshake_completed_listener(
  self : SSLSocket,
  arg0 : T,
) -> Unit {
  m_ssl_socket__remove_handshake_completed_listener.invoke_void_obj(
    self.0,
    arg0.as_handshake_completed_listener().as_jobject(),
  )
}

///|
let m_ssl_socket__session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getSession", b"()Ljavax/net/ssl/SSLSession;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getSession()>
pub fn SSLSocket::session(self : SSLSocket) -> SSLSession? {
  let value = m_ssl_socket__session.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSession::from_jobject(obj))
  }
}

///|
let m_ssl_socket__set_enable_session_creation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"setEnableSessionCreation", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#setEnableSessionCreation(boolean)>
pub fn SSLSocket::set_enable_session_creation(
  self : SSLSocket,
  arg0 : Bool,
) -> Unit {
  m_ssl_socket__set_enable_session_creation.invoke_void_bool(self.0, arg0)
}

///|
let m_ssl_socket__set_enabled_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"setEnabledCipherSuites", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#setEnabledCipherSuites(java.lang.String[])>
pub fn SSLSocket::set_enabled_cipher_suites(
  self : SSLSocket,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_ssl_socket__set_enabled_cipher_suites.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
}

///|
let m_ssl_socket__set_enabled_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"setEnabledProtocols", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#setEnabledProtocols(java.lang.String[])>
pub fn SSLSocket::set_enabled_protocols(
  self : SSLSocket,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_ssl_socket__set_enabled_protocols.invoke_void_obj(self.0, arg0.as_jobject())
}

///|
let m_ssl_socket__set_handshake_application_protocol_selector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"setHandshakeApplicationProtocolSelector", b"(Ljava/util/function/BiFunction;)V",
  false,
)

///|
/// signature: (Ljava/util/function/BiFunction<Ljavax/net/ssl/SSLSocket;Ljava/util/List<Ljava/lang/String;>;Ljava/lang/String;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#setHandshakeApplicationProtocolSelector(java.util.function.BiFunction)>
pub fn[T : @JavaUtilFunction.IsBiFunction] SSLSocket::set_handshake_application_protocol_selector(
  self : SSLSocket,
  selector : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_ssl_socket__set_handshake_application_protocol_selector.invoke_void_obj(
    self.0,
    selector.as_bi_function().as_jobject(),
  )
}

///|
pub fn SSLSocket::set_handshake_application_protocol_selector_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ssl_socket__set_need_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"setNeedClientAuth", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#setNeedClientAuth(boolean)>
pub fn SSLSocket::set_need_client_auth(self : SSLSocket, arg0 : Bool) -> Unit {
  m_ssl_socket__set_need_client_auth.invoke_void_bool(self.0, arg0)
}

///|
let m_ssl_socket__set_ssl_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"setSSLParameters", b"(Ljavax/net/ssl/SSLParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#setSSLParameters(javax.net.ssl.SSLParameters)>
pub fn[T : IsSSLParameters] SSLSocket::set_ssl_parameters(
  self : SSLSocket,
  params : T,
) -> Unit {
  m_ssl_socket__set_ssl_parameters.invoke_void_obj(
    self.0,
    params.as_ssl_parameters().as_jobject(),
  )
}

///|
let m_ssl_socket__set_use_client_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"setUseClientMode", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#setUseClientMode(boolean)>
pub fn SSLSocket::set_use_client_mode(self : SSLSocket, arg0 : Bool) -> Unit {
  m_ssl_socket__set_use_client_mode.invoke_void_bool(self.0, arg0)
}

///|
let m_ssl_socket__set_want_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"setWantClientAuth", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#setWantClientAuth(boolean)>
pub fn SSLSocket::set_want_client_auth(self : SSLSocket, arg0 : Bool) -> Unit {
  m_ssl_socket__set_want_client_auth.invoke_void_bool(self.0, arg0)
}

///|
let m_ssl_socket__ssl_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getSSLParameters", b"()Ljavax/net/ssl/SSLParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getSSLParameters()>
pub fn SSLSocket::ssl_parameters(self : SSLSocket) -> SSLParameters? {
  let value = m_ssl_socket__ssl_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLParameters::from_jobject(obj))
  }
}

///|
let m_ssl_socket__start_handshake : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"startHandshake", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#startHandshake()>
pub fn SSLSocket::start_handshake(
  self : SSLSocket,
) -> Unit raise @JniRuntime.JniError {
  m_ssl_socket__start_handshake.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_ssl_socket__supported_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getSupportedCipherSuites", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getSupportedCipherSuites()>
pub fn SSLSocket::supported_cipher_suites(
  self : SSLSocket,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_socket__supported_cipher_suites.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_socket__supported_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getSupportedProtocols", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getSupportedProtocols()>
pub fn SSLSocket::supported_protocols(
  self : SSLSocket,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_socket__supported_protocols.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_socket__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#toString()>
pub fn SSLSocket::to_string_(self : SSLSocket) -> String? {
  let value = m_ssl_socket__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_ssl_socket__use_client_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getUseClientMode", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getUseClientMode()>
pub fn SSLSocket::use_client_mode(self : SSLSocket) -> Bool {
  let value = m_ssl_socket__use_client_mode.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_socket__want_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocket", b"getWantClientAuth", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocket#getWantClientAuth()>
pub fn SSLSocket::want_client_auth(self : SSLSocket) -> Bool {
  let value = m_ssl_socket__want_client_auth.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLSocket::cast(obj : T) -> SSLSocket? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#connect(java.net.SocketAddress)>
pub fn[T : @JavaNet.IsSocketAddress] SSLSocket::connect(
  self : SSLSocket,
  endpoint : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().connect(endpoint)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#connect(java.net.SocketAddress,%20int)>
pub fn[T : @JavaNet.IsSocketAddress] SSLSocket::connect_int(
  self : SSLSocket,
  endpoint : T,
  timeout : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().connect_int(endpoint, timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#bind(java.net.SocketAddress)>
pub fn[T : @JavaNet.IsSocketAddress] SSLSocket::bind(
  self : SSLSocket,
  bindpoint : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().bind(bindpoint)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getInetAddress()>
pub fn SSLSocket::inet_address(self : SSLSocket) -> @JavaNet.InetAddress? {
  self.as_socket().inet_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getLocalAddress()>
pub fn SSLSocket::local_address(self : SSLSocket) -> @JavaNet.InetAddress? {
  self.as_socket().local_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getPort()>
pub fn SSLSocket::port(self : SSLSocket) -> Int32 {
  self.as_socket().port()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getLocalPort()>
pub fn SSLSocket::local_port(self : SSLSocket) -> Int32 {
  self.as_socket().local_port()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getRemoteSocketAddress()>
pub fn SSLSocket::remote_socket_address(
  self : SSLSocket,
) -> @JavaNet.SocketAddress? {
  self.as_socket().remote_socket_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getLocalSocketAddress()>
pub fn SSLSocket::local_socket_address(
  self : SSLSocket,
) -> @JavaNet.SocketAddress? {
  self.as_socket().local_socket_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getChannel()>
pub fn SSLSocket::channel(self : SSLSocket) -> @JavaNioChannels.SocketChannel? {
  self.as_socket().channel()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getInputStream()>
pub fn SSLSocket::input_stream(
  self : SSLSocket,
) -> @JavaIo.InputStream? raise @JniRuntime.JniError {
  self.as_socket().input_stream()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getOutputStream()>
pub fn SSLSocket::output_stream(
  self : SSLSocket,
) -> @JavaIo.OutputStream? raise @JniRuntime.JniError {
  self.as_socket().output_stream()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setTcpNoDelay(boolean)>
pub fn SSLSocket::set_tcp_no_delay(
  self : SSLSocket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().set_tcp_no_delay(on)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getTcpNoDelay()>
pub fn SSLSocket::tcp_no_delay(
  self : SSLSocket,
) -> Bool raise @JniRuntime.JniError {
  self.as_socket().tcp_no_delay()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setSoLinger(boolean,%20int)>
pub fn SSLSocket::set_so_linger(
  self : SSLSocket,
  on : Bool,
  linger : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().set_so_linger(on, linger)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getSoLinger()>
pub fn SSLSocket::so_linger(
  self : SSLSocket,
) -> Int32 raise @JniRuntime.JniError {
  self.as_socket().so_linger()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#sendUrgentData(int)>
pub fn SSLSocket::send_urgent_data(
  self : SSLSocket,
  data : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().send_urgent_data(data)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setOOBInline(boolean)>
pub fn SSLSocket::set_oob_inline(
  self : SSLSocket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().set_oob_inline(on)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getOOBInline()>
pub fn SSLSocket::oob_inline(
  self : SSLSocket,
) -> Bool raise @JniRuntime.JniError {
  self.as_socket().oob_inline()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setSoTimeout(int)>
pub fn SSLSocket::set_so_timeout(
  self : SSLSocket,
  timeout : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().set_so_timeout(timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getSoTimeout()>
pub fn SSLSocket::so_timeout(
  self : SSLSocket,
) -> Int32 raise @JniRuntime.JniError {
  self.as_socket().so_timeout()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setSendBufferSize(int)>
pub fn SSLSocket::set_send_buffer_size(
  self : SSLSocket,
  size : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().set_send_buffer_size(size)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getSendBufferSize()>
pub fn SSLSocket::send_buffer_size(
  self : SSLSocket,
) -> Int32 raise @JniRuntime.JniError {
  self.as_socket().send_buffer_size()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setReceiveBufferSize(int)>
pub fn SSLSocket::set_receive_buffer_size(
  self : SSLSocket,
  size : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().set_receive_buffer_size(size)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getReceiveBufferSize()>
pub fn SSLSocket::receive_buffer_size(
  self : SSLSocket,
) -> Int32 raise @JniRuntime.JniError {
  self.as_socket().receive_buffer_size()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setKeepAlive(boolean)>
pub fn SSLSocket::set_keep_alive(
  self : SSLSocket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().set_keep_alive(on)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getKeepAlive()>
pub fn SSLSocket::keep_alive(
  self : SSLSocket,
) -> Bool raise @JniRuntime.JniError {
  self.as_socket().keep_alive()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setTrafficClass(int)>
pub fn SSLSocket::set_traffic_class(
  self : SSLSocket,
  tc : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().set_traffic_class(tc)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getTrafficClass()>
pub fn SSLSocket::traffic_class(
  self : SSLSocket,
) -> Int32 raise @JniRuntime.JniError {
  self.as_socket().traffic_class()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setReuseAddress(boolean)>
pub fn SSLSocket::set_reuse_address(
  self : SSLSocket,
  on : Bool,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().set_reuse_address(on)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#getReuseAddress()>
pub fn SSLSocket::reuse_address(
  self : SSLSocket,
) -> Bool raise @JniRuntime.JniError {
  self.as_socket().reuse_address()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#close()>
pub fn SSLSocket::close(self : SSLSocket) -> Unit raise @JniRuntime.JniError {
  self.as_socket().close()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#shutdownInput()>
pub fn SSLSocket::shutdown_input(
  self : SSLSocket,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().shutdown_input()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#shutdownOutput()>
pub fn SSLSocket::shutdown_output(
  self : SSLSocket,
) -> Unit raise @JniRuntime.JniError {
  self.as_socket().shutdown_output()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#isConnected()>
pub fn SSLSocket::is_connected(self : SSLSocket) -> Bool {
  self.as_socket().is_connected()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#isBound()>
pub fn SSLSocket::is_bound(self : SSLSocket) -> Bool {
  self.as_socket().is_bound()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#isClosed()>
pub fn SSLSocket::is_closed(self : SSLSocket) -> Bool {
  self.as_socket().is_closed()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#isInputShutdown()>
pub fn SSLSocket::is_input_shutdown(self : SSLSocket) -> Bool {
  self.as_socket().is_input_shutdown()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#isOutputShutdown()>
pub fn SSLSocket::is_output_shutdown(self : SSLSocket) -> Bool {
  self.as_socket().is_output_shutdown()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/Socket#setPerformancePreferences(int,%20int,%20int)>
pub fn SSLSocket::set_performance_preferences(
  self : SSLSocket,
  connection_time : Int32,
  latency : Int32,
  bandwidth : Int32,
) -> Unit {
  self
  .as_socket()
  .set_performance_preferences(connection_time, latency, bandwidth)
}

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;TT;)Ljava/net/Socket;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/Socket#setOption(java.net.SocketOption,%20java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, W : @JavaNet.IsSocketOption] SSLSocket::set_option(
  self : SSLSocket,
  name : W,
  value : T,
) -> @JavaNet.Socket? raise @JniRuntime.JniError {
  self.as_socket().set_option(name, value)
}

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/net/SocketOption<TT;>;)TT;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/Socket#getOption(java.net.SocketOption)>
pub fn[T : @JniRuntime.JavaObject] SSLSocket::get_option(
  self : SSLSocket,
  name : @JavaNet.SocketOption[T],
) -> T? raise @JniRuntime.JniError {
  self.as_socket().get_option(name)
}

///|
/// signature: ()Ljava/util/Set<Ljava/net/SocketOption<*>;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/net/Socket#supportedOptions()>
pub fn SSLSocket::supported_options(
  self : SSLSocket,
) -> @JavaUtil.Set[@JavaNet.SocketOption[@JniRuntime.JObject]]? raise @JniRuntime.JniError {
  self.as_socket().supported_options()
}
