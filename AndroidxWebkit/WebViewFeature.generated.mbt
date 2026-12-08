///|
/// Utility class for checking which WebView Support Library features are supported on the device.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature>
/// java: androidx.webkit.WebViewFeature
pub struct WebViewFeature(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewFeature with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewFeature with fn from_jobject(obj) {
  WebViewFeature(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewFeature with fn static_class_name() {
  Some(b"androidx/webkit/WebViewFeature")
}

///|
pub impl Eq for WebViewFeature with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewFeature with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewFeature with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewFeature with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewFeature with Eq::{equal, not_equal}

///|
pub extend WebViewFeature with Hash::{hash_combine, hash}

///|
pub extend WebViewFeature with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewFeature with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewFeature",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewFeature with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewFeature {
  fn as_web_view_feature(Self) -> WebViewFeature
}

///|
pub impl IsWebViewFeature for WebViewFeature with fn as_web_view_feature(self) {
  self
}

///|
pub extend WebViewFeature with IsWebViewFeature::{as_web_view_feature}

///|
pub impl @JavaLang.IsObject for WebViewFeature with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewFeature with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#ADD_QUIC_HINTS_V1>
pub const WebViewFeature_ADD_QUIC_HINTS_V1 : String = "ADD_QUIC_HINTS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#ALGORITHMIC_DARKENING>
pub const WebViewFeature_ALGORITHMIC_DARKENING : String = "ALGORITHMIC_DARKENING"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#ATTRIBUTION_REGISTRATION_BEHAVIOR>
pub const WebViewFeature_ATTRIBUTION_REGISTRATION_BEHAVIOR : String = "ATTRIBUTION_REGISTRATION_BEHAVIOR"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#BACK_FORWARD_CACHE>
pub const WebViewFeature_BACK_FORWARD_CACHE : String = "BACK_FORWARD_CACHE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#BACK_FORWARD_CACHE_SETTINGS>
pub const WebViewFeature_BACK_FORWARD_CACHE_SETTINGS : String = "BACK_FORWARD_CACHE_SETTINGS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#BACK_FORWARD_CACHE_SETTINGS_EXPERIMENTAL_V3>
pub const WebViewFeature_BACK_FORWARD_CACHE_SETTINGS_EXPERIMENTAL_V3 : String = "BACK_FORWARD_CACHE_SETTINGS_EXPERIMENTAL_V3"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#BACK_FORWARD_CACHE_SETTINGS_EXPERIMENTAL_V4>
pub const WebViewFeature_BACK_FORWARD_CACHE_SETTINGS_EXPERIMENTAL_V4 : String = "BACK_FORWARD_CACHE_SETTINGS_EXPERIMENTAL_V4"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#COOKIE_INTERCEPT>
pub const WebViewFeature_COOKIE_INTERCEPT : String = "COOKIE_INTERCEPT"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#CREATE_WEB_MESSAGE_CHANNEL>
pub const WebViewFeature_CREATE_WEB_MESSAGE_CHANNEL : String = "CREATE_WEB_MESSAGE_CHANNEL"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#CROSS_ORIGIN_ISOLATED_ALLOWLIST>
pub const WebViewFeature_CROSS_ORIGIN_ISOLATED_ALLOWLIST : String = "CROSS_ORIGIN_ISOLATED_ALLOWLIST"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#CUSTOM_REQUEST_HEADERS>
pub const WebViewFeature_CUSTOM_REQUEST_HEADERS : String = "CUSTOM_REQUEST_HEADERS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#DEFAULT_TRAFFICSTATS_TAGGING>
pub const WebViewFeature_DEFAULT_TRAFFICSTATS_TAGGING : String = "DEFAULT_TRAFFICSTATS_TAGGING"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#DELETE_BROWSING_DATA>
pub const WebViewFeature_DELETE_BROWSING_DATA : String = "DELETE_BROWSING_DATA"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#DISABLED_ACTION_MODE_MENU_ITEMS>
pub const WebViewFeature_DISABLED_ACTION_MODE_MENU_ITEMS : String = "DISABLED_ACTION_MODE_MENU_ITEMS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#DOCUMENT_START_SCRIPT>
pub const WebViewFeature_DOCUMENT_START_SCRIPT : String = "DOCUMENT_START_SCRIPT"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#DOWNLOAD_FAVICONS_ENABLED>
pub const WebViewFeature_DOWNLOAD_FAVICONS_ENABLED : String = "DOWNLOAD_FAVICONS_ENABLED"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#ENQUEUE_PRECONNECT>
pub const WebViewFeature_ENQUEUE_PRECONNECT : String = "ENQUEUE_PRECONNECT"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#ENTERPRISE_AUTHENTICATION_APP_LINK_POLICY>
pub const WebViewFeature_ENTERPRISE_AUTHENTICATION_APP_LINK_POLICY : String = "ENTERPRISE_AUTHENTICATION_APP_LINK_POLICY"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#FORCE_DARK>
pub const WebViewFeature_FORCE_DARK : String = "FORCE_DARK"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#FORCE_DARK_STRATEGY>
pub const WebViewFeature_FORCE_DARK_STRATEGY : String = "FORCE_DARK_STRATEGY"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#GET_COOKIE_INFO>
pub const WebViewFeature_GET_COOKIE_INFO : String = "GET_COOKIE_INFO"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#GET_VARIATIONS_HEADER>
pub const WebViewFeature_GET_VARIATIONS_HEADER : String = "GET_VARIATIONS_HEADER"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#GET_WEB_CHROME_CLIENT>
pub const WebViewFeature_GET_WEB_CHROME_CLIENT : String = "GET_WEB_CHROME_CLIENT"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#GET_WEB_VIEW_CLIENT>
pub const WebViewFeature_GET_WEB_VIEW_CLIENT : String = "GET_WEB_VIEW_CLIENT"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#GET_WEB_VIEW_RENDERER>
pub const WebViewFeature_GET_WEB_VIEW_RENDERER : String = "GET_WEB_VIEW_RENDERER"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#HTTP_CACHE_MANAGER>
pub const WebViewFeature_HTTP_CACHE_MANAGER : String = "HTTP_CACHE_MANAGER"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#HYPERLINK_CONTEXT_MENU_ITEMS>
pub const WebViewFeature_HYPERLINK_CONTEXT_MENU_ITEMS : String = "HYPERLINK_CONTEXT_MENU_ITEMS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#JS_INJECTION_IN_FRAME_AND_WORLD>
pub const WebViewFeature_JS_INJECTION_IN_FRAME_AND_WORLD : String = "JS_INJECTION_IN_FRAME_AND_WORLD"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#MULTI_PROCESS>
pub const WebViewFeature_MULTI_PROCESS : String = "MULTI_PROCESS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#MULTI_PROFILE>
pub const WebViewFeature_MULTI_PROFILE : String = "MULTI_PROFILE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#MUTE_AUDIO>
pub const WebViewFeature_MUTE_AUDIO : String = "MUTE_AUDIO"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#NAVIGATION_CALLBACK_BASIC>
pub const WebViewFeature_NAVIGATION_CALLBACK_BASIC : String = "WEB_VIEW_NAVIGATION_CLIENT_BASIC_USAGE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#NAVIGATION_GET_WEB_RESOURCE_ERROR>
pub const WebViewFeature_NAVIGATION_GET_WEB_RESOURCE_ERROR : String = "NAVIGATION_GET_WEB_RESOURCE_ERROR"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#NAVIGATION_LISTENER>
pub const WebViewFeature_NAVIGATION_LISTENER : String = "NAVIGATION_LISTENER"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#NAVIGATION_LISTENER_NON_NULL_PAGE_FOR_SAME_DOCUMENT_NAVIGATIONS>
pub const WebViewFeature_NAVIGATION_LISTENER_NON_NULL_PAGE_FOR_SAME_DOCUMENT_NAVIGATIONS : String = "NAVIGATION_LISTENER_NON_NULL_PAGE_FOR_SAME_DOCUMENT_NAVIGATIONS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#NAVIGATION_LISTENER_ON_COMPLETED_FIRES_FOR_NON_COMMITTED>
pub const WebViewFeature_NAVIGATION_LISTENER_ON_COMPLETED_FIRES_FOR_NON_COMMITTED : String = "NAVIGATION_LISTENER_ON_COMPLETED_FIRES_FOR_NON_COMMITTED"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#NAVIGATION_LISTENER_V1>
pub const WebViewFeature_NAVIGATION_LISTENER_V1 : String = "NAVIGATION_LISTENER_V1"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#NAVIGATION_LISTENER_V2>
pub const WebViewFeature_NAVIGATION_LISTENER_V2 : String = "NAVIGATION_LISTENER_V2"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#OFF_SCREEN_PRERASTER>
pub const WebViewFeature_OFF_SCREEN_PRERASTER : String = "OFF_SCREEN_PRERASTER"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#PAGE_GET_URL>
pub const WebViewFeature_PAGE_GET_URL : String = "PAGE_GET_URL"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#PAYMENT_REQUEST>
pub const WebViewFeature_PAYMENT_REQUEST : String = "PAYMENT_REQUEST"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#POST_WEB_MESSAGE>
pub const WebViewFeature_POST_WEB_MESSAGE : String = "POST_WEB_MESSAGE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#PRECONNECT>
pub const WebViewFeature_PRECONNECT : String = "PRECONNECT"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#PREFETCH_CACHE_V1>
pub const WebViewFeature_PREFETCH_CACHE_V1 : String = "PREFETCH_CACHE_V1"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#PRERENDER_WITH_URL>
pub const WebViewFeature_PRERENDER_WITH_URL : String = "PRERENDER_URL_V2"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#PROFILE_URL_PREFETCH>
pub const WebViewFeature_PROFILE_URL_PREFETCH : String = "PREFETCH_URL_V5"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#PROVIDER_WEAKLY_REF_WEBVIEW>
pub const WebViewFeature_PROVIDER_WEAKLY_REF_WEBVIEW : String = "PROVIDER_WEAKLY_REF_WEBVIEW"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#PROXY_OVERRIDE>
pub const WebViewFeature_PROXY_OVERRIDE : String = "PROXY_OVERRIDE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#PROXY_OVERRIDE_REVERSE_BYPASS>
pub const WebViewFeature_PROXY_OVERRIDE_REVERSE_BYPASS : String = "PROXY_OVERRIDE_REVERSE_BYPASS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#RECEIVE_HTTP_ERROR>
pub const WebViewFeature_RECEIVE_HTTP_ERROR : String = "RECEIVE_HTTP_ERROR"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#RECEIVE_WEB_RESOURCE_ERROR>
pub const WebViewFeature_RECEIVE_WEB_RESOURCE_ERROR : String = "RECEIVE_WEB_RESOURCE_ERROR"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#REQUESTED_WITH_HEADER_ALLOW_LIST>
pub const WebViewFeature_REQUESTED_WITH_HEADER_ALLOW_LIST : String = "REQUESTED_WITH_HEADER_ALLOW_LIST"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SAFE_BROWSING_ALLOWLIST>
pub const WebViewFeature_SAFE_BROWSING_ALLOWLIST : String = "SAFE_BROWSING_ALLOWLIST"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SAFE_BROWSING_ENABLE>
pub const WebViewFeature_SAFE_BROWSING_ENABLE : String = "SAFE_BROWSING_ENABLE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SAFE_BROWSING_HIT>
pub const WebViewFeature_SAFE_BROWSING_HIT : String = "SAFE_BROWSING_HIT"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SAFE_BROWSING_PRIVACY_POLICY_URL>
pub const WebViewFeature_SAFE_BROWSING_PRIVACY_POLICY_URL : String = "SAFE_BROWSING_PRIVACY_POLICY_URL"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SAFE_BROWSING_RESPONSE_BACK_TO_SAFETY>
pub const WebViewFeature_SAFE_BROWSING_RESPONSE_BACK_TO_SAFETY : String = "SAFE_BROWSING_RESPONSE_BACK_TO_SAFETY"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SAFE_BROWSING_RESPONSE_PROCEED>
pub const WebViewFeature_SAFE_BROWSING_RESPONSE_PROCEED : String = "SAFE_BROWSING_RESPONSE_PROCEED"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SAFE_BROWSING_RESPONSE_SHOW_INTERSTITIAL>
pub const WebViewFeature_SAFE_BROWSING_RESPONSE_SHOW_INTERSTITIAL : String = "SAFE_BROWSING_RESPONSE_SHOW_INTERSTITIAL"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SAFE_BROWSING_WHITELIST>
pub const WebViewFeature_SAFE_BROWSING_WHITELIST : String = "SAFE_BROWSING_WHITELIST"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SAVE_STATE>
pub const WebViewFeature_SAVE_STATE : String = "SAVE_STATE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SERVICE_WORKER_BASIC_USAGE>
pub const WebViewFeature_SERVICE_WORKER_BASIC_USAGE : String = "SERVICE_WORKER_BASIC_USAGE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SERVICE_WORKER_BLOCK_NETWORK_LOADS>
pub const WebViewFeature_SERVICE_WORKER_BLOCK_NETWORK_LOADS : String = "SERVICE_WORKER_BLOCK_NETWORK_LOADS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SERVICE_WORKER_CACHE_MODE>
pub const WebViewFeature_SERVICE_WORKER_CACHE_MODE : String = "SERVICE_WORKER_CACHE_MODE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SERVICE_WORKER_CONTENT_ACCESS>
pub const WebViewFeature_SERVICE_WORKER_CONTENT_ACCESS : String = "SERVICE_WORKER_CONTENT_ACCESS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SERVICE_WORKER_FILE_ACCESS>
pub const WebViewFeature_SERVICE_WORKER_FILE_ACCESS : String = "SERVICE_WORKER_FILE_ACCESS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SERVICE_WORKER_SHOULD_INTERCEPT_REQUEST>
pub const WebViewFeature_SERVICE_WORKER_SHOULD_INTERCEPT_REQUEST : String = "SERVICE_WORKER_SHOULD_INTERCEPT_REQUEST"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SET_MAX_PRERENDERS_V1>
pub const WebViewFeature_SET_MAX_PRERENDERS_V1 : String = "SET_MAX_PRERENDERS_V1"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SHOULD_OVERRIDE_WITH_REDIRECTS>
pub const WebViewFeature_SHOULD_OVERRIDE_WITH_REDIRECTS : String = "SHOULD_OVERRIDE_WITH_REDIRECTS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SPECULATIVE_LOADING>
pub const WebViewFeature_SPECULATIVE_LOADING : String = "SPECULATIVE_LOADING_STATUS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#SPECULATIVE_LOADING_CONFIG>
pub const WebViewFeature_SPECULATIVE_LOADING_CONFIG : String = "SPECULATIVE_LOADING_CONFIG_V2"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#STARTUP_FEATURE_CONFIGURE_PARTITIONED_COOKIES>
pub const WebViewFeature_STARTUP_FEATURE_CONFIGURE_PARTITIONED_COOKIES : String = "STARTUP_FEATURE_CONFIGURE_PARTITIONED_COOKIES"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#STARTUP_FEATURE_SET_DATA_DIRECTORY_SUFFIX>
pub const WebViewFeature_STARTUP_FEATURE_SET_DATA_DIRECTORY_SUFFIX : String = "STARTUP_FEATURE_SET_DATA_DIRECTORY_SUFFIX"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#STARTUP_FEATURE_SET_DIRECTORY_BASE_PATHS>
pub const WebViewFeature_STARTUP_FEATURE_SET_DIRECTORY_BASE_PATHS : String = "STARTUP_FEATURE_SET_DIRECTORY_BASE_PATHS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#STARTUP_FEATURE_SET_PROFILES_TO_LOAD>
pub const WebViewFeature_STARTUP_FEATURE_SET_PROFILES_TO_LOAD : String = "STARTUP_FEATURE_SET_PROFILES_TO_LOAD"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#STARTUP_FEATURE_SET_UI_THREAD_STARTUP_MODE>
pub const WebViewFeature_STARTUP_FEATURE_SET_UI_THREAD_STARTUP_MODE : String = "STARTUP_FEATURE_SET_UI_THREAD_STARTUP_MODE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#STARTUP_FEATURE_SET_UI_THREAD_STARTUP_MODE_V2>
pub const WebViewFeature_STARTUP_FEATURE_SET_UI_THREAD_STARTUP_MODE_V2 : String = "STARTUP_FEATURE_SET_UI_THREAD_STARTUP_MODE_V2"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#START_SAFE_BROWSING>
pub const WebViewFeature_START_SAFE_BROWSING : String = "START_SAFE_BROWSING"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#TRACING_CONTROLLER_BASIC_USAGE>
pub const WebViewFeature_TRACING_CONTROLLER_BASIC_USAGE : String = "TRACING_CONTROLLER_BASIC_USAGE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#USER_AGENT_METADATA>
pub const WebViewFeature_USER_AGENT_METADATA : String = "USER_AGENT_METADATA"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#USER_AGENT_METADATA_FORM_FACTORS>
pub const WebViewFeature_USER_AGENT_METADATA_FORM_FACTORS : String = "USER_AGENT_METADATA_FORM_FACTORS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#VISUAL_STATE_CALLBACK>
pub const WebViewFeature_VISUAL_STATE_CALLBACK : String = "VISUAL_STATE_CALLBACK"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WARM_UP_RENDERER_PROCESS>
pub const WebViewFeature_WARM_UP_RENDERER_PROCESS : String = "WARM_UP_RENDERER_PROCESS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEBVIEW_BUILDER_EXPERIMENTAL_V1>
pub const WebViewFeature_WEBVIEW_BUILDER_EXPERIMENTAL_V1 : String = "WEBVIEW_BUILDER_EXPERIMENTAL_V1"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEBVIEW_BUILDER_EXPERIMENTAL_V2>
pub const WebViewFeature_WEBVIEW_BUILDER_EXPERIMENTAL_V2 : String = "WEBVIEW_BUILDER_EXPERIMENTAL_V2"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEBVIEW_MEDIA_INTEGRITY_API_STATUS>
pub const WebViewFeature_WEBVIEW_MEDIA_INTEGRITY_API_STATUS : String = "WEBVIEW_MEDIA_INTEGRITY_API_STATUS"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEBVIEW_NAVIGATE_DRAIN_PREFETCH>
pub const WebViewFeature_WEBVIEW_NAVIGATE_DRAIN_PREFETCH : String = "WEBVIEW_NAVIGATE_DRAIN_PREFETCH"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEBVIEW_NAVIGATE_EXPERIMENTAL_V1>
pub const WebViewFeature_WEBVIEW_NAVIGATE_EXPERIMENTAL_V1 : String = "WEBVIEW_NAVIGATE_EXPERIMENTAL_V1"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEB_AUTHENTICATION>
pub const WebViewFeature_WEB_AUTHENTICATION : String = "WEB_AUTHENTICATION"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEB_MESSAGE_ARRAY_BUFFER>
pub const WebViewFeature_WEB_MESSAGE_ARRAY_BUFFER : String = "WEB_MESSAGE_ARRAY_BUFFER"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEB_MESSAGE_CALLBACK_ON_MESSAGE>
pub const WebViewFeature_WEB_MESSAGE_CALLBACK_ON_MESSAGE : String = "WEB_MESSAGE_CALLBACK_ON_MESSAGE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEB_MESSAGE_LISTENER>
pub const WebViewFeature_WEB_MESSAGE_LISTENER : String = "WEB_MESSAGE_LISTENER"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEB_MESSAGE_PORT_CLOSE>
pub const WebViewFeature_WEB_MESSAGE_PORT_CLOSE : String = "WEB_MESSAGE_PORT_CLOSE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEB_MESSAGE_PORT_POST_MESSAGE>
pub const WebViewFeature_WEB_MESSAGE_PORT_POST_MESSAGE : String = "WEB_MESSAGE_PORT_POST_MESSAGE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEB_MESSAGE_PORT_SET_MESSAGE_CALLBACK>
pub const WebViewFeature_WEB_MESSAGE_PORT_SET_MESSAGE_CALLBACK : String = "WEB_MESSAGE_PORT_SET_MESSAGE_CALLBACK"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEB_RESOURCE_ERROR_GET_CODE>
pub const WebViewFeature_WEB_RESOURCE_ERROR_GET_CODE : String = "WEB_RESOURCE_ERROR_GET_CODE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEB_RESOURCE_ERROR_GET_DESCRIPTION>
pub const WebViewFeature_WEB_RESOURCE_ERROR_GET_DESCRIPTION : String = "WEB_RESOURCE_ERROR_GET_DESCRIPTION"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEB_RESOURCE_REQUEST_IS_REDIRECT>
pub const WebViewFeature_WEB_RESOURCE_REQUEST_IS_REDIRECT : String = "WEB_RESOURCE_REQUEST_IS_REDIRECT"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEB_VIEW_RENDERER_CLIENT_BASIC_USAGE>
pub const WebViewFeature_WEB_VIEW_RENDERER_CLIENT_BASIC_USAGE : String = "WEB_VIEW_RENDERER_CLIENT_BASIC_USAGE"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#WEB_VIEW_RENDERER_TERMINATE>
pub const WebViewFeature_WEB_VIEW_RENDERER_TERMINATE : String = "WEB_VIEW_RENDERER_TERMINATE"

///|
let m_web_view_feature__is_feature_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewFeature", b"isFeatureSupported", b"(Ljava/lang/String;)Z",
  true,
)

///|
/// Return whether a feature is supported at run-time.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#isFeatureSupported(java.lang.String)>
pub fn WebViewFeature::is_feature_supported(feature : String) -> Bool {
  let args = m_web_view_feature__is_feature_supported.borrow_args(1)
  args.set_string(0, feature)
  let value = m_web_view_feature__is_feature_supported.invoke_static_bool(args)
  args.drop_locals()
  m_web_view_feature__is_feature_supported.release_args()
  value
}

///|
let m_web_view_feature__is_startup_feature_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewFeature", b"isStartupFeatureSupported", b"(Landroid/content/Context;Ljava/lang/String;)Z",
  true,
)

///|
/// Return whether a startup feature is supported at run-time.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewFeature#isStartupFeatureSupported(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] WebViewFeature::is_startup_feature_supported(
  context : T,
  startup_feature : String,
) -> Bool {
  let args = m_web_view_feature__is_startup_feature_supported.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, startup_feature)
  let value = m_web_view_feature__is_startup_feature_supported.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_web_view_feature__is_startup_feature_supported.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewFeature::cast(
  obj : T,
) -> WebViewFeature? {
  @JniRuntime.cast(obj.as_jobject())
}
