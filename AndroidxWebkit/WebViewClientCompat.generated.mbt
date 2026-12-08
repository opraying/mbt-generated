///|
/// Compatibility version of `android.webkit.WebViewClient`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat>
/// java: androidx.webkit.WebViewClientCompat
pub struct WebViewClientCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewClientCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewClientCompat with fn from_jobject(
  obj,
) {
  WebViewClientCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewClientCompat with fn static_class_name() {
  Some(b"androidx/webkit/WebViewClientCompat")
}

///|
pub impl Eq for WebViewClientCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewClientCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewClientCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewClientCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewClientCompat with Eq::{equal, not_equal}

///|
pub extend WebViewClientCompat with Hash::{hash_combine, hash}

///|
pub extend WebViewClientCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewClientCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewClientCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewClientCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewClientCompat {
  fn as_web_view_client_compat(Self) -> WebViewClientCompat
}

///|
pub impl IsWebViewClientCompat for WebViewClientCompat with fn as_web_view_client_compat(
  self,
) {
  self
}

///|
pub extend WebViewClientCompat with IsWebViewClientCompat::{
  as_web_view_client_compat,
}

///|
pub impl @AndroidWebkit.IsWebViewClient for WebViewClientCompat with fn as_web_view_client(
  self,
) {
  @AndroidWebkit.WebViewClient::from_jobject(self.0)
}

///|
pub extend WebViewClientCompat with @AndroidWebkit.IsWebViewClient::{
  as_web_view_client,
}

///|
pub impl @JavaLang.IsObject for WebViewClientCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewClientCompat with @JavaLang.IsObject::{as_object}

///|
pub impl @OrgChromiumSupport_lib_boundary.IsFeatureFlagHolderBoundaryInterface for WebViewClientCompat with fn as_feature_flag_holder_boundary_interface(
  self,
) {
  @OrgChromiumSupport_lib_boundary.FeatureFlagHolderBoundaryInterface::from_jobject(
    self.0,
  )
}

///|
pub extend WebViewClientCompat with @OrgChromiumSupport_lib_boundary.IsFeatureFlagHolderBoundaryInterface::{
  as_feature_flag_holder_boundary_interface,
}

///|
pub impl @OrgChromiumSupport_lib_boundary.IsWebViewClientBoundaryInterface for WebViewClientCompat with fn as_web_view_client_boundary_interface(
  self,
) {
  @OrgChromiumSupport_lib_boundary.WebViewClientBoundaryInterface::from_jobject(
    self.0,
  )
}

///|
pub extend WebViewClientCompat with @OrgChromiumSupport_lib_boundary.IsWebViewClientBoundaryInterface::{
  as_web_view_client_boundary_interface,
}

///|
let m_web_view_client_compat__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewClientCompat", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat#WebViewClientCompat()>
pub fn WebViewClientCompat::new() -> WebViewClientCompat {
  let made = m_web_view_client_compat__new.invoke_new_0()
  match made {
    Some(obj) => WebViewClientCompat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewClientCompat::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_view_client_compat__on_page_commit_visible : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewClientCompat", b"onPageCommitVisible", b"(Landroid/webkit/WebView;Ljava/lang/String;)V",
  false,
)

///|
/// Notify the host application that `android.webkit.WebView` content left over from previous page navigations will no longer be drawn.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat#onPageCommitVisible(android.webkit.WebView,%20java.lang.String)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewClientCompat::on_page_commit_visible(
  self : WebViewClientCompat,
  view : T,
  url : String,
) -> Unit {
  let args = m_web_view_client_compat__on_page_commit_visible.borrow_args(2)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  m_web_view_client_compat__on_page_commit_visible.invoke_void(self.0, args)
  args.drop_locals()
  m_web_view_client_compat__on_page_commit_visible.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_view_client_compat__on_received_error_web_resource_request_invocation_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewClientCompat", b"onReceivedError", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Ljava/lang/reflect/InvocationHandler;)V",
  false,
)

///|
/// Invoked by chromium (for WebView APks 67+) for the `onReceivedError` event.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat#onReceivedError(android.webkit.WebView,%20android.webkit.WebResourceRequest,%20java.lang.reflect.InvocationHandler)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @AndroidWebkit.IsWebResourceRequest,
  T2 : @JavaLangReflect.IsInvocationHandler,
] WebViewClientCompat::on_received_error_web_resource_request_invocation_handler(
  self : WebViewClientCompat,
  view : T0,
  request : T1,
  handler : T2,
) -> Unit {
  let args = m_web_view_client_compat__on_received_error_web_resource_request_invocation_handler.borrow_args(
    3,
  )
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_web_resource_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = handler.as_invocation_handler().as_jobject()
  args.set_obj(2, held2)
  m_web_view_client_compat__on_received_error_web_resource_request_invocation_handler.invoke_void(
    self.0,
    args,
  )
  m_web_view_client_compat__on_received_error_web_resource_request_invocation_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_client_compat__on_received_error_web_resource_request_web_resource_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewClientCompat", b"onReceivedError", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V",
  false,
)

