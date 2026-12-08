///|
/// Docs: <https://developer.android.com/reference/java/net/CookieHandler>
/// java: java.net.CookieHandler
pub struct CookieHandler(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CookieHandler with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CookieHandler with fn from_jobject(obj) {
  CookieHandler(obj)
}

///|
pub impl @JniRuntime.JavaObject for CookieHandler with fn static_class_name() {
  Some(b"java/net/CookieHandler")
}

///|
pub impl Eq for CookieHandler with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CookieHandler with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CookieHandler with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CookieHandler with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CookieHandler with Eq::{equal, not_equal}

///|
pub extend CookieHandler with Hash::{hash_combine, hash}

///|
pub extend CookieHandler with Show::{output, to_string}

///|
pub impl @debug.Debug for CookieHandler with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CookieHandler",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CookieHandler with @debug.Debug::{to_repr}

///|
pub(open) trait IsCookieHandler {
  fn as_cookie_handler(Self) -> CookieHandler
}

///|
pub impl IsCookieHandler for CookieHandler with fn as_cookie_handler(self) {
  self
}

///|
pub extend CookieHandler with IsCookieHandler::{as_cookie_handler}

///|
pub impl @JavaLang.IsObject for CookieHandler with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CookieHandler with @JavaLang.IsObject::{as_object}

///|
let m_cookie_handler__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CookieHandler", b"get", b"(Ljava/net/URI;Ljava/util/Map;)Ljava/util/Map;",
  false,
)

///|
/// signature: (Ljava/net/URI;Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;)Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/java/net/CookieHandler#get(java.net.URI,%20java.util.Map)>
pub fn[T0 : IsURI, T1 : @JavaUtil.IsMap] CookieHandler::get(
  self : CookieHandler,
  arg0 : T0,
  arg1 : T1,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaUtil.List[@JavaLang.JString]]? raise @JniRuntime.JniError {
  let value = m_cookie_handler__get.invoke_obj_obj_obj(
    self.0,
    arg0.as_uri().as_jobject(),
    arg1.as_map().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_cookie_handler__get_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CookieHandler", b"getDefault", b"()Ljava/net/CookieHandler;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CookieHandler#getDefault()>
pub fn CookieHandler::get_default() -> CookieHandler? {
  let value = m_cookie_handler__get_default.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(CookieHandler::from_jobject(obj))
  }
}

///|
let m_cookie_handler__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CookieHandler", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CookieHandler#CookieHandler()>
pub fn CookieHandler::new() -> CookieHandler {
  let made = m_cookie_handler__new.invoke_new_0()
  match made {
    Some(obj) => CookieHandler::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CookieHandler::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cookie_handler__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CookieHandler", b"put", b"(Ljava/net/URI;Ljava/util/Map;)V", false,
)

///|
/// signature: (Ljava/net/URI;Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;)V
/// Docs: <https://developer.android.com/reference/java/net/CookieHandler#put(java.net.URI,%20java.util.Map)>
pub fn[T0 : IsURI, T1 : @JavaUtil.IsMap] CookieHandler::put(
  self : CookieHandler,
  arg0 : T0,
  arg1 : T1,
) -> Unit raise @JniRuntime.JniError {
  m_cookie_handler__put.invoke_void_obj_obj(
    self.0,
    arg0.as_uri().as_jobject(),
    arg1.as_map().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_cookie_handler__set_default : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CookieHandler", b"setDefault", b"(Ljava/net/CookieHandler;)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CookieHandler#setDefault(java.net.CookieHandler)>
pub fn[T : IsCookieHandler] CookieHandler::set_default(c_handler : T) -> Unit {
  m_cookie_handler__set_default.invoke_static_void_obj(
    c_handler.as_cookie_handler().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CookieHandler::cast(
  obj : T,
) -> CookieHandler? {
  @JniRuntime.cast(obj.as_jobject())
}
