///|
/// Docs: <https://developer.android.com/reference/java/net/JarURLConnection>
/// java: java.net.JarURLConnection
pub struct JarURLConnection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JarURLConnection with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JarURLConnection with fn from_jobject(obj) {
  JarURLConnection(obj)
}

///|
pub impl @JniRuntime.JavaObject for JarURLConnection with fn static_class_name() {
  Some(b"java/net/JarURLConnection")
}

///|
pub impl Eq for JarURLConnection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JarURLConnection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JarURLConnection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JarURLConnection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JarURLConnection with Eq::{equal, not_equal}

///|
pub extend JarURLConnection with Hash::{hash_combine, hash}

///|
pub extend JarURLConnection with Show::{output, to_string}

///|
pub impl @debug.Debug for JarURLConnection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "JarURLConnection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend JarURLConnection with @debug.Debug::{to_repr}

///|
pub(open) trait IsJarURLConnection {
  fn as_jar_url_connection(Self) -> JarURLConnection
}

///|
pub impl IsJarURLConnection for JarURLConnection with fn as_jar_url_connection(
  self,
) {
  self
}

///|
pub extend JarURLConnection with IsJarURLConnection::{as_jar_url_connection}

///|
pub impl @JavaLang.IsObject for JarURLConnection with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JarURLConnection with @JavaLang.IsObject::{as_object}

///|
pub impl IsURLConnection for JarURLConnection with fn as_url_connection(self) {
  URLConnection::from_jobject(self.0)
}

///|
pub extend JarURLConnection with IsURLConnection::{as_url_connection}

///|
let f_jar_url_connection__jar_file_url_connection : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/JarURLConnection", b"jarFileURLConnection", b"Ljava/net/URLConnection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/JarURLConnection#jarFileURLConnection>
pub fn JarURLConnection::get_jar_file_url_connection(
  self : JarURLConnection,
) -> URLConnection? {
  match f_jar_url_connection__jar_file_url_connection.get_obj(self.0) {
    None => None
    Some(obj) => Some(URLConnection::from_jobject(obj))
  }
}

///|
pub fn JarURLConnection::set_jar_file_url_connection(
  self : JarURLConnection,
  value : URLConnection,
) -> Unit {
  f_jar_url_connection__jar_file_url_connection.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let m_jar_url_connection__attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/JarURLConnection", b"getAttributes", b"()Ljava/util/jar/Attributes;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/JarURLConnection#getAttributes()>
pub fn JarURLConnection::attributes(
  self : JarURLConnection,
) -> @JavaUtilJar.Attributes? raise @JniRuntime.JniError {
  let value = m_jar_url_connection__attributes.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilJar.Attributes::from_jobject(obj))
  }
}

///|
let m_jar_url_connection__certificates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/JarURLConnection", b"getCertificates", b"()[Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/JarURLConnection#getCertificates()>
pub fn JarURLConnection::certificates(
  self : JarURLConnection,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? raise @JniRuntime.JniError {
  let value = m_jar_url_connection__certificates.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_jar_url_connection__entry_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/JarURLConnection", b"getEntryName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/JarURLConnection#getEntryName()>
pub fn JarURLConnection::entry_name(self : JarURLConnection) -> String? {
  let value = m_jar_url_connection__entry_name.invoke_string_0(self.0)
  value
}

///|
let m_jar_url_connection__jar_entry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/JarURLConnection", b"getJarEntry", b"()Ljava/util/jar/JarEntry;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/JarURLConnection#getJarEntry()>
pub fn JarURLConnection::jar_entry(
  self : JarURLConnection,
) -> @JavaUtilJar.JarEntry? raise @JniRuntime.JniError {
  let value = m_jar_url_connection__jar_entry.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilJar.JarEntry::from_jobject(obj))
  }
}

///|
let m_jar_url_connection__jar_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/JarURLConnection", b"getJarFile", b"()Ljava/util/jar/JarFile;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/JarURLConnection#getJarFile()>
pub fn JarURLConnection::jar_file(
  self : JarURLConnection,
) -> @JavaUtilJar.JarFile? raise @JniRuntime.JniError {
  let value = m_jar_url_connection__jar_file.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilJar.JarFile::from_jobject(obj))
  }
}

///|
let m_jar_url_connection__jar_file_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/JarURLConnection", b"getJarFileURL", b"()Ljava/net/URL;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/JarURLConnection#getJarFileURL()>
pub fn JarURLConnection::jar_file_url(self : JarURLConnection) -> URL? {
  let value = m_jar_url_connection__jar_file_url.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(URL::from_jobject(obj))
  }
}

