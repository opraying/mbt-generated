///|
/// Docs: <https://developer.android.com/reference/java/net/CookieStore>
/// java: java.net.CookieStore
pub struct CookieStore(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CookieStore with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CookieStore with fn from_jobject(obj) {
  CookieStore(obj)
}

///|
pub impl @JniRuntime.JavaObject for CookieStore with fn static_class_name() {
  Some(b"java/net/CookieStore")
}

///|
pub impl Eq for CookieStore with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CookieStore with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CookieStore with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CookieStore with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CookieStore with Eq::{equal, not_equal}

///|
pub extend CookieStore with Hash::{hash_combine, hash}

///|
pub extend CookieStore with Show::{output, to_string}

///|
pub impl @debug.Debug for CookieStore with fn to_repr(self) {
  @debug.Repr::opaque_("CookieStore", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CookieStore with @debug.Debug::{to_repr}

///|
pub(open) trait IsCookieStore {
  fn as_cookie_store(Self) -> CookieStore
}

///|
pub impl IsCookieStore for CookieStore with fn as_cookie_store(self) {
  self
}

///|
pub extend CookieStore with IsCookieStore::{as_cookie_store}

///|
pub impl @JavaLang.IsObject for CookieStore with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CookieStore with @JavaLang.IsObject::{as_object}

///|
let m_cookie_store__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CookieStore", b"add", b"(Ljava/net/URI;Ljava/net/HttpCookie;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CookieStore#add(java.net.URI,%20java.net.HttpCookie)>
pub fn[T0 : IsURI, T1 : IsHttpCookie] CookieStore::add(
  self : CookieStore,
  arg0 : T0,
  arg1 : T1,
) -> Unit {
  m_cookie_store__add.invoke_void_obj_obj(
    self.0,
    arg0.as_uri().as_jobject(),
    arg1.as_http_cookie().as_jobject(),
  )
}

///|
let m_cookie_store__cookies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CookieStore", b"getCookies", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljava/net/HttpCookie;>;
/// Docs: <https://developer.android.com/reference/java/net/CookieStore#getCookies()>
pub fn CookieStore::cookies(self : CookieStore) -> @JavaUtil.List[HttpCookie]? {
  let value = m_cookie_store__cookies.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_cookie_store__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CookieStore", b"get", b"(Ljava/net/URI;)Ljava/util/List;", false,
)

///|
/// signature: (Ljava/net/URI;)Ljava/util/List<Ljava/net/HttpCookie;>;
/// Docs: <https://developer.android.com/reference/java/net/CookieStore#get(java.net.URI)>
pub fn[T : IsURI] CookieStore::get(
  self : CookieStore,
  arg0 : T,
) -> @JavaUtil.List[HttpCookie]? {
  let value = m_cookie_store__get.invoke_obj_obj(
    self.0,
    arg0.as_uri().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_cookie_store__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CookieStore", b"remove", b"(Ljava/net/URI;Ljava/net/HttpCookie;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CookieStore#remove(java.net.URI,%20java.net.HttpCookie)>
pub fn[T0 : IsURI, T1 : IsHttpCookie] CookieStore::remove(
  self : CookieStore,
  arg0 : T0,
  arg1 : T1,
) -> Bool {
  let args = m_cookie_store__remove.borrow_args(2)
  let held0 = arg0.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_http_cookie().as_jobject()
  args.set_obj(1, held1)
  let value = m_cookie_store__remove.invoke_bool(self.0, args)
  m_cookie_store__remove.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_cookie_store__remove_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CookieStore", b"removeAll", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CookieStore#removeAll()>
pub fn CookieStore::remove_all(self : CookieStore) -> Bool {
  let value = m_cookie_store__remove_all.invoke_bool_0(self.0)
  value
}

///|
let m_cookie_store__ur_is : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CookieStore", b"getURIs", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljava/net/URI;>;
/// Docs: <https://developer.android.com/reference/java/net/CookieStore#getURIs()>
pub fn CookieStore::ur_is(self : CookieStore) -> @JavaUtil.List[URI]? {
  let value = m_cookie_store__ur_is.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CookieStore::cast(obj : T) -> CookieStore? {
  @JniRuntime.cast(obj.as_jobject())
}
