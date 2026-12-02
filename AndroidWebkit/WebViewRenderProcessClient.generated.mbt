/// Used to receive callbacks on `WebView` renderer events.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewRenderProcessClient>
/// java: android.webkit.WebViewRenderProcessClient
pub struct WebViewRenderProcessClient(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WebViewRenderProcessClient with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WebViewRenderProcessClient with from_jobject(obj) {
  WebViewRenderProcessClient(obj)
}

pub impl @JniRuntime.JavaObject for WebViewRenderProcessClient with static_class_name() {
  Some(b"android/webkit/WebViewRenderProcessClient")
}

pub impl Eq for WebViewRenderProcessClient with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WebViewRenderProcessClient with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WebViewRenderProcessClient with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WebViewRenderProcessClient with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WebViewRenderProcessClient with Eq::{equal, not_equal}

pub extend WebViewRenderProcessClient with Hash::{hash_combine, hash}

pub extend WebViewRenderProcessClient with Show::{output, to_string}

pub impl @debug.Debug for WebViewRenderProcessClient with to_repr(self) {
  @debug.Repr::opaque_("WebViewRenderProcessClient", @debug.Repr::literal(self.0.to_string()))
}

pub extend WebViewRenderProcessClient with @debug.Debug::{to_repr}

pub(open) trait IsWebViewRenderProcessClient {
  as_web_view_render_process_client(Self) -> WebViewRenderProcessClient
}

pub impl IsWebViewRenderProcessClient for WebViewRenderProcessClient with as_web_view_render_process_client(self) {
  self
}

pub extend WebViewRenderProcessClient with IsWebViewRenderProcessClient::{as_web_view_render_process_client}

pub impl @JavaLang.IsObject for WebViewRenderProcessClient with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend WebViewRenderProcessClient with @JavaLang.IsObject::{as_object}

let m_web_view_render_process_client__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/webkit/WebViewRenderProcessClient", b"<init>", b"()V", false)
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewRenderProcessClient#WebViewRenderProcessClient()>
pub fn WebViewRenderProcessClient::new() -> WebViewRenderProcessClient raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_web_view_render_process_client__new.invoke_new_0()
  match made {
    Some(obj) => WebViewRenderProcessClient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewRenderProcessClient::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn WebViewRenderProcessClient::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_web_view_render_process_client__on_render_process_responsive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/webkit/WebViewRenderProcessClient", b"onRenderProcessResponsive", b"(Landroid/webkit/WebView;Landroid/webkit/WebViewRenderProcess;)V", false)
/// Called once when an unresponsive renderer currently associated with `view` becomes responsive.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewRenderProcessClient#onRenderProcessResponsive(android.webkit.WebView,%20android.webkit.WebViewRenderProcess)>
pub fn[T0 : IsWebView, T1 : IsWebViewRenderProcess] WebViewRenderProcessClient::on_render_process_responsive(self : WebViewRenderProcessClient, view : T0, renderer : T1?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_web_view_render_process_client__on_render_process_responsive.borrow_args(2)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match renderer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_web_view_render_process().as_jobject()
  }
  args.set_obj(1, held1)
  m_web_view_render_process_client__on_render_process_responsive.invoke_void(self.0, args)
  m_web_view_render_process_client__on_render_process_responsive.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn WebViewRenderProcessClient::on_render_process_responsive_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_web_view_render_process_client__on_render_process_unresponsive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/webkit/WebViewRenderProcessClient", b"onRenderProcessUnresponsive", b"(Landroid/webkit/WebView;Landroid/webkit/WebViewRenderProcess;)V", false)
/// Called when the renderer currently associated with `view` becomes unresponsive as a result of a long running blocking task such as the execution of JavaScript.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewRenderProcessClient#onRenderProcessUnresponsive(android.webkit.WebView,%20android.webkit.WebViewRenderProcess)>
pub fn[T0 : IsWebView, T1 : IsWebViewRenderProcess] WebViewRenderProcessClient::on_render_process_unresponsive(self : WebViewRenderProcessClient, view : T0, renderer : T1?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_web_view_render_process_client__on_render_process_unresponsive.borrow_args(2)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match renderer {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_web_view_render_process().as_jobject()
  }
  args.set_obj(1, held1)
  m_web_view_render_process_client__on_render_process_unresponsive.invoke_void(self.0, args)
  m_web_view_render_process_client__on_render_process_unresponsive.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn WebViewRenderProcessClient::on_render_process_unresponsive_available() -> Bool {
  @JniRuntime.api_available(29)
}

pub fn[T : @JniRuntime.JavaObject] WebViewRenderProcessClient::cast(obj : T) -> WebViewRenderProcessClient? {
  @JniRuntime.cast(obj.as_jobject())
}

