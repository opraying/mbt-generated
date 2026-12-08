///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/ExtendedSSLSession>
/// java: javax.net.ssl.ExtendedSSLSession
pub struct ExtendedSSLSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ExtendedSSLSession with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ExtendedSSLSession with fn from_jobject(obj) {
  ExtendedSSLSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for ExtendedSSLSession with fn static_class_name() {
  Some(b"javax/net/ssl/ExtendedSSLSession")
}

///|
pub impl Eq for ExtendedSSLSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ExtendedSSLSession with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ExtendedSSLSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ExtendedSSLSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ExtendedSSLSession with Eq::{equal, not_equal}

///|
pub extend ExtendedSSLSession with Hash::{hash_combine, hash}

///|
pub extend ExtendedSSLSession with Show::{output, to_string}

///|
pub impl @debug.Debug for ExtendedSSLSession with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ExtendedSSLSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ExtendedSSLSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsExtendedSSLSession {
  fn as_extended_ssl_session(Self) -> ExtendedSSLSession
}

///|
pub impl IsExtendedSSLSession for ExtendedSSLSession with fn as_extended_ssl_session(
  self,
) {
  self
}

///|
pub extend ExtendedSSLSession with IsExtendedSSLSession::{
  as_extended_ssl_session,
}

///|
pub impl @JavaLang.IsObject for ExtendedSSLSession with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ExtendedSSLSession with @JavaLang.IsObject::{as_object}

///|
pub impl IsSSLSession for ExtendedSSLSession with fn as_ssl_session(self) {
  SSLSession::from_jobject(self.0)
}

///|
pub extend ExtendedSSLSession with IsSSLSession::{as_ssl_session}

///|
let m_extended_ssl_session__local_supported_signature_algorithms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/ExtendedSSLSession", b"getLocalSupportedSignatureAlgorithms", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/ExtendedSSLSession#getLocalSupportedSignatureAlgorithms()>
pub fn ExtendedSSLSession::local_supported_signature_algorithms(
  self : ExtendedSSLSession,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_extended_ssl_session__local_supported_signature_algorithms.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_extended_ssl_session__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/ExtendedSSLSession", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/ExtendedSSLSession#ExtendedSSLSession()>
pub fn ExtendedSSLSession::new() -> ExtendedSSLSession {
  let made = m_extended_ssl_session__new.invoke_new_0()
  match made {
    Some(obj) => ExtendedSSLSession::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ExtendedSSLSession::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_extended_ssl_session__peer_supported_signature_algorithms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/ExtendedSSLSession", b"getPeerSupportedSignatureAlgorithms", b"()[Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/ExtendedSSLSession#getPeerSupportedSignatureAlgorithms()>
pub fn ExtendedSSLSession::peer_supported_signature_algorithms(
  self : ExtendedSSLSession,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_extended_ssl_session__peer_supported_signature_algorithms.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_extended_ssl_session__requested_server_names : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/ExtendedSSLSession", b"getRequestedServerNames", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljavax/net/ssl/SNIServerName;>;
/// Docs: <https://developer.android.com/reference/javax/net/ssl/ExtendedSSLSession#getRequestedServerNames()>
pub fn ExtendedSSLSession::requested_server_names(
  self : ExtendedSSLSession,
) -> @JavaUtil.List[SNIServerName]? {
  let value = m_extended_ssl_session__requested_server_names.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ExtendedSSLSession::cast(
  obj : T,
) -> ExtendedSSLSession? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getId()>
pub fn ExtendedSSLSession::id(
  self : ExtendedSSLSession,
) -> @JniRuntime.JByteArray? {
  self.as_ssl_session().id()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getSessionContext()>
pub fn ExtendedSSLSession::session_context(
  self : ExtendedSSLSession,
) -> SSLSessionContext? {
  self.as_ssl_session().session_context()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getCreationTime()>
pub fn ExtendedSSLSession::creation_time(self : ExtendedSSLSession) -> Int64 {
  self.as_ssl_session().creation_time()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getLastAccessedTime()>
pub fn ExtendedSSLSession::last_accessed_time(
  self : ExtendedSSLSession,
) -> Int64 {
  self.as_ssl_session().last_accessed_time()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#invalidate()>
pub fn ExtendedSSLSession::invalidate(self : ExtendedSSLSession) -> Unit {
  self.as_ssl_session().invalidate()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#isValid()>
pub fn ExtendedSSLSession::is_valid(self : ExtendedSSLSession) -> Bool {
  self.as_ssl_session().is_valid()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#putValue(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ExtendedSSLSession::put_value(
  self : ExtendedSSLSession,
  arg0 : String,
  arg1 : T,
) -> Unit {
  self.as_ssl_session().put_value(arg0, arg1)
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getValue(java.lang.String)>
pub fn ExtendedSSLSession::get_value(
  self : ExtendedSSLSession,
  arg0 : String,
) -> @JavaLang.Object? {
  self.as_ssl_session().get_value(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#removeValue(java.lang.String)>
pub fn ExtendedSSLSession::remove_value(
  self : ExtendedSSLSession,
  arg0 : String,
) -> Unit {
  self.as_ssl_session().remove_value(arg0)
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getValueNames()>
pub fn ExtendedSSLSession::value_names(
  self : ExtendedSSLSession,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_ssl_session().value_names()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getPeerCertificates()>
pub fn ExtendedSSLSession::peer_certificates(
  self : ExtendedSSLSession,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? raise @JniRuntime.JniError {
  self.as_ssl_session().peer_certificates()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getLocalCertificates()>
pub fn ExtendedSSLSession::local_certificates(
  self : ExtendedSSLSession,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? {
  self.as_ssl_session().local_certificates()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getPeerCertificateChain()>
pub fn ExtendedSSLSession::peer_certificate_chain(
  self : ExtendedSSLSession,
) -> @JniRuntime.JObjectArray[@JavaxSecurityCert.X509Certificate]? raise @JniRuntime.JniError {
  self.as_ssl_session().peer_certificate_chain()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getPeerPrincipal()>
pub fn ExtendedSSLSession::peer_principal(
  self : ExtendedSSLSession,
) -> @JavaSecurity.Principal? raise @JniRuntime.JniError {
  self.as_ssl_session().peer_principal()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getLocalPrincipal()>
pub fn ExtendedSSLSession::local_principal(
  self : ExtendedSSLSession,
) -> @JavaSecurity.Principal? {
  self.as_ssl_session().local_principal()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getCipherSuite()>
pub fn ExtendedSSLSession::cipher_suite(self : ExtendedSSLSession) -> String? {
  self.as_ssl_session().cipher_suite()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getProtocol()>
pub fn ExtendedSSLSession::protocol(self : ExtendedSSLSession) -> String? {
  self.as_ssl_session().protocol()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getPeerHost()>
pub fn ExtendedSSLSession::peer_host(self : ExtendedSSLSession) -> String? {
  self.as_ssl_session().peer_host()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getPeerPort()>
pub fn ExtendedSSLSession::peer_port(self : ExtendedSSLSession) -> Int32 {
  self.as_ssl_session().peer_port()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getPacketBufferSize()>
pub fn ExtendedSSLSession::packet_buffer_size(
  self : ExtendedSSLSession,
) -> Int32 {
  self.as_ssl_session().packet_buffer_size()
}

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSession#getApplicationBufferSize()>
pub fn ExtendedSSLSession::application_buffer_size(
  self : ExtendedSSLSession,
) -> Int32 {
  self.as_ssl_session().application_buffer_size()
}
