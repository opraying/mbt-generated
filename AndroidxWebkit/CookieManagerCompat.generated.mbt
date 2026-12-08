///|
/// Compatibility version of `android.webkit.CookieManager`
/// Docs: <https://developer.android.com/reference/androidx/webkit/CookieManagerCompat>
/// java: androidx.webkit.CookieManagerCompat
pub struct CookieManagerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CookieManagerCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CookieManagerCompat with fn from_jobject(
  obj,
) {
  CookieManagerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for CookieManagerCompat with fn static_class_name() {
  Some(b"androidx/webkit/CookieManagerCompat")
}

///|
pub impl Eq for CookieManagerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CookieManagerCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CookieManagerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CookieManagerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CookieManagerCompat with Eq::{equal, not_equal}

///|
pub extend CookieManagerCompat with Hash::{hash_combine, hash}

///|
pub extend CookieManagerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for CookieManagerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CookieManagerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CookieManagerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsCookieManagerCompat {
  fn as_cookie_manager_compat(Self) -> CookieManagerCompat
}

///|
pub impl IsCookieManagerCompat for CookieManagerCompat with fn as_cookie_manager_compat(
  self,
) {
  self
}

///|
pub extend CookieManagerCompat with IsCookieManagerCompat::{
  as_cookie_manager_compat,
}

///|
pub impl @JavaLang.IsObject for CookieManagerCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CookieManagerCompat with @JavaLang.IsObject::{as_object}

///|
let m_cookie_manager_compat__get_cookie_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/CookieManagerCompat", b"getCookieInfo", b"(Landroid/webkit/CookieManager;Ljava/lang/String;)Ljava/util/List;",
  true,
)

///|
/// Gets all the cookies for the given URL along with their set attributes.
/// signature: (Landroid/webkit/CookieManager;Ljava/lang/String;)Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/CookieManagerCompat#getCookieInfo(android.webkit.CookieManager,%20java.lang.String)>
pub fn[T : @AndroidWebkit.IsCookieManager] CookieManagerCompat::get_cookie_info(
  cookie_manager : T,
  url : String,
) -> @JavaUtil.List[@JavaLang.JString] {
  let args = m_cookie_manager_compat__get_cookie_info.borrow_args(2)
  let held0 = cookie_manager.as_cookie_manager().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  let value = m_cookie_manager_compat__get_cookie_info.invoke_static_obj(args)
  args.drop_locals()
  m_cookie_manager_compat__get_cookie_info.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CookieManagerCompat::cast(
  obj : T,
) -> CookieManagerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
