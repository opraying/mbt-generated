///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil>
/// java: android.webkit.URLUtil
pub struct URLUtil(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for URLUtil with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for URLUtil with fn from_jobject(obj) {
  URLUtil(obj)
}

///|
pub impl @JniRuntime.JavaObject for URLUtil with fn static_class_name() {
  Some(b"android/webkit/URLUtil")
}

///|
pub impl Eq for URLUtil with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for URLUtil with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for URLUtil with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend URLUtil with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend URLUtil with Eq::{equal, not_equal}

///|
pub extend URLUtil with Hash::{hash_combine, hash}

///|
pub extend URLUtil with Show::{output, to_string}

///|
pub impl @debug.Debug for URLUtil with fn to_repr(self) {
  @debug.Repr::opaque_("URLUtil", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend URLUtil with @debug.Debug::{to_repr}

///|
pub(open) trait IsURLUtil {
  fn as_url_util(Self) -> URLUtil
}

///|
pub impl IsURLUtil for URLUtil with fn as_url_util(self) {
  self
}

///|
pub extend URLUtil with IsURLUtil::{as_url_util}

///|
pub impl @JavaLang.IsObject for URLUtil with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend URLUtil with @JavaLang.IsObject::{as_object}

///|
let m_url_util__compose_search_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"composeSearchUrl", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Inserts the `inQuery` in the `template` after URL-encoding it.
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#composeSearchUrl(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn URLUtil::compose_search_url(
  in_query : String,
  template : String,
  query_place_holder : String,
) -> String? {
  let args = m_url_util__compose_search_url.borrow_args(3)
  args.set_string(0, in_query)
  args.set_string(1, template)
  args.set_string(2, query_place_holder)
  let value = m_url_util__compose_search_url.invoke_static_string(args)
  args.drop_locals()
  m_url_util__compose_search_url.release_args()
  value
}

///|
let m_url_util__decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"decode", b"([B)[B", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#decode(byte[])>
pub fn URLUtil::decode(url : @JniRuntime.JByteArray) -> @JniRuntime.JByteArray? {
  let value = m_url_util__decode.invoke_static_obj_obj(url.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_url_util__guess_file_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"guessFileName", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Guesses canonical filename that a download would have, using the URL and contentDisposition.
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#guessFileName(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn URLUtil::guess_file_name(
  url : String,
  content_disposition : String?,
  mime_type : String?,
) -> String? {
  let args = m_url_util__guess_file_name.borrow_args(3)
  args.set_string(0, url)
  args.set_string_opt(1, content_disposition)
  args.set_string_opt(2, mime_type)
  let value = m_url_util__guess_file_name.invoke_static_string(args)
  args.drop_locals()
  m_url_util__guess_file_name.release_args()
  value
}

///|
let m_url_util__guess_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"guessUrl", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Cleans up (if possible) user-entered web addresses
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#guessUrl(java.lang.String)>
pub fn URLUtil::guess_url(in_url : String) -> String? {
  let args = m_url_util__guess_url.borrow_args(1)
  args.set_string(0, in_url)
  let value = m_url_util__guess_url.invoke_static_string(args)
  args.drop_locals()
  m_url_util__guess_url.release_args()
  value
}

///|
let m_url_util__is_about_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"isAboutUrl", b"(Ljava/lang/String;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#isAboutUrl(java.lang.String)>
pub fn URLUtil::is_about_url(url : String) -> Bool {
  let args = m_url_util__is_about_url.borrow_args(1)
  args.set_string(0, url)
  let value = m_url_util__is_about_url.invoke_static_bool(args)
  args.drop_locals()
  m_url_util__is_about_url.release_args()
  value
}

///|
let m_url_util__is_asset_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"isAssetUrl", b"(Ljava/lang/String;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#isAssetUrl(java.lang.String)>
pub fn URLUtil::is_asset_url(url : String) -> Bool {
  let args = m_url_util__is_asset_url.borrow_args(1)
  args.set_string(0, url)
  let value = m_url_util__is_asset_url.invoke_static_bool(args)
  args.drop_locals()
  m_url_util__is_asset_url.release_args()
  value
}

///|
let m_url_util__is_content_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"isContentUrl", b"(Ljava/lang/String;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#isContentUrl(java.lang.String)>
pub fn URLUtil::is_content_url(url : String) -> Bool {
  let args = m_url_util__is_content_url.borrow_args(1)
  args.set_string(0, url)
  let value = m_url_util__is_content_url.invoke_static_bool(args)
  args.drop_locals()
  m_url_util__is_content_url.release_args()
  value
}

///|
let m_url_util__is_cookieless_proxy_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"isCookielessProxyUrl", b"(Ljava/lang/String;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#isCookielessProxyUrl(java.lang.String)>
pub fn URLUtil::is_cookieless_proxy_url(url : String) -> Bool {
  let args = m_url_util__is_cookieless_proxy_url.borrow_args(1)
  args.set_string(0, url)
  let value = m_url_util__is_cookieless_proxy_url.invoke_static_bool(args)
  args.drop_locals()
  m_url_util__is_cookieless_proxy_url.release_args()
  value
}

///|
let m_url_util__is_data_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"isDataUrl", b"(Ljava/lang/String;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#isDataUrl(java.lang.String)>
pub fn URLUtil::is_data_url(url : String) -> Bool {
  let args = m_url_util__is_data_url.borrow_args(1)
  args.set_string(0, url)
  let value = m_url_util__is_data_url.invoke_static_bool(args)
  args.drop_locals()
  m_url_util__is_data_url.release_args()
  value
}

///|
let m_url_util__is_file_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"isFileUrl", b"(Ljava/lang/String;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#isFileUrl(java.lang.String)>
pub fn URLUtil::is_file_url(url : String) -> Bool {
  let args = m_url_util__is_file_url.borrow_args(1)
  args.set_string(0, url)
  let value = m_url_util__is_file_url.invoke_static_bool(args)
  args.drop_locals()
  m_url_util__is_file_url.release_args()
  value
}

///|
let m_url_util__is_http_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"isHttpUrl", b"(Ljava/lang/String;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#isHttpUrl(java.lang.String)>
pub fn URLUtil::is_http_url(url : String) -> Bool {
  let args = m_url_util__is_http_url.borrow_args(1)
  args.set_string(0, url)
  let value = m_url_util__is_http_url.invoke_static_bool(args)
  args.drop_locals()
  m_url_util__is_http_url.release_args()
  value
}

///|
let m_url_util__is_https_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"isHttpsUrl", b"(Ljava/lang/String;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#isHttpsUrl(java.lang.String)>
pub fn URLUtil::is_https_url(url : String) -> Bool {
  let args = m_url_util__is_https_url.borrow_args(1)
  args.set_string(0, url)
  let value = m_url_util__is_https_url.invoke_static_bool(args)
  args.drop_locals()
  m_url_util__is_https_url.release_args()
  value
}

///|
let m_url_util__is_java_script_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"isJavaScriptUrl", b"(Ljava/lang/String;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#isJavaScriptUrl(java.lang.String)>
pub fn URLUtil::is_java_script_url(url : String) -> Bool {
  let args = m_url_util__is_java_script_url.borrow_args(1)
  args.set_string(0, url)
  let value = m_url_util__is_java_script_url.invoke_static_bool(args)
  args.drop_locals()
  m_url_util__is_java_script_url.release_args()
  value
}

///|
let m_url_util__is_network_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"isNetworkUrl", b"(Ljava/lang/String;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#isNetworkUrl(java.lang.String)>
pub fn URLUtil::is_network_url(url : String) -> Bool {
  let args = m_url_util__is_network_url.borrow_args(1)
  args.set_string(0, url)
  let value = m_url_util__is_network_url.invoke_static_bool(args)
  args.drop_locals()
  m_url_util__is_network_url.release_args()
  value
}

///|
let m_url_util__is_valid_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"isValidUrl", b"(Ljava/lang/String;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#isValidUrl(java.lang.String)>
pub fn URLUtil::is_valid_url(url : String) -> Bool {
  let args = m_url_util__is_valid_url.borrow_args(1)
  args.set_string(0, url)
  let value = m_url_util__is_valid_url.invoke_static_bool(args)
  args.drop_locals()
  m_url_util__is_valid_url.release_args()
  value
}

///|
let m_url_util__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#URLUtil()>
pub fn URLUtil::new() -> URLUtil {
  let made = m_url_util__new.invoke_new_0()
  match made {
    Some(obj) => URLUtil::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      URLUtil::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_url_util__strip_anchor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/URLUtil", b"stripAnchor", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Strips the url of the anchor.
/// Docs: <https://developer.android.com/reference/android/webkit/URLUtil#stripAnchor(java.lang.String)>
pub fn URLUtil::strip_anchor(url : String) -> String? {
  let args = m_url_util__strip_anchor.borrow_args(1)
  args.set_string(0, url)
  let value = m_url_util__strip_anchor.invoke_static_string(args)
  args.drop_locals()
  m_url_util__strip_anchor.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] URLUtil::cast(obj : T) -> URLUtil? {
  @JniRuntime.cast(obj.as_jobject())
}
