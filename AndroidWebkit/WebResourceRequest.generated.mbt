///|
/// Encompasses parameters to the `WebViewClient#shouldInterceptRequest` method.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceRequest>
/// java: android.webkit.WebResourceRequest
pub struct WebResourceRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebResourceRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebResourceRequest with fn from_jobject(obj) {
  WebResourceRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebResourceRequest with fn static_class_name() {
  Some(b"android/webkit/WebResourceRequest")
}

///|
pub impl Eq for WebResourceRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebResourceRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebResourceRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebResourceRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebResourceRequest with Eq::{equal, not_equal}

///|
pub extend WebResourceRequest with Hash::{hash_combine, hash}

///|
pub extend WebResourceRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for WebResourceRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebResourceRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebResourceRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebResourceRequest {
  fn as_web_resource_request(Self) -> WebResourceRequest
}

///|
pub impl IsWebResourceRequest for WebResourceRequest with fn as_web_resource_request(
  self,
) {
  self
}

///|
pub extend WebResourceRequest with IsWebResourceRequest::{
  as_web_resource_request,
}

///|
pub impl @JavaLang.IsObject for WebResourceRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebResourceRequest with @JavaLang.IsObject::{as_object}

///|
let m_web_resource_request__get_method : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceRequest", b"getMethod", b"()Ljava/lang/String;", false,
)

///|
/// Gets the method associated with the request, for example "GET".
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceRequest#getMethod()>
pub fn WebResourceRequest::get_method(self : WebResourceRequest) -> String? {
  let value = m_web_resource_request__get_method.invoke_string_0(self.0)
  value
}

///|
let m_web_resource_request__has_gesture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceRequest", b"hasGesture", b"()Z", false,
)

///|
/// Gets whether a gesture (such as a click) was associated with the request.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceRequest#hasGesture()>
pub fn WebResourceRequest::has_gesture(self : WebResourceRequest) -> Bool {
  let value = m_web_resource_request__has_gesture.invoke_bool_0(self.0)
  value
}

///|
let m_web_resource_request__is_for_main_frame : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceRequest", b"isForMainFrame", b"()Z", false,
)

///|
/// Gets whether the request was made in order to fetch the main frame's document.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceRequest#isForMainFrame()>
pub fn WebResourceRequest::is_for_main_frame(self : WebResourceRequest) -> Bool {
  let value = m_web_resource_request__is_for_main_frame.invoke_bool_0(self.0)
  value
}

///|
let m_web_resource_request__is_redirect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceRequest", b"isRedirect", b"()Z", false,
)

///|
/// Gets whether the request was a result of a server-side redirect.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceRequest#isRedirect()>
pub fn WebResourceRequest::is_redirect(self : WebResourceRequest) -> Bool {
  let value = m_web_resource_request__is_redirect.invoke_bool_0(self.0)
  value
}

///|
let m_web_resource_request__request_headers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceRequest", b"getRequestHeaders", b"()Ljava/util/Map;",
  false,
)

///|
/// Gets the headers associated with the request.
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceRequest#getRequestHeaders()>
pub fn WebResourceRequest::request_headers(
  self : WebResourceRequest,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.JString]? {
  let value = m_web_resource_request__request_headers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_web_resource_request__url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebResourceRequest", b"getUrl", b"()Landroid/net/Uri;", false,
)

///|
/// Gets the URL for which the resource request was made.
/// Docs: <https://developer.android.com/reference/android/webkit/WebResourceRequest#getUrl()>
pub fn WebResourceRequest::url(self : WebResourceRequest) -> @AndroidNet.Uri? {
  let value = m_web_resource_request__url.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebResourceRequest::cast(
  obj : T,
) -> WebResourceRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
