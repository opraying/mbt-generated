///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient>
/// java: android.webkit.WebChromeClient
pub struct WebChromeClient(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebChromeClient with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebChromeClient with fn from_jobject(obj) {
  WebChromeClient(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebChromeClient with fn static_class_name() {
  Some(b"android/webkit/WebChromeClient")
}

///|
pub impl Eq for WebChromeClient with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebChromeClient with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebChromeClient with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebChromeClient with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebChromeClient with Eq::{equal, not_equal}

///|
pub extend WebChromeClient with Hash::{hash_combine, hash}

///|
pub extend WebChromeClient with Show::{output, to_string}

///|
pub impl @debug.Debug for WebChromeClient with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebChromeClient",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebChromeClient with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebChromeClient {
  fn as_web_chrome_client(Self) -> WebChromeClient
}

///|
pub impl IsWebChromeClient for WebChromeClient with fn as_web_chrome_client(
  self,
) {
  self
}

///|
pub extend WebChromeClient with IsWebChromeClient::{as_web_chrome_client}

///|
pub impl @JavaLang.IsObject for WebChromeClient with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebChromeClient with @JavaLang.IsObject::{as_object}

///|
let m_web_chrome_client__default_video_poster : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"getDefaultVideoPoster", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// When not playing, video elements are represented by a 'poster' image.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#getDefaultVideoPoster()>
pub fn WebChromeClient::default_video_poster(
  self : WebChromeClient,
) -> @AndroidGraphics.Bitmap? {
  let value = m_web_chrome_client__default_video_poster.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_web_chrome_client__get_visited_history : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"getVisitedHistory", b"(Landroid/webkit/ValueCallback;)V",
  false,
)

///|
/// Obtains a list of all visited history items, used for link coloring
/// signature: (Landroid/webkit/ValueCallback<[Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#getVisitedHistory(android.webkit.ValueCallback)>
pub fn[T : IsValueCallback] WebChromeClient::get_visited_history(
  self : WebChromeClient,
  callback : T,
) -> Unit {
  m_web_chrome_client__get_visited_history.invoke_void_obj(
    self.0,
    callback.as_value_callback().as_jobject(),
  )
}

///|
let m_web_chrome_client__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#WebChromeClient()>
pub fn WebChromeClient::new() -> WebChromeClient {
  let made = m_web_chrome_client__new.invoke_new_0()
  match made {
    Some(obj) => WebChromeClient::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebChromeClient::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_chrome_client__on_close_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onCloseWindow", b"(Landroid/webkit/WebView;)V",
  false,
)

///|
/// Notify the host application to close the given WebView and remove it from the view system if necessary.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onCloseWindow(android.webkit.WebView)>
pub fn[T : IsWebView] WebChromeClient::on_close_window(
  self : WebChromeClient,
  window : T,
) -> Unit {
  m_web_chrome_client__on_close_window.invoke_void_obj(
    self.0,
    window.as_web_view().as_jobject(),
  )
}

///|
let m_web_chrome_client__on_console_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onConsoleMessage", b"(Ljava/lang/String;ILjava/lang/String;)V",
  false,
)

///|
/// Report a JavaScript error message to the host application.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onConsoleMessage(java.lang.String,%20int,%20java.lang.String)>
pub fn WebChromeClient::on_console_message(
  self : WebChromeClient,
  message : String,
  line_number : Int32,
  source_id : String,
) -> Unit {
  let args = m_web_chrome_client__on_console_message.borrow_args(3)
  args.set_string(0, message)
  args.set_i32(1, line_number)
  args.set_string(2, source_id)
  m_web_chrome_client__on_console_message.invoke_void(self.0, args)
  args.drop_locals()
  m_web_chrome_client__on_console_message.release_args()
}

///|
let m_web_chrome_client__on_console_message_console_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onConsoleMessage", b"(Landroid/webkit/ConsoleMessage;)Z",
  false,
)

///|
/// Report a JavaScript console message to the host application.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onConsoleMessage(android.webkit.ConsoleMessage)>
pub fn[T : IsConsoleMessage] WebChromeClient::on_console_message_console_message(
  self : WebChromeClient,
  console_message : T,
) -> Bool {
  let value = m_web_chrome_client__on_console_message_console_message.invoke_bool_obj(
    self.0,
    console_message.as_console_message().as_jobject(),
  )
  value
}

///|
let m_web_chrome_client__on_create_window : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onCreateWindow", b"(Landroid/webkit/WebView;ZZLandroid/os/Message;)Z",
  false,
)

