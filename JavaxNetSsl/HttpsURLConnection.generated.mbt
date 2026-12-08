///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection>
/// java: javax.net.ssl.HttpsURLConnection
pub struct HttpsURLConnection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HttpsURLConnection with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HttpsURLConnection with fn from_jobject(obj) {
  HttpsURLConnection(obj)
}

///|
pub impl @JniRuntime.JavaObject for HttpsURLConnection with fn static_class_name() {
  Some(b"javax/net/ssl/HttpsURLConnection")
}

///|
pub impl Eq for HttpsURLConnection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HttpsURLConnection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HttpsURLConnection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HttpsURLConnection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HttpsURLConnection with Eq::{equal, not_equal}

///|
pub extend HttpsURLConnection with Hash::{hash_combine, hash}

///|
pub extend HttpsURLConnection with Show::{output, to_string}

///|
pub impl @debug.Debug for HttpsURLConnection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HttpsURLConnection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HttpsURLConnection with @debug.Debug::{to_repr}

///|
pub(open) trait IsHttpsURLConnection {
  fn as_https_url_connection(Self) -> HttpsURLConnection
}

///|
pub impl IsHttpsURLConnection for HttpsURLConnection with fn as_https_url_connection(
  self,
) {
  self
}

///|
pub extend HttpsURLConnection with IsHttpsURLConnection::{
  as_https_url_connection,
}

///|
pub impl @JavaLang.IsObject for HttpsURLConnection with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HttpsURLConnection with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaNet.IsHttpURLConnection for HttpsURLConnection with fn as_http_url_connection(
  self,
) {
  @JavaNet.HttpURLConnection::from_jobject(self.0)
}

///|
pub extend HttpsURLConnection with @JavaNet.IsHttpURLConnection::{
  as_http_url_connection,
}

///|
pub impl @JavaNet.IsURLConnection for HttpsURLConnection with fn as_url_connection(
  self,
) {
  @JavaNet.URLConnection::from_jobject(self.0)
}

///|
pub extend HttpsURLConnection with @JavaNet.IsURLConnection::{as_url_connection}

///|
let f_https_url_connection__hostname_verifier : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"hostnameVerifier", b"Ljavax/net/ssl/HostnameVerifier;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#hostnameVerifier>
pub fn HttpsURLConnection::get_hostname_verifier(
  self : HttpsURLConnection,
) -> HostnameVerifier? {
  match f_https_url_connection__hostname_verifier.get_obj(self.0) {
    None => None
    Some(obj) => Some(HostnameVerifier::from_jobject(obj))
  }
}

///|
pub fn HttpsURLConnection::set_hostname_verifier_field(
  self : HttpsURLConnection,
  value : HostnameVerifier,
) -> Unit {
  f_https_url_connection__hostname_verifier.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_https_url_connection__cipher_suite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"getCipherSuite", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#getCipherSuite()>
pub fn HttpsURLConnection::cipher_suite(self : HttpsURLConnection) -> String? {
  let value = m_https_url_connection__cipher_suite.invoke_string_0(self.0)
  value
}

///|
let m_https_url_connection__default_hostname_verifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"getDefaultHostnameVerifier", b"()Ljavax/net/ssl/HostnameVerifier;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#getDefaultHostnameVerifier()>
pub fn HttpsURLConnection::default_hostname_verifier() -> HostnameVerifier? {
  let value = m_https_url_connection__default_hostname_verifier.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(HostnameVerifier::from_jobject(obj))
  }
}

///|
let m_https_url_connection__default_ssl_socket_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"getDefaultSSLSocketFactory", b"()Ljavax/net/ssl/SSLSocketFactory;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#getDefaultSSLSocketFactory()>
pub fn HttpsURLConnection::default_ssl_socket_factory() -> SSLSocketFactory? {
  let value = m_https_url_connection__default_ssl_socket_factory.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(SSLSocketFactory::from_jobject(obj))
  }
}

