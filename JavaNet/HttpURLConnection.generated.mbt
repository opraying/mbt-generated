///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection>
/// java: java.net.HttpURLConnection
pub struct HttpURLConnection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HttpURLConnection with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HttpURLConnection with fn from_jobject(obj) {
  HttpURLConnection(obj)
}

///|
pub impl @JniRuntime.JavaObject for HttpURLConnection with fn static_class_name() {
  Some(b"java/net/HttpURLConnection")
}

///|
pub impl Eq for HttpURLConnection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HttpURLConnection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HttpURLConnection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HttpURLConnection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HttpURLConnection with Eq::{equal, not_equal}

///|
pub extend HttpURLConnection with Hash::{hash_combine, hash}

///|
pub extend HttpURLConnection with Show::{output, to_string}

///|
pub impl @debug.Debug for HttpURLConnection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HttpURLConnection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HttpURLConnection with @debug.Debug::{to_repr}

///|
pub(open) trait IsHttpURLConnection {
  fn as_http_url_connection(Self) -> HttpURLConnection
}

///|
pub impl IsHttpURLConnection for HttpURLConnection with fn as_http_url_connection(
  self,
) {
  self
}

///|
pub extend HttpURLConnection with IsHttpURLConnection::{as_http_url_connection}

///|
pub impl @JavaLang.IsObject for HttpURLConnection with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HttpURLConnection with @JavaLang.IsObject::{as_object}

///|
pub impl IsURLConnection for HttpURLConnection with fn as_url_connection(self) {
  URLConnection::from_jobject(self.0)
}

///|
pub extend HttpURLConnection with IsURLConnection::{as_url_connection}

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_ACCEPTED>
pub const HttpURLConnection_HTTP_ACCEPTED : Int32 = 202

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_BAD_GATEWAY>
pub const HttpURLConnection_HTTP_BAD_GATEWAY : Int32 = 502

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_BAD_METHOD>
pub const HttpURLConnection_HTTP_BAD_METHOD : Int32 = 405

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_BAD_REQUEST>
pub const HttpURLConnection_HTTP_BAD_REQUEST : Int32 = 400

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_CLIENT_TIMEOUT>
pub const HttpURLConnection_HTTP_CLIENT_TIMEOUT : Int32 = 408

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_CONFLICT>
pub const HttpURLConnection_HTTP_CONFLICT : Int32 = 409

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_CREATED>
pub const HttpURLConnection_HTTP_CREATED : Int32 = 201

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_ENTITY_TOO_LARGE>
pub const HttpURLConnection_HTTP_ENTITY_TOO_LARGE : Int32 = 413

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_FORBIDDEN>
pub const HttpURLConnection_HTTP_FORBIDDEN : Int32 = 403

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_GATEWAY_TIMEOUT>
pub const HttpURLConnection_HTTP_GATEWAY_TIMEOUT : Int32 = 504

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_GONE>
pub const HttpURLConnection_HTTP_GONE : Int32 = 410

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_INTERNAL_ERROR>
pub const HttpURLConnection_HTTP_INTERNAL_ERROR : Int32 = 500

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_LENGTH_REQUIRED>
pub const HttpURLConnection_HTTP_LENGTH_REQUIRED : Int32 = 411

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_MOVED_PERM>
pub const HttpURLConnection_HTTP_MOVED_PERM : Int32 = 301

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_MOVED_TEMP>
pub const HttpURLConnection_HTTP_MOVED_TEMP : Int32 = 302

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_MULT_CHOICE>
pub const HttpURLConnection_HTTP_MULT_CHOICE : Int32 = 300

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_NOT_ACCEPTABLE>
pub const HttpURLConnection_HTTP_NOT_ACCEPTABLE : Int32 = 406

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_NOT_AUTHORITATIVE>
pub const HttpURLConnection_HTTP_NOT_AUTHORITATIVE : Int32 = 203

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_NOT_FOUND>
pub const HttpURLConnection_HTTP_NOT_FOUND : Int32 = 404

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_NOT_IMPLEMENTED>
pub const HttpURLConnection_HTTP_NOT_IMPLEMENTED : Int32 = 501

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_NOT_MODIFIED>
pub const HttpURLConnection_HTTP_NOT_MODIFIED : Int32 = 304

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_NO_CONTENT>
pub const HttpURLConnection_HTTP_NO_CONTENT : Int32 = 204

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_OK>
pub const HttpURLConnection_HTTP_OK : Int32 = 200

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_PARTIAL>
pub const HttpURLConnection_HTTP_PARTIAL : Int32 = 206

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_PAYMENT_REQUIRED>
pub const HttpURLConnection_HTTP_PAYMENT_REQUIRED : Int32 = 402

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_PRECON_FAILED>
pub const HttpURLConnection_HTTP_PRECON_FAILED : Int32 = 412

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_PROXY_AUTH>
pub const HttpURLConnection_HTTP_PROXY_AUTH : Int32 = 407

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_REQ_TOO_LONG>
pub const HttpURLConnection_HTTP_REQ_TOO_LONG : Int32 = 414

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_RESET>
pub const HttpURLConnection_HTTP_RESET : Int32 = 205

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_SEE_OTHER>
pub const HttpURLConnection_HTTP_SEE_OTHER : Int32 = 303

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_SERVER_ERROR>
pub const HttpURLConnection_HTTP_SERVER_ERROR : Int32 = 500

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_UNAUTHORIZED>
pub const HttpURLConnection_HTTP_UNAUTHORIZED : Int32 = 401

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_UNAVAILABLE>
pub const HttpURLConnection_HTTP_UNAVAILABLE : Int32 = 503

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_UNSUPPORTED_TYPE>
pub const HttpURLConnection_HTTP_UNSUPPORTED_TYPE : Int32 = 415

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_USE_PROXY>
pub const HttpURLConnection_HTTP_USE_PROXY : Int32 = 305

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HTTP_VERSION>
pub const HttpURLConnection_HTTP_VERSION : Int32 = 505

