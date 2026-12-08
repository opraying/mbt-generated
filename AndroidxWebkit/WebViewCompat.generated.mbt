///|
/// Compatibility version of `WebView`
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat>
/// java: androidx.webkit.WebViewCompat
pub struct WebViewCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewCompat with fn from_jobject(obj) {
  WebViewCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewCompat with fn static_class_name() {
  Some(b"androidx/webkit/WebViewCompat")
}

///|
pub impl Eq for WebViewCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewCompat with Eq::{equal, not_equal}

///|
pub extend WebViewCompat with Hash::{hash_combine, hash}

///|
pub extend WebViewCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewCompat {
  fn as_web_view_compat(Self) -> WebViewCompat
}

///|
pub impl IsWebViewCompat for WebViewCompat with fn as_web_view_compat(self) {
  self
}

///|
pub extend WebViewCompat with IsWebViewCompat::{as_web_view_compat}

///|
pub impl @JavaLang.IsObject for WebViewCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#INJECTION_EVENT_DOCUMENT_END>
pub const WebViewCompat_INJECTION_EVENT_DOCUMENT_END : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#INJECTION_EVENT_DOCUMENT_START>
pub const WebViewCompat_INJECTION_EVENT_DOCUMENT_START : Int32 = 0

///|
let m_web_view_compat__add_document_start_java_script : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"addDocumentStartJavaScript", b"(Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set;)Landroidx/webkit/ScriptHandler;",
  true,
)

///|
/// Adds a JavaScript script to the `WebView` which will be executed in any frame whose origin matches `allowedOriginRules` when the document begins to load.
/// signature: (Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;)Landroidx/webkit/ScriptHandler;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#addDocumentStartJavaScript(android.webkit.WebView,%20java.lang.String,%20java.util.Set)>
pub fn[T0 : @AndroidWebkit.IsWebView, T2 : @JavaUtil.IsSet] WebViewCompat::add_document_start_java_script(
  webview : T0,
  script : String,
  allowed_origin_rules : T2,
) -> ScriptHandler {
  let args = m_web_view_compat__add_document_start_java_script.borrow_args(3)
  let held0 = webview.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, script)
  let held2 = allowed_origin_rules.as_set().as_jobject()
  args.set_obj(2, held2)
  let value = m_web_view_compat__add_document_start_java_script.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_web_view_compat__add_document_start_java_script.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      ScriptHandler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScriptHandler::from_jobject(obj)
  }
}

///|
let m_web_view_compat__add_java_script_on_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"addJavaScriptOnEvent", b"(Landroid/webkit/WebView;Ljava/lang/String;ILjava/util/Set;Landroidx/webkit/JavaScriptExecutionWorld;)Landroidx/webkit/ScriptHandler;",
  true,
)

///|
/// Adds a JavaScript script to the `WebView` which will be executed in any frame whose origin matches `allowedOriginRules` at the page lifecycle event specified in the execution world
/// signature: (Landroid/webkit/WebView;Ljava/lang/String;ILjava/util/Set<Ljava/lang/String;>;Landroidx/webkit/JavaScriptExecutionWorld;)Landroidx/webkit/ScriptHandler;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#addJavaScriptOnEvent(android.webkit.WebView,%20java.lang.String,%20int,%20java.util.Set,%20androidx.webkit.JavaScriptExecutionWorld)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T3 : @JavaUtil.IsSet,
  T4 : IsJavaScriptExecutionWorld,
] WebViewCompat::add_java_script_on_event(
  webview : T0,
  script : String,
  injection_event : Int32,
  allowed_origin_rules : T3,
  world : T4,
) -> ScriptHandler {
  let args = m_web_view_compat__add_java_script_on_event.borrow_args(5)
  let held0 = webview.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, script)
  args.set_i32(2, injection_event)
  let held3 = allowed_origin_rules.as_set().as_jobject()
  args.set_obj(3, held3)
  let held4 = world.as_java_script_execution_world().as_jobject()
  args.set_obj(4, held4)
  let value = m_web_view_compat__add_java_script_on_event.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_web_view_compat__add_java_script_on_event.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  match value {
    None => {
      @JniRuntime.abort_null()
      ScriptHandler::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ScriptHandler::from_jobject(obj)
  }
}

///|
let m_web_view_compat__add_navigation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"addNavigationListener", b"(Landroid/webkit/WebView;Landroidx/webkit/NavigationListener;)V",
  true,
)

