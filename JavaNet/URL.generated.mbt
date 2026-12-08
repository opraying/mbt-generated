///|
/// Docs: <https://developer.android.com/reference/java/net/URL>
/// java: java.net.URL
pub struct URL(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for URL with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for URL with fn from_jobject(obj) {
  URL(obj)
}

///|
pub impl @JniRuntime.JavaObject for URL with fn static_class_name() {
  Some(b"java/net/URL")
}

///|
pub impl Eq for URL with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for URL with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for URL with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend URL with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend URL with Eq::{equal, not_equal}

///|
pub extend URL with Hash::{hash_combine, hash}

///|
pub extend URL with Show::{output, to_string}

///|
pub impl @debug.Debug for URL with fn to_repr(self) {
  @debug.Repr::opaque_("URL", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend URL with @debug.Debug::{to_repr}

///|
pub(open) trait IsURL {
  fn as_url(Self) -> URL
}

///|
pub impl IsURL for URL with fn as_url(self) {
  self
}

///|
pub extend URL with IsURL::{as_url}

///|
pub impl @JavaIo.IsSerializable for URL with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend URL with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for URL with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend URL with @JavaLang.IsObject::{as_object}

///|
let m_url__authority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"getAuthority", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#getAuthority()>
pub fn URL::authority(self : URL) -> String? {
  let value = m_url__authority.invoke_string_0(self.0)
  value
}

///|
let m_url__content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"getContent", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#getContent()>
pub fn URL::content(self : URL) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_url__content.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_url__default_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"getDefaultPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#getDefaultPort()>
pub fn URL::default_port(self : URL) -> Int32 {
  let value = m_url__default_port.invoke_i32_0(self.0)
  value
}

///|
let m_url__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] URL::equals(self : URL, obj : T) -> Bool {
  let value = m_url__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_url__file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"getFile", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#getFile()>
pub fn URL::file(self : URL) -> String? {
  let value = m_url__file.invoke_string_0(self.0)
  value
}

///|
let m_url__get_content : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"getContent", b"([Ljava/lang/Class;)Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#getContent(java.lang.Class[])>
pub fn URL::get_content(
  self : URL,
  classes : @JniRuntime.JObjectArray[@JavaLang.Class[@JniRuntime.JObject]],
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_url__get_content.invoke_obj_obj(self.0, classes.as_jobject())
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_url__get_ref : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"getRef", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#getRef()>
pub fn URL::get_ref(self : URL) -> String? {
  let value = m_url__get_ref.invoke_string_0(self.0)
  value
}

///|
let m_url__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#hashCode()>
pub fn URL::hash_code(self : URL) -> Int32 {
  let value = m_url__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_url__host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"getHost", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#getHost()>
pub fn URL::host(self : URL) -> String? {
  let value = m_url__host.invoke_string_0(self.0)
  value
}

///|
let m_url__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#URL(java.lang.String)>
pub fn URL::new(spec : String) -> URL raise @JniRuntime.JniError {
  let args = m_url__new.borrow_args(1)
  args.set_string(0, spec)
  let made = m_url__new.invoke_new(args)
  args.drop_locals()
  m_url__new.release_args()
  match made {
    Some(obj) => URL::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_url__new_string_int_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#URL(java.lang.String,%20java.lang.String,%20int,%20java.lang.String)>
pub fn URL::new_string_int_string(
  protocol : String,
  host : String,
  port : Int32,
  file : String,
) -> URL raise @JniRuntime.JniError {
  let args = m_url__new_string_int_string.borrow_args(4)
  args.set_string(0, protocol)
  args.set_string(1, host)
  args.set_i32(2, port)
  args.set_string(3, file)
  let made = m_url__new_string_int_string.invoke_new(args)
  args.drop_locals()
  m_url__new_string_int_string.release_args()
  match made {
    Some(obj) => URL::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_url__new_string_int_string_url_stream_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/net/URLStreamHandler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#URL(java.lang.String,%20java.lang.String,%20int,%20java.lang.String,%20java.net.URLStreamHandler)>
pub fn[T : IsURLStreamHandler] URL::new_string_int_string_url_stream_handler(
  protocol : String,
  host : String,
  port : Int32,
  file : String,
  handler : T,
) -> URL raise @JniRuntime.JniError {
  let args = m_url__new_string_int_string_url_stream_handler.borrow_args(5)
  args.set_string(0, protocol)
  args.set_string(1, host)
  args.set_i32(2, port)
  args.set_string(3, file)
  let held4 = handler.as_url_stream_handler().as_jobject()
  args.set_obj(4, held4)
  let made = m_url__new_string_int_string_url_stream_handler.invoke_new(args)
  args.drop_locals()
  m_url__new_string_int_string_url_stream_handler.release_args()
  @JniRuntime.keepalive(held4)
  match made {
    Some(obj) => URL::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_url__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#URL(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn URL::new_string_string(
  protocol : String,
  host : String,
  file : String,
) -> URL raise @JniRuntime.JniError {
  let args = m_url__new_string_string.borrow_args(3)
  args.set_string(0, protocol)
  args.set_string(1, host)
  args.set_string(2, file)
  let made = m_url__new_string_string.invoke_new(args)
  args.drop_locals()
  m_url__new_string_string.release_args()
  match made {
    Some(obj) => URL::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_url__new_url_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"<init>", b"(Ljava/net/URL;Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#URL(java.net.URL,%20java.lang.String)>
pub fn[T : IsURL] URL::new_url_string(
  context : T,
  spec : String,
) -> URL raise @JniRuntime.JniError {
  let args = m_url__new_url_string.borrow_args(2)
  let held0 = context.as_url().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, spec)
  let made = m_url__new_url_string.invoke_new(args)
  args.drop_locals()
  m_url__new_url_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => URL::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_url__new_url_string_url_stream_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"<init>", b"(Ljava/net/URL;Ljava/lang/String;Ljava/net/URLStreamHandler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#URL(java.net.URL,%20java.lang.String,%20java.net.URLStreamHandler)>
pub fn[T0 : IsURL, T2 : IsURLStreamHandler] URL::new_url_string_url_stream_handler(
  context : T0,
  spec : String,
  handler : T2,
) -> URL raise @JniRuntime.JniError {
  let args = m_url__new_url_string_url_stream_handler.borrow_args(3)
  let held0 = context.as_url().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, spec)
  let held2 = handler.as_url_stream_handler().as_jobject()
  args.set_obj(2, held2)
  let made = m_url__new_url_string_url_stream_handler.invoke_new(args)
  args.drop_locals()
  m_url__new_url_string_url_stream_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => URL::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_url__open_connection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"openConnection", b"()Ljava/net/URLConnection;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#openConnection()>
pub fn URL::open_connection(
  self : URL,
) -> URLConnection raise @JniRuntime.JniError {
  let value = m_url__open_connection.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      URLConnection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => URLConnection::from_jobject(obj)
  }
}

///|
let m_url__open_connection_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"openConnection", b"(Ljava/net/Proxy;)Ljava/net/URLConnection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#openConnection(java.net.Proxy)>
pub fn[T : IsProxy] URL::open_connection_proxy(
  self : URL,
  proxy : T,
) -> URLConnection? raise @JniRuntime.JniError {
  let value = m_url__open_connection_proxy.invoke_obj_obj(
    self.0,
    proxy.as_proxy().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(URLConnection::from_jobject(obj))
  }
}

///|
let m_url__open_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"openStream", b"()Ljava/io/InputStream;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#openStream()>
pub fn URL::open_stream(
  self : URL,
) -> @JavaIo.InputStream raise @JniRuntime.JniError {
  let value = m_url__open_stream.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaIo.InputStream::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaIo.InputStream::from_jobject(obj)
  }
}

///|
let m_url__path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"getPath", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#getPath()>
pub fn URL::path(self : URL) -> String? {
  let value = m_url__path.invoke_string_0(self.0)
  value
}

///|
let m_url__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"getPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#getPort()>
pub fn URL::port(self : URL) -> Int32 {
  let value = m_url__port.invoke_i32_0(self.0)
  value
}

///|
let m_url__protocol : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"getProtocol", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#getProtocol()>
pub fn URL::protocol(self : URL) -> String? {
  let value = m_url__protocol.invoke_string_0(self.0)
  value
}

///|
let m_url__query : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"getQuery", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#getQuery()>
pub fn URL::query(self : URL) -> String? {
  let value = m_url__query.invoke_string_0(self.0)
  value
}

///|
let m_url__same_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"sameFile", b"(Ljava/net/URL;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#sameFile(java.net.URL)>
pub fn[T : IsURL] URL::same_file(self : URL, other : T) -> Bool {
  let value = m_url__same_file.invoke_bool_obj(
    self.0,
    other.as_url().as_jobject(),
  )
  value
}

///|
let m_url__set_url_stream_handler_factory : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"setURLStreamHandlerFactory", b"(Ljava/net/URLStreamHandlerFactory;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#setURLStreamHandlerFactory(java.net.URLStreamHandlerFactory)>
pub fn[T : IsURLStreamHandlerFactory] URL::set_url_stream_handler_factory(
  fac : T,
) -> Unit {
  m_url__set_url_stream_handler_factory.invoke_static_void_obj(
    fac.as_url_stream_handler_factory().as_jobject(),
  )
}

///|
let m_url__to_external_form : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"toExternalForm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#toExternalForm()>
pub fn URL::to_external_form(self : URL) -> String? {
  let value = m_url__to_external_form.invoke_string_0(self.0)
  value
}

///|
let m_url__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#toString()>
pub fn URL::to_string_(self : URL) -> String? {
  let value = m_url__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_url__to_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"toURI", b"()Ljava/net/URI;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#toURI()>
pub fn URL::to_uri(self : URL) -> URI? raise @JniRuntime.JniError {
  let value = m_url__to_uri.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(URI::from_jobject(obj))
  }
}

///|
let m_url__user_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/URL", b"getUserInfo", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/URL#getUserInfo()>
pub fn URL::user_info(self : URL) -> String? {
  let value = m_url__user_info.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] URL::cast(obj : T) -> URL? {
  @JniRuntime.cast(obj.as_jobject())
}