///|
/// Applications are not meant to override this, and should instead override the non-final #onReceivedError(WebView, WebResourceRequest, WebResourceErrorCompat)} method.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat#onReceivedError(android.webkit.WebView,%20android.webkit.WebResourceRequest,%20android.webkit.WebResourceError)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @AndroidWebkit.IsWebResourceRequest,
  T2 : @AndroidWebkit.IsWebResourceError,
] WebViewClientCompat::on_received_error_web_resource_request_web_resource_error(
  self : WebViewClientCompat,
  view : T0,
  request : T1,
  error : T2,
) -> Unit {
  let args = m_web_view_client_compat__on_received_error_web_resource_request_web_resource_error.borrow_args(
    3,
  )
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_web_resource_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = error.as_web_resource_error().as_jobject()
  args.set_obj(2, held2)
  m_web_view_client_compat__on_received_error_web_resource_request_web_resource_error.invoke_void(
    self.0,
    args,
  )
  m_web_view_client_compat__on_received_error_web_resource_request_web_resource_error.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_client_compat__on_received_error_web_resource_request_web_resource_error_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewClientCompat", b"onReceivedError", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroidx/webkit/WebResourceErrorCompat;)V",
  false,
)

///|
/// Report web resource loading error to the host application.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat#onReceivedError(android.webkit.WebView,%20android.webkit.WebResourceRequest,%20androidx.webkit.WebResourceErrorCompat)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @AndroidWebkit.IsWebResourceRequest,
  T2 : IsWebResourceErrorCompat,
] WebViewClientCompat::on_received_error_web_resource_request_web_resource_error_compat(
  self : WebViewClientCompat,
  view : T0,
  request : T1,
  error : T2,
) -> Unit {
  let args = m_web_view_client_compat__on_received_error_web_resource_request_web_resource_error_compat.borrow_args(
    3,
  )
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_web_resource_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = error.as_web_resource_error_compat().as_jobject()
  args.set_obj(2, held2)
  m_web_view_client_compat__on_received_error_web_resource_request_web_resource_error_compat.invoke_void(
    self.0,
    args,
  )
  m_web_view_client_compat__on_received_error_web_resource_request_web_resource_error_compat.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_client_compat__on_received_http_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewClientCompat", b"onReceivedHttpError", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceResponse;)V",
  false,
)

///|
/// Notify the host application that an HTTP error has been received from the server while loading a resource.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat#onReceivedHttpError(android.webkit.WebView,%20android.webkit.WebResourceRequest,%20android.webkit.WebResourceResponse)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @AndroidWebkit.IsWebResourceRequest,
  T2 : @AndroidWebkit.IsWebResourceResponse,
] WebViewClientCompat::on_received_http_error(
  self : WebViewClientCompat,
  view : T0,
  request : T1,
  error_response : T2,
) -> Unit {
  let args = m_web_view_client_compat__on_received_http_error.borrow_args(3)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_web_resource_request().as_jobject()
  args.set_obj(1, held1)
  let held2 = error_response.as_web_resource_response().as_jobject()
  args.set_obj(2, held2)
  m_web_view_client_compat__on_received_http_error.invoke_void(self.0, args)
  m_web_view_client_compat__on_received_http_error.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_client_compat__on_safe_browsing_hit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewClientCompat", b"onSafeBrowsingHit", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;ILandroid/webkit/SafeBrowsingResponse;)V",
  false,
)

///|
/// Applications are not meant to override this, and should instead override the non-final #onSafeBrowsingHit(WebView, WebResourceRequest, int, SafeBrowsingResponseCompat)} method.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat#onSafeBrowsingHit(android.webkit.WebView,%20android.webkit.WebResourceRequest,%20int,%20android.webkit.SafeBrowsingResponse)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @AndroidWebkit.IsWebResourceRequest,
  T3 : @AndroidWebkit.IsSafeBrowsingResponse,
] WebViewClientCompat::on_safe_browsing_hit(
  self : WebViewClientCompat,
  view : T0,
  request : T1,
  threat_type : Int32,
  response : T3,
) -> Unit {
  let args = m_web_view_client_compat__on_safe_browsing_hit.borrow_args(4)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_web_resource_request().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, threat_type)
  let held3 = response.as_safe_browsing_response().as_jobject()
  args.set_obj(3, held3)
  m_web_view_client_compat__on_safe_browsing_hit.invoke_void(self.0, args)
  m_web_view_client_compat__on_safe_browsing_hit.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_web_view_client_compat__on_safe_browsing_hit_invocation_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewClientCompat", b"onSafeBrowsingHit", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;ILjava/lang/reflect/InvocationHandler;)V",
  false,
)