///|
/// Adds a `NavigationListener` to the given `WebView`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#addNavigationListener(android.webkit.WebView,%20androidx.webkit.NavigationListener)>
pub fn[T0 : @AndroidWebkit.IsWebView, T1 : IsNavigationListener] WebViewCompat::add_navigation_listener(
  web_view : T0,
  listener : T1,
) -> Unit {
  let args = m_web_view_compat__add_navigation_listener.borrow_args(2)
  let held0 = web_view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_navigation_listener().as_jobject()
  args.set_obj(1, held1)
  m_web_view_compat__add_navigation_listener.invoke_static_void(args)
  m_web_view_compat__add_navigation_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view_compat__add_navigation_listener_executor_navigation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"addNavigationListener", b"(Landroid/webkit/WebView;Ljava/util/concurrent/Executor;Landroidx/webkit/NavigationListener;)V",
  true,
)

///|
/// Adds a `NavigationListener` to the given `WebView`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#addNavigationListener(android.webkit.WebView,%20java.util.concurrent.Executor,%20androidx.webkit.NavigationListener)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsNavigationListener,
] WebViewCompat::add_navigation_listener_executor_navigation_listener(
  web_view : T0,
  executor : T1,
  listener : T2,
) -> Unit {
  let args = m_web_view_compat__add_navigation_listener_executor_navigation_listener.borrow_args(
    3,
  )
  let held0 = web_view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = listener.as_navigation_listener().as_jobject()
  args.set_obj(2, held2)
  m_web_view_compat__add_navigation_listener_executor_navigation_listener.invoke_static_void(
    args,
  )
  m_web_view_compat__add_navigation_listener_executor_navigation_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_compat__add_web_message_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"addWebMessageListener", b"(Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set;Landroidx/webkit/WebViewCompat$WebMessageListener;)V",
  true,
)

///|
/// Adds a `WebMessageListener` to the `WebView` and injects a JavaScript object into each frame that the `WebMessageListener` will listen on.
/// signature: (Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;Landroidx/webkit/WebViewCompat$WebMessageListener;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#addWebMessageListener(android.webkit.WebView,%20java.lang.String,%20java.util.Set,%20androidx.webkit.WebViewCompat.WebMessageListener)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T2 : @JavaUtil.IsSet,
  T3 : IsWebViewCompat_WebMessageListener,
] WebViewCompat::add_web_message_listener(
  web_view : T0,
  js_object_name : String,
  allowed_origin_rules : T2,
  listener : T3,
) -> Unit {
  let args = m_web_view_compat__add_web_message_listener.borrow_args(4)
  let held0 = web_view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, js_object_name)
  let held2 = allowed_origin_rules.as_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = listener.as_web_view_compat_web_message_listener().as_jobject()
  args.set_obj(3, held3)
  m_web_view_compat__add_web_message_listener.invoke_static_void(args)
  args.drop_locals()
  m_web_view_compat__add_web_message_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
let m_web_view_compat__add_web_message_listener_java_script_execution_world_web_message_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"addWebMessageListener", b"(Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set;Landroidx/webkit/JavaScriptExecutionWorld;Landroidx/webkit/WebViewCompat$WebMessageListener;)V",
  true,
)

///|
/// Adds a WebMessageListener to the `WebView` which will receive messages posted from the specified `JavaScriptExecutionWorld`.
/// signature: (Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;Landroidx/webkit/JavaScriptExecutionWorld;Landroidx/webkit/WebViewCompat$WebMessageListener;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#addWebMessageListener(android.webkit.WebView,%20java.lang.String,%20java.util.Set,%20androidx.webkit.JavaScriptExecutionWorld,%20androidx.webkit.WebViewCompat.WebMessageListener)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T2 : @JavaUtil.IsSet,
  T3 : IsJavaScriptExecutionWorld,
  T4 : IsWebViewCompat_WebMessageListener,
] WebViewCompat::add_web_message_listener_java_script_execution_world_web_message_listener(
  web_view : T0,
  js_object_name : String,
  allowed_origin_rules : T2,
  world : T3,
  listener : T4,
) -> Unit {
  let args = m_web_view_compat__add_web_message_listener_java_script_execution_world_web_message_listener.borrow_args(
    5,
  )
  let held0 = web_view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, js_object_name)
  let held2 = allowed_origin_rules.as_set().as_jobject()
  args.set_obj(2, held2)
  let held3 = world.as_java_script_execution_world().as_jobject()
  args.set_obj(3, held3)
  let held4 = listener.as_web_view_compat_web_message_listener().as_jobject()
  args.set_obj(4, held4)
  m_web_view_compat__add_web_message_listener_java_script_execution_world_web_message_listener.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_web_view_compat__add_web_message_listener_java_script_execution_world_web_message_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_web_view_compat__create_web_message_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"createWebMessageChannel", b"(Landroid/webkit/WebView;)[Landroidx/webkit/WebMessagePortCompat;",
  true,
)

