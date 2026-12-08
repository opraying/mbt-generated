///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient>
/// java: android.webkit.WebViewClient
pub struct WebViewClient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewClient with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewClient with fn from_jobject(obj) {
  WebViewClient(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewClient with fn static_class_name() {
  Some(b"android/webkit/WebViewClient")
}

///|
pub impl Eq for WebViewClient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewClient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewClient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewClient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewClient with Eq::{equal, not_equal}

///|
pub extend WebViewClient with Hash::{hash_combine, hash}

///|
pub extend WebViewClient with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewClient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewClient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewClient with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewClient {
  fn as_web_view_client(Self) -> WebViewClient
}

///|
pub impl IsWebViewClient for WebViewClient with fn as_web_view_client(self) {
  self
}

///|
pub extend WebViewClient with IsWebViewClient::{as_web_view_client}

///|
pub impl @JavaLang.IsObject for WebViewClient with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewClient with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_AUTHENTICATION>
pub const WebViewClient_ERROR_AUTHENTICATION : Int32 = -4

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_BAD_URL>
pub const WebViewClient_ERROR_BAD_URL : Int32 = -12

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_CONNECT>
pub const WebViewClient_ERROR_CONNECT : Int32 = -6

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_FAILED_SSL_HANDSHAKE>
pub const WebViewClient_ERROR_FAILED_SSL_HANDSHAKE : Int32 = -11

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_FILE>
pub const WebViewClient_ERROR_FILE : Int32 = -13

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_FILE_NOT_FOUND>
pub const WebViewClient_ERROR_FILE_NOT_FOUND : Int32 = -14

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_HOST_LOOKUP>
pub const WebViewClient_ERROR_HOST_LOOKUP : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_IO>
pub const WebViewClient_ERROR_IO : Int32 = -7

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_PROXY_AUTHENTICATION>
pub const WebViewClient_ERROR_PROXY_AUTHENTICATION : Int32 = -5

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_REDIRECT_LOOP>
pub const WebViewClient_ERROR_REDIRECT_LOOP : Int32 = -9

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_TIMEOUT>
pub const WebViewClient_ERROR_TIMEOUT : Int32 = -8

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_TOO_MANY_REQUESTS>
pub const WebViewClient_ERROR_TOO_MANY_REQUESTS : Int32 = -15

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_UNKNOWN>
pub const WebViewClient_ERROR_UNKNOWN : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_UNSAFE_RESOURCE>
pub const WebViewClient_ERROR_UNSAFE_RESOURCE : Int32 = -16

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_UNSUPPORTED_AUTH_SCHEME>
pub const WebViewClient_ERROR_UNSUPPORTED_AUTH_SCHEME : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#ERROR_UNSUPPORTED_SCHEME>
pub const WebViewClient_ERROR_UNSUPPORTED_SCHEME : Int32 = -10

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#SAFE_BROWSING_THREAT_BILLING>
pub const WebViewClient_SAFE_BROWSING_THREAT_BILLING : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#SAFE_BROWSING_THREAT_MALWARE>
pub const WebViewClient_SAFE_BROWSING_THREAT_MALWARE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#SAFE_BROWSING_THREAT_PHISHING>
pub const WebViewClient_SAFE_BROWSING_THREAT_PHISHING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#SAFE_BROWSING_THREAT_UNKNOWN>
pub const WebViewClient_SAFE_BROWSING_THREAT_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#SAFE_BROWSING_THREAT_UNWANTED_SOFTWARE>
pub const WebViewClient_SAFE_BROWSING_THREAT_UNWANTED_SOFTWARE : Int32 = 3

///|
let m_web_view_client__do_update_visited_history : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"doUpdateVisitedHistory", b"(Landroid/webkit/WebView;Ljava/lang/String;Z)V",
  false,
)

///|
/// Notify the host application to update its visited links database.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#doUpdateVisitedHistory(android.webkit.WebView,%20java.lang.String,%20boolean)>
pub fn[T : IsWebView] WebViewClient::do_update_visited_history(
  self : WebViewClient,
  view : T,
  url : String,
  is_reload : Bool,
) -> Unit {
  let args = m_web_view_client__do_update_visited_history.borrow_args(3)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  args.set_bool(2, is_reload)
  m_web_view_client__do_update_visited_history.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view_client__do_update_visited_history.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_view_client__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#WebViewClient()>
pub fn WebViewClient::new() -> WebViewClient {
  let made = m_web_view_client__new.invoke_new_0()
  match made {
    Some(obj) => WebViewClient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewClient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view_client__on_form_resubmission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onFormResubmission", b"(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V",
  false,
)

///|
/// As the host application if the browser should resend data as the requested page was a result of a POST.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onFormResubmission(android.webkit.WebView,%20android.os.Message,%20android.os.Message)>
pub fn[T0 : IsWebView, T1 : @AndroidOs.IsMessage, T2 : @AndroidOs.IsMessage] WebViewClient::on_form_resubmission(
  self : WebViewClient,
  view : T0,
  dont_resend : T1,
  resend : T2,
) -> Unit {
  let args = m_web_view_client__on_form_resubmission.borrow_args(3)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = dont_resend.as_message().as_jobject()
  args.set_obj(1, held1)
  let held2 = resend.as_message().as_jobject()
  args.set_obj(2, held2)
  m_web_view_client__on_form_resubmission.invoke_void(self.0, args)
  m_web_view_client__on_form_resubmission.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_client__on_load_resource : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onLoadResource", b"(Landroid/webkit/WebView;Ljava/lang/String;)V",
  false,
)

///|
/// Notify the host application that the WebView will load the resource specified by the given url.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onLoadResource(android.webkit.WebView,%20java.lang.String)>
pub fn[T : IsWebView] WebViewClient::on_load_resource(
  self : WebViewClient,
  view : T,
  url : String,
) -> Unit {
  let args = m_web_view_client__on_load_resource.borrow_args(2)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  m_web_view_client__on_load_resource.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view_client__on_load_resource.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_view_client__on_page_commit_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onPageCommitVisible", b"(Landroid/webkit/WebView;Ljava/lang/String;)V",
  false,
)

///|
/// Notify the host application that `android.webkit.WebView` content left over from previous page navigations will no longer be drawn.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onPageCommitVisible(android.webkit.WebView,%20java.lang.String)>
pub fn[T : IsWebView] WebViewClient::on_page_commit_visible(
  self : WebViewClient,
  view : T,
  url : String,
) -> Unit {
  let args = m_web_view_client__on_page_commit_visible.borrow_args(2)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  m_web_view_client__on_page_commit_visible.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view_client__on_page_commit_visible.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_view_client__on_page_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onPageFinished", b"(Landroid/webkit/WebView;Ljava/lang/String;)V",
  false,
)

///|
/// Notify the host application that a page has finished loading.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onPageFinished(android.webkit.WebView,%20java.lang.String)>
pub fn[T : IsWebView] WebViewClient::on_page_finished(
  self : WebViewClient,
  view : T,
  url : String,
) -> Unit {
  let args = m_web_view_client__on_page_finished.borrow_args(2)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  m_web_view_client__on_page_finished.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view_client__on_page_finished.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_view_client__on_page_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onPageStarted", b"(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Notify the host application that a page has started loading.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onPageStarted(android.webkit.WebView,%20java.lang.String,%20android.graphics.Bitmap)>
pub fn[T0 : IsWebView, T2 : @AndroidGraphics.IsBitmap] WebViewClient::on_page_started(
  self : WebViewClient,
  view : T0,
  url : String,
  favicon : T2,
) -> Unit {
  let args = m_web_view_client__on_page_started.borrow_args(3)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  let held2 = favicon.as_bitmap().as_jobject()
  args.set_obj(2, held2)
  m_web_view_client__on_page_started.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view_client__on_page_started.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_client__on_received_client_cert_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onReceivedClientCertRequest", b"(Landroid/webkit/WebView;Landroid/webkit/ClientCertRequest;)V",
  false,
)

///|
/// Notify the host application to handle a SSL client certificate request.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onReceivedClientCertRequest(android.webkit.WebView,%20android.webkit.ClientCertRequest)>
pub fn[T0 : IsWebView, T1 : IsClientCertRequest] WebViewClient::on_received_client_cert_request(
  self : WebViewClient,
  view : T0,
  request : T1,
) -> Unit {
  m_web_view_client__on_received_client_cert_request.invoke_void_obj_obj(
    self.0,
    view.as_web_view().as_jobject(),
    request.as_client_cert_request().as_jobject(),
  )
}

///|
let m_web_view_client__on_received_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onReceivedError", b"(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Report an error to the host application.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onReceivedError(android.webkit.WebView,%20int,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsWebView] WebViewClient::on_received_error(
  self : WebViewClient,
  view : T,
  error_code : Int32,
  description : String,
  failing_url : String,
) -> Unit {
  let args = m_web_view_client__on_received_error.borrow_args(4)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, error_code)
  args.set_string(2, description)
  args.set_string(3, failing_url)
  m_web_view_client__on_received_error.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view_client__on_received_error.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_view_client__on_received_error_web_resource_request_web_resource_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onReceivedError", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V",
  false,
)

///|
/// Report web resource loading error to the host application.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onReceivedError(android.webkit.WebView,%20android.webkit.WebResourceRequest,%20android.webkit.WebResourceError)>
pub fn[T0 : IsWebView, T1 : IsWebResourceRequest, T2 : IsWebResourceError] WebViewClient::on_received_error_web_resource_request_web_resource_error(
  self : WebViewClient,
  view : T0,
  request : T1,
  error : T2,
) -> Unit {
  let args = m_web_view_client__on_received_error_web_resource_request_web_resource_error.borrow_args(
    3,
  )
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_web_resource_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = error.as_web_resource_error().as_jobject()
  args.set_obj(2, held2)
  m_web_view_client__on_received_error_web_resource_request_web_resource_error.invoke_void(
    self.0,
    args,
  )
  m_web_view_client__on_received_error_web_resource_request_web_resource_error.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_client__on_received_http_auth_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onReceivedHttpAuthRequest", b"(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Notifies the host application that the WebView received an HTTP authentication request.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onReceivedHttpAuthRequest(android.webkit.WebView,%20android.webkit.HttpAuthHandler,%20java.lang.String,%20java.lang.String)>
pub fn[T0 : IsWebView, T1 : IsHttpAuthHandler] WebViewClient::on_received_http_auth_request(
  self : WebViewClient,
  view : T0,
  handler : T1,
  host : String,
  realm : String,
) -> Unit {
  let args = m_web_view_client__on_received_http_auth_request.borrow_args(4)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = handler.as_http_auth_handler().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, host)
  args.set_string(3, realm)
  m_web_view_client__on_received_http_auth_request.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view_client__on_received_http_auth_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view_client__on_received_http_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onReceivedHttpError", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V",
  false,
)

///|
/// Notify the host application that an HTTP error has been received from the server while loading a resource.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onReceivedHttpError(android.webkit.WebView,%20android.webkit.WebResourceRequest,%20android.webkit.WebResourceResponse)>
pub fn[T0 : IsWebView, T1 : IsWebResourceRequest, T2 : IsWebResourceResponse] WebViewClient::on_received_http_error(
  self : WebViewClient,
  view : T0,
  request : T1,
  error_response : T2,
) -> Unit {
  let args = m_web_view_client__on_received_http_error.borrow_args(3)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_web_resource_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = error_response.as_web_resource_response().as_jobject()
  args.set_obj(2, held2)
  m_web_view_client__on_received_http_error.invoke_void(self.0, args)
  m_web_view_client__on_received_http_error.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_client__on_received_login_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onReceivedLoginRequest", b"(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Notify the host application that a request to automatically log in the user has been processed.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onReceivedLoginRequest(android.webkit.WebView,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsWebView] WebViewClient::on_received_login_request(
  self : WebViewClient,
  view : T,
  realm : String,
  account : String?,
  args_ : String,
) -> Unit {
  let args = m_web_view_client__on_received_login_request.borrow_args(4)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, realm)
  args.set_string_opt(2, account)
  args.set_string(3, args_)
  m_web_view_client__on_received_login_request.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view_client__on_received_login_request.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_view_client__on_received_ssl_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onReceivedSslError", b"(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V",
  false,
)

///|
/// Notifies the host application that an SSL error occurred while loading a resource.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onReceivedSslError(android.webkit.WebView,%20android.webkit.SslErrorHandler,%20android.net.http.SslError)>
pub fn[T0 : IsWebView, T1 : IsSslErrorHandler, T2 : @AndroidNetHttp.IsSslError] WebViewClient::on_received_ssl_error(
  self : WebViewClient,
  view : T0,
  handler : T1,
  error : T2,
) -> Unit {
  let args = m_web_view_client__on_received_ssl_error.borrow_args(3)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = handler.as_ssl_error_handler().as_jobject()
  args.set_obj(1, held1)
  let held2 = error.as_ssl_error().as_jobject()
  args.set_obj(2, held2)
  m_web_view_client__on_received_ssl_error.invoke_void(self.0, args)
  m_web_view_client__on_received_ssl_error.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_client__on_render_process_gone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onRenderProcessGone", b"(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z",
  false,
)

///|
/// Notify host application that the given WebView's render process has exited.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onRenderProcessGone(android.webkit.WebView,%20android.webkit.RenderProcessGoneDetail)>
pub fn[T0 : IsWebView, T1 : IsRenderProcessGoneDetail] WebViewClient::on_render_process_gone(
  self : WebViewClient,
  view : T0,
  detail : T1,
) -> Bool {
  let args = m_web_view_client__on_render_process_gone.borrow_args(2)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = detail.as_render_process_gone_detail().as_jobject()
  args.set_obj(1, held1)
  let value = m_web_view_client__on_render_process_gone.invoke_bool(
    self.0,
    args,
  )
  m_web_view_client__on_render_process_gone.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_web_view_client__on_safe_browsing_hit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onSafeBrowsingHit", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;ILandroid/webkit/SafeBrowsingResponse;)V",
  false,
)

///|
/// Notify the host application that a loading URL has been flagged by Safe Browsing.
/// Since: Android 27 (API 27) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onSafeBrowsingHit(android.webkit.WebView,%20android.webkit.WebResourceRequest,%20int,%20android.webkit.SafeBrowsingResponse)>
pub fn[T0 : IsWebView, T1 : IsWebResourceRequest, T3 : IsSafeBrowsingResponse] WebViewClient::on_safe_browsing_hit(
  self : WebViewClient,
  view : T0,
  request : T1,
  threat_type : Int32,
  callback : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(27)
  let args = m_web_view_client__on_safe_browsing_hit.borrow_args(4)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_web_resource_request().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, threat_type)
  let held3 = callback.as_safe_browsing_response().as_jobject()
  args.set_obj(3, held3)
  m_web_view_client__on_safe_browsing_hit.invoke_void(self.0, args)
  m_web_view_client__on_safe_browsing_hit.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
pub fn WebViewClient::on_safe_browsing_hit_available() -> Bool {
  @JniRuntime.api_available(27)
}

///|
let m_web_view_client__on_scale_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onScaleChanged", b"(Landroid/webkit/WebView;FF)V",
  false,
)

///|
/// Notify the host application that the scale applied to the WebView has changed.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onScaleChanged(android.webkit.WebView,%20float,%20float)>
pub fn[T : IsWebView] WebViewClient::on_scale_changed(
  self : WebViewClient,
  view : T,
  old_scale : Float,
  new_scale : Float,
) -> Unit {
  let args = m_web_view_client__on_scale_changed.borrow_args(3)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_f32(1, old_scale)
  args.set_f32(2, new_scale)
  m_web_view_client__on_scale_changed.invoke_void(self.0, args)
  m_web_view_client__on_scale_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_view_client__on_too_many_redirects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onTooManyRedirects", b"(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V",
  false,
)

///|
/// Notify the host application that there have been an excessive number of HTTP redirects.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onTooManyRedirects(android.webkit.WebView,%20android.os.Message,%20android.os.Message)>
pub fn[T0 : IsWebView, T1 : @AndroidOs.IsMessage, T2 : @AndroidOs.IsMessage] WebViewClient::on_too_many_redirects(
  self : WebViewClient,
  view : T0,
  cancel_msg : T1,
  continue_msg : T2,
) -> Unit {
  let args = m_web_view_client__on_too_many_redirects.borrow_args(3)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = cancel_msg.as_message().as_jobject()
  args.set_obj(1, held1)
  let held2 = continue_msg.as_message().as_jobject()
  args.set_obj(2, held2)
  m_web_view_client__on_too_many_redirects.invoke_void(self.0, args)
  m_web_view_client__on_too_many_redirects.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_client__on_unhandled_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onUnhandledKeyEvent", b"(Landroid/webkit/WebView;Landroid/view/KeyEvent;)V",
  false,
)

///|
/// Notify the host application that a key was not handled by the WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onUnhandledKeyEvent(android.webkit.WebView,%20android.view.KeyEvent)>
pub fn[T0 : IsWebView, T1 : @AndroidView.IsKeyEvent] WebViewClient::on_unhandled_key_event(
  self : WebViewClient,
  view : T0,
  event : T1,
) -> Unit {
  m_web_view_client__on_unhandled_key_event.invoke_void_obj_obj(
    self.0,
    view.as_web_view().as_jobject(),
    event.as_key_event().as_jobject(),
  )
}

///|
let m_web_view_client__should_intercept_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"shouldInterceptRequest", b"(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;",
  false,
)

///|
/// Notify the host application of a resource request and allow the application to return the data.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#shouldInterceptRequest(android.webkit.WebView,%20java.lang.String)>
pub fn[T : IsWebView] WebViewClient::should_intercept_request(
  self : WebViewClient,
  view : T,
  url : String,
) -> WebResourceResponse? {
  let args = m_web_view_client__should_intercept_request.borrow_args(2)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  let value = m_web_view_client__should_intercept_request.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_view_client__should_intercept_request.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(WebResourceResponse::from_jobject(obj))
  }
}

///|
let m_web_view_client__should_intercept_request_web_resource_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"shouldInterceptRequest", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;",
  false,
)

///|
/// Notify the host application of a resource request and allow the application to return the data.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#shouldInterceptRequest(android.webkit.WebView,%20android.webkit.WebResourceRequest)>
pub fn[T0 : IsWebView, T1 : IsWebResourceRequest] WebViewClient::should_intercept_request_web_resource_request(
  self : WebViewClient,
  view : T0,
  request : T1,
) -> WebResourceResponse? {
  let value = m_web_view_client__should_intercept_request_web_resource_request.invoke_obj_obj_obj(
    self.0,
    view.as_web_view().as_jobject(),
    request.as_web_resource_request().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WebResourceResponse::from_jobject(obj))
  }
}

///|
let m_web_view_client__should_override_key_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"shouldOverrideKeyEvent", b"(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Give the host application a chance to handle the key event synchronously.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#shouldOverrideKeyEvent(android.webkit.WebView,%20android.view.KeyEvent)>
pub fn[T0 : IsWebView, T1 : @AndroidView.IsKeyEvent] WebViewClient::should_override_key_event(
  self : WebViewClient,
  view : T0,
  event : T1,
) -> Bool {
  let args = m_web_view_client__should_override_key_event.borrow_args(2)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_key_event().as_jobject()
  args.set_obj(1, held1)
  let value = m_web_view_client__should_override_key_event.invoke_bool(
    self.0,
    args,
  )
  m_web_view_client__should_override_key_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_web_view_client__should_override_url_loading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"shouldOverrideUrlLoading", b"(Landroid/webkit/WebView;Ljava/lang/String;)Z",
  false,
)

///|
/// Give the host application a chance to take control when a URL is about to be loaded in the current WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#shouldOverrideUrlLoading(android.webkit.WebView,%20java.lang.String)>
pub fn[T : IsWebView] WebViewClient::should_override_url_loading(
  self : WebViewClient,
  view : T,
  url : String,
) -> Bool {
  let args = m_web_view_client__should_override_url_loading.borrow_args(2)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  let value = m_web_view_client__should_override_url_loading.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_view_client__should_override_url_loading.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_web_view_client__should_override_url_loading_web_resource_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"shouldOverrideUrlLoading", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z",
  false,
)

///|
/// Give the host application a chance to take control when a URL is about to be loaded in the current WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#shouldOverrideUrlLoading(android.webkit.WebView,%20android.webkit.WebResourceRequest)>
pub fn[T0 : IsWebView, T1 : IsWebResourceRequest] WebViewClient::should_override_url_loading_web_resource_request(
  self : WebViewClient,
  view : T0,
  request : T1,
) -> Bool {
  let args = m_web_view_client__should_override_url_loading_web_resource_request.borrow_args(
    2,
  )
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_web_resource_request().as_jobject()
  args.set_obj(1, held1)
  let value = m_web_view_client__should_override_url_loading_web_resource_request.invoke_bool(
    self.0,
    args,
  )
  m_web_view_client__should_override_url_loading_web_resource_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewClient::cast(
  obj : T,
) -> WebViewClient? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// MoonBit side of `mbt.sub.android.webkit.WebViewClient`, a generated Java subclass of this type.
/// Each method gets the Java object first. A `raise` becomes a
/// `RuntimeException` in Java. Methods marked `= _` default to nothing (when
/// void auto-super runs first) or call `super_<method>`.
pub(open) trait WebViewClientImpl {
  fn should_override_url_loading(Self, WebViewClient, WebView?, String?) -> Bool raise = _
  fn should_override_url_loading_web_resource_request(
    Self,
    WebViewClient,
    WebView?,
    WebResourceRequest?,
  ) -> Bool raise = _
  fn on_page_started(
    Self,
    WebViewClient,
    WebView?,
    String?,
    @AndroidGraphics.Bitmap?,
  ) -> Unit raise = _
  fn on_page_finished(Self, WebViewClient, WebView?, String?) -> Unit raise = _
  fn should_intercept_request(Self, WebViewClient, WebView?, String?) -> WebResourceResponse? raise = _
  fn should_intercept_request_web_resource_request(
    Self,
    WebViewClient,
    WebView?,
    WebResourceRequest?,
  ) -> WebResourceResponse? raise = _
  fn on_received_error(Self, WebViewClient, WebView?, Int32, String?, String?) -> Unit raise = _
  fn on_received_error_web_resource_request_web_resource_error(
    Self,
    WebViewClient,
    WebView?,
    WebResourceRequest?,
    WebResourceError?,
  ) -> Unit raise = _
}

///|
let m_web_view_client_super_should_override_url_loading : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"shouldOverrideUrlLoading", b"(Landroid/webkit/WebView;Ljava/lang/String;)Z",
  false,
)

///|
/// Calls `super.shouldOverrideUrlLoading` non-virtually on `android.webkit.WebViewClient`.
pub fn WebViewClient::super_should_override_url_loading(
  self : WebViewClient,
  a0 : WebView?,
  a1 : String?,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/webkit/WebViewClient") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_web_view_client_super_should_override_url_loading.borrow_args(2)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, a1)
  let value = m_web_view_client_super_should_override_url_loading.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  args.drop_locals()
  m_web_view_client_super_should_override_url_loading.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_web_view_client_super_should_override_url_loading_web_resource_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"shouldOverrideUrlLoading", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z",
  false,
)

///|
/// Calls `super.shouldOverrideUrlLoading` non-virtually on `android.webkit.WebViewClient`.
pub fn WebViewClient::super_should_override_url_loading_web_resource_request(
  self : WebViewClient,
  a0 : WebView?,
  a1 : WebResourceRequest?,
) -> Bool raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/webkit/WebViewClient") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_web_view_client_super_should_override_url_loading_web_resource_request.borrow_args(
    2,
  )
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a1 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_web_view_client_super_should_override_url_loading_web_resource_request.invoke_nonvirtual_bool(
    self.0,
    super_cls,
    args,
  )
  m_web_view_client_super_should_override_url_loading_web_resource_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_web_view_client_super_on_page_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onPageStarted", b"(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Calls `super.onPageStarted` non-virtually on `android.webkit.WebViewClient`.
pub fn WebViewClient::super_on_page_started(
  self : WebViewClient,
  a0 : WebView?,
  a1 : String?,
  a2 : @AndroidGraphics.Bitmap?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/webkit/WebViewClient") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_web_view_client_super_on_page_started.borrow_args(3)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, a1)
  let held2 = match a2 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(2, held2)
  m_web_view_client_super_on_page_started.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  args.drop_locals()
  m_web_view_client_super_on_page_started.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
let m_web_view_client_super_on_page_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onPageFinished", b"(Landroid/webkit/WebView;Ljava/lang/String;)V",
  false,
)

///|
/// Calls `super.onPageFinished` non-virtually on `android.webkit.WebViewClient`.
pub fn WebViewClient::super_on_page_finished(
  self : WebViewClient,
  a0 : WebView?,
  a1 : String?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/webkit/WebViewClient") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_web_view_client_super_on_page_finished.borrow_args(2)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, a1)
  m_web_view_client_super_on_page_finished.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  args.drop_locals()
  m_web_view_client_super_on_page_finished.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_web_view_client_super_should_intercept_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"shouldInterceptRequest", b"(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;",
  false,
)

///|
/// Calls `super.shouldInterceptRequest` non-virtually on `android.webkit.WebViewClient`.
pub fn WebViewClient::super_should_intercept_request(
  self : WebViewClient,
  a0 : WebView?,
  a1 : String?,
) -> WebResourceResponse? raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/webkit/WebViewClient") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_web_view_client_super_should_intercept_request.borrow_args(2)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_string_opt(1, a1)
  let value = m_web_view_client_super_should_intercept_request.invoke_nonvirtual_obj(
    self.0,
    super_cls,
    args,
  )
  args.drop_locals()
  m_web_view_client_super_should_intercept_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(WebResourceResponse::from_jobject(obj))
  }
}

///|
let m_web_view_client_super_should_intercept_request_web_resource_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"shouldInterceptRequest", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;",
  false,
)

///|
/// Calls `super.shouldInterceptRequest` non-virtually on `android.webkit.WebViewClient`.
pub fn WebViewClient::super_should_intercept_request_web_resource_request(
  self : WebViewClient,
  a0 : WebView?,
  a1 : WebResourceRequest?,
) -> WebResourceResponse? raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/webkit/WebViewClient") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_web_view_client_super_should_intercept_request_web_resource_request.borrow_args(
    2,
  )
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a1 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_web_view_client_super_should_intercept_request_web_resource_request.invoke_nonvirtual_obj(
    self.0,
    super_cls,
    args,
  )
  m_web_view_client_super_should_intercept_request_web_resource_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(WebResourceResponse::from_jobject(obj))
  }
}

