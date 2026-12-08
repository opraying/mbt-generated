///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine>
/// java: javax.net.ssl.SSLEngine
pub struct SSLEngine(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLEngine with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLEngine with fn from_jobject(obj) {
  SSLEngine(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLEngine with fn static_class_name() {
  Some(b"javax/net/ssl/SSLEngine")
}

///|
pub impl Eq for SSLEngine with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLEngine with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLEngine with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLEngine with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLEngine with Eq::{equal, not_equal}

///|
pub extend SSLEngine with Hash::{hash_combine, hash}

///|
pub extend SSLEngine with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLEngine with fn to_repr(self) {
  @debug.Repr::opaque_("SSLEngine", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SSLEngine with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLEngine {
  fn as_ssl_engine(Self) -> SSLEngine
}

///|
pub impl IsSSLEngine for SSLEngine with fn as_ssl_engine(self) {
  self
}

///|
pub extend SSLEngine with IsSSLEngine::{as_ssl_engine}

///|
pub impl @JavaLang.IsObject for SSLEngine with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLEngine with @JavaLang.IsObject::{as_object}

///|
let m_ssl_engine__application_protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getApplicationProtocol", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getApplicationProtocol()>
pub fn SSLEngine::application_protocol(
  self : SSLEngine,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_ssl_engine__application_protocol.invoke_string_0(self.0)
  value
}

///|
pub fn SSLEngine::application_protocol_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ssl_engine__begin_handshake : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"beginHandshake", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#beginHandshake()>
pub fn SSLEngine::begin_handshake(
  self : SSLEngine,
) -> Unit raise @JniRuntime.JniError {
  m_ssl_engine__begin_handshake.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_ssl_engine__close_inbound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"closeInbound", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#closeInbound()>
pub fn SSLEngine::close_inbound(
  self : SSLEngine,
) -> Unit raise @JniRuntime.JniError {
  m_ssl_engine__close_inbound.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_ssl_engine__close_outbound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"closeOutbound", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#closeOutbound()>
pub fn SSLEngine::close_outbound(self : SSLEngine) -> Unit {
  m_ssl_engine__close_outbound.invoke_void_0(self.0)
}

///|
let m_ssl_engine__delegated_task : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getDelegatedTask", b"()Ljava/lang/Runnable;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getDelegatedTask()>
pub fn SSLEngine::delegated_task(self : SSLEngine) -> @JavaLang.Runnable? {
  let value = m_ssl_engine__delegated_task.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Runnable::from_jobject(obj))
  }
}

///|
let m_ssl_engine__enable_session_creation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getEnableSessionCreation", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getEnableSessionCreation()>
pub fn SSLEngine::enable_session_creation(self : SSLEngine) -> Bool {
  let value = m_ssl_engine__enable_session_creation.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_engine__enabled_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getEnabledCipherSuites", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getEnabledCipherSuites()>
pub fn SSLEngine::enabled_cipher_suites(
  self : SSLEngine,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_engine__enabled_cipher_suites.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_engine__enabled_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getEnabledProtocols", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getEnabledProtocols()>
pub fn SSLEngine::enabled_protocols(
  self : SSLEngine,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_engine__enabled_protocols.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_engine__handshake_application_protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getHandshakeApplicationProtocol", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getHandshakeApplicationProtocol()>
pub fn SSLEngine::handshake_application_protocol(
  self : SSLEngine,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_ssl_engine__handshake_application_protocol.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn SSLEngine::handshake_application_protocol_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ssl_engine__handshake_application_protocol_selector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getHandshakeApplicationProtocolSelector", b"()Ljava/util/function/BiFunction;",
  false,
)

///|
/// signature: ()Ljava/util/function/BiFunction<Ljavax/net/ssl/SSLEngine;Ljava/util/List<Ljava/lang/String;>;Ljava/lang/String;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getHandshakeApplicationProtocolSelector()>
pub fn SSLEngine::handshake_application_protocol_selector(
  self : SSLEngine,
) -> @JavaUtilFunction.BiFunction[
  SSLEngine,
  @JavaUtil.List[@JavaLang.JString],
  @JavaLang.JString,
]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_ssl_engine__handshake_application_protocol_selector.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtilFunction.BiFunction::from_jobject(obj))
  }
}

///|
pub fn SSLEngine::handshake_application_protocol_selector_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ssl_engine__handshake_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getHandshakeSession", b"()Ljavax/net/ssl/SSLSession;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getHandshakeSession()>
pub fn SSLEngine::handshake_session(self : SSLEngine) -> SSLSession? {
  let value = m_ssl_engine__handshake_session.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSession::from_jobject(obj))
  }
}

///|
let m_ssl_engine__handshake_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getHandshakeStatus", b"()Ljavax/net/ssl/SSLEngineResult$HandshakeStatus;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getHandshakeStatus()>
pub fn SSLEngine::handshake_status(
  self : SSLEngine,
) -> SSLEngineResult_HandshakeStatus? {
  let value = m_ssl_engine__handshake_status.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLEngineResult_HandshakeStatus::from_jobject(obj))
  }
}

///|
let m_ssl_engine__is_inbound_done : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"isInboundDone", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#isInboundDone()>
pub fn SSLEngine::is_inbound_done(self : SSLEngine) -> Bool {
  let value = m_ssl_engine__is_inbound_done.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_engine__is_outbound_done : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"isOutboundDone", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#isOutboundDone()>
pub fn SSLEngine::is_outbound_done(self : SSLEngine) -> Bool {
  let value = m_ssl_engine__is_outbound_done.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_engine__need_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getNeedClientAuth", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getNeedClientAuth()>
pub fn SSLEngine::need_client_auth(self : SSLEngine) -> Bool {
  let value = m_ssl_engine__need_client_auth.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_engine__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#SSLEngine()>
pub fn SSLEngine::new() -> SSLEngine {
  let made = m_ssl_engine__new.invoke_new_0()
  match made {
    Some(obj) => SSLEngine::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLEngine::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_engine__new_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"<init>", b"(Ljava/lang/String;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#SSLEngine(java.lang.String,%20int)>
pub fn SSLEngine::new_string_int(
  peer_host : String,
  peer_port : Int32,
) -> SSLEngine {
  let args = m_ssl_engine__new_string_int.borrow_args(2)
  args.set_string(0, peer_host)
  args.set_i32(1, peer_port)
  let made = m_ssl_engine__new_string_int.invoke_new(args)
  args.drop_locals()
  m_ssl_engine__new_string_int.release_args()
  match made {
    Some(obj) => SSLEngine::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLEngine::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_engine__peer_host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getPeerHost", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getPeerHost()>
pub fn SSLEngine::peer_host(self : SSLEngine) -> String? {
  let value = m_ssl_engine__peer_host.invoke_string_0(self.0)
  value
}

///|
let m_ssl_engine__peer_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getPeerPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getPeerPort()>
pub fn SSLEngine::peer_port(self : SSLEngine) -> Int32 {
  let value = m_ssl_engine__peer_port.invoke_i32_0(self.0)
  value
}

///|
let m_ssl_engine__session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getSession", b"()Ljavax/net/ssl/SSLSession;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getSession()>
pub fn SSLEngine::session(self : SSLEngine) -> SSLSession? {
  let value = m_ssl_engine__session.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSession::from_jobject(obj))
  }
}

///|
let m_ssl_engine__set_enable_session_creation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"setEnableSessionCreation", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#setEnableSessionCreation(boolean)>
pub fn SSLEngine::set_enable_session_creation(
  self : SSLEngine,
  arg0 : Bool,
) -> Unit {
  m_ssl_engine__set_enable_session_creation.invoke_void_bool(self.0, arg0)
}

///|
let m_ssl_engine__set_enabled_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"setEnabledCipherSuites", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#setEnabledCipherSuites(java.lang.String[])>
pub fn SSLEngine::set_enabled_cipher_suites(
  self : SSLEngine,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_ssl_engine__set_enabled_cipher_suites.invoke_void_obj(
    self.0,
    arg0.as_jobject(),
  )
}

///|
let m_ssl_engine__set_enabled_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"setEnabledProtocols", b"([Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#setEnabledProtocols(java.lang.String[])>
pub fn SSLEngine::set_enabled_protocols(
  self : SSLEngine,
  arg0 : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  m_ssl_engine__set_enabled_protocols.invoke_void_obj(self.0, arg0.as_jobject())
}

///|
let m_ssl_engine__set_handshake_application_protocol_selector : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"setHandshakeApplicationProtocolSelector", b"(Ljava/util/function/BiFunction;)V",
  false,
)

///|
/// signature: (Ljava/util/function/BiFunction<Ljavax/net/ssl/SSLEngine;Ljava/util/List<Ljava/lang/String;>;Ljava/lang/String;>;)V
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#setHandshakeApplicationProtocolSelector(java.util.function.BiFunction)>
pub fn[T : @JavaUtilFunction.IsBiFunction] SSLEngine::set_handshake_application_protocol_selector(
  self : SSLEngine,
  selector : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_ssl_engine__set_handshake_application_protocol_selector.invoke_void_obj(
    self.0,
    selector.as_bi_function().as_jobject(),
  )
}

///|
pub fn SSLEngine::set_handshake_application_protocol_selector_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_ssl_engine__set_need_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"setNeedClientAuth", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#setNeedClientAuth(boolean)>
pub fn SSLEngine::set_need_client_auth(self : SSLEngine, arg0 : Bool) -> Unit {
  m_ssl_engine__set_need_client_auth.invoke_void_bool(self.0, arg0)
}

///|
let m_ssl_engine__set_ssl_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"setSSLParameters", b"(Ljavax/net/ssl/SSLParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#setSSLParameters(javax.net.ssl.SSLParameters)>
pub fn[T : IsSSLParameters] SSLEngine::set_ssl_parameters(
  self : SSLEngine,
  params : T,
) -> Unit {
  m_ssl_engine__set_ssl_parameters.invoke_void_obj(
    self.0,
    params.as_ssl_parameters().as_jobject(),
  )
}

///|
let m_ssl_engine__set_use_client_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"setUseClientMode", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#setUseClientMode(boolean)>
pub fn SSLEngine::set_use_client_mode(self : SSLEngine, arg0 : Bool) -> Unit {
  m_ssl_engine__set_use_client_mode.invoke_void_bool(self.0, arg0)
}

///|
let m_ssl_engine__set_want_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"setWantClientAuth", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#setWantClientAuth(boolean)>
pub fn SSLEngine::set_want_client_auth(self : SSLEngine, arg0 : Bool) -> Unit {
  m_ssl_engine__set_want_client_auth.invoke_void_bool(self.0, arg0)
}

///|
let m_ssl_engine__ssl_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getSSLParameters", b"()Ljavax/net/ssl/SSLParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getSSLParameters()>
pub fn SSLEngine::ssl_parameters(self : SSLEngine) -> SSLParameters? {
  let value = m_ssl_engine__ssl_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLParameters::from_jobject(obj))
  }
}

///|
let m_ssl_engine__supported_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getSupportedCipherSuites", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getSupportedCipherSuites()>
pub fn SSLEngine::supported_cipher_suites(
  self : SSLEngine,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_engine__supported_cipher_suites.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_engine__supported_protocols : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getSupportedProtocols", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getSupportedProtocols()>
pub fn SSLEngine::supported_protocols(
  self : SSLEngine,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_engine__supported_protocols.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_engine__unwrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"unwrap", b"(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#unwrap(java.nio.ByteBuffer,%20java.nio.ByteBuffer)>
pub fn[T0 : @JavaNio.IsByteBuffer, T1 : @JavaNio.IsByteBuffer] SSLEngine::unwrap(
  self : SSLEngine,
  src : T0,
  dst : T1,
) -> SSLEngineResult? raise @JniRuntime.JniError {
  let value = m_ssl_engine__unwrap.invoke_obj_obj_obj(
    self.0,
    src.as_byte_buffer().as_jobject(),
    dst.as_byte_buffer().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SSLEngineResult::from_jobject(obj))
  }
}

///|
let m_ssl_engine__unwrap_array_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"unwrap", b"(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#unwrap(java.nio.ByteBuffer,%20java.nio.ByteBuffer[])>
pub fn[T : @JavaNio.IsByteBuffer] SSLEngine::unwrap_array_byte_buffer(
  self : SSLEngine,
  src : T,
  dsts : @JniRuntime.JObjectArray[@JavaNio.ByteBuffer],
) -> SSLEngineResult? raise @JniRuntime.JniError {
  let value = m_ssl_engine__unwrap_array_byte_buffer.invoke_obj_obj_obj(
    self.0,
    src.as_byte_buffer().as_jobject(),
    dsts.as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SSLEngineResult::from_jobject(obj))
  }
}

///|
let m_ssl_engine__unwrap_array_byte_buffer_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"unwrap", b"(Ljava/nio/ByteBuffer;[Ljava/nio/ByteBuffer;II)Ljavax/net/ssl/SSLEngineResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#unwrap(java.nio.ByteBuffer,%20java.nio.ByteBuffer[],%20int,%20int)>
pub fn[T : @JavaNio.IsByteBuffer] SSLEngine::unwrap_array_byte_buffer_int_int(
  self : SSLEngine,
  arg0 : T,
  arg1 : @JniRuntime.JObjectArray[@JavaNio.ByteBuffer],
  arg2 : Int32,
  arg3 : Int32,
) -> SSLEngineResult? raise @JniRuntime.JniError {
  let args = m_ssl_engine__unwrap_array_byte_buffer_int_int.borrow_args(4)
  let held0 = arg0.as_byte_buffer().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, arg2)
  args.set_i32(3, arg3)
  let value = m_ssl_engine__unwrap_array_byte_buffer_int_int.invoke_obj(
    self.0,
    args,
  )
  m_ssl_engine__unwrap_array_byte_buffer_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SSLEngineResult::from_jobject(obj))
  }
}

