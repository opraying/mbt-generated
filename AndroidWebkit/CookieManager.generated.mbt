///|
/// Manages the cookies used by an application's `WebView` instances.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager>
/// java: android.webkit.CookieManager
pub struct CookieManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CookieManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CookieManager with fn from_jobject(obj) {
  CookieManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for CookieManager with fn static_class_name() {
  Some(b"android/webkit/CookieManager")
}

///|
pub impl Eq for CookieManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CookieManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CookieManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CookieManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CookieManager with Eq::{equal, not_equal}

///|
pub extend CookieManager with Hash::{hash_combine, hash}

///|
pub extend CookieManager with Show::{output, to_string}

///|
pub impl @debug.Debug for CookieManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CookieManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CookieManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsCookieManager {
  fn as_cookie_manager(Self) -> CookieManager
}

///|
pub impl IsCookieManager for CookieManager with fn as_cookie_manager(self) {
  self
}

///|
pub extend CookieManager with IsCookieManager::{as_cookie_manager}

///|
pub impl @JavaLang.IsObject for CookieManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CookieManager with @JavaLang.IsObject::{as_object}

///|
let m_cookie_manager__accept_cookie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"acceptCookie", b"()Z", false,
)

///|
/// Gets whether the application's `WebView` instances send and accept cookies.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#acceptCookie()>
pub fn CookieManager::accept_cookie(self : CookieManager) -> Bool {
  let value = m_cookie_manager__accept_cookie.invoke_bool_0(self.0)
  value
}

///|
let m_cookie_manager__accept_third_party_cookies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"acceptThirdPartyCookies", b"(Landroid/webkit/WebView;)Z",
  false,
)

///|
/// Gets whether the `WebView` should allow third party cookies to be set.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#acceptThirdPartyCookies(android.webkit.WebView)>
pub fn[T : IsWebView] CookieManager::accept_third_party_cookies(
  self : CookieManager,
  webview : T,
) -> Bool {
  let value = m_cookie_manager__accept_third_party_cookies.invoke_bool_obj(
    self.0,
    webview.as_web_view().as_jobject(),
  )
  value
}

///|
let m_cookie_manager__allow_file_scheme_cookies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"allowFileSchemeCookies", b"()Z", true,
)

///|
/// Gets whether the application's `WebView` instances send and accept cookies for file scheme URLs.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#allowFileSchemeCookies()>
pub fn CookieManager::allow_file_scheme_cookies() -> Bool {
  let value = m_cookie_manager__allow_file_scheme_cookies.invoke_static_bool_0()
  value
}

///|
let m_cookie_manager__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"clone", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#clone()>
pub fn CookieManager::clone(
  self : CookieManager,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_cookie_manager__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_cookie_manager__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"flush", b"()V", false,
)

///|
/// Ensures all cookies currently accessible through the getCookie API are written to persistent storage.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#flush()>
pub fn CookieManager::flush(self : CookieManager) -> Unit {
  m_cookie_manager__flush.invoke_void_0(self.0)
}

///|
let m_cookie_manager__get_cookie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"getCookie", b"(Ljava/lang/String;)Ljava/lang/String;",
  false,
)

///|
/// Gets all the cookies for the given URL.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#getCookie(java.lang.String)>
pub fn CookieManager::get_cookie(self : CookieManager, url : String) -> String? {
  let args = m_cookie_manager__get_cookie.borrow_args(1)
  args.set_string(0, url)
  let value = m_cookie_manager__get_cookie.invoke_string(self.0, args)
  args.drop_locals()
  m_cookie_manager__get_cookie.release_args()
  value
}

///|
let m_cookie_manager__has_cookies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"hasCookies", b"()Z", false,
)

///|
/// Gets whether there are stored cookies.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#hasCookies()>
pub fn CookieManager::has_cookies(self : CookieManager) -> Bool {
  let value = m_cookie_manager__has_cookies.invoke_bool_0(self.0)
  value
}

///|
let m_cookie_manager__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"getInstance", b"()Landroid/webkit/CookieManager;",
  true,
)

///|
/// Gets the singleton CookieManager instance.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#getInstance()>
pub fn CookieManager::instance() -> CookieManager? {
  let value = m_cookie_manager__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(CookieManager::from_jobject(obj))
  }
}

///|
let m_cookie_manager__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#CookieManager()>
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

///|
let m_cookie_manager__remove_all_cookie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"removeAllCookie", b"()V", false,
)

///|
/// Removes all cookies.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#removeAllCookie()>
pub fn CookieManager::remove_all_cookie(self : CookieManager) -> Unit {
  m_cookie_manager__remove_all_cookie.invoke_void_0(self.0)
}

///|
let m_cookie_manager__remove_all_cookies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"removeAllCookies", b"(Landroid/webkit/ValueCallback;)V",
  false,
)

///|
/// Removes all cookies.
/// signature: (Landroid/webkit/ValueCallback<Ljava/lang/Boolean;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#removeAllCookies(android.webkit.ValueCallback)>
pub fn[T : IsValueCallback] CookieManager::remove_all_cookies(
  self : CookieManager,
  callback : T?,
) -> Unit {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_value_callback().as_jobject()
  }
  m_cookie_manager__remove_all_cookies.invoke_void_obj(self.0, held0)
}