///|
let m_web_view_client_super_on_received_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onReceivedError", b"(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Calls `super.onReceivedError` non-virtually on `android.webkit.WebViewClient`.
pub fn WebViewClient::super_on_received_error(
  self : WebViewClient,
  a0 : WebView?,
  a1 : Int32,
  a2 : String?,
  a3 : String?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/webkit/WebViewClient") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_web_view_client_super_on_received_error.borrow_args(4)
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  args.set_i32(1, a1)
  args.set_string_opt(2, a2)
  args.set_string_opt(3, a3)
  m_web_view_client_super_on_received_error.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  args.drop_locals()
  m_web_view_client_super_on_received_error.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

///|
let m_web_view_client_super_on_received_error_web_resource_request_web_resource_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebViewClient", b"onReceivedError", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V",
  false,
)

///|
/// Calls `super.onReceivedError` non-virtually on `android.webkit.WebViewClient`.
pub fn WebViewClient::super_on_received_error_web_resource_request_web_resource_error(
  self : WebViewClient,
  a0 : WebView?,
  a1 : WebResourceRequest?,
  a2 : WebResourceError?,
) -> Unit raise @JniRuntime.JniError {
  let super_cls = match
    @JniRuntime.cached_class(b"android/webkit/WebViewClient") {
    Some(c) => c
    None => raise @JniRuntime.JniError::Missing
  }
  let args = m_web_view_client_super_on_received_error_web_resource_request_web_resource_error.borrow_args(
    3,
  )
  let held0 = match a0 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match a1 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match a2 {
    None => @JniRuntime.null_object()
    Some(v) => v.as_jobject()
  }
  args.set_obj(2, held2)
  m_web_view_client_super_on_received_error_web_resource_request_web_resource_error.invoke_nonvirtual_void(
    self.0,
    super_cls,
    args,
  )
  m_web_view_client_super_on_received_error_web_resource_request_web_resource_error.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
/// Calls `super.shouldOverrideUrlLoading`.
impl WebViewClientImpl with fn should_override_url_loading(_self, host, a0, a1) {
  WebViewClient::super_should_override_url_loading(host, a0, a1)
}

///|
/// Calls `super.shouldOverrideUrlLoading`.
impl WebViewClientImpl with fn should_override_url_loading_web_resource_request(
  _self,
  host,
  a0,
  a1,
) {
  WebViewClient::super_should_override_url_loading_web_resource_request(
    host, a0, a1,
  )
}

///|
/// Java already ran `super.onPageStarted`.
impl WebViewClientImpl with fn on_page_started(_self, _host, _a0, _a1, _a2) {
  ()
}

///|
/// Java already ran `super.onPageFinished`.
impl WebViewClientImpl with fn on_page_finished(_self, _host, _a0, _a1) {
  ()
}

///|
/// Calls `super.shouldInterceptRequest`.
impl WebViewClientImpl with fn should_intercept_request(_self, host, a0, a1) {
  WebViewClient::super_should_intercept_request(host, a0, a1)
}

///|
/// Calls `super.shouldInterceptRequest`.
impl WebViewClientImpl with fn should_intercept_request_web_resource_request(
  _self,
  host,
  a0,
  a1,
) {
  WebViewClient::super_should_intercept_request_web_resource_request(
    host, a0, a1,
  )
}

///|
/// Java already ran `super.onReceivedError`.
impl WebViewClientImpl with fn on_received_error(
  _self,
  _host,
  _a0,
  _a1,
  _a2,
  _a3,
) {
  ()
}

///|
/// Java already ran `super.onReceivedError`.
impl WebViewClientImpl with fn on_received_error_web_resource_request_web_resource_error(
  _self,
  _host,
  _a0,
  _a1,
  _a2,
) {
  ()
}

///|
fn dispatch_web_view_client_impl(
  target : &WebViewClientImpl,
  obj : @JniRuntime.JObject,
  key : String,
  args : Array[@JniRuntime.JObject?],
) -> @JniRuntime.JObject? raise {
  ignore(args)
  let host : WebViewClient = WebViewClient::from_jobject(obj)
  match key {
    "should_override_url_loading" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(WebView::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      Some(
        @JniRuntime.box_bool(target.should_override_url_loading(host, a0, a1)),
      )
    }
    "should_override_url_loading_web_resource_request" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(WebView::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(WebResourceRequest::from_jobject(obj))
      }
      Some(
        @JniRuntime.box_bool(
          target.should_override_url_loading_web_resource_request(host, a0, a1),
        ),
      )
    }
    "on_page_started" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(WebView::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      let a2 = match args[3] {
        None => None
        Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
      }
      target.on_page_started(host, a0, a1, a2)
      None
    }
    "on_page_finished" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(WebView::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      target.on_page_finished(host, a0, a1)
      None
    }
    "should_intercept_request" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(WebView::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      match target.should_intercept_request(host, a0, a1) {
        None => None
        Some(value) => Some(value.as_jobject())
      }
    }
    "should_intercept_request_web_resource_request" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(WebView::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(WebResourceRequest::from_jobject(obj))
      }
      match target.should_intercept_request_web_resource_request(host, a0, a1) {
        None => None
        Some(value) => Some(value.as_jobject())
      }
    }
    "on_received_error" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(WebView::from_jobject(obj))
      }
      let a1 = @JniRuntime.unbox_int(args[2])
      let a2 = match args[3] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      let a3 = match args[4] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      target.on_received_error(host, a0, a1, a2, a3)
      None
    }
    "on_received_error_web_resource_request_web_resource_error" => {
      let a0 = match args[1] {
        None => None
        Some(obj) => Some(WebView::from_jobject(obj))
      }
      let a1 = match args[2] {
        None => None
        Some(obj) => Some(WebResourceRequest::from_jobject(obj))
      }
      let a2 = match args[3] {
        None => None
        Some(obj) => Some(WebResourceError::from_jobject(obj))
      }
      target.on_received_error_web_resource_request_web_resource_error(
        host, a0, a1, a2,
      )
      None
    }
    _ => None
  }
}