///|
let m_ssl_engine__use_client_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getUseClientMode", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getUseClientMode()>
pub fn SSLEngine::use_client_mode(self : SSLEngine) -> Bool {
  let value = m_ssl_engine__use_client_mode.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_engine__want_client_auth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"getWantClientAuth", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#getWantClientAuth()>
pub fn SSLEngine::want_client_auth(self : SSLEngine) -> Bool {
  let value = m_ssl_engine__want_client_auth.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_engine__wrap : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"wrap", b"(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#wrap(java.nio.ByteBuffer,%20java.nio.ByteBuffer)>
pub fn[T0 : @JavaNio.IsByteBuffer, T1 : @JavaNio.IsByteBuffer] SSLEngine::wrap(
  self : SSLEngine,
  src : T0,
  dst : T1,
) -> SSLEngineResult? raise @JniRuntime.JniError {
  let value = m_ssl_engine__wrap.invoke_obj_obj_obj(
    self.0,
    src.as_byte_buffer().as_jobject(),
    dst.as_byte_buffer().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SSLEngineResult::from_jobject(obj))
  }
}

///|
let m_ssl_engine__wrap_array_byte_buffer_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"wrap", b"([Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#wrap(java.nio.ByteBuffer[],%20java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] SSLEngine::wrap_array_byte_buffer_byte_buffer(
  self : SSLEngine,
  srcs : @JniRuntime.JObjectArray[@JavaNio.ByteBuffer],
  dst : T,
) -> SSLEngineResult? raise @JniRuntime.JniError {
  let value = m_ssl_engine__wrap_array_byte_buffer_byte_buffer.invoke_obj_obj_obj(
    self.0,
    srcs.as_jobject(),
    dst.as_byte_buffer().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SSLEngineResult::from_jobject(obj))
  }
}