///|
/// Request the host application to create a new window.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onCreateWindow(android.webkit.WebView,%20boolean,%20boolean,%20android.os.Message)>
pub fn[T0 : IsWebView, T3 : @AndroidOs.IsMessage] WebChromeClient::on_create_window(
  self : WebChromeClient,
  view : T0,
  is_dialog : Bool,
  is_user_gesture : Bool,
  result_msg : T3,
) -> Bool {
  let args = m_web_chrome_client__on_create_window.borrow_args(4)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, is_dialog)
  args.set_bool(2, is_user_gesture)
  let held3 = result_msg.as_message().as_jobject()
  args.set_obj(3, held3)
  let value = m_web_chrome_client__on_create_window.invoke_bool(self.0, args)
  m_web_chrome_client__on_create_window.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_web_chrome_client__on_exceeded_database_quota : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onExceededDatabaseQuota", b"(Ljava/lang/String;Ljava/lang/String;JJJLandroid/webkit/WebStorage$QuotaUpdater;)V",
  false,
)

///|
/// Tell the client that the quota has been exceeded for the Web SQL Database API for a particular origin and request a new quota.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onExceededDatabaseQuota(java.lang.String,%20java.lang.String,%20long,%20long,%20long,%20android.webkit.WebStorage.QuotaUpdater)>
pub fn[T : IsWebStorage_QuotaUpdater] WebChromeClient::on_exceeded_database_quota(
  self : WebChromeClient,
  url : String,
  database_identifier : String,
  quota : Int64,
  estimated_database_size : Int64,
  total_quota : Int64,
  quota_updater : T,
) -> Unit {
  let args = m_web_chrome_client__on_exceeded_database_quota.borrow_args(6)
  args.set_string(0, url)
  args.set_string(1, database_identifier)
  args.set_i64(2, quota)
  args.set_i64(3, estimated_database_size)
  args.set_i64(4, total_quota)
  let held5 = quota_updater.as_web_storage_quota_updater().as_jobject()
  args.set_obj(5, held5)
  m_web_chrome_client__on_exceeded_database_quota.invoke_void(self.0, args)
  args.drop_locals()
  m_web_chrome_client__on_exceeded_database_quota.release_args()
  @JniRuntime.keepalive(held5)
}

///|
let m_web_chrome_client__on_geolocation_permissions_hide_prompt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onGeolocationPermissionsHidePrompt", b"()V",
  false,
)

///|
/// Notify the host application that a request for Geolocation permissions, made with a previous call to `#onGeolocationPermissionsShowPrompt(String,GeolocationPermissions.Callback) onGeolocationPermissionsShowPrompt()` has
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onGeolocationPermissionsHidePrompt()>
pub fn WebChromeClient::on_geolocation_permissions_hide_prompt(
  self : WebChromeClient,
) -> Unit {
  m_web_chrome_client__on_geolocation_permissions_hide_prompt.invoke_void_0(
    self.0,
  )
}

///|
let m_web_chrome_client__on_geolocation_permissions_show_prompt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onGeolocationPermissionsShowPrompt", b"(Ljava/lang/String;Landroid/webkit/GeolocationPermissions$Callback;)V",
  false,
)

///|
/// Notify the host application that web content from the specified origin is attempting to use the Geolocation API, but no permission state is currently set for that origin.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onGeolocationPermissionsShowPrompt(java.lang.String,%20android.webkit.GeolocationPermissions.Callback)>
pub fn[T : IsGeolocationPermissions_Callback] WebChromeClient::on_geolocation_permissions_show_prompt(
  self : WebChromeClient,
  origin : String,
  callback : T,
) -> Unit {
  let args = m_web_chrome_client__on_geolocation_permissions_show_prompt.borrow_args(
    2,
  )
  args.set_string(0, origin)
  let held1 = callback.as_geolocation_permissions_callback().as_jobject()
  args.set_obj(1, held1)
  m_web_chrome_client__on_geolocation_permissions_show_prompt.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_chrome_client__on_geolocation_permissions_show_prompt.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_web_chrome_client__on_hide_custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onHideCustomView", b"()V", false,
)