///|
let m_https_url_connection__hostname_verifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"getHostnameVerifier", b"()Ljavax/net/ssl/HostnameVerifier;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#getHostnameVerifier()>
pub fn HttpsURLConnection::hostname_verifier(
  self : HttpsURLConnection,
) -> HostnameVerifier? {
  let value = m_https_url_connection__hostname_verifier.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(HostnameVerifier::from_jobject(obj))
  }
}

///|
let m_https_url_connection__local_certificates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"getLocalCertificates", b"()[Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#getLocalCertificates()>
pub fn HttpsURLConnection::local_certificates(
  self : HttpsURLConnection,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? {
  let value = m_https_url_connection__local_certificates.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_https_url_connection__local_principal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"getLocalPrincipal", b"()Ljava/security/Principal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#getLocalPrincipal()>
pub fn HttpsURLConnection::local_principal(
  self : HttpsURLConnection,
) -> @JavaSecurity.Principal? {
  let value = m_https_url_connection__local_principal.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Principal::from_jobject(obj))
  }
}

///|
let m_https_url_connection__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"<init>", b"(Ljava/net/URL;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#HttpsURLConnection(java.net.URL)>
pub fn[T : @JavaNet.IsURL] HttpsURLConnection::new(
  url : T,
) -> HttpsURLConnection {
  let made = m_https_url_connection__new.invoke_new_obj(
    url.as_url().as_jobject(),
  )
  match made {
    Some(obj) => HttpsURLConnection::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HttpsURLConnection::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_https_url_connection__peer_principal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"getPeerPrincipal", b"()Ljava/security/Principal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#getPeerPrincipal()>
pub fn HttpsURLConnection::peer_principal(
  self : HttpsURLConnection,
) -> @JavaSecurity.Principal? raise @JniRuntime.JniError {
  let value = m_https_url_connection__peer_principal.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Principal::from_jobject(obj))
  }
}