///|
/// Invoked by chromium (for WebView APks 67+) for the `onSafeBrowsingHit` event.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat#onSafeBrowsingHit(android.webkit.WebView,%20android.webkit.WebResourceRequest,%20int,%20java.lang.reflect.InvocationHandler)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @AndroidWebkit.IsWebResourceRequest,
  T3 : @JavaLangReflect.IsInvocationHandler,
] WebViewClientCompat::on_safe_browsing_hit_invocation_handler(
  self : WebViewClientCompat,
  view : T0,
  request : T1,
  threat_type : Int32,
  handler : T3,
) -> Unit {
  let args = m_web_view_client_compat__on_safe_browsing_hit_invocation_handler.borrow_args(
    4,
  )
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_web_resource_request().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, threat_type)
  let held3 = handler.as_invocation_handler().as_jobject()
  args.set_obj(3, held3)
  m_web_view_client_compat__on_safe_browsing_hit_invocation_handler.invoke_void(
    self.0,
    args,
  )
  m_web_view_client_compat__on_safe_browsing_hit_invocation_handler.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_web_view_client_compat__on_safe_browsing_hit_safe_browsing_response_compat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewClientCompat", b"onSafeBrowsingHit", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;ILandroidx/webkit/SafeBrowsingResponseCompat;)V",
  false,
)

///|
/// Notify the host application that a loading URL has been flagged by Safe Browsing.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat#onSafeBrowsingHit(android.webkit.WebView,%20android.webkit.WebResourceRequest,%20int,%20androidx.webkit.SafeBrowsingResponseCompat)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @AndroidWebkit.IsWebResourceRequest,
  T3 : IsSafeBrowsingResponseCompat,
] WebViewClientCompat::on_safe_browsing_hit_safe_browsing_response_compat(
  self : WebViewClientCompat,
  view : T0,
  request : T1,
  threat_type : Int32,
  callback : T3,
) -> Unit {
  let args = m_web_view_client_compat__on_safe_browsing_hit_safe_browsing_response_compat.borrow_args(
    4,
  )
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_web_resource_request().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, threat_type)
  let held3 = callback.as_safe_browsing_response_compat().as_jobject()
  args.set_obj(3, held3)
  m_web_view_client_compat__on_safe_browsing_hit_safe_browsing_response_compat.invoke_void(
    self.0,
    args,
  )
  m_web_view_client_compat__on_safe_browsing_hit_safe_browsing_response_compat.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_web_view_client_compat__on_web_authn_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewClientCompat", b"onWebAuthnIntent", b"(Landroid/webkit/WebView;Landroid/app/PendingIntent;Ljava/lang/reflect/InvocationHandler;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat#onWebAuthnIntent(android.webkit.WebView,%20android.app.PendingIntent,%20java.lang.reflect.InvocationHandler)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @AndroidApp.IsPendingIntent,
  T2 : @JavaLangReflect.IsInvocationHandler,
] WebViewClientCompat::on_web_authn_intent(
  self : WebViewClientCompat,
  view : T0,
  intent : T1,
  callback : T2,
) -> Bool {
  let args = m_web_view_client_compat__on_web_authn_intent.borrow_args(3)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = intent.as_pending_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_invocation_handler().as_jobject()
  args.set_obj(2, held2)
  let value = m_web_view_client_compat__on_web_authn_intent.invoke_bool(
    self.0,
    args,
  )
  m_web_view_client_compat__on_web_authn_intent.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_web_view_client_compat__should_override_url_loading_web_resource_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewClientCompat", b"shouldOverrideUrlLoading", b"(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z",
  false,
)

///|
/// Give the host application a chance to take over the control when a new url is about to be loaded in the current WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat#shouldOverrideUrlLoading(android.webkit.WebView,%20android.webkit.WebResourceRequest)>
pub fn[T0 : @AndroidWebkit.IsWebView, T1 : @AndroidWebkit.IsWebResourceRequest] WebViewClientCompat::should_override_url_loading_web_resource_request(
  self : WebViewClientCompat,
  view : T0,
  request : T1,
) -> Bool {
  let args = m_web_view_client_compat__should_override_url_loading_web_resource_request.borrow_args(
    2,
  )
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = request.as_web_resource_request().as_jobject()
  args.set_obj(1, held1)
  let value = m_web_view_client_compat__should_override_url_loading_web_resource_request.invoke_bool(
    self.0,
    args,
  )
  m_web_view_client_compat__should_override_url_loading_web_resource_request.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_web_view_client_compat__supported_features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewClientCompat", b"getSupportedFeatures", b"()[Ljava/lang/String;",
  false,
)

///|
/// Returns the list of features this client supports.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewClientCompat#getSupportedFeatures()>
pub fn WebViewClientCompat::supported_features(
  self : WebViewClientCompat,
) -> @JniRuntime.JObjectArray[@JavaLang.JString] {
  let value = m_web_view_client_compat__supported_features.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewClientCompat::cast(
  obj : T,
) -> WebViewClientCompat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Give the host application a chance to take control when a URL is about to be loaded in the current WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#shouldOverrideUrlLoading(android.webkit.WebView,%20java.lang.String)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewClientCompat::should_override_url_loading(
  self : WebViewClientCompat,
  view : T,
  url : String,
) -> Bool {
  self.as_web_view_client().should_override_url_loading(view, url)
}

///|
/// Notify the host application that a page has started loading.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onPageStarted(android.webkit.WebView,%20java.lang.String,%20android.graphics.Bitmap)>
pub fn[T0 : @AndroidWebkit.IsWebView, T2 : @AndroidGraphics.IsBitmap] WebViewClientCompat::on_page_started(
  self : WebViewClientCompat,
  view : T0,
  url : String,
  favicon : T2,
) -> Unit {
  self.as_web_view_client().on_page_started(view, url, favicon)
}

///|
/// Notify the host application that a page has finished loading.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onPageFinished(android.webkit.WebView,%20java.lang.String)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewClientCompat::on_page_finished(
  self : WebViewClientCompat,
  view : T,
  url : String,
) -> Unit {
  self.as_web_view_client().on_page_finished(view, url)
}

///|
/// Notify the host application that the WebView will load the resource specified by the given url.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onLoadResource(android.webkit.WebView,%20java.lang.String)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewClientCompat::on_load_resource(
  self : WebViewClientCompat,
  view : T,
  url : String,
) -> Unit {
  self.as_web_view_client().on_load_resource(view, url)
}

