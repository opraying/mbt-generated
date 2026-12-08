///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext>
/// java: javax.net.ssl.SSLContext
pub struct SSLContext(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLContext with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLContext with fn from_jobject(obj) {
  SSLContext(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLContext with fn static_class_name() {
  Some(b"javax/net/ssl/SSLContext")
}

///|
pub impl Eq for SSLContext with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLContext with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLContext with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLContext with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLContext with Eq::{equal, not_equal}

///|
pub extend SSLContext with Hash::{hash_combine, hash}

///|
pub extend SSLContext with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLContext with fn to_repr(self) {
  @debug.Repr::opaque_("SSLContext", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SSLContext with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLContext {
  fn as_ssl_context(Self) -> SSLContext
}

///|
pub impl IsSSLContext for SSLContext with fn as_ssl_context(self) {
  self
}

///|
pub extend SSLContext with IsSSLContext::{as_ssl_context}

///|
pub impl @JavaLang.IsObject for SSLContext with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLContext with @JavaLang.IsObject::{as_object}

///|
let m_ssl_context__client_session_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"getClientSessionContext", b"()Ljavax/net/ssl/SSLSessionContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#getClientSessionContext()>
pub fn SSLContext::client_session_context(
  self : SSLContext,
) -> SSLSessionContext? {
  let value = m_ssl_context__client_session_context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSessionContext::from_jobject(obj))
  }
}

///|
let m_ssl_context__create_ssl_engine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"createSSLEngine", b"()Ljavax/net/ssl/SSLEngine;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#createSSLEngine()>
pub fn SSLContext::create_ssl_engine(self : SSLContext) -> SSLEngine? {
  let value = m_ssl_context__create_ssl_engine.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLEngine::from_jobject(obj))
  }
}

///|
let m_ssl_context__create_ssl_engine_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"createSSLEngine", b"(Ljava/lang/String;I)Ljavax/net/ssl/SSLEngine;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#createSSLEngine(java.lang.String,%20int)>
pub fn SSLContext::create_ssl_engine_string_int(
  self : SSLContext,
  peer_host : String,
  peer_port : Int32,
) -> SSLEngine? {
  let args = m_ssl_context__create_ssl_engine_string_int.borrow_args(2)
  args.set_string(0, peer_host)
  args.set_i32(1, peer_port)
  let value = m_ssl_context__create_ssl_engine_string_int.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_ssl_context__create_ssl_engine_string_int.release_args()
  match value {
    None => None
    Some(obj) => Some(SSLEngine::from_jobject(obj))
  }
}

///|
let m_ssl_context__default_ssl_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"getDefaultSSLParameters", b"()Ljavax/net/ssl/SSLParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#getDefaultSSLParameters()>
pub fn SSLContext::default_ssl_parameters(self : SSLContext) -> SSLParameters? {
  let value = m_ssl_context__default_ssl_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLParameters::from_jobject(obj))
  }
}

///|
let m_ssl_context__get_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"getDefault", b"()Ljavax/net/ssl/SSLContext;", true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#getDefault()>
pub fn SSLContext::get_default() -> SSLContext? raise @JniRuntime.JniError {
  let value = m_ssl_context__get_default.invoke_static_obj_0()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SSLContext::from_jobject(obj))
  }
}

///|
let m_ssl_context__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"getInstance", b"(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#getInstance(java.lang.String)>
pub fn SSLContext::get_instance(
  protocol : String,
) -> SSLContext? raise @JniRuntime.JniError {
  let args = m_ssl_context__get_instance.borrow_args(1)
  args.set_string(0, protocol)
  let value = m_ssl_context__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_ssl_context__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SSLContext::from_jobject(obj))
  }
}

///|
let m_ssl_context__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljavax/net/ssl/SSLContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : @JavaSecurity.IsProvider] SSLContext::get_instance_provider(
  protocol : String,
  provider : T,
) -> SSLContext? raise @JniRuntime.JniError {
  let args = m_ssl_context__get_instance_provider.borrow_args(2)
  args.set_string(0, protocol)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_ssl_context__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_ssl_context__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SSLContext::from_jobject(obj))
  }
}