///|
/// Notify the host application that the current page has exited full screen mode.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onHideCustomView()>
pub fn WebChromeClient::on_hide_custom_view(self : WebChromeClient) -> Unit {
  m_web_chrome_client__on_hide_custom_view.invoke_void_0(self.0)
}

///|
let m_web_chrome_client__on_js_alert : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onJsAlert", b"(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsResult;)Z",
  false,
)

///|
/// Notify the host application that the web page wants to display a JavaScript `alert()` dialog.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onJsAlert(android.webkit.WebView,%20java.lang.String,%20java.lang.String,%20android.webkit.JsResult)>
pub fn[T0 : IsWebView, T3 : IsJsResult] WebChromeClient::on_js_alert(
  self : WebChromeClient,
  view : T0,
  url : String,
  message : String,
  result : T3,
) -> Bool {
  let args = m_web_chrome_client__on_js_alert.borrow_args(4)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  args.set_string(2, message)
  let held3 = result.as_js_result().as_jobject()
  args.set_obj(3, held3)
  let value = m_web_chrome_client__on_js_alert.invoke_bool(self.0, args)
  args.drop_locals()
  m_web_chrome_client__on_js_alert.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_web_chrome_client__on_js_before_unload : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onJsBeforeUnload", b"(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsResult;)Z",
  false,
)

///|
/// Notify the host application that the web page wants to confirm navigation from JavaScript `onbeforeunload`.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onJsBeforeUnload(android.webkit.WebView,%20java.lang.String,%20java.lang.String,%20android.webkit.JsResult)>
pub fn[T0 : IsWebView, T3 : IsJsResult] WebChromeClient::on_js_before_unload(
  self : WebChromeClient,
  view : T0,
  url : String,
  message : String,
  result : T3,
) -> Bool {
  let args = m_web_chrome_client__on_js_before_unload.borrow_args(4)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  args.set_string(2, message)
  let held3 = result.as_js_result().as_jobject()
  args.set_obj(3, held3)
  let value = m_web_chrome_client__on_js_before_unload.invoke_bool(self.0, args)
  args.drop_locals()
  m_web_chrome_client__on_js_before_unload.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_web_chrome_client__on_js_confirm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onJsConfirm", b"(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsResult;)Z",
  false,
)

///|
/// Notify the host application that the web page wants to display a JavaScript `confirm()` dialog.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onJsConfirm(android.webkit.WebView,%20java.lang.String,%20java.lang.String,%20android.webkit.JsResult)>
pub fn[T0 : IsWebView, T3 : IsJsResult] WebChromeClient::on_js_confirm(
  self : WebChromeClient,
  view : T0,
  url : String,
  message : String,
  result : T3,
) -> Bool {
  let args = m_web_chrome_client__on_js_confirm.borrow_args(4)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  args.set_string(2, message)
  let held3 = result.as_js_result().as_jobject()
  args.set_obj(3, held3)
  let value = m_web_chrome_client__on_js_confirm.invoke_bool(self.0, args)
  args.drop_locals()
  m_web_chrome_client__on_js_confirm.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_web_chrome_client__on_js_prompt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onJsPrompt", b"(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsPromptResult;)Z",
  false,
)

///|
/// Notify the host application that the web page wants to display a JavaScript `prompt()` dialog.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onJsPrompt(android.webkit.WebView,%20java.lang.String,%20java.lang.String,%20java.lang.String,%20android.webkit.JsPromptResult)>
pub fn[T0 : IsWebView, T4 : IsJsPromptResult] WebChromeClient::on_js_prompt(
  self : WebChromeClient,
  view : T0,
  url : String,
  message : String,
  default_value : String,
  result : T4,
) -> Bool {
  let args = m_web_chrome_client__on_js_prompt.borrow_args(5)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  args.set_string(2, message)
  args.set_string(3, default_value)
  let held4 = result.as_js_prompt_result().as_jobject()
  args.set_obj(4, held4)
  let value = m_web_chrome_client__on_js_prompt.invoke_bool(self.0, args)
  args.drop_locals()
  m_web_chrome_client__on_js_prompt.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held4)
  value
}

///|
let m_web_chrome_client__on_js_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onJsTimeout", b"()Z", false,
)