///|
/// Notify the host application of a resource request and allow the application to return the data.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#shouldInterceptRequest(android.webkit.WebView,%20java.lang.String)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewClientCompat::should_intercept_request(
  self : WebViewClientCompat,
  view : T,
  url : String,
) -> @AndroidWebkit.WebResourceResponse? {
  self.as_web_view_client().should_intercept_request(view, url)
}

///|
/// Notify the host application of a resource request and allow the application to return the data.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#shouldInterceptRequest(android.webkit.WebView,%20android.webkit.WebResourceRequest)>
pub fn[T0 : @AndroidWebkit.IsWebView, T1 : @AndroidWebkit.IsWebResourceRequest] WebViewClientCompat::should_intercept_request_web_resource_request(
  self : WebViewClientCompat,
  view : T0,
  request : T1,
) -> @AndroidWebkit.WebResourceResponse? {
  self
  .as_web_view_client()
  .should_intercept_request_web_resource_request(view, request)
}

///|
/// Notify the host application that there have been an excessive number of HTTP redirects.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onTooManyRedirects(android.webkit.WebView,%20android.os.Message,%20android.os.Message)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @AndroidOs.IsMessage,
  T2 : @AndroidOs.IsMessage,
] WebViewClientCompat::on_too_many_redirects(
  self : WebViewClientCompat,
  view : T0,
  cancel_msg : T1,
  continue_msg : T2,
) -> Unit {
  self
  .as_web_view_client()
  .on_too_many_redirects(view, cancel_msg, continue_msg)
}

///|
/// Report an error to the host application.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onReceivedError(android.webkit.WebView,%20int,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewClientCompat::on_received_error(
  self : WebViewClientCompat,
  view : T,
  error_code : Int32,
  description : String,
  failing_url : String,
) -> Unit {
  self
  .as_web_view_client()
  .on_received_error(view, error_code, description, failing_url)
}

///|
/// As the host application if the browser should resend data as the requested page was a result of a POST.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onFormResubmission(android.webkit.WebView,%20android.os.Message,%20android.os.Message)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @AndroidOs.IsMessage,
  T2 : @AndroidOs.IsMessage,
] WebViewClientCompat::on_form_resubmission(
  self : WebViewClientCompat,
  view : T0,
  dont_resend : T1,
  resend : T2,
) -> Unit {
  self.as_web_view_client().on_form_resubmission(view, dont_resend, resend)
}