///|
/// Creates a message channel to communicate with JS and returns the message ports that represent the endpoints of this message channel.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#createWebMessageChannel(android.webkit.WebView)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewCompat::create_web_message_channel(
  webview : T,
) -> @JniRuntime.JObjectArray[WebMessagePortCompat] {
  let value = m_web_view_compat__create_web_message_channel.invoke_static_obj_obj(
    webview.as_web_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JObjectArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JObjectArray::from_jobject(obj)
  }
}

///|
let m_web_view_compat__current_loaded_web_view_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"getCurrentLoadedWebViewPackage", b"()Landroid/content/pm/PackageInfo;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#getCurrentLoadedWebViewPackage()>
pub fn WebViewCompat::current_loaded_web_view_package() -> @AndroidContentPm.PackageInfo? {
  let value = m_web_view_compat__current_loaded_web_view_package.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(@AndroidContentPm.PackageInfo::from_jobject(obj))
  }
}

///|
let m_web_view_compat__get_current_web_view_package : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"getCurrentWebViewPackage", b"(Landroid/content/Context;)Landroid/content/pm/PackageInfo;",
  true,
)

///|
/// If WebView has already been loaded into the current process this method will return the package that was used to load it.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#getCurrentWebViewPackage(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WebViewCompat::get_current_web_view_package(
  context : T,
) -> @AndroidContentPm.PackageInfo? {
  let value = m_web_view_compat__get_current_web_view_package.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContentPm.PackageInfo::from_jobject(obj))
  }
}

///|
let m_web_view_compat__get_execution_world : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"getExecutionWorld", b"(Landroid/webkit/WebView;Ljava/lang/String;)Landroidx/webkit/JavaScriptExecutionWorld;",
  true,
)

///|
/// Returns a JavaScriptExecutionWorld for the given name.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#getExecutionWorld(android.webkit.WebView,%20java.lang.String)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewCompat::get_execution_world(
  webview : T,
  name : String,
) -> JavaScriptExecutionWorld {
  let args = m_web_view_compat__get_execution_world.borrow_args(2)
  let held0 = webview.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, name)
  let value = m_web_view_compat__get_execution_world.invoke_static_obj(args)
  args.drop_locals()
  m_web_view_compat__get_execution_world.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      JavaScriptExecutionWorld::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JavaScriptExecutionWorld::from_jobject(obj)
  }
}

///|
let m_web_view_compat__get_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"getProfile", b"(Landroid/webkit/WebView;)Landroidx/webkit/Profile;",
  true,
)

///|
/// Gets the Profile associated with this WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#getProfile(android.webkit.WebView)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewCompat::get_profile(
  web_view : T,
) -> Profile {
  let value = m_web_view_compat__get_profile.invoke_static_obj_obj(
    web_view.as_web_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Profile::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Profile::from_jobject(obj)
  }
}

///|
let m_web_view_compat__get_web_chrome_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"getWebChromeClient", b"(Landroid/webkit/WebView;)Landroid/webkit/WebChromeClient;",
  true,
)

///|
/// Gets the WebChromeClient.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#getWebChromeClient(android.webkit.WebView)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewCompat::get_web_chrome_client(
  webview : T,
) -> @AndroidWebkit.WebChromeClient? {
  let value = m_web_view_compat__get_web_chrome_client.invoke_static_obj_obj(
    webview.as_web_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidWebkit.WebChromeClient::from_jobject(obj))
  }
}

///|
let m_web_view_compat__get_web_view_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"getWebViewClient", b"(Landroid/webkit/WebView;)Landroid/webkit/WebViewClient;",
  true,
)

///|
/// Gets the WebViewClient for the WebView argument.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#getWebViewClient(android.webkit.WebView)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewCompat::get_web_view_client(
  webview : T,
) -> @AndroidWebkit.WebViewClient {
  let value = m_web_view_compat__get_web_view_client.invoke_static_obj_obj(
    webview.as_web_view().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidWebkit.WebViewClient::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidWebkit.WebViewClient::from_jobject(obj)
  }
}

///|
let m_web_view_compat__get_web_view_render_process : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"getWebViewRenderProcess", b"(Landroid/webkit/WebView;)Landroidx/webkit/WebViewRenderProcess;",
  true,
)

///|
/// Gets the WebView renderer associated with this WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#getWebViewRenderProcess(android.webkit.WebView)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewCompat::get_web_view_render_process(
  webview : T,
) -> WebViewRenderProcess? {
  let value = m_web_view_compat__get_web_view_render_process.invoke_static_obj_obj(
    webview.as_web_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WebViewRenderProcess::from_jobject(obj))
  }
}