///|
let f_http_url_connection__chunk_length : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/HttpURLConnection", b"chunkLength", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#chunkLength>
pub fn HttpURLConnection::get_chunk_length(self : HttpURLConnection) -> Int32 {
  f_http_url_connection__chunk_length.get_i32(self.0)
}

///|
pub fn HttpURLConnection::set_chunk_length(
  self : HttpURLConnection,
  value : Int32,
) -> Unit {
  f_http_url_connection__chunk_length.set_i32(self.0, value)
}

///|
let f_http_url_connection__fixed_content_length : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/HttpURLConnection", b"fixedContentLength", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#fixedContentLength>
pub fn HttpURLConnection::get_fixed_content_length(
  self : HttpURLConnection,
) -> Int32 {
  f_http_url_connection__fixed_content_length.get_i32(self.0)
}

///|
pub fn HttpURLConnection::set_fixed_content_length(
  self : HttpURLConnection,
  value : Int32,
) -> Unit {
  f_http_url_connection__fixed_content_length.set_i32(self.0, value)
}

///|
let f_http_url_connection__fixed_content_length_long : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/HttpURLConnection", b"fixedContentLengthLong", b"J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#fixedContentLengthLong>
pub fn HttpURLConnection::get_fixed_content_length_long(
  self : HttpURLConnection,
) -> Int64 {
  f_http_url_connection__fixed_content_length_long.get_i64(self.0)
}

///|
pub fn HttpURLConnection::set_fixed_content_length_long(
  self : HttpURLConnection,
  value : Int64,
) -> Unit {
  f_http_url_connection__fixed_content_length_long.set_i64(self.0, value)
}

///|
let f_http_url_connection__instance_follow_redirects : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/HttpURLConnection", b"instanceFollowRedirects", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#instanceFollowRedirects>
pub fn HttpURLConnection::get_instance_follow_redirects(
  self : HttpURLConnection,
) -> Bool {
  f_http_url_connection__instance_follow_redirects.get_bool(self.0)
}