///|
/// Notify the host application to update its visited links database.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#doUpdateVisitedHistory(android.webkit.WebView,%20java.lang.String,%20boolean)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewClientCompat::do_update_visited_history(
  self : WebViewClientCompat,
  view : T,
  url : String,
  is_reload : Bool,
) -> Unit {
  self.as_web_view_client().do_update_visited_history(view, url, is_reload)
}

///|
/// Notifies the host application that an SSL error occurred while loading a resource.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onReceivedSslError(android.webkit.WebView,%20android.webkit.SslErrorHandler,%20android.net.http.SslError)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @AndroidWebkit.IsSslErrorHandler,
  T2 : @AndroidNetHttp.IsSslError,
] WebViewClientCompat::on_received_ssl_error(
  self : WebViewClientCompat,
  view : T0,
  handler : T1,
  error : T2,
) -> Unit {
  self.as_web_view_client().on_received_ssl_error(view, handler, error)
}

///|
/// Notify the host application to handle a SSL client certificate request.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onReceivedClientCertRequest(android.webkit.WebView,%20android.webkit.ClientCertRequest)>
pub fn[T0 : @AndroidWebkit.IsWebView, T1 : @AndroidWebkit.IsClientCertRequest] WebViewClientCompat::on_received_client_cert_request(
  self : WebViewClientCompat,
  view : T0,
  request : T1,
) -> Unit {
  self.as_web_view_client().on_received_client_cert_request(view, request)
}

///|
/// Notifies the host application that the WebView received an HTTP authentication request.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onReceivedHttpAuthRequest(android.webkit.WebView,%20android.webkit.HttpAuthHandler,%20java.lang.String,%20java.lang.String)>
pub fn[T0 : @AndroidWebkit.IsWebView, T1 : @AndroidWebkit.IsHttpAuthHandler] WebViewClientCompat::on_received_http_auth_request(
  self : WebViewClientCompat,
  view : T0,
  handler : T1,
  host : String,
  realm : String,
) -> Unit {
  self
  .as_web_view_client()
  .on_received_http_auth_request(view, handler, host, realm)
}

///|
/// Give the host application a chance to handle the key event synchronously.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#shouldOverrideKeyEvent(android.webkit.WebView,%20android.view.KeyEvent)>
pub fn[T0 : @AndroidWebkit.IsWebView, T1 : @AndroidView.IsKeyEvent] WebViewClientCompat::should_override_key_event(
  self : WebViewClientCompat,
  view : T0,
  event : T1,
) -> Bool {
  self.as_web_view_client().should_override_key_event(view, event)
}

///|
/// Notify the host application that a key was not handled by the WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onUnhandledKeyEvent(android.webkit.WebView,%20android.view.KeyEvent)>
pub fn[T0 : @AndroidWebkit.IsWebView, T1 : @AndroidView.IsKeyEvent] WebViewClientCompat::on_unhandled_key_event(
  self : WebViewClientCompat,
  view : T0,
  event : T1,
) -> Unit {
  self.as_web_view_client().on_unhandled_key_event(view, event)
}

///|
/// Notify the host application that the scale applied to the WebView has changed.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onScaleChanged(android.webkit.WebView,%20float,%20float)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewClientCompat::on_scale_changed(
  self : WebViewClientCompat,
  view : T,
  old_scale : Float,
  new_scale : Float,
) -> Unit {
  self.as_web_view_client().on_scale_changed(view, old_scale, new_scale)
}

///|
/// Notify the host application that a request to automatically log in the user has been processed.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onReceivedLoginRequest(android.webkit.WebView,%20java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewClientCompat::on_received_login_request(
  self : WebViewClientCompat,
  view : T,
  realm : String,
  account : String?,
  args_ : String,
) -> Unit {
  self
  .as_web_view_client()
  .on_received_login_request(view, realm, account, args_)
}

///|
/// Notify host application that the given WebView's render process has exited.
/// Docs: <https://developer.android.com/reference/android/webkit/WebViewClient#onRenderProcessGone(android.webkit.WebView,%20android.webkit.RenderProcessGoneDetail)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @AndroidWebkit.IsRenderProcessGoneDetail,
] WebViewClientCompat::on_render_process_gone(
  self : WebViewClientCompat,
  view : T0,
  detail : T1,
) -> Bool {
  self.as_web_view_client().on_render_process_gone(view, detail)
}
