///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocketFactory>
/// java: javax.net.ssl.SSLSocketFactory
pub struct SSLSocketFactory(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLSocketFactory with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLSocketFactory with fn from_jobject(obj) {
  SSLSocketFactory(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLSocketFactory with fn static_class_name() {
  Some(b"javax/net/ssl/SSLSocketFactory")
}

///|
pub impl Eq for SSLSocketFactory with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLSocketFactory with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLSocketFactory with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLSocketFactory with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLSocketFactory with Eq::{equal, not_equal}

///|
pub extend SSLSocketFactory with Hash::{hash_combine, hash}

///|
pub extend SSLSocketFactory with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLSocketFactory with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLSocketFactory",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLSocketFactory with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLSocketFactory {
  fn as_ssl_socket_factory(Self) -> SSLSocketFactory
}

///|
pub impl IsSSLSocketFactory for SSLSocketFactory with fn as_ssl_socket_factory(
  self,
) {
  self
}

///|
pub extend SSLSocketFactory with IsSSLSocketFactory::{as_ssl_socket_factory}

///|
pub impl @JavaLang.IsObject for SSLSocketFactory with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLSocketFactory with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaxNet.IsSocketFactory for SSLSocketFactory with fn as_socket_factory(
  self,
) {
  @JavaxNet.SocketFactory::from_jobject(self.0)
}

///|
pub extend SSLSocketFactory with @JavaxNet.IsSocketFactory::{as_socket_factory}

///|
let m_ssl_socket_factory__create_socket_socket_string_int_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocketFactory", b"createSocket", b"(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocketFactory#createSocket(java.net.Socket,%20java.lang.String,%20int,%20boolean)>
pub fn[T : @JavaNet.IsSocket] SSLSocketFactory::create_socket_socket_string_int_bool(
  self : SSLSocketFactory,
  k : T,
  host : String,
  port : Int32,
  close : Bool,
) -> @JavaNet.Socket? raise @JniRuntime.JniError {
  let args = m_ssl_socket_factory__create_socket_socket_string_int_bool.borrow_args(
    4,
  )
  let held0 = k.as_socket().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, host)
  args.set_i32(2, port)
  args.set_bool(3, close)
  let value = m_ssl_socket_factory__create_socket_socket_string_int_bool.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_ssl_socket_factory__create_socket_socket_string_int_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaNet.Socket::from_jobject(obj))
  }
}

///|
let m_ssl_socket_factory__default_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocketFactory", b"getDefaultCipherSuites", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocketFactory#getDefaultCipherSuites()>
pub fn SSLSocketFactory::default_cipher_suites(
  self : SSLSocketFactory,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_socket_factory__default_cipher_suites.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_socket_factory__get_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocketFactory", b"getDefault", b"()Ljavax/net/SocketFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocketFactory#getDefault()>
pub fn SSLSocketFactory::get_default() -> @JavaxNet.SocketFactory? {
  let value = m_ssl_socket_factory__get_default.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@JavaxNet.SocketFactory::from_jobject(obj))
  }
}

///|
let m_ssl_socket_factory__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocketFactory", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocketFactory#SSLSocketFactory()>
pub fn SSLSocketFactory::new() -> SSLSocketFactory {
  let made = m_ssl_socket_factory__new.invoke_new_0()
  match made {
    Some(obj) => SSLSocketFactory::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLSocketFactory::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_socket_factory__supported_cipher_suites : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSocketFactory", b"getSupportedCipherSuites", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSocketFactory#getSupportedCipherSuites()>
pub fn SSLSocketFactory::supported_cipher_suites(
  self : SSLSocketFactory,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_socket_factory__supported_cipher_suites.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLSocketFactory::cast(
  obj : T,
) -> SSLSocketFactory? {
  @JniRuntime.cast(obj.as_jobject())
}