///|
let m_web_view_compat__get_web_view_render_process_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"getWebViewRenderProcessClient", b"(Landroid/webkit/WebView;)Landroidx/webkit/WebViewRenderProcessClient;",
  true,
)

///|
/// Gets the renderer client object associated with this WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#getWebViewRenderProcessClient(android.webkit.WebView)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewCompat::get_web_view_render_process_client(
  webview : T,
) -> WebViewRenderProcessClient? {
  let value = m_web_view_compat__get_web_view_render_process_client.invoke_static_obj_obj(
    webview.as_web_view().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(WebViewRenderProcessClient::from_jobject(obj))
  }
}

///|
let m_web_view_compat__is_audio_muted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"isAudioMuted", b"(Landroid/webkit/WebView;)Z",
  true,
)

///|
/// Returns whether this WebView is muted.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#isAudioMuted(android.webkit.WebView)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewCompat::is_audio_muted(
  web_view : T,
) -> Bool {
  let value = m_web_view_compat__is_audio_muted.invoke_static_bool_obj(
    web_view.as_web_view().as_jobject(),
  )
  value
}

///|
let m_web_view_compat__is_multi_process_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"isMultiProcessEnabled", b"()Z", true,
)

///|
/// Returns true if `WebView` is running in multi process mode.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#isMultiProcessEnabled()>
pub fn WebViewCompat::is_multi_process_enabled() -> Bool {
  let value = m_web_view_compat__is_multi_process_enabled.invoke_static_bool_0()
  value
}

///|
let m_web_view_compat__navigate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"navigate", b"(Landroid/webkit/WebView;Ljava/lang/String;Landroidx/webkit/NavigationParameters;)Landroidx/webkit/Navigation;",
  true,
)

///|
/// Navigates the provided WebView to the given url, with configuration provided by `NavigationParameters`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#navigate(android.webkit.WebView,%20java.lang.String,%20androidx.webkit.NavigationParameters)>
pub fn[T0 : @AndroidWebkit.IsWebView, T2 : IsNavigationParameters] WebViewCompat::navigate(
  webview : T0,
  url : String,
  params : T2,
) -> Navigation {
  let args = m_web_view_compat__navigate.borrow_args(3)
  let held0 = webview.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  let held2 = params.as_navigation_parameters().as_jobject()
  args.set_obj(2, held2)
  let value = m_web_view_compat__navigate.invoke_static_obj(args)
  args.drop_locals()
  m_web_view_compat__navigate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Navigation::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Navigation::from_jobject(obj)
  }
}

///|
let m_web_view_compat__post_visual_state_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"postVisualStateCallback", b"(Landroid/webkit/WebView;JLandroidx/webkit/WebViewCompat$VisualStateCallback;)V",
  true,
)

///|
/// Posts a `VisualStateCallback`, which will be called when the current state of the WebView is ready to be drawn.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#postVisualStateCallback(android.webkit.WebView,%20long,%20androidx.webkit.WebViewCompat.VisualStateCallback)>
pub fn[T0 : @AndroidWebkit.IsWebView, T2 : IsWebViewCompat_VisualStateCallback] WebViewCompat::post_visual_state_callback(
  webview : T0,
  request_id : Int64,
  callback : T2,
) -> Unit {
  let args = m_web_view_compat__post_visual_state_callback.borrow_args(3)
  let held0 = webview.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_i64(1, request_id)
  let held2 = callback.as_web_view_compat_visual_state_callback().as_jobject()
  args.set_obj(2, held2)
  m_web_view_compat__post_visual_state_callback.invoke_static_void(args)
  m_web_view_compat__post_visual_state_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_compat__post_web_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"postWebMessage", b"(Landroid/webkit/WebView;Landroidx/webkit/WebMessageCompat;Landroid/net/Uri;)V",
  true,
)

///|
/// Post a message to main frame.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#postWebMessage(android.webkit.WebView,%20androidx.webkit.WebMessageCompat,%20android.net.Uri)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : IsWebMessageCompat,
  T2 : @AndroidNet.IsUri,
] WebViewCompat::post_web_message(
  webview : T0,
  message : T1,
  target_origin : T2,
) -> Unit {
  let args = m_web_view_compat__post_web_message.borrow_args(3)
  let held0 = webview.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = message.as_web_message_compat().as_jobject()
  args.set_obj(1, held1)
  let held2 = target_origin.as_uri().as_jobject()
  args.set_obj(2, held2)
  m_web_view_compat__post_web_message.invoke_static_void(args)
  m_web_view_compat__post_web_message.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_compat__prerender_url_async : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"prerenderUrlAsync", b"(Landroid/webkit/WebView;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroidx/webkit/PrerenderOperationCallback;)V",
  true,
)