///|
/// Tell the client that a JavaScript execution timeout has occured.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onJsTimeout()>
pub fn WebChromeClient::on_js_timeout(self : WebChromeClient) -> Bool {
  let value = m_web_chrome_client__on_js_timeout.invoke_bool_0(self.0)
  value
}

///|
let m_web_chrome_client__on_permission_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onPermissionRequest", b"(Landroid/webkit/PermissionRequest;)V",
  false,
)

///|
/// Notify the host application that web content is requesting permission to access the specified resources and the permission currently isn't granted or denied.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onPermissionRequest(android.webkit.PermissionRequest)>
pub fn[T : IsPermissionRequest] WebChromeClient::on_permission_request(
  self : WebChromeClient,
  request : T,
) -> Unit {
  m_web_chrome_client__on_permission_request.invoke_void_obj(
    self.0,
    request.as_permission_request().as_jobject(),
  )
}

///|
let m_web_chrome_client__on_permission_request_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onPermissionRequestCanceled", b"(Landroid/webkit/PermissionRequest;)V",
  false,
)

///|
/// Notify the host application that the given permission request has been canceled.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onPermissionRequestCanceled(android.webkit.PermissionRequest)>
pub fn[T : IsPermissionRequest] WebChromeClient::on_permission_request_canceled(
  self : WebChromeClient,
  request : T,
) -> Unit {
  m_web_chrome_client__on_permission_request_canceled.invoke_void_obj(
    self.0,
    request.as_permission_request().as_jobject(),
  )
}

///|
let m_web_chrome_client__on_progress_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onProgressChanged", b"(Landroid/webkit/WebView;I)V",
  false,
)

///|
/// Tell the host application the current progress of loading a page.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onProgressChanged(android.webkit.WebView,%20int)>
pub fn[T : IsWebView] WebChromeClient::on_progress_changed(
  self : WebChromeClient,
  view : T,
  new_progress : Int32,
) -> Unit {
  m_web_chrome_client__on_progress_changed.invoke_void_obj_i32(
    self.0,
    view.as_web_view().as_jobject(),
    new_progress,
  )
}

///|
let m_web_chrome_client__on_received_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onReceivedIcon", b"(Landroid/webkit/WebView;Landroid/graphics/Bitmap;)V",
  false,
)

///|
/// Notify the host application of a new favicon for the current page.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onReceivedIcon(android.webkit.WebView,%20android.graphics.Bitmap)>
pub fn[T0 : IsWebView, T1 : @AndroidGraphics.IsBitmap] WebChromeClient::on_received_icon(
  self : WebChromeClient,
  view : T0,
  icon : T1,
) -> Unit {
  m_web_chrome_client__on_received_icon.invoke_void_obj_obj(
    self.0,
    view.as_web_view().as_jobject(),
    icon.as_bitmap().as_jobject(),
  )
}

///|
let m_web_chrome_client__on_received_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onReceivedTitle", b"(Landroid/webkit/WebView;Ljava/lang/String;)V",
  false,
)

///|
/// Notify the host application of a change in the document title.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onReceivedTitle(android.webkit.WebView,%20java.lang.String)>
pub fn[T : IsWebView] WebChromeClient::on_received_title(
  self : WebChromeClient,
  view : T,
  title : String,
) -> Unit {
  let args = m_web_chrome_client__on_received_title.borrow_args(2)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, title)
  m_web_chrome_client__on_received_title.invoke_void(self.0, args)
  args.drop_locals()
  m_web_chrome_client__on_received_title.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_chrome_client__on_received_touch_icon_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onReceivedTouchIconUrl", b"(Landroid/webkit/WebView;Ljava/lang/String;Z)V",
  false,
)

///|
/// Notify the host application of the url for an apple-touch-icon.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onReceivedTouchIconUrl(android.webkit.WebView,%20java.lang.String,%20boolean)>
pub fn[T : IsWebView] WebChromeClient::on_received_touch_icon_url(
  self : WebChromeClient,
  view : T,
  url : String,
  precomposed : Bool,
) -> Unit {
  let args = m_web_chrome_client__on_received_touch_icon_url.borrow_args(3)
  let held0 = view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  args.set_bool(2, precomposed)
  m_web_chrome_client__on_received_touch_icon_url.invoke_void(self.0, args)
  args.drop_locals()
  m_web_chrome_client__on_received_touch_icon_url.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_chrome_client__on_request_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onRequestFocus", b"(Landroid/webkit/WebView;)V",
  false,
)