///|
let m_jar_url_connection__main_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/JarURLConnection", b"getMainAttributes", b"()Ljava/util/jar/Attributes;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/JarURLConnection#getMainAttributes()>
pub fn JarURLConnection::main_attributes(
  self : JarURLConnection,
) -> @JavaUtilJar.Attributes? raise @JniRuntime.JniError {
  let value = m_jar_url_connection__main_attributes.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilJar.Attributes::from_jobject(obj))
  }
}

///|
let m_jar_url_connection__manifest : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/JarURLConnection", b"getManifest", b"()Ljava/util/jar/Manifest;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/JarURLConnection#getManifest()>
pub fn JarURLConnection::manifest(
  self : JarURLConnection,
) -> @JavaUtilJar.Manifest? raise @JniRuntime.JniError {
  let value = m_jar_url_connection__manifest.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtilJar.Manifest::from_jobject(obj))
  }
}

///|
let m_jar_url_connection__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/JarURLConnection", b"<init>", b"(Ljava/net/URL;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/JarURLConnection#JarURLConnection(java.net.URL)>
pub fn[T : IsURL] JarURLConnection::new(
  url : T,
) -> JarURLConnection raise @JniRuntime.JniError {
  let made = m_jar_url_connection__new.invoke_new_obj(url.as_url().as_jobject())
  match made {
    Some(obj) => JarURLConnection::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JarURLConnection::cast(
  obj : T,
) -> JarURLConnection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#connect()>
pub fn JarURLConnection::connect(
  self : JarURLConnection,
) -> Unit raise @JniRuntime.JniError {
  self.as_url_connection().connect()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setConnectTimeout(int)>
pub fn JarURLConnection::set_connect_timeout(
  self : JarURLConnection,
  timeout : Int32,
) -> Unit {
  self.as_url_connection().set_connect_timeout(timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getConnectTimeout()>
pub fn JarURLConnection::connect_timeout(self : JarURLConnection) -> Int32 {
  self.as_url_connection().connect_timeout()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setReadTimeout(int)>
pub fn JarURLConnection::set_read_timeout(
  self : JarURLConnection,
  timeout : Int32,
) -> Unit {
  self.as_url_connection().set_read_timeout(timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getReadTimeout()>
pub fn JarURLConnection::read_timeout(self : JarURLConnection) -> Int32 {
  self.as_url_connection().read_timeout()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getURL()>
pub fn JarURLConnection::url(self : JarURLConnection) -> URL? {
  self.as_url_connection().url()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentLength()>
pub fn JarURLConnection::content_length(self : JarURLConnection) -> Int32 {
  self.as_url_connection().content_length()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentLengthLong()>
pub fn JarURLConnection::content_length_long(self : JarURLConnection) -> Int64 {
  self.as_url_connection().content_length_long()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentType()>
pub fn JarURLConnection::content_type(self : JarURLConnection) -> String? {
  self.as_url_connection().content_type()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentEncoding()>
pub fn JarURLConnection::content_encoding(self : JarURLConnection) -> String? {
  self.as_url_connection().content_encoding()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getExpiration()>
pub fn JarURLConnection::expiration(self : JarURLConnection) -> Int64 {
  self.as_url_connection().expiration()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDate()>
pub fn JarURLConnection::date(self : JarURLConnection) -> Int64 {
  self.as_url_connection().date()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getLastModified()>
pub fn JarURLConnection::last_modified(self : JarURLConnection) -> Int64 {
  self.as_url_connection().last_modified()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderField(java.lang.String)>
pub fn JarURLConnection::get_header_field(
  self : JarURLConnection,
  name : String,
) -> String? {
  self.as_url_connection().get_header_field(name)
}

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFields()>
pub fn JarURLConnection::header_fields(
  self : JarURLConnection,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaUtil.List[@JavaLang.JString]]? {
  self.as_url_connection().header_fields()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFieldInt(java.lang.String,%20int)>
pub fn JarURLConnection::get_header_field_int_int(
  self : JarURLConnection,
  name : String,
  default_ : Int32,
) -> Int32 {
  self.as_url_connection().get_header_field_int_int(name, default_)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFieldLong(java.lang.String,%20long)>
pub fn JarURLConnection::get_header_field_long(
  self : JarURLConnection,
  name : String,
  default_ : Int64,
) -> Int64 {
  self.as_url_connection().get_header_field_long(name, default_)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFieldDate(java.lang.String,%20long)>
pub fn JarURLConnection::get_header_field_date(
  self : JarURLConnection,
  name : String,
  default_ : Int64,
) -> Int64 {
  self.as_url_connection().get_header_field_date(name, default_)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFieldKey(int)>
pub fn JarURLConnection::get_header_field_key(
  self : JarURLConnection,
  n : Int32,
) -> String? {
  self.as_url_connection().get_header_field_key(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderField(int)>
pub fn JarURLConnection::get_header_field_int(
  self : JarURLConnection,
  n : Int32,
) -> String? {
  self.as_url_connection().get_header_field_int(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContent()>
pub fn JarURLConnection::content(
  self : JarURLConnection,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  self.as_url_connection().content()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContent(java.lang.Class[])>
pub fn JarURLConnection::get_content(
  self : JarURLConnection,
  classes : @JniRuntime.JObjectArray[@JavaLang.Class[@JniRuntime.JObject]],
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  self.as_url_connection().get_content(classes)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getPermission()>
pub fn JarURLConnection::permission(
  self : JarURLConnection,
) -> @JavaSecurity.Permission? raise @JniRuntime.JniError {
  self.as_url_connection().permission()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getInputStream()>
pub fn JarURLConnection::input_stream(
  self : JarURLConnection,
) -> @JavaIo.InputStream raise @JniRuntime.JniError {
  self.as_url_connection().input_stream()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getOutputStream()>
pub fn JarURLConnection::output_stream(
  self : JarURLConnection,
) -> @JavaIo.OutputStream raise @JniRuntime.JniError {
  self.as_url_connection().output_stream()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#toString()>
pub fn JarURLConnection::to_string_(self : JarURLConnection) -> String? {
  self.as_url_connection().to_string_()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDoInput(boolean)>
pub fn JarURLConnection::set_do_input(
  self : JarURLConnection,
  doinput : Bool,
) -> Unit {
  self.as_url_connection().set_do_input(doinput)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDoInput()>
pub fn JarURLConnection::do_input(self : JarURLConnection) -> Bool {
  self.as_url_connection().do_input()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDoOutput(boolean)>
pub fn JarURLConnection::set_do_output(
  self : JarURLConnection,
  dooutput : Bool,
) -> Unit {
  self.as_url_connection().set_do_output(dooutput)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDoOutput()>
pub fn JarURLConnection::do_output(self : JarURLConnection) -> Bool {
  self.as_url_connection().do_output()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setAllowUserInteraction(boolean)>
pub fn JarURLConnection::set_allow_user_interaction(
  self : JarURLConnection,
  allowuserinteraction : Bool,
) -> Unit {
  self.as_url_connection().set_allow_user_interaction(allowuserinteraction)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getAllowUserInteraction()>
pub fn JarURLConnection::allow_user_interaction(
  self : JarURLConnection,
) -> Bool {
  self.as_url_connection().allow_user_interaction()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setUseCaches(boolean)>
pub fn JarURLConnection::set_use_caches(
  self : JarURLConnection,
  usecaches : Bool,
) -> Unit {
  self.as_url_connection().set_use_caches(usecaches)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getUseCaches()>
pub fn JarURLConnection::use_caches(self : JarURLConnection) -> Bool {
  self.as_url_connection().use_caches()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setIfModifiedSince(long)>
pub fn JarURLConnection::set_if_modified_since(
  self : JarURLConnection,
  ifmodifiedsince : Int64,
) -> Unit {
  self.as_url_connection().set_if_modified_since(ifmodifiedsince)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getIfModifiedSince()>
pub fn JarURLConnection::if_modified_since(self : JarURLConnection) -> Int64 {
  self.as_url_connection().if_modified_since()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDefaultUseCaches()>
pub fn JarURLConnection::default_use_caches(self : JarURLConnection) -> Bool {
  self.as_url_connection().default_use_caches()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDefaultUseCaches(boolean)>
pub fn JarURLConnection::set_default_use_caches(
  self : JarURLConnection,
  defaultusecaches : Bool,
) -> Unit {
  self.as_url_connection().set_default_use_caches(defaultusecaches)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setRequestProperty(java.lang.String,%20java.lang.String)>
pub fn JarURLConnection::set_request_property(
  self : JarURLConnection,
  key : String,
  value : String,
) -> Unit {
  self.as_url_connection().set_request_property(key, value)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#addRequestProperty(java.lang.String,%20java.lang.String)>
pub fn JarURLConnection::add_request_property(
  self : JarURLConnection,
  key : String,
  value : String,
) -> Unit {
  self.as_url_connection().add_request_property(key, value)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getRequestProperty(java.lang.String)>
pub fn JarURLConnection::get_request_property(
  self : JarURLConnection,
  key : String,
) -> String? {
  self.as_url_connection().get_request_property(key)
}

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getRequestProperties()>
pub fn JarURLConnection::request_properties(
  self : JarURLConnection,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaUtil.List[@JavaLang.JString]]? {
  self.as_url_connection().request_properties()
}