///|
/// Starts a URL prerender request for this WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#prerenderUrlAsync(android.webkit.WebView,%20java.lang.String,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20androidx.webkit.PrerenderOperationCallback)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T2 : @AndroidOs.IsCancellationSignal,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsPrerenderOperationCallback,
] WebViewCompat::prerender_url_async(
  web_view : T0,
  url : String,
  cancellation_signal : T2?,
  callback_executor : T3,
  callback : T4,
) -> Unit {
  let args = m_web_view_compat__prerender_url_async.borrow_args(5)
  let held0 = web_view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  let held2 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = callback_executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = callback.as_prerender_operation_callback().as_jobject()
  args.set_obj(4, held4)
  m_web_view_compat__prerender_url_async.invoke_static_void(args)
  args.drop_locals()
  m_web_view_compat__prerender_url_async.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}

///|
let m_web_view_compat__prerender_url_async_prerender_parameters_prerender_operation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"prerenderUrlAsync", b"(Landroid/webkit/WebView;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroidx/webkit/PrerenderParameters;Landroidx/webkit/PrerenderOperationCallback;)V",
  true,
)

///|
/// The same as `WebViewCompat#prerenderUrlAsync(WebView, String, CancellationSignal, Executor,` PrerenderOperationCallback)}, but allows customizing the request by providing `PrerenderParameters`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#prerenderUrlAsync(android.webkit.WebView,%20java.lang.String,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20androidx.webkit.PrerenderParameters,%20androidx.webkit.PrerenderOperationCallback)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T2 : @AndroidOs.IsCancellationSignal,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsPrerenderParameters,
  T5 : IsPrerenderOperationCallback,
] WebViewCompat::prerender_url_async_prerender_parameters_prerender_operation_callback(
  web_view : T0,
  url : String,
  cancellation_signal : T2?,
  callback_executor : T3,
  params : T4,
  callback : T5,
) -> Unit {
  let args = m_web_view_compat__prerender_url_async_prerender_parameters_prerender_operation_callback.borrow_args(
    6,
  )
  let held0 = web_view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  let held2 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = callback_executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = params.as_prerender_parameters().as_jobject()
  args.set_obj(4, held4)
  let held5 = callback.as_prerender_operation_callback().as_jobject()
  args.set_obj(5, held5)
  m_web_view_compat__prerender_url_async_prerender_parameters_prerender_operation_callback.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_web_view_compat__prerender_url_async_prerender_parameters_prerender_operation_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

///|
let m_web_view_compat__prerender_url_async_speculative_loading_parameters_prerender_operation_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"prerenderUrlAsync", b"(Landroid/webkit/WebView;Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroidx/webkit/SpeculativeLoadingParameters;Landroidx/webkit/PrerenderOperationCallback;)V",
  true,
)

///|
/// The same as `WebViewCompat#prerenderUrlAsync(WebView, String, CancellationSignal, Executor,` PrerenderOperationCallback)}, but allows customizing the request by providing `SpeculativeLoadingParameters`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#prerenderUrlAsync(android.webkit.WebView,%20java.lang.String,%20android.os.CancellationSignal,%20java.util.concurrent.Executor,%20androidx.webkit.SpeculativeLoadingParameters,%20androidx.webkit.PrerenderOperationCallback)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T2 : @AndroidOs.IsCancellationSignal,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : IsSpeculativeLoadingParameters,
  T5 : IsPrerenderOperationCallback,
] WebViewCompat::prerender_url_async_speculative_loading_parameters_prerender_operation_callback(
  web_view : T0,
  url : String,
  cancellation_signal : T2?,
  callback_executor : T3,
  params : T4,
  callback : T5,
) -> Unit {
  let args = m_web_view_compat__prerender_url_async_speculative_loading_parameters_prerender_operation_callback.borrow_args(
    6,
  )
  let held0 = web_view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, url)
  let held2 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = callback_executor.as_executor().as_jobject()
  args.set_obj(3, held3)
  let held4 = params.as_speculative_loading_parameters().as_jobject()
  args.set_obj(4, held4)
  let held5 = callback.as_prerender_operation_callback().as_jobject()
  args.set_obj(5, held5)
  m_web_view_compat__prerender_url_async_speculative_loading_parameters_prerender_operation_callback.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_web_view_compat__prerender_url_async_speculative_loading_parameters_prerender_operation_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
}

///|
let m_web_view_compat__remove_navigation_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"removeNavigationListener", b"(Landroid/webkit/WebView;Landroidx/webkit/NavigationListener;)V",
  true,
)

