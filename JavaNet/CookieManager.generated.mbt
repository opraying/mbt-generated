/// Docs: <https://developer.android.com/reference/java/net/CookieManager>
/// java: java.net.CookieManager
pub struct CookieManager(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for CookieManager with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for CookieManager with from_jobject(obj) {
  CookieManager(obj)
}

pub impl @JniRuntime.JavaObject for CookieManager with static_class_name() {
  Some(b"java/net/CookieManager")
}

pub impl Eq for CookieManager with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for CookieManager with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for CookieManager with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend CookieManager with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend CookieManager with Eq::{equal, not_equal}

pub extend CookieManager with Hash::{hash_combine, hash}

pub extend CookieManager with Show::{output, to_string}

pub impl @debug.Debug for CookieManager with to_repr(self) {
  @debug.Repr::opaque_("CookieManager", @debug.Repr::literal(self.0.to_string()))
}

pub extend CookieManager with @debug.Debug::{to_repr}

pub(open) trait IsCookieManager {
  as_cookie_manager(Self) -> CookieManager
}

pub impl IsCookieManager for CookieManager with as_cookie_manager(self) {
  self
}

pub extend CookieManager with IsCookieManager::{as_cookie_manager}

pub impl @JavaLang.IsObject for CookieManager with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend CookieManager with @JavaLang.IsObject::{as_object}

pub impl IsCookieHandler for CookieManager with as_cookie_handler(self) {
  CookieHandler::from_jobject(self.0)
}

pub extend CookieManager with IsCookieHandler::{as_cookie_handler}

let m_cookie_manager__cookie_store : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/CookieManager", b"getCookieStore", b"()Ljava/net/CookieStore;", false)
/// Docs: <https://developer.android.com/reference/java/net/CookieManager#getCookieStore()>
pub fn CookieManager::cookie_store(self : CookieManager) -> CookieStore? {
  let value = m_cookie_manager__cookie_store.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(CookieStore::from_jobject(obj))
  }
}

let m_cookie_manager__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/CookieManager", b"get", b"(Ljava/net/URI;Ljava/util/Map;)Ljava/util/Map;", false)
/// signature: (Ljava/net/URI;Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;)Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;
/// Docs: <https://developer.android.com/reference/java/net/CookieManager#get(java.net.URI,%20java.util.Map)>
pub fn[T0 : IsURI, T1 : @JavaUtil.IsMap] CookieManager::get(self : CookieManager, uri : T0, request_headers : T1) -> @JavaUtil.Map[@JavaLang.JString, @JavaUtil.List[@JavaLang.JString]]? raise @JniRuntime.JniError {
  let args = m_cookie_manager__get.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = request_headers.as_map().as_jobject()
  args.set_obj(1, held1)
  let value = m_cookie_manager__get.invoke_obj(self.0, args)
  m_cookie_manager__get.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

let m_cookie_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/CookieManager", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/java/net/CookieManager#CookieManager()>
pub fn CookieManager::new() -> CookieManager {
  let made = m_cookie_manager__new.invoke_new_0()
  match made {
    Some(obj) => CookieManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CookieManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_cookie_manager__new_cookie_store_cookie_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/CookieManager", b"<init>", b"(Ljava/net/CookieStore;Ljava/net/CookiePolicy;)V", false)
/// Docs: <https://developer.android.com/reference/java/net/CookieManager#CookieManager(java.net.CookieStore,%20java.net.CookiePolicy)>
pub fn[T0 : IsCookieStore, T1 : IsCookiePolicy] CookieManager::new_cookie_store_cookie_policy(store : T0, cookie_policy : T1) -> CookieManager {
  let args = m_cookie_manager__new_cookie_store_cookie_policy.borrow_args(2)
  let held0 = store.as_cookie_store().as_jobject()
  args.set_obj(0, held0)
  let held1 = cookie_policy.as_cookie_policy().as_jobject()
  args.set_obj(1, held1)
  let made = m_cookie_manager__new_cookie_store_cookie_policy.invoke_new(args)
  m_cookie_manager__new_cookie_store_cookie_policy.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CookieManager::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CookieManager::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_cookie_manager__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/CookieManager", b"put", b"(Ljava/net/URI;Ljava/util/Map;)V", false)
/// signature: (Ljava/net/URI;Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;)V
/// Docs: <https://developer.android.com/reference/java/net/CookieManager#put(java.net.URI,%20java.util.Map)>
pub fn[T0 : IsURI, T1 : @JavaUtil.IsMap] CookieManager::put(self : CookieManager, uri : T0, response_headers : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_cookie_manager__put.borrow_args(2)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = response_headers.as_map().as_jobject()
  args.set_obj(1, held1)
  m_cookie_manager__put.invoke_void(self.0, args)
  m_cookie_manager__put.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_cookie_manager__set_cookie_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"java/net/CookieManager", b"setCookiePolicy", b"(Ljava/net/CookiePolicy;)V", false)
/// Docs: <https://developer.android.com/reference/java/net/CookieManager#setCookiePolicy(java.net.CookiePolicy)>
pub fn[T : IsCookiePolicy] CookieManager::set_cookie_policy(self : CookieManager, cookie_policy : T) -> Unit {
  m_cookie_manager__set_cookie_policy.invoke_void_obj(self.0, cookie_policy.as_cookie_policy().as_jobject())
}

pub fn[T : @JniRuntime.JavaObject] CookieManager::cast(obj : T) -> CookieManager? {
  @JniRuntime.cast(obj.as_jobject())
}

