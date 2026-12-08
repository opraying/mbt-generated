///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509TrustManager>
/// java: javax.net.ssl.X509TrustManager
pub struct X509TrustManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for X509TrustManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for X509TrustManager with fn from_jobject(obj) {
  X509TrustManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for X509TrustManager with fn static_class_name() {
  Some(b"javax/net/ssl/X509TrustManager")
}

///|
pub impl Eq for X509TrustManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for X509TrustManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for X509TrustManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend X509TrustManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend X509TrustManager with Eq::{equal, not_equal}

///|
pub extend X509TrustManager with Hash::{hash_combine, hash}

///|
pub extend X509TrustManager with Show::{output, to_string}

///|
pub impl @debug.Debug for X509TrustManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "X509TrustManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend X509TrustManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsX509TrustManager {
  fn as_x509trust_manager(Self) -> X509TrustManager
}

///|
pub impl IsX509TrustManager for X509TrustManager with fn as_x509trust_manager(
  self,
) {
  self
}

///|
pub extend X509TrustManager with IsX509TrustManager::{as_x509trust_manager}

///|
pub impl @JavaLang.IsObject for X509TrustManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend X509TrustManager with @JavaLang.IsObject::{as_object}

///|
pub impl IsTrustManager for X509TrustManager with fn as_trust_manager(self) {
  TrustManager::from_jobject(self.0)
}

///|
pub extend X509TrustManager with IsTrustManager::{as_trust_manager}

///|
let m_x509trust_manager__accepted_issuers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509TrustManager", b"getAcceptedIssuers", b"()[Ljava/security/cert/X509Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509TrustManager#getAcceptedIssuers()>
pub fn X509TrustManager::accepted_issuers(
  self : X509TrustManager,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate]? {
  let value = m_x509trust_manager__accepted_issuers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_x509trust_manager__check_client_trusted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509TrustManager", b"checkClientTrusted", b"([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509TrustManager#checkClientTrusted(java.security.cert.X509Certificate[],%20java.lang.String)>
pub fn X509TrustManager::check_client_trusted(
  self : X509TrustManager,
  arg0 : @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate],
  arg1 : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_x509trust_manager__check_client_trusted.borrow_args(2)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, arg1)
  m_x509trust_manager__check_client_trusted.invoke_void(self.0, args)
  args.drop_locals()
  m_x509trust_manager__check_client_trusted.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_x509trust_manager__check_server_trusted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/X509TrustManager", b"checkServerTrusted", b"([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/X509TrustManager#checkServerTrusted(java.security.cert.X509Certificate[],%20java.lang.String)>
pub fn X509TrustManager::check_server_trusted(
  self : X509TrustManager,
  arg0 : @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate],
  arg1 : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_x509trust_manager__check_server_trusted.borrow_args(2)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, arg1)
  m_x509trust_manager__check_server_trusted.invoke_void(self.0, args)
  args.drop_locals()
  m_x509trust_manager__check_server_trusted.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] X509TrustManager::cast(
  obj : T,
) -> X509TrustManager? {
  @JniRuntime.cast(obj.as_jobject())
}
