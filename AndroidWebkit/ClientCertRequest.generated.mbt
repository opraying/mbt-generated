///|
/// ClientCertRequest: The user receives an instance of this class as a parameter of `WebViewClient#onReceivedClientCertRequest`.
/// Docs: <https://developer.android.com/reference/android/webkit/ClientCertRequest>
/// java: android.webkit.ClientCertRequest
pub struct ClientCertRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ClientCertRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ClientCertRequest with fn from_jobject(obj) {
  ClientCertRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for ClientCertRequest with fn static_class_name() {
  Some(b"android/webkit/ClientCertRequest")
}

///|
pub impl Eq for ClientCertRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ClientCertRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ClientCertRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ClientCertRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ClientCertRequest with Eq::{equal, not_equal}

///|
pub extend ClientCertRequest with Hash::{hash_combine, hash}

///|
pub extend ClientCertRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for ClientCertRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ClientCertRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ClientCertRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsClientCertRequest {
  fn as_client_cert_request(Self) -> ClientCertRequest
}

///|
pub impl IsClientCertRequest for ClientCertRequest with fn as_client_cert_request(
  self,
) {
  self
}

///|
pub extend ClientCertRequest with IsClientCertRequest::{as_client_cert_request}

///|
pub impl @JavaLang.IsObject for ClientCertRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ClientCertRequest with @JavaLang.IsObject::{as_object}

///|
let m_client_cert_request__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ClientCertRequest", b"cancel", b"()V", false,
)

///|
/// Cancel this request.
/// Docs: <https://developer.android.com/reference/android/webkit/ClientCertRequest#cancel()>
pub fn ClientCertRequest::cancel(self : ClientCertRequest) -> Unit {
  m_client_cert_request__cancel.invoke_void_0(self.0)
}

///|
let m_client_cert_request__host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ClientCertRequest", b"getHost", b"()Ljava/lang/String;", false,
)

///|
/// Returns the host name of the server requesting the certificate.
/// Docs: <https://developer.android.com/reference/android/webkit/ClientCertRequest#getHost()>
pub fn ClientCertRequest::host(self : ClientCertRequest) -> String? {
  let value = m_client_cert_request__host.invoke_string_0(self.0)
  value
}

///|
let m_client_cert_request__ignore : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ClientCertRequest", b"ignore", b"()V", false,
)

///|
/// Ignore the request for now.
/// Docs: <https://developer.android.com/reference/android/webkit/ClientCertRequest#ignore()>
pub fn ClientCertRequest::ignore(self : ClientCertRequest) -> Unit {
  m_client_cert_request__ignore.invoke_void_0(self.0)
}

///|
let m_client_cert_request__key_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ClientCertRequest", b"getKeyTypes", b"()[Ljava/lang/String;",
  false,
)

///|
/// Returns the acceptable types of asymmetric keys.
/// Docs: <https://developer.android.com/reference/android/webkit/ClientCertRequest#getKeyTypes()>
pub fn ClientCertRequest::key_types(
  self : ClientCertRequest,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_client_cert_request__key_types.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_client_cert_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ClientCertRequest", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/ClientCertRequest#ClientCertRequest()>
pub fn ClientCertRequest::new() -> ClientCertRequest {
  let made = m_client_cert_request__new.invoke_new_0()
  match made {
    Some(obj) => ClientCertRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ClientCertRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_client_cert_request__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ClientCertRequest", b"getPort", b"()I", false,
)

///|
/// Returns the port number of the server requesting the certificate.
/// Docs: <https://developer.android.com/reference/android/webkit/ClientCertRequest#getPort()>
pub fn ClientCertRequest::port(self : ClientCertRequest) -> Int32 {
  let value = m_client_cert_request__port.invoke_i32_0(self.0)
  value
}

///|
let m_client_cert_request__principals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ClientCertRequest", b"getPrincipals", b"()[Ljava/security/Principal;",
  false,
)

///|
/// Returns the acceptable certificate issuers for the certificate matching the private key.
/// Docs: <https://developer.android.com/reference/android/webkit/ClientCertRequest#getPrincipals()>
pub fn ClientCertRequest::principals(
  self : ClientCertRequest,
) -> @JniRuntime.JObjectArray[@JavaSecurity.Principal]? {
  let value = m_client_cert_request__principals.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_client_cert_request__proceed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/ClientCertRequest", b"proceed", b"(Ljava/security/PrivateKey;[Ljava/security/cert/X509Certificate;)V",
  false,
)

///|
/// Proceed with the specified private key and client certificate chain.
/// Docs: <https://developer.android.com/reference/android/webkit/ClientCertRequest#proceed(java.security.PrivateKey,%20java.security.cert.X509Certificate[])>
pub fn[T : @JavaSecurity.IsPrivateKey] ClientCertRequest::proceed(
  self : ClientCertRequest,
  private_key : T,
  chain : @JniRuntime.JObjectArray[@JavaSecurityCert.X509Certificate],
) -> Unit {
  m_client_cert_request__proceed.invoke_void_obj_obj(
    self.0,
    private_key.as_private_key().as_jobject(),
    chain.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ClientCertRequest::cast(
  obj : T,
) -> ClientCertRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