///|
let m_web_view_client_impl_new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"mbt/sub/android/webkit/WebViewClient", b"<init>", b"(J)V", false,
)

///|
/// A new `mbt.sub.android.webkit.WebViewClient` whose overridden methods call `target`.
/// The Java object owns `target`: it is released after the object is
/// collected. Keep a `JWeak`, not the object itself, inside `target`.
pub fn WebViewClient::from_impl(
  target : &WebViewClientImpl,
) -> WebViewClient raise @JniRuntime.JniError {
  let handle = @JniRuntime.pin_override((obj, key, args) => {
    dispatch_web_view_client_impl(target, obj, key, args)
  })
  let args = @JniRuntime.Args::make(1)
  args.set_i64(0, handle)
  let made = m_web_view_client_impl_new.invoke_new(args)
  match made {
    Some(obj) => WebViewClient::from_jobject(obj)
    None => {
      @JniRuntime.drop_override(handle)
      @JniRuntime.check_jni()
      raise @JniRuntime.JniError::Missing
    }
  }
}

///|
/// Java code that creates `mbt.sub.android.webkit.WebViewClient` itself (WorkManager, FragmentManager,
/// a manifest entry) gets its MoonBit side from `make`. One factory per class:
/// raises `JniError` (`IllegalStateException`) when one is registered already;
/// use `WebViewClient::replace_impl_factory` to swap it.
pub fn WebViewClient::register_impl_factory(
  make : (WebViewClient) -> &WebViewClientImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.register_override_factory(
    "mbt/sub/android/webkit/WebViewClient",
    obj => {
      let target = make(WebViewClient::from_jobject(obj))
      @JniRuntime.pin_override((stub, key, args) => {
        dispatch_web_view_client_impl(target, stub, key, args)
      })
    },
  )
}

///|
/// Installs `make` as the factory of `mbt.sub.android.webkit.WebViewClient`, replacing an earlier one
/// (or registering the first). A Java constructor already running the old
/// factory finishes with it; the old factory is released after.
pub fn WebViewClient::replace_impl_factory(
  make : (WebViewClient) -> &WebViewClientImpl raise,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.replace_override_factory("mbt/sub/android/webkit/WebViewClient", obj => {
    let target = make(WebViewClient::from_jobject(obj))
    @JniRuntime.pin_override((stub, key, args) => {
      dispatch_web_view_client_impl(target, stub, key, args)
    })
  })
}

///|
/// `mbt.sub.android.webkit.WebViewClient`, for `Class` arguments and manifests.
pub fn WebViewClient::impl_class_name() -> String {
  "mbt.sub.android.webkit.WebViewClient"
}
