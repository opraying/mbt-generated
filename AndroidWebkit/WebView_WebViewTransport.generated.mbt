///|
/// Transportation object for returning WebView across thread boundaries.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.WebViewTransport>
/// java: android.webkit.WebView$WebViewTransport
pub struct WebView_WebViewTransport(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebView_WebViewTransport with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebView_WebViewTransport with fn from_jobject(
  obj,
) {
  WebView_WebViewTransport(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebView_WebViewTransport with fn static_class_name() {
  Some(b"android/webkit/WebView$WebViewTransport")
}

///|
pub impl Eq for WebView_WebViewTransport with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebView_WebViewTransport with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebView_WebViewTransport with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebView_WebViewTransport with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebView_WebViewTransport with Eq::{equal, not_equal}

///|
pub extend WebView_WebViewTransport with Hash::{hash_combine, hash}

///|
pub extend WebView_WebViewTransport with Show::{output, to_string}

///|
pub impl @debug.Debug for WebView_WebViewTransport with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebView_WebViewTransport",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebView_WebViewTransport with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebView_WebViewTransport {
  fn as_web_view_web_view_transport(Self) -> WebView_WebViewTransport
}

///|
pub impl IsWebView_WebViewTransport for WebView_WebViewTransport with fn as_web_view_web_view_transport(
  self,
) {
  self
}

///|
pub extend WebView_WebViewTransport with IsWebView_WebViewTransport::{
  as_web_view_web_view_transport,
}

///|
pub impl @JavaLang.IsObject for WebView_WebViewTransport with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebView_WebViewTransport with @JavaLang.IsObject::{as_object}

///|
let m_web_view_web_view_transport__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView$WebViewTransport", b"<init>", b"(Landroid/webkit/WebView;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.WebViewTransport#WebViewTransport(android.webkit.WebView)>
pub fn[T : IsWebView] WebView_WebViewTransport::new(
  arg0 : T,
) -> WebView_WebViewTransport {
  let made = m_web_view_web_view_transport__new.invoke_new_obj(
    arg0.as_web_view().as_jobject(),
  )
  match made {
    Some(obj) => WebView_WebViewTransport::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebView_WebViewTransport::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view_web_view_transport__set_web_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView$WebViewTransport", b"setWebView", b"(Landroid/webkit/WebView;)V",
  false,
)

///|
/// Sets the WebView to the transportation object.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.WebViewTransport#setWebView(android.webkit.WebView)>
pub fn[T : IsWebView] WebView_WebViewTransport::set_web_view(
  self : WebView_WebViewTransport,
  webview : T?,
) -> Unit {
  let held0 = match webview {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_web_view().as_jobject()
  }
  m_web_view_web_view_transport__set_web_view.invoke_void_obj(self.0, held0)
}

///|
let m_web_view_web_view_transport__web_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebView$WebViewTransport", b"getWebView", b"()Landroid/webkit/WebView;",
  false,
)

///|
/// Gets the WebView object.
/// Docs: <https://developer.android.com/reference/android/webkit/WebView.WebViewTransport#getWebView()>
pub fn WebView_WebViewTransport::web_view(
  self : WebView_WebViewTransport,
) -> WebView? {
  let value = m_web_view_web_view_transport__web_view.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebView::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebView_WebViewTransport::cast(
  obj : T,
) -> WebView_WebViewTransport? {
  @JniRuntime.cast(obj.as_jobject())
}
