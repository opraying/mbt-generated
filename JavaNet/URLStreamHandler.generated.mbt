///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler>
/// java: java.net.URLStreamHandler
pub struct URLStreamHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for URLStreamHandler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for URLStreamHandler with fn from_jobject(obj) {
  URLStreamHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for URLStreamHandler with fn static_class_name() {
  Some(b"java/net/URLStreamHandler")
}

///|
pub impl Eq for URLStreamHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for URLStreamHandler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for URLStreamHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend URLStreamHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend URLStreamHandler with Eq::{equal, not_equal}

///|
pub extend URLStreamHandler with Hash::{hash_combine, hash}

///|
pub extend URLStreamHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for URLStreamHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "URLStreamHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend URLStreamHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsURLStreamHandler {
  fn as_url_stream_handler(Self) -> URLStreamHandler
}

///|
pub impl IsURLStreamHandler for URLStreamHandler with fn as_url_stream_handler(
  self,
) {
  self
}

///|
pub extend URLStreamHandler with IsURLStreamHandler::{as_url_stream_handler}

///|
pub impl @JavaLang.IsObject for URLStreamHandler with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend URLStreamHandler with @JavaLang.IsObject::{as_object}

///|
let m_url_stream_handler__default_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"getDefaultPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#getDefaultPort()>
pub fn URLStreamHandler::default_port(self : URLStreamHandler) -> Int32 {
  let value = m_url_stream_handler__default_port.invoke_i32_0(self.0)
  value
}

