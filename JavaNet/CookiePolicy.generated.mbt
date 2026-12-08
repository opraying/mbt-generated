///|
/// Docs: <https://developer.android.com/reference/java/net/CookiePolicy>
/// java: java.net.CookiePolicy
pub struct CookiePolicy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CookiePolicy with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CookiePolicy with fn from_jobject(obj) {
  CookiePolicy(obj)
}

///|
pub impl @JniRuntime.JavaObject for CookiePolicy with fn static_class_name() {
  Some(b"java/net/CookiePolicy")
}

///|
pub impl Eq for CookiePolicy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CookiePolicy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CookiePolicy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CookiePolicy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CookiePolicy with Eq::{equal, not_equal}

///|
pub extend CookiePolicy with Hash::{hash_combine, hash}

///|
pub extend CookiePolicy with Show::{output, to_string}

///|
pub impl @debug.Debug for CookiePolicy with fn to_repr(self) {
  @debug.Repr::opaque_("CookiePolicy", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CookiePolicy with @debug.Debug::{to_repr}

///|
pub(open) trait IsCookiePolicy {
  fn as_cookie_policy(Self) -> CookiePolicy
}

///|
pub impl IsCookiePolicy for CookiePolicy with fn as_cookie_policy(self) {
  self
}

///|
pub extend CookiePolicy with IsCookiePolicy::{as_cookie_policy}

///|
pub impl @JavaLang.IsObject for CookiePolicy with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CookiePolicy with @JavaLang.IsObject::{as_object}

///|
let f_cookie_policy__accept_all : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/CookiePolicy", b"ACCEPT_ALL", b"Ljava/net/CookiePolicy;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CookiePolicy#ACCEPT_ALL>
pub fn CookiePolicy::get_accept_all() -> CookiePolicy? {
  match f_cookie_policy__accept_all.get_static_obj() {
    None => None
    Some(obj) => Some(CookiePolicy::from_jobject(obj))
  }
}

///|
let f_cookie_policy__accept_none : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/CookiePolicy", b"ACCEPT_NONE", b"Ljava/net/CookiePolicy;", true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CookiePolicy#ACCEPT_NONE>
pub fn CookiePolicy::get_accept_none() -> CookiePolicy? {
  match f_cookie_policy__accept_none.get_static_obj() {
    None => None
    Some(obj) => Some(CookiePolicy::from_jobject(obj))
  }
}

///|
let f_cookie_policy__accept_original_server : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/net/CookiePolicy", b"ACCEPT_ORIGINAL_SERVER", b"Ljava/net/CookiePolicy;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CookiePolicy#ACCEPT_ORIGINAL_SERVER>
pub fn CookiePolicy::get_accept_original_server() -> CookiePolicy? {
  match f_cookie_policy__accept_original_server.get_static_obj() {
    None => None
    Some(obj) => Some(CookiePolicy::from_jobject(obj))
  }
}

///|
let m_cookie_policy__should_accept : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/CookiePolicy", b"shouldAccept", b"(Ljava/net/URI;Ljava/net/HttpCookie;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/CookiePolicy#shouldAccept(java.net.URI,%20java.net.HttpCookie)>
pub fn[T0 : IsURI, T1 : IsHttpCookie] CookiePolicy::should_accept(
  self : CookiePolicy,
  arg0 : T0,
  arg1 : T1,
) -> Bool {
  let args = m_cookie_policy__should_accept.borrow_args(2)
  let held0 = arg0.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_http_cookie().as_jobject()
  args.set_obj(1, held1)
  let value = m_cookie_policy__should_accept.invoke_bool(self.0, args)
  m_cookie_policy__should_accept.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CookiePolicy::cast(obj : T) -> CookiePolicy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.net.CookiePolicy.shouldAccept`.
pub fn CookiePolicy::implement(
  should_accept : (URI?, HttpCookie?) -> Bool raise?,
) -> CookiePolicy raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/net/CookiePolicy"], (
    __sig,
    __args,
  ) => {
    if __sig == "shouldAccept(Ljava/net/URI;Ljava/net/HttpCookie;)Z" &&
      __args.length() >= 2 {
      let __a0 : URI? = match __args[0] {
        None => None
        Some(obj) => Some(URI::from_jobject(obj))
      }
      let __a1 : HttpCookie? = match __args[1] {
        None => None
        Some(obj) => Some(HttpCookie::from_jobject(obj))
      }
      Some(@JniRuntime.box_bool(should_accept(__a0, __a1)))
    } else {
      None
    }
  })
  CookiePolicy::from_jobject(__proxy)
}
