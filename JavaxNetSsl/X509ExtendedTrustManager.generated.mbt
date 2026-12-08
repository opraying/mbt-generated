///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509ExtendedTrustManager>
/// java: javax.net.ssl.X509ExtendedTrustManager
pub struct X509ExtendedTrustManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for X509ExtendedTrustManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for X509ExtendedTrustManager with fn from_jobject(
  obj,
) {
  X509ExtendedTrustManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for X509ExtendedTrustManager with fn static_class_name() {
  Some(b"javax/net/ssl/X509ExtendedTrustManager")
}

///|
pub impl Eq for X509ExtendedTrustManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for X509ExtendedTrustManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for X509ExtendedTrustManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend X509ExtendedTrustManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend X509ExtendedTrustManager with Eq::{equal, not_equal}

///|
pub extend X509ExtendedTrustManager with Hash::{hash_combine, hash}

///|
pub extend X509ExtendedTrustManager with Show::{output, to_string}

///|
pub impl @debug.Debug for X509ExtendedTrustManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "X509ExtendedTrustManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend X509ExtendedTrustManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsX509ExtendedTrustManager {
  fn as_x509extended_trust_manager(Self) -> X509ExtendedTrustManager
}

///|
pub impl IsX509ExtendedTrustManager for X509ExtendedTrustManager with fn as_x509extended_trust_manager(
  self,
) {
  self
}

///|
pub extend X509ExtendedTrustManager with IsX509ExtendedTrustManager::{
  as_x509extended_trust_manager,
}

///|
pub impl @JavaLang.IsObject for X509ExtendedTrustManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend X509ExtendedTrustManager with @JavaLang.IsObject::{as_object}

///|
pub impl IsTrustManager for X509ExtendedTrustManager with fn as_trust_manager(
  self,
) {
  TrustManager::from_jobject(self.0)
}

///|
pub extend X509ExtendedTrustManager with IsTrustManager::{as_trust_manager}

///|
pub impl IsX509TrustManager for X509ExtendedTrustManager with fn as_x509trust_manager(
  self,
) {
  X509TrustManager::from_jobject(self.0)
}

///|
pub extend X509ExtendedTrustManager with IsX509TrustManager::{
  as_x509trust_manager,
}

///|
let m_x509extended_trust_manager__check_client_trusted_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509ExtendedTrustManager", b"checkClientTrusted", b"([Ljava/security/cert/X509Certificate;Ljava/lang/String;Ljava/net/Socket;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509ExtendedTrustManager#checkClientTrusted(java.security.cert.X509Certificate[],%20java.lang.String,%20java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] X509ExtendedTrustManager::check_client_trusted_socket(
  self : X509ExtendedTrustManager,
  arg0 : @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate],
  arg1 : String,
  arg2 : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_x509extended_trust_manager__check_client_trusted_socket.borrow_args(
    3,
  )
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, arg1)
  let held2 = arg2.as_socket().as_jobject()
  args.set_obj(2, held2)
  m_x509extended_trust_manager__check_client_trusted_socket.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_x509extended_trust_manager__check_client_trusted_socket.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_x509extended_trust_manager__check_client_trusted_ssl_engine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509ExtendedTrustManager", b"checkClientTrusted", b"([Ljava/security/cert/X509Certificate;Ljava/lang/String;Ljavax/net/ssl/SSLEngine;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509ExtendedTrustManager#checkClientTrusted(java.security.cert.X509Certificate[],%20java.lang.String,%20javax.net.ssl.SSLEngine)>
pub fn[T : IsSSLEngine] X509ExtendedTrustManager::check_client_trusted_ssl_engine(
  self : X509ExtendedTrustManager,
  arg0 : @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate],
  arg1 : String,
  arg2 : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_x509extended_trust_manager__check_client_trusted_ssl_engine.borrow_args(
    3,
  )
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, arg1)
  let held2 = arg2.as_ssl_engine().as_jobject()
  args.set_obj(2, held2)
  m_x509extended_trust_manager__check_client_trusted_ssl_engine.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_x509extended_trust_manager__check_client_trusted_ssl_engine.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_x509extended_trust_manager__check_server_trusted_socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509ExtendedTrustManager", b"checkServerTrusted", b"([Ljava/security/cert/X509Certificate;Ljava/lang/String;Ljava/net/Socket;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509ExtendedTrustManager#checkServerTrusted(java.security.cert.X509Certificate[],%20java.lang.String,%20java.net.Socket)>
pub fn[T : @JavaNet.IsSocket] X509ExtendedTrustManager::check_server_trusted_socket(
  self : X509ExtendedTrustManager,
  arg0 : @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate],
  arg1 : String,
  arg2 : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_x509extended_trust_manager__check_server_trusted_socket.borrow_args(
    3,
  )
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, arg1)
  let held2 = arg2.as_socket().as_jobject()
  args.set_obj(2, held2)
  m_x509extended_trust_manager__check_server_trusted_socket.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_x509extended_trust_manager__check_server_trusted_socket.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_x509extended_trust_manager__check_server_trusted_ssl_engine : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509ExtendedTrustManager", b"checkServerTrusted", b"([Ljava/security/cert/X509Certificate;Ljava/lang/String;Ljavax/net/ssl/SSLEngine;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509ExtendedTrustManager#checkServerTrusted(java.security.cert.X509Certificate[],%20java.lang.String,%20javax.net.ssl.SSLEngine)>
pub fn[T : IsSSLEngine] X509ExtendedTrustManager::check_server_trusted_ssl_engine(
  self : X509ExtendedTrustManager,
  arg0 : @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate],
  arg1 : String,
  arg2 : T,
) -> Unit raise @JniRuntime.JniError {
  let args = m_x509extended_trust_manager__check_server_trusted_ssl_engine.borrow_args(
    3,
  )
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, arg1)
  let held2 = arg2.as_ssl_engine().as_jobject()
  args.set_obj(2, held2)
  m_x509extended_trust_manager__check_server_trusted_ssl_engine.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_x509extended_trust_manager__check_server_trusted_ssl_engine.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_x509extended_trust_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509ExtendedTrustManager", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509ExtendedTrustManager#X509ExtendedTrustManager()>
pub fn X509ExtendedTrustManager::new() -> X509ExtendedTrustManager {
  let made = m_x509extended_trust_manager__new.invoke_new_0()
  match made {
    Some(obj) => X509ExtendedTrustManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      X509ExtendedTrustManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] X509ExtendedTrustManager::cast(
  obj : T,
) -> X509ExtendedTrustManager? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509TrustManager#checkClientTrusted(java.security.cert.X509Certificate[],%20java.lang.String)>
pub fn X509ExtendedTrustManager::check_client_trusted(
  self : X509ExtendedTrustManager,
  arg0 : @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate],
  arg1 : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_x509trust_manager().check_client_trusted(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509TrustManager#checkServerTrusted(java.security.cert.X509Certificate[],%20java.lang.String)>
pub fn X509ExtendedTrustManager::check_server_trusted(
  self : X509ExtendedTrustManager,
  arg0 : @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate],
  arg1 : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_x509trust_manager().check_server_trusted(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509TrustManager#getAcceptedIssuers()>
pub fn X509ExtendedTrustManager::accepted_issuers(
  self : X509ExtendedTrustManager,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate]? {
  self.as_x509trust_manager().accepted_issuers()
}