///|
let m_url_stream_handler__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"equals", b"(Ljava/net/URL;Ljava/net/URL;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#equals(java.net.URL,%20java.net.URL)>
pub fn[T0 : IsURL, T1 : IsURL] URLStreamHandler::equals(
  self : URLStreamHandler,
  u1 : T0,
  u2 : T1,
) -> Bool {
  let args = m_url_stream_handler__equals.borrow_args(2)
  let held0 = u1.as_url().as_jobject()
  args.set_obj(0, held0)
  let held1 = u2.as_url().as_jobject()
  args.set_obj(1, held1)
  let value = m_url_stream_handler__equals.invoke_bool(self.0, args)
  m_url_stream_handler__equals.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_url_stream_handler__get_host_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"getHostAddress", b"(Ljava/net/URL;)Ljava/net/InetAddress;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#getHostAddress(java.net.URL)>
pub fn[T : IsURL] URLStreamHandler::get_host_address(
  self : URLStreamHandler,
  u : T,
) -> InetAddress? {
  let value = m_url_stream_handler__get_host_address.invoke_obj_obj(
    self.0,
    u.as_url().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(InetAddress::from_jobject(obj))
  }
}

///|
let m_url_stream_handler__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"hashCode", b"(Ljava/net/URL;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#hashCode(java.net.URL)>
pub fn[T : IsURL] URLStreamHandler::hash_code(
  self : URLStreamHandler,
  u : T,
) -> Int32 {
  let value = m_url_stream_handler__hash_code.invoke_i32_obj(
    self.0,
    u.as_url().as_jobject(),
  )
  value
}

///|
let m_url_stream_handler__hosts_equal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"hostsEqual", b"(Ljava/net/URL;Ljava/net/URL;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#hostsEqual(java.net.URL,%20java.net.URL)>
pub fn[T0 : IsURL, T1 : IsURL] URLStreamHandler::hosts_equal(
  self : URLStreamHandler,
  u1 : T0,
  u2 : T1,
) -> Bool {
  let args = m_url_stream_handler__hosts_equal.borrow_args(2)
  let held0 = u1.as_url().as_jobject()
  args.set_obj(0, held0)
  let held1 = u2.as_url().as_jobject()
  args.set_obj(1, held1)
  let value = m_url_stream_handler__hosts_equal.invoke_bool(self.0, args)
  m_url_stream_handler__hosts_equal.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_url_stream_handler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#URLStreamHandler()>
pub fn URLStreamHandler::new() -> URLStreamHandler {
  let made = m_url_stream_handler__new.invoke_new_0()
  match made {
    Some(obj) => URLStreamHandler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      URLStreamHandler::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_url_stream_handler__open_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"openConnection", b"(Ljava/net/URL;)Ljava/net/URLConnection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#openConnection(java.net.URL)>
pub fn[T : IsURL] URLStreamHandler::open_connection(
  self : URLStreamHandler,
  url : T,
) -> URLConnection? raise @JniRuntime.JniError {
  let value = m_url_stream_handler__open_connection.invoke_obj_obj(
    self.0,
    url.as_url().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(URLConnection::from_jobject(obj))
  }
}

///|
let m_url_stream_handler__open_connection_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"openConnection", b"(Ljava/net/URL;Ljava/net/Proxy;)Ljava/net/URLConnection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#openConnection(java.net.URL,%20java.net.Proxy)>
pub fn[T0 : IsURL, T1 : IsProxy] URLStreamHandler::open_connection_proxy(
  self : URLStreamHandler,
  u : T0,
  p : T1,
) -> URLConnection? raise @JniRuntime.JniError {
  let value = m_url_stream_handler__open_connection_proxy.invoke_obj_obj_obj(
    self.0,
    u.as_url().as_jobject(),
    p.as_proxy().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(URLConnection::from_jobject(obj))
  }
}

///|
let m_url_stream_handler__parse_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"parseURL", b"(Ljava/net/URL;Ljava/lang/String;II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#parseURL(java.net.URL,%20java.lang.String,%20int,%20int)>
pub fn[T : IsURL] URLStreamHandler::parse_url(
  self : URLStreamHandler,
  u : T,
  spec : String,
  start : Int32,
  limit : Int32,
) -> Unit {
  let args = m_url_stream_handler__parse_url.borrow_args(4)
  let held0 = u.as_url().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, spec)
  args.set_i32(2, start)
  args.set_i32(3, limit)
  m_url_stream_handler__parse_url.invoke_void(self.0, args)
  args.drop_locals()
  m_url_stream_handler__parse_url.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_url_stream_handler__same_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"sameFile", b"(Ljava/net/URL;Ljava/net/URL;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#sameFile(java.net.URL,%20java.net.URL)>
pub fn[T0 : IsURL, T1 : IsURL] URLStreamHandler::same_file(
  self : URLStreamHandler,
  u1 : T0,
  u2 : T1,
) -> Bool {
  let args = m_url_stream_handler__same_file.borrow_args(2)
  let held0 = u1.as_url().as_jobject()
  args.set_obj(0, held0)
  let held1 = u2.as_url().as_jobject()
  args.set_obj(1, held1)
  let value = m_url_stream_handler__same_file.invoke_bool(self.0, args)
  m_url_stream_handler__same_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_url_stream_handler__set_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"setURL", b"(Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#setURL(java.net.URL,%20java.lang.String,%20java.lang.String,%20int,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsURL] URLStreamHandler::set_url(
  self : URLStreamHandler,
  u : T,
  protocol : String,
  host : String,
  port : Int32,
  file : String,
  ref_ : String,
) -> Unit {
  let args = m_url_stream_handler__set_url.borrow_args(6)
  let held0 = u.as_url().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, protocol)
  args.set_string(2, host)
  args.set_i32(3, port)
  args.set_string(4, file)
  args.set_string(5, ref_)
  m_url_stream_handler__set_url.invoke_void(self.0, args)
  args.drop_locals()
  m_url_stream_handler__set_url.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_url_stream_handler__set_url_string_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"setURL", b"(Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#setURL(java.net.URL,%20java.lang.String,%20java.lang.String,%20int,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsURL] URLStreamHandler::set_url_string_string_string(
  self : URLStreamHandler,
  u : T,
  protocol : String,
  host : String,
  port : Int32,
  authority : String,
  user_info : String,
  path : String,
  query : String,
  ref_ : String,
) -> Unit {
  let args = m_url_stream_handler__set_url_string_string_string.borrow_args(9)
  let held0 = u.as_url().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, protocol)
  args.set_string(2, host)
  args.set_i32(3, port)
  args.set_string(4, authority)
  args.set_string(5, user_info)
  args.set_string(6, path)
  args.set_string(7, query)
  args.set_string(8, ref_)
  m_url_stream_handler__set_url_string_string_string.invoke_void(self.0, args)
  args.drop_locals()
  m_url_stream_handler__set_url_string_string_string.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_url_stream_handler__to_external_form : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URLStreamHandler", b"toExternalForm", b"(Ljava/net/URL;)Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URLStreamHandler#toExternalForm(java.net.URL)>
pub fn[T : IsURL] URLStreamHandler::to_external_form(
  self : URLStreamHandler,
  u : T,
) -> String? {
  let value = m_url_stream_handler__to_external_form.invoke_string_obj(
    self.0,
    u.as_url().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] URLStreamHandler::cast(
  obj : T,
) -> URLStreamHandler? {
  @JniRuntime.cast(obj.as_jobject())
}
