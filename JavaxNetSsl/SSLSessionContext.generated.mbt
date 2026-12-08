///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionContext>
/// java: javax.net.ssl.SSLSessionContext
pub struct SSLSessionContext(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLSessionContext with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLSessionContext with fn from_jobject(obj) {
  SSLSessionContext(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLSessionContext with fn static_class_name() {
  Some(b"javax/net/ssl/SSLSessionContext")
}

///|
pub impl Eq for SSLSessionContext with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLSessionContext with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLSessionContext with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLSessionContext with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLSessionContext with Eq::{equal, not_equal}

///|
pub extend SSLSessionContext with Hash::{hash_combine, hash}

///|
pub extend SSLSessionContext with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLSessionContext with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLSessionContext",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLSessionContext with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLSessionContext {
  fn as_ssl_session_context(Self) -> SSLSessionContext
}

///|
pub impl IsSSLSessionContext for SSLSessionContext with fn as_ssl_session_context(
  self,
) {
  self
}

///|
pub extend SSLSessionContext with IsSSLSessionContext::{as_ssl_session_context}

///|
pub impl @JavaLang.IsObject for SSLSessionContext with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLSessionContext with @JavaLang.IsObject::{as_object}

///|
let m_ssl_session_context__get_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSessionContext", b"getSession", b"([B)Ljavax/net/ssl/SSLSession;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionContext#getSession(byte[])>
pub fn SSLSessionContext::get_session(
  self : SSLSessionContext,
  arg0 : @JniRuntime.JByteArray,
) -> SSLSession? {
  let value = m_ssl_session_context__get_session.invoke_obj_obj(
    self.0,
    arg0.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(SSLSession::from_jobject(obj))
  }
}

///|
let m_ssl_session_context__ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSessionContext", b"getIds", b"()Ljava/util/Enumeration;", false,
)

///|
/// signature: ()Ljava/util/Enumeration<[B>;
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionContext#getIds()>
pub fn SSLSessionContext::ids(
  self : SSLSessionContext,
) -> @JavaUtil.Enumeration[@JniRuntime.JObject]? {
  let value = m_ssl_session_context__ids.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Enumeration::from_jobject(obj))
  }
}

///|
let m_ssl_session_context__session_cache_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSessionContext", b"getSessionCacheSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionContext#getSessionCacheSize()>
pub fn SSLSessionContext::session_cache_size(self : SSLSessionContext) -> Int32 {
  let value = m_ssl_session_context__session_cache_size.invoke_i32_0(self.0)
  value
}

///|
let m_ssl_session_context__session_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSessionContext", b"getSessionTimeout", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionContext#getSessionTimeout()>
pub fn SSLSessionContext::session_timeout(self : SSLSessionContext) -> Int32 {
  let value = m_ssl_session_context__session_timeout.invoke_i32_0(self.0)
  value
}

///|
let m_ssl_session_context__set_session_cache_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSessionContext", b"setSessionCacheSize", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionContext#setSessionCacheSize(int)>
pub fn SSLSessionContext::set_session_cache_size(
  self : SSLSessionContext,
  arg0 : Int32,
) -> Unit {
  m_ssl_session_context__set_session_cache_size.invoke_void_i32(self.0, arg0)
}

///|
let m_ssl_session_context__set_session_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/SSLSessionContext", b"setSessionTimeout", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/SSLSessionContext#setSessionTimeout(int)>
pub fn SSLSessionContext::set_session_timeout(
  self : SSLSessionContext,
  arg0 : Int32,
) -> Unit {
  m_ssl_session_context__set_session_timeout.invoke_void_i32(self.0, arg0)
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLSessionContext::cast(
  obj : T,
) -> SSLSessionContext? {
  @JniRuntime.cast(obj.as_jobject())
}