///|
/// Removes a `NavigationListener` from the given `WebView`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#removeNavigationListener(android.webkit.WebView,%20androidx.webkit.NavigationListener)>
pub fn[T0 : @AndroidWebkit.IsWebView, T1 : IsNavigationListener] WebViewCompat::remove_navigation_listener(
  web_view : T0,
  listener : T1,
) -> Unit {
  let args = m_web_view_compat__remove_navigation_listener.borrow_args(2)
  let held0 = web_view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = listener.as_navigation_listener().as_jobject()
  args.set_obj(1, held1)
  m_web_view_compat__remove_navigation_listener.invoke_static_void(args)
  m_web_view_compat__remove_navigation_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view_compat__remove_web_message_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"removeWebMessageListener", b"(Landroid/webkit/WebView;Ljava/lang/String;)V",
  true,
)

///|
/// Removes the `WebMessageListener WebMessageListener` associated with jsObjectName}.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#removeWebMessageListener(android.webkit.WebView,%20java.lang.String)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewCompat::remove_web_message_listener(
  webview : T,
  js_object_name : String,
) -> Unit {
  let args = m_web_view_compat__remove_web_message_listener.borrow_args(2)
  let held0 = webview.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, js_object_name)
  m_web_view_compat__remove_web_message_listener.invoke_static_void(args)
  args.drop_locals()
  m_web_view_compat__remove_web_message_listener.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_view_compat__remove_web_message_listener_java_script_execution_world_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"removeWebMessageListener", b"(Landroid/webkit/WebView;Landroidx/webkit/JavaScriptExecutionWorld;Ljava/lang/String;)V",
  true,
)

///|
/// Removes a WebMessageListener from the `WebView` in the specified execution world.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#removeWebMessageListener(android.webkit.WebView,%20androidx.webkit.JavaScriptExecutionWorld,%20java.lang.String)>
pub fn[T0 : @AndroidWebkit.IsWebView, T1 : IsJavaScriptExecutionWorld] WebViewCompat::remove_web_message_listener_java_script_execution_world_string(
  webview : T0,
  world : T1,
  js_object_name : String,
) -> Unit {
  let args = m_web_view_compat__remove_web_message_listener_java_script_execution_world_string.borrow_args(
    3,
  )
  let held0 = webview.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = world.as_java_script_execution_world().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, js_object_name)
  m_web_view_compat__remove_web_message_listener_java_script_execution_world_string.invoke_static_void(
    args,
  )
  args.drop_locals()
  m_web_view_compat__remove_web_message_listener_java_script_execution_world_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view_compat__safe_browsing_privacy_policy_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"getSafeBrowsingPrivacyPolicyUrl", b"()Landroid/net/Uri;",
  true,
)

///|
/// Returns a URL pointing to the privacy policy for Safe Browsing reporting.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#getSafeBrowsingPrivacyPolicyUrl()>
pub fn WebViewCompat::safe_browsing_privacy_policy_url() -> @AndroidNet.Uri {
  let value = m_web_view_compat__safe_browsing_privacy_policy_url.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidNet.Uri::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidNet.Uri::from_jobject(obj)
  }
}

///|
let m_web_view_compat__save_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"saveState", b"(Landroid/webkit/WebView;Landroid/os/Bundle;IZ)V",
  true,
)

///|
/// Saves the state of the provided WebView, such as for use with `Activity#onSaveInstanceState`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#saveState(android.webkit.WebView,%20android.os.Bundle,%20int,%20boolean)>
pub fn[T0 : @AndroidWebkit.IsWebView, T1 : @AndroidOs.IsBundle] WebViewCompat::save_state(
  web_view : T0,
  out_state : T1,
  max_size_bytes : Int32,
  include_forward_state : Bool,
) -> Unit {
  let args = m_web_view_compat__save_state.borrow_args(4)
  let held0 = web_view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = out_state.as_bundle().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, max_size_bytes)
  args.set_bool(3, include_forward_state)
  m_web_view_compat__save_state.invoke_static_void(args)
  m_web_view_compat__save_state.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view_compat__set_audio_muted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"setAudioMuted", b"(Landroid/webkit/WebView;Z)V",
  true,
)

///|
/// Mute or un-mute this WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#setAudioMuted(android.webkit.WebView,%20boolean)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewCompat::set_audio_muted(
  web_view : T,
  mute : Bool,
) -> Unit {
  let args = m_web_view_compat__set_audio_muted.borrow_args(2)
  let held0 = web_view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, mute)
  m_web_view_compat__set_audio_muted.invoke_static_void(args)
  m_web_view_compat__set_audio_muted.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_view_compat__set_default_traffic_stats_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"setDefaultTrafficStatsTag", b"(I)V", true,
)