///|
let m_https_url_connection__server_certificates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"getServerCertificates", b"()[Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#getServerCertificates()>
pub fn HttpsURLConnection::server_certificates(
  self : HttpsURLConnection,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? raise @JniRuntime.JniError {
  let value = m_https_url_connection__server_certificates.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_https_url_connection__set_default_hostname_verifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"setDefaultHostnameVerifier", b"(Ljavax/net/ssl/HostnameVerifier;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#setDefaultHostnameVerifier(javax.net.ssl.HostnameVerifier)>
pub fn[T : IsHostnameVerifier] HttpsURLConnection::set_default_hostname_verifier(
  v : T,
) -> Unit {
  m_https_url_connection__set_default_hostname_verifier.invoke_static_void_obj(
    v.as_hostname_verifier().as_jobject(),
  )
}

///|
let m_https_url_connection__set_default_ssl_socket_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"setDefaultSSLSocketFactory", b"(Ljavax/net/ssl/SSLSocketFactory;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#setDefaultSSLSocketFactory(javax.net.ssl.SSLSocketFactory)>
pub fn[T : IsSSLSocketFactory] HttpsURLConnection::set_default_ssl_socket_factory(
  sf : T,
) -> Unit {
  m_https_url_connection__set_default_ssl_socket_factory.invoke_static_void_obj(
    sf.as_ssl_socket_factory().as_jobject(),
  )
}

///|
let m_https_url_connection__set_hostname_verifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"setHostnameVerifier", b"(Ljavax/net/ssl/HostnameVerifier;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#setHostnameVerifier(javax.net.ssl.HostnameVerifier)>
pub fn[T : IsHostnameVerifier] HttpsURLConnection::set_hostname_verifier(
  self : HttpsURLConnection,
  v : T,
) -> Unit {
  m_https_url_connection__set_hostname_verifier.invoke_void_obj(
    self.0,
    v.as_hostname_verifier().as_jobject(),
  )
}

///|
let m_https_url_connection__set_ssl_socket_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"setSSLSocketFactory", b"(Ljavax/net/ssl/SSLSocketFactory;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#setSSLSocketFactory(javax.net.ssl.SSLSocketFactory)>
pub fn[T : IsSSLSocketFactory] HttpsURLConnection::set_ssl_socket_factory(
  self : HttpsURLConnection,
  sf : T,
) -> Unit {
  m_https_url_connection__set_ssl_socket_factory.invoke_void_obj(
    self.0,
    sf.as_ssl_socket_factory().as_jobject(),
  )
}

///|
let m_https_url_connection__ssl_socket_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HttpsURLConnection", b"getSSLSocketFactory", b"()Ljavax/net/ssl/SSLSocketFactory;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HttpsURLConnection#getSSLSocketFactory()>
pub fn HttpsURLConnection::ssl_socket_factory(
  self : HttpsURLConnection,
) -> SSLSocketFactory? {
  let value = m_https_url_connection__ssl_socket_factory.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(SSLSocketFactory::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] HttpsURLConnection::cast(
  obj : T,
) -> HttpsURLConnection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getHeaderFieldKey(int)>
pub fn HttpsURLConnection::get_header_field_key(
  self : HttpsURLConnection,
  n : Int32,
) -> String? {
  self.as_http_url_connection().get_header_field_key(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#setFixedLengthStreamingMode(int)>
pub fn HttpsURLConnection::set_fixed_length_streaming_mode(
  self : HttpsURLConnection,
  content_length : Int32,
) -> Unit {
  self.as_http_url_connection().set_fixed_length_streaming_mode(content_length)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#setFixedLengthStreamingMode(long)>
pub fn HttpsURLConnection::set_fixed_length_streaming_mode_long(
  self : HttpsURLConnection,
  content_length : Int64,
) -> Unit {
  self
  .as_http_url_connection()
  .set_fixed_length_streaming_mode_long(content_length)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#setChunkedStreamingMode(int)>
pub fn HttpsURLConnection::set_chunked_streaming_mode(
  self : HttpsURLConnection,
  chunklen : Int32,
) -> Unit {
  self.as_http_url_connection().set_chunked_streaming_mode(chunklen)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getHeaderField(int)>
pub fn HttpsURLConnection::get_header_field_int(
  self : HttpsURLConnection,
  n : Int32,
) -> String? {
  self.as_http_url_connection().get_header_field_int(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#setInstanceFollowRedirects(boolean)>
pub fn HttpsURLConnection::set_instance_follow_redirects(
  self : HttpsURLConnection,
  follow_redirects : Bool,
) -> Unit {
  self.as_http_url_connection().set_instance_follow_redirects(follow_redirects)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getInstanceFollowRedirects()>
pub fn HttpsURLConnection::instance_follow_redirects(
  self : HttpsURLConnection,
) -> Bool {
  self.as_http_url_connection().instance_follow_redirects()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#setRequestMethod(java.lang.String)>
pub fn HttpsURLConnection::set_request_method(
  self : HttpsURLConnection,
  method_ : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_http_url_connection().set_request_method(method_)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getRequestMethod()>
pub fn HttpsURLConnection::request_method(self : HttpsURLConnection) -> String? {
  self.as_http_url_connection().request_method()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getResponseCode()>
pub fn HttpsURLConnection::response_code(
  self : HttpsURLConnection,
) -> Int32 raise @JniRuntime.JniError {
  self.as_http_url_connection().response_code()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getResponseMessage()>
pub fn HttpsURLConnection::response_message(
  self : HttpsURLConnection,
) -> String? raise @JniRuntime.JniError {
  self.as_http_url_connection().response_message()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getHeaderFieldDate(java.lang.String,%20long)>
pub fn HttpsURLConnection::get_header_field_date(
  self : HttpsURLConnection,
  name : String,
  default_ : Int64,
) -> Int64 {
  self.as_http_url_connection().get_header_field_date(name, default_)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#disconnect()>
pub fn HttpsURLConnection::disconnect(self : HttpsURLConnection) -> Unit {
  self.as_http_url_connection().disconnect()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#usingProxy()>
pub fn HttpsURLConnection::using_proxy(self : HttpsURLConnection) -> Bool {
  self.as_http_url_connection().using_proxy()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getPermission()>
pub fn HttpsURLConnection::permission(
  self : HttpsURLConnection,
) -> @JavaSecurity.Permission? raise @JniRuntime.JniError {
  self.as_http_url_connection().permission()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getErrorStream()>
pub fn HttpsURLConnection::error_stream(
  self : HttpsURLConnection,
) -> @JavaIo.InputStream? {
  self.as_http_url_connection().error_stream()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#connect()>
pub fn HttpsURLConnection::connect(
  self : HttpsURLConnection,
) -> Unit raise @JniRuntime.JniError {
  self.as_url_connection().connect()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setConnectTimeout(int)>
pub fn HttpsURLConnection::set_connect_timeout(
  self : HttpsURLConnection,
  timeout : Int32,
) -> Unit {
  self.as_url_connection().set_connect_timeout(timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getConnectTimeout()>
pub fn HttpsURLConnection::connect_timeout(self : HttpsURLConnection) -> Int32 {
  self.as_url_connection().connect_timeout()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setReadTimeout(int)>
pub fn HttpsURLConnection::set_read_timeout(
  self : HttpsURLConnection,
  timeout : Int32,
) -> Unit {
  self.as_url_connection().set_read_timeout(timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getReadTimeout()>
pub fn HttpsURLConnection::read_timeout(self : HttpsURLConnection) -> Int32 {
  self.as_url_connection().read_timeout()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getURL()>
pub fn HttpsURLConnection::url(self : HttpsURLConnection) -> @JavaNet.URL? {
  self.as_url_connection().url()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentLength()>
pub fn HttpsURLConnection::content_length(self : HttpsURLConnection) -> Int32 {
  self.as_url_connection().content_length()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentLengthLong()>
pub fn HttpsURLConnection::content_length_long(
  self : HttpsURLConnection,
) -> Int64 {
  self.as_url_connection().content_length_long()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentType()>
pub fn HttpsURLConnection::content_type(self : HttpsURLConnection) -> String? {
  self.as_url_connection().content_type()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentEncoding()>
pub fn HttpsURLConnection::content_encoding(
  self : HttpsURLConnection,
) -> String? {
  self.as_url_connection().content_encoding()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getExpiration()>
pub fn HttpsURLConnection::expiration(self : HttpsURLConnection) -> Int64 {
  self.as_url_connection().expiration()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDate()>
pub fn HttpsURLConnection::date(self : HttpsURLConnection) -> Int64 {
  self.as_url_connection().date()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getLastModified()>
pub fn HttpsURLConnection::last_modified(self : HttpsURLConnection) -> Int64 {
  self.as_url_connection().last_modified()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderField(java.lang.String)>
pub fn HttpsURLConnection::get_header_field(
  self : HttpsURLConnection,
  name : String,
) -> String? {
  self.as_url_connection().get_header_field(name)
}

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFields()>
pub fn HttpsURLConnection::header_fields(
  self : HttpsURLConnection,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaUtil.List[@JavaLang.JString]]? {
  self.as_url_connection().header_fields()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFieldInt(java.lang.String,%20int)>
pub fn HttpsURLConnection::get_header_field_int_int(
  self : HttpsURLConnection,
  name : String,
  default_ : Int32,
) -> Int32 {
  self.as_url_connection().get_header_field_int_int(name, default_)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFieldLong(java.lang.String,%20long)>
pub fn HttpsURLConnection::get_header_field_long(
  self : HttpsURLConnection,
  name : String,
  default_ : Int64,
) -> Int64 {
  self.as_url_connection().get_header_field_long(name, default_)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContent()>
pub fn HttpsURLConnection::content(
  self : HttpsURLConnection,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  self.as_url_connection().content()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContent(java.lang.Class[])>
pub fn HttpsURLConnection::get_content(
  self : HttpsURLConnection,
  classes : @JniRuntime.JObjectArray[@JavaLang.Class[@JniRuntime.JObject]],
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  self.as_url_connection().get_content(classes)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getInputStream()>
pub fn HttpsURLConnection::input_stream(
  self : HttpsURLConnection,
) -> @JavaIo.InputStream raise @JniRuntime.JniError {
  self.as_url_connection().input_stream()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getOutputStream()>
pub fn HttpsURLConnection::output_stream(
  self : HttpsURLConnection,
) -> @JavaIo.OutputStream raise @JniRuntime.JniError {
  self.as_url_connection().output_stream()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#toString()>
pub fn HttpsURLConnection::to_string_(self : HttpsURLConnection) -> String? {
  self.as_url_connection().to_string_()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDoInput(boolean)>
pub fn HttpsURLConnection::set_do_input(
  self : HttpsURLConnection,
  doinput : Bool,
) -> Unit {
  self.as_url_connection().set_do_input(doinput)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDoInput()>
pub fn HttpsURLConnection::do_input(self : HttpsURLConnection) -> Bool {
  self.as_url_connection().do_input()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDoOutput(boolean)>
pub fn HttpsURLConnection::set_do_output(
  self : HttpsURLConnection,
  dooutput : Bool,
) -> Unit {
  self.as_url_connection().set_do_output(dooutput)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDoOutput()>
pub fn HttpsURLConnection::do_output(self : HttpsURLConnection) -> Bool {
  self.as_url_connection().do_output()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setAllowUserInteraction(boolean)>
pub fn HttpsURLConnection::set_allow_user_interaction(
  self : HttpsURLConnection,
  allowuserinteraction : Bool,
) -> Unit {
  self.as_url_connection().set_allow_user_interaction(allowuserinteraction)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getAllowUserInteraction()>
pub fn HttpsURLConnection::allow_user_interaction(
  self : HttpsURLConnection,
) -> Bool {
  self.as_url_connection().allow_user_interaction()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setUseCaches(boolean)>
pub fn HttpsURLConnection::set_use_caches(
  self : HttpsURLConnection,
  usecaches : Bool,
) -> Unit {
  self.as_url_connection().set_use_caches(usecaches)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getUseCaches()>
pub fn HttpsURLConnection::use_caches(self : HttpsURLConnection) -> Bool {
  self.as_url_connection().use_caches()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setIfModifiedSince(long)>
pub fn HttpsURLConnection::set_if_modified_since(
  self : HttpsURLConnection,
  ifmodifiedsince : Int64,
) -> Unit {
  self.as_url_connection().set_if_modified_since(ifmodifiedsince)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getIfModifiedSince()>
pub fn HttpsURLConnection::if_modified_since(
  self : HttpsURLConnection,
) -> Int64 {
  self.as_url_connection().if_modified_since()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDefaultUseCaches()>
pub fn HttpsURLConnection::default_use_caches(
  self : HttpsURLConnection,
) -> Bool {
  self.as_url_connection().default_use_caches()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDefaultUseCaches(boolean)>
pub fn HttpsURLConnection::set_default_use_caches(
  self : HttpsURLConnection,
  defaultusecaches : Bool,
) -> Unit {
  self.as_url_connection().set_default_use_caches(defaultusecaches)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setRequestProperty(java.lang.String,%20java.lang.String)>
pub fn HttpsURLConnection::set_request_property(
  self : HttpsURLConnection,
  key : String,
  value : String,
) -> Unit {
  self.as_url_connection().set_request_property(key, value)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#addRequestProperty(java.lang.String,%20java.lang.String)>
pub fn HttpsURLConnection::add_request_property(
  self : HttpsURLConnection,
  key : String,
  value : String,
) -> Unit {
  self.as_url_connection().add_request_property(key, value)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getRequestProperty(java.lang.String)>
pub fn HttpsURLConnection::get_request_property(
  self : HttpsURLConnection,
  key : String,
) -> String? {
  self.as_url_connection().get_request_property(key)
}

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getRequestProperties()>
pub fn HttpsURLConnection::request_properties(
  self : HttpsURLConnection,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaUtil.List[@JavaLang.JString]]? {
  self.as_url_connection().request_properties()
}
