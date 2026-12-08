///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocketFactory>
/// java: javax.net.ssl.SSLServerSocketFactory
pub struct SSLServerSocketFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLServerSocketFactory with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLServerSocketFactory with fn from_jobject(
  obj,
) {
  SSLServerSocketFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLServerSocketFactory with fn static_class_name() {
  Some(b"javax/net/ssl/SSLServerSocketFactory")
}

///|
pub impl Eq for SSLServerSocketFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLServerSocketFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLServerSocketFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLServerSocketFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLServerSocketFactory with Eq::{equal, not_equal}

///|
pub extend SSLServerSocketFactory with Hash::{hash_combine, hash}

///|
pub extend SSLServerSocketFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLServerSocketFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLServerSocketFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLServerSocketFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLServerSocketFactory {
  fn as_ssl_server_socket_factory(Self) -> SSLServerSocketFactory
}

///|
pub impl IsSSLServerSocketFactory for SSLServerSocketFactory with fn as_ssl_server_socket_factory(
  self,
) {
  self
}

///|
pub extend SSLServerSocketFactory with IsSSLServerSocketFactory::{
  as_ssl_server_socket_factory,
}

///|
pub impl @JavaLang.IsObject for SSLServerSocketFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLServerSocketFactory with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaxNet.IsServerSocketFactory for SSLServerSocketFactory with fn as_server_socket_factory(
  self,
) {
  @JavaxNet.ServerSocketFactory::from_jobject(self.0)
}

///|
pub extend SSLServerSocketFactory with @JavaxNet.IsServerSocketFactory::{
  as_server_socket_factory,
}

///|
let m_ssl_server_socket_factory__default_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocketFactory", b"getDefaultCipherSuites", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocketFactory#getDefaultCipherSuites()>
pub fn SSLServerSocketFactory::default_cipher_suites(
  self : SSLServerSocketFactory,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_server_socket_factory__default_cipher_suites.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_server_socket_factory__get_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocketFactory", b"getDefault", b"()Ljavax/net/ServerSocketFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocketFactory#getDefault()>
pub fn SSLServerSocketFactory::get_default() -> @JavaxNet.ServerSocketFactory? {
  let value = m_ssl_server_socket_factory__get_default.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JavaxNet.ServerSocketFactory::from_jobject(obj))
  }
}

///|
let m_ssl_server_socket_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocketFactory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocketFactory#SSLServerSocketFactory()>
pub fn SSLServerSocketFactory::new() -> SSLServerSocketFactory {
  let made = m_ssl_server_socket_factory__new.invoke_new_0()
  match made {
    Some(obj) => SSLServerSocketFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLServerSocketFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_server_socket_factory__supported_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLServerSocketFactory", b"getSupportedCipherSuites", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLServerSocketFactory#getSupportedCipherSuites()>
pub fn SSLServerSocketFactory::supported_cipher_suites(
  self : SSLServerSocketFactory,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_server_socket_factory__supported_cipher_suites.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLServerSocketFactory::cast(
  obj : T,
) -> SSLServerSocketFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