///|
/// Sets the default `TrafficStats` tag to use when accounting socket traffic caused by WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#setDefaultTrafficStatsTag(int)>
pub fn WebViewCompat::set_default_traffic_stats_tag(tag : Int32) -> Unit {
  m_web_view_compat__set_default_traffic_stats_tag.invoke_static_void_i32(tag)
}

///|
let m_web_view_compat__set_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"setProfile", b"(Landroid/webkit/WebView;Ljava/lang/String;)V",
  true,
)

///|
/// Sets the Profile with its name as the current Profile for this WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#setProfile(android.webkit.WebView,%20java.lang.String)>
pub fn[T : @AndroidWebkit.IsWebView] WebViewCompat::set_profile(
  web_view : T,
  profile_name : String,
) -> Unit {
  let args = m_web_view_compat__set_profile.borrow_args(2)
  let held0 = web_view.as_web_view().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, profile_name)
  m_web_view_compat__set_profile.invoke_static_void(args)
  args.drop_locals()
  m_web_view_compat__set_profile.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_view_compat__set_safe_browsing_allowlist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"setSafeBrowsingAllowlist", b"(Ljava/util/Set;Landroid/webkit/ValueCallback;)V",
  true,
)

///|
/// Configures a set of hosts (domain names/IP addresses) that are exempt from SafeBrowsing checks.
/// signature: (Ljava/util/Set<Ljava/lang/String;>;Landroid/webkit/ValueCallback<Ljava/lang/Boolean;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#setSafeBrowsingAllowlist(java.util.Set,%20android.webkit.ValueCallback)>
pub fn[T0 : @JavaUtil.IsSet, T1 : @AndroidWebkit.IsValueCallback] WebViewCompat::set_safe_browsing_allowlist(
  hosts : T0,
  callback : T1?,
) -> Unit {
  let args = m_web_view_compat__set_safe_browsing_allowlist.borrow_args(2)
  let held0 = hosts.as_set().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_value_callback().as_jobject()
  }
  args.set_obj(1, held1)
  m_web_view_compat__set_safe_browsing_allowlist.invoke_static_void(args)
  m_web_view_compat__set_safe_browsing_allowlist.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view_compat__set_safe_browsing_whitelist : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"setSafeBrowsingWhitelist", b"(Ljava/util/List;Landroid/webkit/ValueCallback;)V",
  true,
)

///|
/// Sets the list of hosts (domain names/IP addresses) that are exempt from SafeBrowsing checks.
/// signature: (Ljava/util/List<Ljava/lang/String;>;Landroid/webkit/ValueCallback<Ljava/lang/Boolean;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#setSafeBrowsingWhitelist(java.util.List,%20android.webkit.ValueCallback)>
pub fn[T0 : @JavaUtil.IsList, T1 : @AndroidWebkit.IsValueCallback] WebViewCompat::set_safe_browsing_whitelist(
  hosts : T0,
  callback : T1?,
) -> Unit {
  let args = m_web_view_compat__set_safe_browsing_whitelist.borrow_args(2)
  let held0 = hosts.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_value_callback().as_jobject()
  }
  args.set_obj(1, held1)
  m_web_view_compat__set_safe_browsing_whitelist.invoke_static_void(args)
  m_web_view_compat__set_safe_browsing_whitelist.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view_compat__set_web_view_render_process_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"setWebViewRenderProcessClient", b"(Landroid/webkit/WebView;Landroidx/webkit/WebViewRenderProcessClient;)V",
  true,
)

///|
/// Sets the renderer client object associated with this WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#setWebViewRenderProcessClient(android.webkit.WebView,%20androidx.webkit.WebViewRenderProcessClient)>
pub fn[T0 : @AndroidWebkit.IsWebView, T1 : IsWebViewRenderProcessClient] WebViewCompat::set_web_view_render_process_client(
  webview : T0,
  web_view_render_process_client : T1?,
) -> Unit {
  let args = m_web_view_compat__set_web_view_render_process_client.borrow_args(
    2,
  )
  let held0 = webview.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = match web_view_render_process_client {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_web_view_render_process_client().as_jobject()
  }
  args.set_obj(1, held1)
  m_web_view_compat__set_web_view_render_process_client.invoke_static_void(args)
  m_web_view_compat__set_web_view_render_process_client.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view_compat__set_web_view_render_process_client_executor_web_view_render_process_client : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"setWebViewRenderProcessClient", b"(Landroid/webkit/WebView;Ljava/util/concurrent/Executor;Landroidx/webkit/WebViewRenderProcessClient;)V",
  true,
)

