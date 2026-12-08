///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession>
/// java: javax.net.ssl.SSLSession
pub struct SSLSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLSession with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLSession with fn from_jobject(obj) {
  SSLSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLSession with fn static_class_name() {
  Some(b"javax/net/ssl/SSLSession")
}

///|
pub impl Eq for SSLSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLSession with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLSession with Eq::{equal, not_equal}

///|
pub extend SSLSession with Hash::{hash_combine, hash}

///|
pub extend SSLSession with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLSession with fn to_repr(self) {
  @debug.Repr::opaque_("SSLSession", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SSLSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLSession {
  fn as_ssl_session(Self) -> SSLSession
}

///|
pub impl IsSSLSession for SSLSession with fn as_ssl_session(self) {
  self
}

///|
pub extend SSLSession with IsSSLSession::{as_ssl_session}

///|
pub impl @JavaLang.IsObject for SSLSession with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLSession with @JavaLang.IsObject::{as_object}

///|
let m_ssl_session__application_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getApplicationBufferSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getApplicationBufferSize()>
pub fn SSLSession::application_buffer_size(self : SSLSession) -> Int32 {
  let value = m_ssl_session__application_buffer_size.invoke_i32_0(self.0)
  value
}

///|
let m_ssl_session__cipher_suite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getCipherSuite", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getCipherSuite()>
pub fn SSLSession::cipher_suite(self : SSLSession) -> String? {
  let value = m_ssl_session__cipher_suite.invoke_string_0(self.0)
  value
}

///|
let m_ssl_session__creation_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getCreationTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getCreationTime()>
pub fn SSLSession::creation_time(self : SSLSession) -> Int64 {
  let value = m_ssl_session__creation_time.invoke_i64_0(self.0)
  value
}

///|
let m_ssl_session__get_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getValue", b"(Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getValue(java.lang.String)>
pub fn SSLSession::get_value(
  self : SSLSession,
  arg0 : String,
) -> @JavaLang.Object? {
  let args = m_ssl_session__get_value.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_ssl_session__get_value.invoke_obj(self.0, args)
  args.drop_locals()
  m_ssl_session__get_value.release_args()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_ssl_session__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getId", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getId()>
pub fn SSLSession::id(self : SSLSession) -> @JniRuntime.JByteArray? {
  let value = m_ssl_session__id.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_ssl_session__invalidate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"invalidate", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#invalidate()>
pub fn SSLSession::invalidate(self : SSLSession) -> Unit {
  m_ssl_session__invalidate.invoke_void_0(self.0)
}

///|
let m_ssl_session__is_valid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"isValid", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#isValid()>
pub fn SSLSession::is_valid(self : SSLSession) -> Bool {
  let value = m_ssl_session__is_valid.invoke_bool_0(self.0)
  value
}

///|
let m_ssl_session__last_accessed_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getLastAccessedTime", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getLastAccessedTime()>
pub fn SSLSession::last_accessed_time(self : SSLSession) -> Int64 {
  let value = m_ssl_session__last_accessed_time.invoke_i64_0(self.0)
  value
}

///|
let m_ssl_session__local_certificates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getLocalCertificates", b"()[Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getLocalCertificates()>
pub fn SSLSession::local_certificates(
  self : SSLSession,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? {
  let value = m_ssl_session__local_certificates.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_session__local_principal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getLocalPrincipal", b"()Ljava/security/Principal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getLocalPrincipal()>
pub fn SSLSession::local_principal(
  self : SSLSession,
) -> @JavaSecurity.Principal? {
  let value = m_ssl_session__local_principal.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Principal::from_jobject(obj))
  }
}

///|
let m_ssl_session__packet_buffer_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getPacketBufferSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getPacketBufferSize()>
pub fn SSLSession::packet_buffer_size(self : SSLSession) -> Int32 {
  let value = m_ssl_session__packet_buffer_size.invoke_i32_0(self.0)
  value
}

///|
let m_ssl_session__peer_certificate_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getPeerCertificateChain", b"()[Ljavax/security/cert/X509Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getPeerCertificateChain()>
pub fn SSLSession::peer_certificate_chain(
  self : SSLSession,
) -> @JniRuntime.JObjectArray[@JavaxSecurityCert.X509Certificate]? raise @JniRuntime.JniError {
  let value = m_ssl_session__peer_certificate_chain.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_session__peer_certificates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getPeerCertificates", b"()[Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getPeerCertificates()>
pub fn SSLSession::peer_certificates(
  self : SSLSession,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? raise @JniRuntime.JniError {
  let value = m_ssl_session__peer_certificates.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_ssl_session__peer_host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getPeerHost", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getPeerHost()>
pub fn SSLSession::peer_host(self : SSLSession) -> String? {
  let value = m_ssl_session__peer_host.invoke_string_0(self.0)
  value
}

///|
let m_ssl_session__peer_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getPeerPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getPeerPort()>
pub fn SSLSession::peer_port(self : SSLSession) -> Int32 {
  let value = m_ssl_session__peer_port.invoke_i32_0(self.0)
  value
}

///|
let m_ssl_session__peer_principal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getPeerPrincipal", b"()Ljava/security/Principal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getPeerPrincipal()>
pub fn SSLSession::peer_principal(
  self : SSLSession,
) -> @JavaSecurity.Principal? raise @JniRuntime.JniError {
  let value = m_ssl_session__peer_principal.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Principal::from_jobject(obj))
  }
}

///|
let m_ssl_session__protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getProtocol", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getProtocol()>
pub fn SSLSession::protocol(self : SSLSession) -> String? {
  let value = m_ssl_session__protocol.invoke_string_0(self.0)
  value
}

///|
let m_ssl_session__put_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"putValue", b"(Ljava/lang/String;Ljava/lang/Object;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#putValue(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] SSLSession::put_value(
  self : SSLSession,
  arg0 : String,
  arg1 : T,
) -> Unit {
  let args = m_ssl_session__put_value.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_object().as_jobject()
  args.set_obj(1, held1)
  m_ssl_session__put_value.invoke_void(self.0, args)
  args.drop_locals()
  m_ssl_session__put_value.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_ssl_session__remove_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"removeValue", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#removeValue(java.lang.String)>
pub fn SSLSession::remove_value(self : SSLSession, arg0 : String) -> Unit {
  let args = m_ssl_session__remove_value.borrow_args(1)
  args.set_string(0, arg0)
  m_ssl_session__remove_value.invoke_void(self.0, args)
  args.drop_locals()
  m_ssl_session__remove_value.release_args()
}

///|
let m_ssl_session__session_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getSessionContext", b"()Ljavax/net/ssl/SSLSessionContext;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getSessionContext()>
pub fn SSLSession::session_context(self : SSLSession) -> SSLSessionContext? {
  let value = m_ssl_session__session_context.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSessionContext::from_jobject(obj))
  }
}

///|
let m_ssl_session__value_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSession", b"getValueNames", b"()[Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getValueNames()>
pub fn SSLSession::value_names(
  self : SSLSession,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_ssl_session__value_names.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLSession::cast(obj : T) -> SSLSession? {
  @JniRuntime.cast(obj.as_jobject())
}