///|
let m_ssl_context__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljavax/net/ssl/SSLContext;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#getInstance(java.lang.String,%20java.lang.String)>
pub fn SSLContext::get_instance_string(
  protocol : String,
  provider : String,
) -> SSLContext? raise @JniRuntime.JniError {
  let args = m_ssl_context__get_instance_string.borrow_args(2)
  args.set_string(0, protocol)
  args.set_string(1, provider)
  let value = m_ssl_context__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_ssl_context__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(SSLContext::from_jobject(obj))
  }
}

///|
let m_ssl_context__init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"init", b"([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#init(javax.net.ssl.KeyManager[],%20javax.net.ssl.TrustManager[],%20java.security.SecureRandom)>
pub fn[T : @JavaSecurity.IsSecureRandom] SSLContext::init(
  self : SSLContext,
  km : @JniRuntime.JObjectArray[KeyManager],
  tm : @JniRuntime.JObjectArray[TrustManager],
  random : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_ssl_context__init.borrow_args(3)
  let held0 = km.as_jobject()
  args.set_obj(0, held0)
  let held1 = tm.as_jobject()
  args.set_obj(1, held1)
  let held2 = random.as_secure_random().as_jobject()
  args.set_obj(2, held2)
  m_ssl_context__init.invoke_void(self.0, args)
  m_ssl_context__init.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_ssl_context__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"<init>", b"(Ljavax/net/ssl/SSLContextSpi;Ljava/security/Provider;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#SSLContext(javax.net.ssl.SSLContextSpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsSSLContextSpi, T1 : @JavaSecurity.IsProvider] SSLContext::new(
  context_spi : T0,
  provider : T1,
  protocol : String,
) -> SSLContext {
  let args = m_ssl_context__new.borrow_args(3)
  let held0 = context_spi.as_ssl_context_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, protocol)
  let made = m_ssl_context__new.invoke_new(args)
  args.drop_locals()
  m_ssl_context__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SSLContext::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLContext::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_context__protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"getProtocol", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#getProtocol()>
pub fn SSLContext::protocol(self : SSLContext) -> String? {
  let value = m_ssl_context__protocol.invoke_string_0(self.0)
  value
}

///|
let m_ssl_context__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"getProvider", b"()Ljava/security/Provider;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#getProvider()>
pub fn SSLContext::provider(self : SSLContext) -> @JavaSecurity.Provider? {
  let value = m_ssl_context__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Provider::from_jobject(obj))
  }
}

///|
let m_ssl_context__server_session_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"getServerSessionContext", b"()Ljavax/net/ssl/SSLSessionContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#getServerSessionContext()>
pub fn SSLContext::server_session_context(
  self : SSLContext,
) -> SSLSessionContext? {
  let value = m_ssl_context__server_session_context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSessionContext::from_jobject(obj))
  }
}

///|
let m_ssl_context__server_socket_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"getServerSocketFactory", b"()Ljavax/net/ssl/SSLServerSocketFactory;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#getServerSocketFactory()>
pub fn SSLContext::server_socket_factory(
  self : SSLContext,
) -> SSLServerSocketFactory? {
  let value = m_ssl_context__server_socket_factory.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLServerSocketFactory::from_jobject(obj))
  }
}

///|
let m_ssl_context__set_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"setDefault", b"(Ljavax/net/ssl/SSLContext;)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#setDefault(javax.net.ssl.SSLContext)>
pub fn[T : IsSSLContext] SSLContext::set_default(context : T) -> Unit {
  m_ssl_context__set_default.invoke_static_void_obj(
    context.as_ssl_context().as_jobject(),
  )
}

///|
let m_ssl_context__socket_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"getSocketFactory", b"()Ljavax/net/ssl/SSLSocketFactory;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#getSocketFactory()>
pub fn SSLContext::socket_factory(self : SSLContext) -> SSLSocketFactory? {
  let value = m_ssl_context__socket_factory.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSocketFactory::from_jobject(obj))
  }
}

///|
let m_ssl_context__supported_ssl_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContext", b"getSupportedSSLParameters", b"()Ljavax/net/ssl/SSLParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContext#getSupportedSSLParameters()>
pub fn SSLContext::supported_ssl_parameters(
  self : SSLContext,
) -> SSLParameters? {
  let value = m_ssl_context__supported_ssl_parameters.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLParameters::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLContext::cast(obj : T) -> SSLContext? {
  @JniRuntime.cast(obj.as_jobject())
}
