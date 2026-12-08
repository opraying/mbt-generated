///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HandshakeCompletedEvent>
/// java: javax.net.ssl.HandshakeCompletedEvent
pub struct HandshakeCompletedEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HandshakeCompletedEvent with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HandshakeCompletedEvent with fn from_jobject(
  obj,
) {
  HandshakeCompletedEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for HandshakeCompletedEvent with fn static_class_name() {
  Some(b"javax/net/ssl/HandshakeCompletedEvent")
}

///|
pub impl Eq for HandshakeCompletedEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HandshakeCompletedEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HandshakeCompletedEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HandshakeCompletedEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HandshakeCompletedEvent with Eq::{equal, not_equal}

///|
pub extend HandshakeCompletedEvent with Hash::{hash_combine, hash}

///|
pub extend HandshakeCompletedEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for HandshakeCompletedEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HandshakeCompletedEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HandshakeCompletedEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsHandshakeCompletedEvent {
  fn as_handshake_completed_event(Self) -> HandshakeCompletedEvent
}

///|
pub impl IsHandshakeCompletedEvent for HandshakeCompletedEvent with fn as_handshake_completed_event(
  self,
) {
  self
}

///|
pub extend HandshakeCompletedEvent with IsHandshakeCompletedEvent::{
  as_handshake_completed_event,
}

///|
pub impl @JavaIo.IsSerializable for HandshakeCompletedEvent with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend HandshakeCompletedEvent with @JavaIo.IsSerializable::{
  as_serializable,
}

///|
pub impl @JavaLang.IsObject for HandshakeCompletedEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HandshakeCompletedEvent with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtil.IsEventObject for HandshakeCompletedEvent with fn as_event_object(
  self,
) {
  @JavaUtil.EventObject::from_jobject(self.0)
}

///|
pub extend HandshakeCompletedEvent with @JavaUtil.IsEventObject::{
  as_event_object,
}

///|
let m_handshake_completed_event__cipher_suite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HandshakeCompletedEvent", b"getCipherSuite", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HandshakeCompletedEvent#getCipherSuite()>
pub fn HandshakeCompletedEvent::cipher_suite(
  self : HandshakeCompletedEvent,
) -> String? {
  let value = m_handshake_completed_event__cipher_suite.invoke_string_0(self.0)
  value
}

///|
let m_handshake_completed_event__local_certificates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HandshakeCompletedEvent", b"getLocalCertificates", b"()[Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HandshakeCompletedEvent#getLocalCertificates()>
pub fn HandshakeCompletedEvent::local_certificates(
  self : HandshakeCompletedEvent,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? {
  let value = m_handshake_completed_event__local_certificates.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_handshake_completed_event__local_principal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HandshakeCompletedEvent", b"getLocalPrincipal", b"()Ljava/security/Principal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HandshakeCompletedEvent#getLocalPrincipal()>
pub fn HandshakeCompletedEvent::local_principal(
  self : HandshakeCompletedEvent,
) -> @JavaSecurity.Principal? {
  let value = m_handshake_completed_event__local_principal.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Principal::from_jobject(obj))
  }
}

///|
let m_handshake_completed_event__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HandshakeCompletedEvent", b"<init>", b"(Ljavax/net/ssl/SSLSocket;Ljavax/net/ssl/SSLSession;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HandshakeCompletedEvent#HandshakeCompletedEvent(javax.net.ssl.SSLSocket,%20javax.net.ssl.SSLSession)>
pub fn[T0 : IsSSLSocket, T1 : IsSSLSession] HandshakeCompletedEvent::new(
  sock : T0,
  s : T1,
) -> HandshakeCompletedEvent {
  let args = m_handshake_completed_event__new.borrow_args(2)
  let held0 = sock.as_ssl_socket().as_jobject()
  args.set_obj(0, held0)
  let held1 = s.as_ssl_session().as_jobject()
  args.set_obj(1, held1)
  let made = m_handshake_completed_event__new.invoke_new(args)
  m_handshake_completed_event__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => HandshakeCompletedEvent::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HandshakeCompletedEvent::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_handshake_completed_event__peer_certificate_chain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HandshakeCompletedEvent", b"getPeerCertificateChain", b"()[Ljavax/security/cert/X509Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HandshakeCompletedEvent#getPeerCertificateChain()>
pub fn HandshakeCompletedEvent::peer_certificate_chain(
  self : HandshakeCompletedEvent,
) -> @JniRuntime.JObjectArray[@JavaxSecurityCert.X509Certificate]? raise @JniRuntime.JniError {
  let value = m_handshake_completed_event__peer_certificate_chain.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_handshake_completed_event__peer_certificates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HandshakeCompletedEvent", b"getPeerCertificates", b"()[Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HandshakeCompletedEvent#getPeerCertificates()>
pub fn HandshakeCompletedEvent::peer_certificates(
  self : HandshakeCompletedEvent,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? raise @JniRuntime.JniError {
  let value = m_handshake_completed_event__peer_certificates.invoke_obj_0(
    self.0,
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_handshake_completed_event__peer_principal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HandshakeCompletedEvent", b"getPeerPrincipal", b"()Ljava/security/Principal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HandshakeCompletedEvent#getPeerPrincipal()>
pub fn HandshakeCompletedEvent::peer_principal(
  self : HandshakeCompletedEvent,
) -> @JavaSecurity.Principal? raise @JniRuntime.JniError {
  let value = m_handshake_completed_event__peer_principal.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Principal::from_jobject(obj))
  }
}

///|
let m_handshake_completed_event__session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HandshakeCompletedEvent", b"getSession", b"()Ljavax/net/ssl/SSLSession;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HandshakeCompletedEvent#getSession()>
pub fn HandshakeCompletedEvent::session(
  self : HandshakeCompletedEvent,
) -> SSLSession? {
  let value = m_handshake_completed_event__session.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSession::from_jobject(obj))
  }
}

///|
let m_handshake_completed_event__socket : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HandshakeCompletedEvent", b"getSocket", b"()Ljavax/net/ssl/SSLSocket;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HandshakeCompletedEvent#getSocket()>
pub fn HandshakeCompletedEvent::socket(
  self : HandshakeCompletedEvent,
) -> SSLSocket? {
  let value = m_handshake_completed_event__socket.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSocket::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] HandshakeCompletedEvent::cast(
  obj : T,
) -> HandshakeCompletedEvent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// The object on which the Event initially occurred.
/// Docs: <https://developer.android.com/reference/java/util/EventObject#getSource()>
pub fn HandshakeCompletedEvent::source(
  self : HandshakeCompletedEvent,
) -> @JavaLang.Object? {
  self.as_event_object().source()
}

///|
/// Returns a String representation of this EventObject.
/// Docs: <https://developer.android.com/reference/java/util/EventObject#toString()>
pub fn HandshakeCompletedEvent::to_string_(
  self : HandshakeCompletedEvent,
) -> String? {
  self.as_event_object().to_string_()
}