///|
/// Request display and focus for this WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onRequestFocus(android.webkit.WebView)>
pub fn[T : IsWebView] WebChromeClient::on_request_focus(
  self : WebChromeClient,
  view : T,
) -> Unit {
  m_web_chrome_client__on_request_focus.invoke_void_obj(
    self.0,
    view.as_web_view().as_jobject(),
  )
}

///|
let m_web_chrome_client__on_show_custom_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onShowCustomView", b"(Landroid/view/View;Landroid/webkit/WebChromeClient$CustomViewCallback;)V",
  false,
)

///|
/// Notify the host application that the current page has entered full screen mode.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onShowCustomView(android.view.View,%20android.webkit.WebChromeClient.CustomViewCallback)>
pub fn[T0 : @AndroidView.IsView, T1 : IsWebChromeClient_CustomViewCallback] WebChromeClient::on_show_custom_view(
  self : WebChromeClient,
  view : T0,
  callback : T1,
) -> Unit {
  m_web_chrome_client__on_show_custom_view.invoke_void_obj_obj(
    self.0,
    view.as_view().as_jobject(),
    callback.as_web_chrome_client_custom_view_callback().as_jobject(),
  )
}

///|
let m_web_chrome_client__on_show_custom_view_int_custom_view_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onShowCustomView", b"(Landroid/view/View;ILandroid/webkit/WebChromeClient$CustomViewCallback;)V",
  false,
)

///|
/// Notify the host application that the current page would like to show a custom View in a particular orientation.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onShowCustomView(android.view.View,%20int,%20android.webkit.WebChromeClient.CustomViewCallback)>
pub fn[T0 : @AndroidView.IsView, T2 : IsWebChromeClient_CustomViewCallback] WebChromeClient::on_show_custom_view_int_custom_view_callback(
  self : WebChromeClient,
  view : T0,
  requested_orientation : Int32,
  callback : T2,
) -> Unit {
  let args = m_web_chrome_client__on_show_custom_view_int_custom_view_callback.borrow_args(
    3,
  )
  let held0 = view.as_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, requested_orientation)
  let held2 = callback.as_web_chrome_client_custom_view_callback().as_jobject()
  args.set_obj(2, held2)
  m_web_chrome_client__on_show_custom_view_int_custom_view_callback.invoke_void(
    self.0,
    args,
  )
  m_web_chrome_client__on_show_custom_view_int_custom_view_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_chrome_client__on_show_file_chooser : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"onShowFileChooser", b"(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z",
  false,
)

///|
/// Tell the client to show a file chooser.
/// signature: (Landroid/webkit/WebView;Landroid/webkit/ValueCallback<[Landroid/net/Uri;>;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#onShowFileChooser(android.webkit.WebView,%20android.webkit.ValueCallback,%20android.webkit.WebChromeClient.FileChooserParams)>
pub fn[
  T0 : IsWebView,
  T1 : IsValueCallback,
  T2 : IsWebChromeClient_FileChooserParams,
] WebChromeClient::on_show_file_chooser(
  self : WebChromeClient,
  web_view : T0,
  file_path_callback : T1,
  file_chooser_params : T2,
) -> Bool {
  let args = m_web_chrome_client__on_show_file_chooser.borrow_args(3)
  let held0 = web_view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = file_path_callback.as_value_callback().as_jobject()
  args.set_obj(1, held1)
  let held2 = file_chooser_params
    .as_web_chrome_client_file_chooser_params()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_web_chrome_client__on_show_file_chooser.invoke_bool(
    self.0,
    args,
  )
  m_web_chrome_client__on_show_file_chooser.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_web_chrome_client__video_loading_progress_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebChromeClient", b"getVideoLoadingProgressView", b"()Landroid/view/View;",
  false,
)

///|
/// Obtains a View to be displayed while buffering of full screen video is taking place.
/// Docs: <https://developer.android.com/reference/android/webkit/WebChromeClient#getVideoLoadingProgressView()>
pub fn WebChromeClient::video_loading_progress_view(
  self : WebChromeClient,
) -> @AndroidView.View? {
  let value = m_web_chrome_client__video_loading_progress_view.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidView.View::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebChromeClient::cast(
  obj : T,
) -> WebChromeClient? {
  @JniRuntime.cast(obj.as_jobject())
}