///|
/// Sets the renderer client object associated with this WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#setWebViewRenderProcessClient(android.webkit.WebView,%20java.util.concurrent.Executor,%20androidx.webkit.WebViewRenderProcessClient)>
pub fn[
  T0 : @AndroidWebkit.IsWebView,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsWebViewRenderProcessClient,
] WebViewCompat::set_web_view_render_process_client_executor_web_view_render_process_client(
  webview : T0,
  executor : T1,
  web_view_render_process_client : T2,
) -> Unit {
  let args = m_web_view_compat__set_web_view_render_process_client_executor_web_view_render_process_client.borrow_args(
    3,
  )
  let held0 = webview.as_web_view().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = web_view_render_process_client
    .as_web_view_render_process_client()
    .as_jobject()
  args.set_obj(2, held2)
  m_web_view_compat__set_web_view_render_process_client_executor_web_view_render_process_client.invoke_static_void(
    args,
  )
  m_web_view_compat__set_web_view_render_process_client_executor_web_view_render_process_client.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_compat__start_safe_browsing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"startSafeBrowsing", b"(Landroid/content/Context;Landroid/webkit/ValueCallback;)V",
  true,
)

///|
/// Starts Safe Browsing initialization.
/// signature: (Landroid/content/Context;Landroid/webkit/ValueCallback<Ljava/lang/Boolean;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#startSafeBrowsing(android.content.Context,%20android.webkit.ValueCallback)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidWebkit.IsValueCallback] WebViewCompat::start_safe_browsing(
  context : T0,
  callback : T1?,
) -> Unit {
  let args = m_web_view_compat__start_safe_browsing.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = match callback {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_value_callback().as_jobject()
  }
  args.set_obj(1, held1)
  m_web_view_compat__start_safe_browsing.invoke_static_void(args)
  m_web_view_compat__start_safe_browsing.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_web_view_compat__start_up_web_view : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"startUpWebView", b"(Landroid/content/Context;Landroidx/webkit/WebViewStartUpConfig;Landroidx/webkit/WebViewCompat$WebViewStartUpCallback;)V",
  true,
)

///|
/// Asynchronously trigger WebView startup.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#startUpWebView(android.content.Context,%20androidx.webkit.WebViewStartUpConfig,%20androidx.webkit.WebViewCompat.WebViewStartUpCallback)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsWebViewStartUpConfig,
  T2 : IsWebViewCompat_WebViewStartUpCallback,
] WebViewCompat::start_up_web_view(
  context : T0,
  config : T1,
  callback : T2,
) -> Unit {
  let args = m_web_view_compat__start_up_web_view.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = config.as_web_view_start_up_config().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback
    .as_web_view_compat_web_view_start_up_callback()
    .as_jobject()
  args.set_obj(2, held2)
  m_web_view_compat__start_up_web_view.invoke_static_void(args)
  m_web_view_compat__start_up_web_view.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_compat__start_up_web_view_web_view_outcome_receiver : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"startUpWebView", b"(Landroid/content/Context;Landroidx/webkit/WebViewStartUpConfig;Landroidx/webkit/WebViewOutcomeReceiver;)V",
  true,
)

///|
/// Asynchronously trigger WebView startup.
/// signature: (Landroid/content/Context;Landroidx/webkit/WebViewStartUpConfig;Landroidx/webkit/WebViewOutcomeReceiver<Landroidx/webkit/WebViewStartUpResult;Landroidx/webkit/WebViewStartupException;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#startUpWebView(android.content.Context,%20androidx.webkit.WebViewStartUpConfig,%20androidx.webkit.WebViewOutcomeReceiver)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsWebViewStartUpConfig,
  T2 : IsWebViewOutcomeReceiver,
] WebViewCompat::start_up_web_view_web_view_outcome_receiver(
  context : T0,
  config : T1,
  callback : T2,
) -> Unit {
  let args = m_web_view_compat__start_up_web_view_web_view_outcome_receiver.borrow_args(
    3,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = config.as_web_view_start_up_config().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_web_view_outcome_receiver().as_jobject()
  args.set_obj(2, held2)
  m_web_view_compat__start_up_web_view_web_view_outcome_receiver.invoke_static_void(
    args,
  )
  m_web_view_compat__start_up_web_view_web_view_outcome_receiver.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_view_compat__variations_header : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewCompat", b"getVariationsHeader", b"()Ljava/lang/String;",
  true,
)

///|
/// Gets the WebView variations encoded to be used as the X-Client-Data HTTP header.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewCompat#getVariationsHeader()>
pub fn WebViewCompat::variations_header() -> String {
  let value = m_web_view_compat__variations_header.invoke_static_string_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewCompat::cast(
  obj : T,
) -> WebViewCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