///|
let m_ssl_engine__wrap_array_byte_buffer_int_int_byte_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLEngine", b"wrap", b"([Ljava/nio/ByteBuffer;IILjava/nio/ByteBuffer;)Ljavax/net/ssl/SSLEngineResult;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLEngine#wrap(java.nio.ByteBuffer[],%20int,%20int,%20java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] SSLEngine::wrap_array_byte_buffer_int_int_byte_buffer(
  self : SSLEngine,
  arg0 : @JniRuntime.JObjectArray[@JavaNio.ByteBuffer],
  arg1 : Int32,
  arg2 : Int32,
  arg3 : T,
) -> SSLEngineResult? raise @JniRuntime.JniError {
  let args = m_ssl_engine__wrap_array_byte_buffer_int_int_byte_buffer.borrow_args(
    4,
  )
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  let held3 = arg3.as_byte_buffer().as_jobject()
  args.set_obj(3, held3)
  let value = m_ssl_engine__wrap_array_byte_buffer_int_int_byte_buffer.invoke_obj(
    self.0,
    args,
  )
  m_ssl_engine__wrap_array_byte_buffer_int_int_byte_buffer.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SSLEngineResult::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLEngine::cast(obj : T) -> SSLEngine? {
  @JniRuntime.cast(obj.as_jobject())
}
