///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContextSpi>
/// java: javax.net.ssl.SSLContextSpi
pub struct SSLContextSpi(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLContextSpi with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLContextSpi with fn from_jobject(obj) {
  SSLContextSpi(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLContextSpi with fn static_class_name() {
  Some(b"javax/net/ssl/SSLContextSpi")
}

///|
pub impl Eq for SSLContextSpi with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLContextSpi with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLContextSpi with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLContextSpi with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLContextSpi with Eq::{equal, not_equal}

///|
pub extend SSLContextSpi with Hash::{hash_combine, hash}

///|
pub extend SSLContextSpi with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLContextSpi with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLContextSpi",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLContextSpi with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLContextSpi {
  fn as_ssl_context_spi(Self) -> SSLContextSpi
}

///|
pub impl IsSSLContextSpi for SSLContextSpi with fn as_ssl_context_spi(self) {
  self
}

///|
pub extend SSLContextSpi with IsSSLContextSpi::{as_ssl_context_spi}

///|
pub impl @JavaLang.IsObject for SSLContextSpi with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLContextSpi with @JavaLang.IsObject::{as_object}

///|
let m_ssl_context_spi__engine_create_ssl_engine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContextSpi", b"engineCreateSSLEngine", b"()Ljavax/net/ssl/SSLEngine;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContextSpi#engineCreateSSLEngine()>
pub fn SSLContextSpi::engine_create_ssl_engine(
  self : SSLContextSpi,
) -> SSLEngine? {
  let value = m_ssl_context_spi__engine_create_ssl_engine.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLEngine::from_jobject(obj))
  }
}

///|
let m_ssl_context_spi__engine_create_ssl_engine_string_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContextSpi", b"engineCreateSSLEngine", b"(Ljava/lang/String;I)Ljavax/net/ssl/SSLEngine;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContextSpi#engineCreateSSLEngine(java.lang.String,%20int)>
pub fn SSLContextSpi::engine_create_ssl_engine_string_int(
  self : SSLContextSpi,
  arg0 : String,
  arg1 : Int32,
) -> SSLEngine? {
  let args = m_ssl_context_spi__engine_create_ssl_engine_string_int.borrow_args(
    2,
  )
  args.set_string(0, arg0)
  args.set_i32(1, arg1)
  let value = m_ssl_context_spi__engine_create_ssl_engine_string_int.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_ssl_context_spi__engine_create_ssl_engine_string_int.release_args()
  match value {
    None => None
    Some(obj) => Some(SSLEngine::from_jobject(obj))
  }
}

///|
let m_ssl_context_spi__engine_get_client_session_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContextSpi", b"engineGetClientSessionContext", b"()Ljavax/net/ssl/SSLSessionContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContextSpi#engineGetClientSessionContext()>
pub fn SSLContextSpi::engine_get_client_session_context(
  self : SSLContextSpi,
) -> SSLSessionContext? {
  let value = m_ssl_context_spi__engine_get_client_session_context.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(SSLSessionContext::from_jobject(obj))
  }
}

///|
let m_ssl_context_spi__engine_get_default_ssl_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContextSpi", b"engineGetDefaultSSLParameters", b"()Ljavax/net/ssl/SSLParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContextSpi#engineGetDefaultSSLParameters()>
pub fn SSLContextSpi::engine_get_default_ssl_parameters(
  self : SSLContextSpi,
) -> SSLParameters? {
  let value = m_ssl_context_spi__engine_get_default_ssl_parameters.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(SSLParameters::from_jobject(obj))
  }
}

///|
let m_ssl_context_spi__engine_get_server_session_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContextSpi", b"engineGetServerSessionContext", b"()Ljavax/net/ssl/SSLSessionContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContextSpi#engineGetServerSessionContext()>
pub fn SSLContextSpi::engine_get_server_session_context(
  self : SSLContextSpi,
) -> SSLSessionContext? {
  let value = m_ssl_context_spi__engine_get_server_session_context.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(SSLSessionContext::from_jobject(obj))
  }
}

///|
let m_ssl_context_spi__engine_get_server_socket_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContextSpi", b"engineGetServerSocketFactory", b"()Ljavax/net/ssl/SSLServerSocketFactory;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContextSpi#engineGetServerSocketFactory()>
pub fn SSLContextSpi::engine_get_server_socket_factory(
  self : SSLContextSpi,
) -> SSLServerSocketFactory? {
  let value = m_ssl_context_spi__engine_get_server_socket_factory.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(SSLServerSocketFactory::from_jobject(obj))
  }
}

///|
let m_ssl_context_spi__engine_get_socket_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContextSpi", b"engineGetSocketFactory", b"()Ljavax/net/ssl/SSLSocketFactory;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContextSpi#engineGetSocketFactory()>
pub fn SSLContextSpi::engine_get_socket_factory(
  self : SSLContextSpi,
) -> SSLSocketFactory? {
  let value = m_ssl_context_spi__engine_get_socket_factory.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSocketFactory::from_jobject(obj))
  }
}

///|
let m_ssl_context_spi__engine_get_supported_ssl_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContextSpi", b"engineGetSupportedSSLParameters", b"()Ljavax/net/ssl/SSLParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContextSpi#engineGetSupportedSSLParameters()>
pub fn SSLContextSpi::engine_get_supported_ssl_parameters(
  self : SSLContextSpi,
) -> SSLParameters? {
  let value = m_ssl_context_spi__engine_get_supported_ssl_parameters.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(SSLParameters::from_jobject(obj))
  }
}

///|
let m_ssl_context_spi__engine_init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContextSpi", b"engineInit", b"([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContextSpi#engineInit(javax.net.ssl.KeyManager[],%20javax.net.ssl.TrustManager[],%20java.security.SecureRandom)>
pub fn[T : @JavaSecurity.IsSecureRandom] SSLContextSpi::engine_init(
  self : SSLContextSpi,
  arg0 : @JniRuntime.JObjectArray[KeyManager],
  arg1 : @JniRuntime.JObjectArray[TrustManager],
  arg2 : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_ssl_context_spi__engine_init.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_jobject()
  args.set_obj(1, held1)
  let held2 = arg2.as_secure_random().as_jobject()
  args.set_obj(2, held2)
  m_ssl_context_spi__engine_init.invoke_void(self.0, args)
  m_ssl_context_spi__engine_init.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_ssl_context_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLContextSpi", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLContextSpi#SSLContextSpi()>
pub fn SSLContextSpi::new() -> SSLContextSpi {
  let made = m_ssl_context_spi__new.invoke_new_0()
  match made {
    Some(obj) => SSLContextSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLContextSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLContextSpi::cast(
  obj : T,
) -> SSLContextSpi? {
  @JniRuntime.cast(obj.as_jobject())
}