///|
pub fn HttpURLConnection::set_instance_follow_redirects_field(
  self : HttpURLConnection,
  value : Bool,
) -> Unit {
  f_http_url_connection__instance_follow_redirects.set_bool(self.0, value)
}

///|
let f_http_url_connection__method : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/HttpURLConnection", b"method", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#method>
pub fn HttpURLConnection::get_method(self : HttpURLConnection) -> String? {
  match f_http_url_connection__method.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn HttpURLConnection::set_method(
  self : HttpURLConnection,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_http_url_connection__method.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_http_url_connection__response_code : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/HttpURLConnection", b"responseCode", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#responseCode>
pub fn HttpURLConnection::get_response_code(self : HttpURLConnection) -> Int32 {
  f_http_url_connection__response_code.get_i32(self.0)
}

///|
pub fn HttpURLConnection::set_response_code(
  self : HttpURLConnection,
  value : Int32,
) -> Unit {
  f_http_url_connection__response_code.set_i32(self.0, value)
}

///|
let f_http_url_connection__response_message : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/HttpURLConnection", b"responseMessage", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#responseMessage>
pub fn HttpURLConnection::get_response_message(
  self : HttpURLConnection,
) -> String? {
  match f_http_url_connection__response_message.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn HttpURLConnection::set_response_message(
  self : HttpURLConnection,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_http_url_connection__response_message.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let m_http_url_connection__disconnect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"disconnect", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#disconnect()>
pub fn HttpURLConnection::disconnect(self : HttpURLConnection) -> Unit {
  m_http_url_connection__disconnect.invoke_void_0(self.0)
}

///|
let m_http_url_connection__error_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"getErrorStream", b"()Ljava/io/InputStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getErrorStream()>
pub fn HttpURLConnection::error_stream(
  self : HttpURLConnection,
) -> @JavaIo.InputStream? {
  let value = m_http_url_connection__error_stream.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaIo.InputStream::from_jobject(obj))
  }
}

///|
let m_http_url_connection__follow_redirects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"getFollowRedirects", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getFollowRedirects()>
pub fn HttpURLConnection::follow_redirects() -> Bool {
  let value = m_http_url_connection__follow_redirects.invoke_static_bool_0()
  value
}

///|
let m_http_url_connection__get_header_field_date : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"getHeaderFieldDate", b"(Ljava/lang/String;J)J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getHeaderFieldDate(java.lang.String,%20long)>
pub fn HttpURLConnection::get_header_field_date(
  self : HttpURLConnection,
  name : String,
  default_ : Int64,
) -> Int64 {
  let args = m_http_url_connection__get_header_field_date.borrow_args(2)
  args.set_string(0, name)
  args.set_i64(1, default_)
  let value = m_http_url_connection__get_header_field_date.invoke_i64(
    self.0,
    args,
  )
  args.drop_locals()
  m_http_url_connection__get_header_field_date.release_args()
  value
}

///|
let m_http_url_connection__get_header_field_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"getHeaderField", b"(I)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getHeaderField(int)>
pub fn HttpURLConnection::get_header_field_int(
  self : HttpURLConnection,
  n : Int32,
) -> String? {
  let value = m_http_url_connection__get_header_field_int.invoke_string_i32(
    self.0,
    n,
  )
  value
}

///|
let m_http_url_connection__get_header_field_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"getHeaderFieldKey", b"(I)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getHeaderFieldKey(int)>
pub fn HttpURLConnection::get_header_field_key(
  self : HttpURLConnection,
  n : Int32,
) -> String? {
  let value = m_http_url_connection__get_header_field_key.invoke_string_i32(
    self.0,
    n,
  )
  value
}

///|
let m_http_url_connection__instance_follow_redirects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"getInstanceFollowRedirects", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getInstanceFollowRedirects()>
pub fn HttpURLConnection::instance_follow_redirects(
  self : HttpURLConnection,
) -> Bool {
  let value = m_http_url_connection__instance_follow_redirects.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_http_url_connection__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"<init>", b"(Ljava/net/URL;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#HttpURLConnection(java.net.URL)>
pub fn[T : IsURL] HttpURLConnection::new(u : T) -> HttpURLConnection {
  let made = m_http_url_connection__new.invoke_new_obj(u.as_url().as_jobject())
  match made {
    Some(obj) => HttpURLConnection::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HttpURLConnection::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_http_url_connection__permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"getPermission", b"()Ljava/security/Permission;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getPermission()>
pub fn HttpURLConnection::permission(
  self : HttpURLConnection,
) -> @JavaSecurity.Permission? raise @JniRuntime.JniError {
  let value = m_http_url_connection__permission.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Permission::from_jobject(obj))
  }
}

///|
let m_http_url_connection__request_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"getRequestMethod", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getRequestMethod()>
pub fn HttpURLConnection::request_method(self : HttpURLConnection) -> String? {
  let value = m_http_url_connection__request_method.invoke_string_0(self.0)
  value
}

///|
let m_http_url_connection__response_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"getResponseCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getResponseCode()>
pub fn HttpURLConnection::response_code(
  self : HttpURLConnection,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_http_url_connection__response_code.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_http_url_connection__response_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"getResponseMessage", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#getResponseMessage()>
pub fn HttpURLConnection::response_message(
  self : HttpURLConnection,
) -> String? raise @JniRuntime.JniError {
  let value = m_http_url_connection__response_message.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_http_url_connection__set_chunked_streaming_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"setChunkedStreamingMode", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#setChunkedStreamingMode(int)>
pub fn HttpURLConnection::set_chunked_streaming_mode(
  self : HttpURLConnection,
  chunklen : Int32,
) -> Unit {
  m_http_url_connection__set_chunked_streaming_mode.invoke_void_i32(
    self.0,
    chunklen,
  )
}

///|
let m_http_url_connection__set_fixed_length_streaming_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"setFixedLengthStreamingMode", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#setFixedLengthStreamingMode(int)>
pub fn HttpURLConnection::set_fixed_length_streaming_mode(
  self : HttpURLConnection,
  content_length : Int32,
) -> Unit {
  m_http_url_connection__set_fixed_length_streaming_mode.invoke_void_i32(
    self.0,
    content_length,
  )
}

///|
let m_http_url_connection__set_fixed_length_streaming_mode_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"setFixedLengthStreamingMode", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#setFixedLengthStreamingMode(long)>
pub fn HttpURLConnection::set_fixed_length_streaming_mode_long(
  self : HttpURLConnection,
  content_length : Int64,
) -> Unit {
  m_http_url_connection__set_fixed_length_streaming_mode_long.invoke_void_i64(
    self.0,
    content_length,
  )
}

///|
let m_http_url_connection__set_follow_redirects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"setFollowRedirects", b"(Z)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#setFollowRedirects(boolean)>
pub fn HttpURLConnection::set_follow_redirects(set : Bool) -> Unit {
  let args = m_http_url_connection__set_follow_redirects.borrow_args(1)
  args.set_bool(0, set)
  m_http_url_connection__set_follow_redirects.invoke_static_void(args)
  m_http_url_connection__set_follow_redirects.release_args()
}

///|
let m_http_url_connection__set_instance_follow_redirects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"setInstanceFollowRedirects", b"(Z)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#setInstanceFollowRedirects(boolean)>
pub fn HttpURLConnection::set_instance_follow_redirects(
  self : HttpURLConnection,
  follow_redirects : Bool,
) -> Unit {
  m_http_url_connection__set_instance_follow_redirects.invoke_void_bool(
    self.0,
    follow_redirects,
  )
}

///|
let m_http_url_connection__set_request_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"setRequestMethod", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#setRequestMethod(java.lang.String)>
pub fn HttpURLConnection::set_request_method(
  self : HttpURLConnection,
  method_ : String,
) -> Unit raise @JniRuntime.JniError {
  let args = m_http_url_connection__set_request_method.borrow_args(1)
  args.set_string(0, method_)
  m_http_url_connection__set_request_method.invoke_void(self.0, args)
  args.drop_locals()
  m_http_url_connection__set_request_method.release_args()
  @JniRuntime.check_jni()
}

///|
let m_http_url_connection__using_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/HttpURLConnection", b"usingProxy", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/HttpURLConnection#usingProxy()>
pub fn HttpURLConnection::using_proxy(self : HttpURLConnection) -> Bool {
  let value = m_http_url_connection__using_proxy.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] HttpURLConnection::cast(
  obj : T,
) -> HttpURLConnection? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#connect()>
pub fn HttpURLConnection::connect(
  self : HttpURLConnection,
) -> Unit raise @JniRuntime.JniError {
  self.as_url_connection().connect()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setConnectTimeout(int)>
pub fn HttpURLConnection::set_connect_timeout(
  self : HttpURLConnection,
  timeout : Int32,
) -> Unit {
  self.as_url_connection().set_connect_timeout(timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getConnectTimeout()>
pub fn HttpURLConnection::connect_timeout(self : HttpURLConnection) -> Int32 {
  self.as_url_connection().connect_timeout()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setReadTimeout(int)>
pub fn HttpURLConnection::set_read_timeout(
  self : HttpURLConnection,
  timeout : Int32,
) -> Unit {
  self.as_url_connection().set_read_timeout(timeout)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getReadTimeout()>
pub fn HttpURLConnection::read_timeout(self : HttpURLConnection) -> Int32 {
  self.as_url_connection().read_timeout()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getURL()>
pub fn HttpURLConnection::url(self : HttpURLConnection) -> URL? {
  self.as_url_connection().url()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentLength()>
pub fn HttpURLConnection::content_length(self : HttpURLConnection) -> Int32 {
  self.as_url_connection().content_length()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentLengthLong()>
pub fn HttpURLConnection::content_length_long(
  self : HttpURLConnection,
) -> Int64 {
  self.as_url_connection().content_length_long()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentType()>
pub fn HttpURLConnection::content_type(self : HttpURLConnection) -> String? {
  self.as_url_connection().content_type()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContentEncoding()>
pub fn HttpURLConnection::content_encoding(self : HttpURLConnection) -> String? {
  self.as_url_connection().content_encoding()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getExpiration()>
pub fn HttpURLConnection::expiration(self : HttpURLConnection) -> Int64 {
  self.as_url_connection().expiration()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDate()>
pub fn HttpURLConnection::date(self : HttpURLConnection) -> Int64 {
  self.as_url_connection().date()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getLastModified()>
pub fn HttpURLConnection::last_modified(self : HttpURLConnection) -> Int64 {
  self.as_url_connection().last_modified()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderField(java.lang.String)>
pub fn HttpURLConnection::get_header_field(
  self : HttpURLConnection,
  name : String,
) -> String? {
  self.as_url_connection().get_header_field(name)
}

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFields()>
pub fn HttpURLConnection::header_fields(
  self : HttpURLConnection,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaUtil.List[@JavaLang.JString]]? {
  self.as_url_connection().header_fields()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFieldInt(java.lang.String,%20int)>
pub fn HttpURLConnection::get_header_field_int_int(
  self : HttpURLConnection,
  name : String,
  default_ : Int32,
) -> Int32 {
  self.as_url_connection().get_header_field_int_int(name, default_)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getHeaderFieldLong(java.lang.String,%20long)>
pub fn HttpURLConnection::get_header_field_long(
  self : HttpURLConnection,
  name : String,
  default_ : Int64,
) -> Int64 {
  self.as_url_connection().get_header_field_long(name, default_)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContent()>
pub fn HttpURLConnection::content(
  self : HttpURLConnection,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  self.as_url_connection().content()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getContent(java.lang.Class[])>
pub fn HttpURLConnection::get_content(
  self : HttpURLConnection,
  classes : @JniRuntime.JObjectArray[@JavaLang.Class[@JniRuntime.JObject]],
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  self.as_url_connection().get_content(classes)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getInputStream()>
pub fn HttpURLConnection::input_stream(
  self : HttpURLConnection,
) -> @JavaIo.InputStream raise @JniRuntime.JniError {
  self.as_url_connection().input_stream()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getOutputStream()>
pub fn HttpURLConnection::output_stream(
  self : HttpURLConnection,
) -> @JavaIo.OutputStream raise @JniRuntime.JniError {
  self.as_url_connection().output_stream()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#toString()>
pub fn HttpURLConnection::to_string_(self : HttpURLConnection) -> String? {
  self.as_url_connection().to_string_()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDoInput(boolean)>
pub fn HttpURLConnection::set_do_input(
  self : HttpURLConnection,
  doinput : Bool,
) -> Unit {
  self.as_url_connection().set_do_input(doinput)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDoInput()>
pub fn HttpURLConnection::do_input(self : HttpURLConnection) -> Bool {
  self.as_url_connection().do_input()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDoOutput(boolean)>
pub fn HttpURLConnection::set_do_output(
  self : HttpURLConnection,
  dooutput : Bool,
) -> Unit {
  self.as_url_connection().set_do_output(dooutput)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDoOutput()>
pub fn HttpURLConnection::do_output(self : HttpURLConnection) -> Bool {
  self.as_url_connection().do_output()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setAllowUserInteraction(boolean)>
pub fn HttpURLConnection::set_allow_user_interaction(
  self : HttpURLConnection,
  allowuserinteraction : Bool,
) -> Unit {
  self.as_url_connection().set_allow_user_interaction(allowuserinteraction)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getAllowUserInteraction()>
pub fn HttpURLConnection::allow_user_interaction(
  self : HttpURLConnection,
) -> Bool {
  self.as_url_connection().allow_user_interaction()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setUseCaches(boolean)>
pub fn HttpURLConnection::set_use_caches(
  self : HttpURLConnection,
  usecaches : Bool,
) -> Unit {
  self.as_url_connection().set_use_caches(usecaches)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getUseCaches()>
pub fn HttpURLConnection::use_caches(self : HttpURLConnection) -> Bool {
  self.as_url_connection().use_caches()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setIfModifiedSince(long)>
pub fn HttpURLConnection::set_if_modified_since(
  self : HttpURLConnection,
  ifmodifiedsince : Int64,
) -> Unit {
  self.as_url_connection().set_if_modified_since(ifmodifiedsince)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getIfModifiedSince()>
pub fn HttpURLConnection::if_modified_since(self : HttpURLConnection) -> Int64 {
  self.as_url_connection().if_modified_since()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getDefaultUseCaches()>
pub fn HttpURLConnection::default_use_caches(self : HttpURLConnection) -> Bool {
  self.as_url_connection().default_use_caches()
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setDefaultUseCaches(boolean)>
pub fn HttpURLConnection::set_default_use_caches(
  self : HttpURLConnection,
  defaultusecaches : Bool,
) -> Unit {
  self.as_url_connection().set_default_use_caches(defaultusecaches)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#setRequestProperty(java.lang.String,%20java.lang.String)>
pub fn HttpURLConnection::set_request_property(
  self : HttpURLConnection,
  key : String,
  value : String,
) -> Unit {
  self.as_url_connection().set_request_property(key, value)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#addRequestProperty(java.lang.String,%20java.lang.String)>
pub fn HttpURLConnection::add_request_property(
  self : HttpURLConnection,
  key : String,
  value : String,
) -> Unit {
  self.as_url_connection().add_request_property(key, value)
}

///|
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getRequestProperty(java.lang.String)>
pub fn HttpURLConnection::get_request_property(
  self : HttpURLConnection,
  key : String,
) -> String? {
  self.as_url_connection().get_request_property(key)
}

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/java/net/URLConnection#getRequestProperties()>
pub fn HttpURLConnection::request_properties(
  self : HttpURLConnection,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaUtil.List[@JavaLang.JString]]? {
  self.as_url_connection().request_properties()
}