///|
let m_cookie_manager__remove_expired_cookie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"removeExpiredCookie", b"()V", false,
)

///|
/// Removes all expired cookies.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#removeExpiredCookie()>
pub fn CookieManager::remove_expired_cookie(self : CookieManager) -> Unit {
  m_cookie_manager__remove_expired_cookie.invoke_void_0(self.0)
}

///|
let m_cookie_manager__remove_session_cookie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"removeSessionCookie", b"()V", false,
)

///|
/// Removes all session cookies, which are cookies without an expiration date.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#removeSessionCookie()>
pub fn CookieManager::remove_session_cookie(self : CookieManager) -> Unit {
  m_cookie_manager__remove_session_cookie.invoke_void_0(self.0)
}

///|
let m_cookie_manager__remove_session_cookies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"removeSessionCookies", b"(Landroid/webkit/ValueCallback;)V",
  false,
)

///|
/// Removes all session cookies, which are cookies without an expiration date.
/// signature: (Landroid/webkit/ValueCallback<Ljava/lang/Boolean;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#removeSessionCookies(android.webkit.ValueCallback)>
pub fn[T : IsValueCallback] CookieManager::remove_session_cookies(
  self : CookieManager,
  callback : T?,
) -> Unit {
  let held0 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_value_callback().as_jobject()
  }
  m_cookie_manager__remove_session_cookies.invoke_void_obj(self.0, held0)
}

///|
let m_cookie_manager__set_accept_cookie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"setAcceptCookie", b"(Z)V", false,
)

///|
/// Sets whether the application's `WebView` instances should send and accept cookies.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#setAcceptCookie(boolean)>
pub fn CookieManager::set_accept_cookie(
  self : CookieManager,
  accept : Bool,
) -> Unit {
  m_cookie_manager__set_accept_cookie.invoke_void_bool(self.0, accept)
}

///|
let m_cookie_manager__set_accept_file_scheme_cookies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"setAcceptFileSchemeCookies", b"(Z)V", true,
)

///|
/// Sets whether the application's `WebView` instances should send and accept cookies for file scheme URLs.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#setAcceptFileSchemeCookies(boolean)>
pub fn CookieManager::set_accept_file_scheme_cookies(accept : Bool) -> Unit {
  let args = m_cookie_manager__set_accept_file_scheme_cookies.borrow_args(1)
  args.set_bool(0, accept)
  m_cookie_manager__set_accept_file_scheme_cookies.invoke_static_void(args)
  m_cookie_manager__set_accept_file_scheme_cookies.release_args()
}

///|
let m_cookie_manager__set_accept_third_party_cookies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"setAcceptThirdPartyCookies", b"(Landroid/webkit/WebView;Z)V",
  false,
)

///|
/// Sets whether the `WebView` should allow third party cookies to be set.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#setAcceptThirdPartyCookies(android.webkit.WebView,%20boolean)>
pub fn[T : IsWebView] CookieManager::set_accept_third_party_cookies(
  self : CookieManager,
  webview : T,
  accept : Bool,
) -> Unit {
  let args = m_cookie_manager__set_accept_third_party_cookies.borrow_args(2)
  let held0 = webview.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, accept)
  m_cookie_manager__set_accept_third_party_cookies.invoke_void(self.0, args)
  m_cookie_manager__set_accept_third_party_cookies.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_cookie_manager__set_cookie : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"setCookie", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Sets a single cookie (key-value pair) for the given URL.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#setCookie(java.lang.String,%20java.lang.String)>
pub fn CookieManager::set_cookie(
  self : CookieManager,
  url : String,
  value : String,
) -> Unit {
  let args = m_cookie_manager__set_cookie.borrow_args(2)
  args.set_string(0, url)
  args.set_string(1, value)
  m_cookie_manager__set_cookie.invoke_void(self.0, args)
  args.drop_locals()
  m_cookie_manager__set_cookie.release_args()
}

///|
let m_cookie_manager__set_cookie_value_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieManager", b"setCookie", b"(Ljava/lang/String;Ljava/lang/String;Landroid/webkit/ValueCallback;)V",
  false,
)

///|
/// Sets a single cookie (key-value pair) for the given URL.
/// signature: (Ljava/lang/String;Ljava/lang/String;Landroid/webkit/ValueCallback<Ljava/lang/Boolean;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/CookieManager#setCookie(java.lang.String,%20java.lang.String,%20android.webkit.ValueCallback)>
pub fn[T : IsValueCallback] CookieManager::set_cookie_value_callback(
  self : CookieManager,
  url : String,
  value : String,
  callback : T?,
) -> Unit {
  let args = m_cookie_manager__set_cookie_value_callback.borrow_args(3)
  args.set_string(0, url)
  args.set_string(1, value)
  let held2 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_value_callback().as_jobject()
  }
  args.set_obj(2, held2)
  m_cookie_manager__set_cookie_value_callback.invoke_void(self.0, args)
  args.drop_locals()
  m_cookie_manager__set_cookie_value_callback.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] CookieManager::cast(
  obj : T,
) -> CookieManager? {
  @JniRuntime.cast(obj.as_jobject())
}
