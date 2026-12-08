///|
/// Compatibility version of `android.webkit.WebSettings`
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat>
/// java: androidx.webkit.WebSettingsCompat
pub struct WebSettingsCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat with fn from_jobject(obj) {
  WebSettingsCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebSettingsCompat with fn static_class_name() {
  Some(b"androidx/webkit/WebSettingsCompat")
}

///|
pub impl Eq for WebSettingsCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebSettingsCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebSettingsCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebSettingsCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebSettingsCompat with Eq::{equal, not_equal}

///|
pub extend WebSettingsCompat with Hash::{hash_combine, hash}

///|
pub extend WebSettingsCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WebSettingsCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebSettingsCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebSettingsCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebSettingsCompat {
  fn as_web_settings_compat(Self) -> WebSettingsCompat
}

///|
pub impl IsWebSettingsCompat for WebSettingsCompat with fn as_web_settings_compat(
  self,
) {
  self
}

///|
pub extend WebSettingsCompat with IsWebSettingsCompat::{as_web_settings_compat}

///|
pub impl @JavaLang.IsObject for WebSettingsCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebSettingsCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#ATTRIBUTION_BEHAVIOR_APP_SOURCE_AND_APP_TRIGGER>
pub const WebSettingsCompat_ATTRIBUTION_BEHAVIOR_APP_SOURCE_AND_APP_TRIGGER : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#ATTRIBUTION_BEHAVIOR_APP_SOURCE_AND_WEB_TRIGGER>
pub const WebSettingsCompat_ATTRIBUTION_BEHAVIOR_APP_SOURCE_AND_WEB_TRIGGER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#ATTRIBUTION_BEHAVIOR_DISABLED>
pub const WebSettingsCompat_ATTRIBUTION_BEHAVIOR_DISABLED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#ATTRIBUTION_BEHAVIOR_WEB_SOURCE_AND_WEB_TRIGGER>
pub const WebSettingsCompat_ATTRIBUTION_BEHAVIOR_WEB_SOURCE_AND_WEB_TRIGGER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#DARK_STRATEGY_PREFER_WEB_THEME_OVER_USER_AGENT_DARKENING>
pub const WebSettingsCompat_DARK_STRATEGY_PREFER_WEB_THEME_OVER_USER_AGENT_DARKENING : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#DARK_STRATEGY_USER_AGENT_DARKENING_ONLY>
pub const WebSettingsCompat_DARK_STRATEGY_USER_AGENT_DARKENING_ONLY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#DARK_STRATEGY_WEB_THEME_DARKENING_ONLY>
pub const WebSettingsCompat_DARK_STRATEGY_WEB_THEME_DARKENING_ONLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#FORCE_DARK_AUTO>
pub const WebSettingsCompat_FORCE_DARK_AUTO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#FORCE_DARK_OFF>
pub const WebSettingsCompat_FORCE_DARK_OFF : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#FORCE_DARK_ON>
pub const WebSettingsCompat_FORCE_DARK_ON : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#HYPERLINK_CONTEXT_MENU_DISABLED>
pub const WebSettingsCompat_HYPERLINK_CONTEXT_MENU_DISABLED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#HYPERLINK_CONTEXT_MENU_ITEM_COPY_LINK_ADDRESS>
pub const WebSettingsCompat_HYPERLINK_CONTEXT_MENU_ITEM_COPY_LINK_ADDRESS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#HYPERLINK_CONTEXT_MENU_ITEM_COPY_LINK_TEXT>
pub const WebSettingsCompat_HYPERLINK_CONTEXT_MENU_ITEM_COPY_LINK_TEXT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#HYPERLINK_CONTEXT_MENU_ITEM_OPEN_LINK>
pub const WebSettingsCompat_HYPERLINK_CONTEXT_MENU_ITEM_OPEN_LINK : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#SPECULATIVE_LOADING_DISABLED>
pub const WebSettingsCompat_SPECULATIVE_LOADING_DISABLED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#SPECULATIVE_LOADING_PRERENDER_ENABLED>
pub const WebSettingsCompat_SPECULATIVE_LOADING_PRERENDER_ENABLED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#WEB_AUTHENTICATION_SUPPORT_FOR_APP>
pub const WebSettingsCompat_WEB_AUTHENTICATION_SUPPORT_FOR_APP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#WEB_AUTHENTICATION_SUPPORT_FOR_BROWSER>
pub const WebSettingsCompat_WEB_AUTHENTICATION_SUPPORT_FOR_BROWSER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#WEB_AUTHENTICATION_SUPPORT_NONE>
pub const WebSettingsCompat_WEB_AUTHENTICATION_SUPPORT_NONE : Int32 = 0

///|
let m_web_settings_compat__are_cookies_included_in_should_intercept_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"areCookiesIncludedInShouldInterceptRequest",
  b"(Landroid/webkit/WebSettings;)Z", true,
)

///|
/// Returns whether cookie access during request intercept is enabled.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#areCookiesIncludedInShouldInterceptRequest(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::are_cookies_included_in_should_intercept_request(
  settings : T,
) -> Bool {
  let value = m_web_settings_compat__are_cookies_included_in_should_intercept_request.invoke_static_bool_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_attribution_registration_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getAttributionRegistrationBehavior", b"(Landroid/webkit/WebSettings;)I",
  true,
)

///|
/// Read the current behavior for attribution registration.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getAttributionRegistrationBehavior(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_attribution_registration_behavior(
  settings : T,
) -> Int32 {
  let value = m_web_settings_compat__get_attribution_registration_behavior.invoke_static_i32_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_back_forward_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getBackForwardCacheEnabled", b"(Landroid/webkit/WebSettings;)Z",
  true,
)

///|
/// Get the current status of BackForwardCache for this `WebSettings`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getBackForwardCacheEnabled(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_back_forward_cache_enabled(
  settings : T,
) -> Bool {
  let value = m_web_settings_compat__get_back_forward_cache_enabled.invoke_static_bool_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_back_forward_cache_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getBackForwardCacheSettings", b"(Landroid/webkit/WebSettings;)Landroidx/webkit/BackForwardCacheSettings;",
  true,
)

///|
/// Get the current `BackForwardCacheSettings` for this `WebSettings`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getBackForwardCacheSettings(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_back_forward_cache_settings(
  settings : T,
) -> BackForwardCacheSettings {
  let value = m_web_settings_compat__get_back_forward_cache_settings.invoke_static_obj_obj(
    settings.as_web_settings().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      BackForwardCacheSettings::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => BackForwardCacheSettings::from_jobject(obj)
  }
}

///|
let m_web_settings_compat__get_disabled_action_mode_menu_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getDisabledActionModeMenuItems", b"(Landroid/webkit/WebSettings;)I",
  true,
)

///|
/// Gets the action mode menu items that are disabled, expressed in an integer field flag.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getDisabledActionModeMenuItems(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_disabled_action_mode_menu_items(
  settings : T,
) -> Int32 {
  let value = m_web_settings_compat__get_disabled_action_mode_menu_items.invoke_static_i32_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_download_favicons_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getDownloadFaviconsEnabled", b"(Landroid/webkit/WebSettings;)Z",
  true,
)

///|
/// Returns whether the WebView will download a Favicon upon navigation.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getDownloadFaviconsEnabled(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_download_favicons_enabled(
  settings : T,
) -> Bool {
  let value = m_web_settings_compat__get_download_favicons_enabled.invoke_static_bool_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_enterprise_authentication_app_link_policy_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getEnterpriseAuthenticationAppLinkPolicyEnabled",
  b"(Landroid/webkit/WebSettings;)Z", true,
)

///|
/// Gets whether EnterpriseAuthenticationAppLinkPolicy is allowed to have any effect on WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getEnterpriseAuthenticationAppLinkPolicyEnabled(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_enterprise_authentication_app_link_policy_enabled(
  settings : T,
) -> Bool {
  let value = m_web_settings_compat__get_enterprise_authentication_app_link_policy_enabled.invoke_static_bool_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_force_dark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getForceDark", b"(Landroid/webkit/WebSettings;)I",
  true,
)

///|
/// Get the force dark mode for this WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getForceDark(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_force_dark(
  settings : T,
) -> Int32 {
  let value = m_web_settings_compat__get_force_dark.invoke_static_i32_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_force_dark_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getForceDarkStrategy", b"(Landroid/webkit/WebSettings;)I",
  true,
)

///|
/// Get how content is darkened for this WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getForceDarkStrategy(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_force_dark_strategy(
  settings : T,
) -> Int32 {
  let value = m_web_settings_compat__get_force_dark_strategy.invoke_static_i32_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_has_enrolled_instrument_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getHasEnrolledInstrumentEnabled", b"(Landroid/webkit/WebSettings;)Z",
  true,
)

///|
/// Get the current status of `hasEnrolledInstrument()` method in <a href="https://w3c.github.io/payment-request/">PaymentRequest for the given `WebSettings`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getHasEnrolledInstrumentEnabled(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_has_enrolled_instrument_enabled(
  settings : T,
) -> Bool {
  let value = m_web_settings_compat__get_has_enrolled_instrument_enabled.invoke_static_bool_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_offscreen_pre_raster : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getOffscreenPreRaster", b"(Landroid/webkit/WebSettings;)Z",
  true,
)

///|
/// Gets whether this WebView should raster tiles when it is offscreen but attached to a window.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getOffscreenPreRaster(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_offscreen_pre_raster(
  settings : T,
) -> Bool {
  let value = m_web_settings_compat__get_offscreen_pre_raster.invoke_static_bool_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_payment_request_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getPaymentRequestEnabled", b"(Landroid/webkit/WebSettings;)Z",
  true,
)

///|
/// Get the current status of PaymentRequest for the given `WebSettings`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getPaymentRequestEnabled(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_payment_request_enabled(
  settings : T,
) -> Bool {
  let value = m_web_settings_compat__get_payment_request_enabled.invoke_static_bool_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_requested_with_header_origin_allow_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getRequestedWithHeaderOriginAllowList",
  b"(Landroid/webkit/WebSettings;)Ljava/util/Set;", true,
)

///|
/// Get the currently configured allow-list of origins, which is guaranteed to receive the `X-Requested-With` HTTP header on requests from the `WebView` owning the passed `WebSettings`.
/// signature: (Landroid/webkit/WebSettings;)Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getRequestedWithHeaderOriginAllowList(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_requested_with_header_origin_allow_list(
  settings : T,
) -> @JavaUtil.Set[@JavaLang.JString] {
  let value = m_web_settings_compat__get_requested_with_header_origin_allow_list.invoke_static_obj_obj(
    settings.as_web_settings().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_web_settings_compat__get_safe_browsing_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getSafeBrowsingEnabled", b"(Landroid/webkit/WebSettings;)Z",
  true,
)

///|
/// Gets whether Safe Browsing is enabled.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getSafeBrowsingEnabled(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_safe_browsing_enabled(
  settings : T,
) -> Bool {
  let value = m_web_settings_compat__get_safe_browsing_enabled.invoke_static_bool_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_speculative_loading_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getSpeculativeLoadingStatus", b"(Landroid/webkit/WebSettings;)I",
  true,
)

///|
/// Gets speculative loading status for this `WebSettings`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getSpeculativeLoadingStatus(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_speculative_loading_status(
  settings : T,
) -> Int32 {
  let value = m_web_settings_compat__get_speculative_loading_status.invoke_static_i32_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_user_agent_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getUserAgentMetadata", b"(Landroid/webkit/WebSettings;)Landroidx/webkit/UserAgentMetadata;",
  true,
)

///|
/// Get the WebView's user-agent metadata which used to generate user-agent client hints.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getUserAgentMetadata(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_user_agent_metadata(
  settings : T,
) -> UserAgentMetadata {
  let value = m_web_settings_compat__get_user_agent_metadata.invoke_static_obj_obj(
    settings.as_web_settings().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      UserAgentMetadata::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserAgentMetadata::from_jobject(obj)
  }
}

///|
let m_web_settings_compat__get_web_authentication_support : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getWebAuthenticationSupport", b"(Landroid/webkit/WebSettings;)I",
  true,
)

///|
/// Returns the support level for the given `WebSettings`
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getWebAuthenticationSupport(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_web_authentication_support(
  settings : T,
) -> Int32 {
  let value = m_web_settings_compat__get_web_authentication_support.invoke_static_i32_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__get_web_view_media_integrity_api_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"getWebViewMediaIntegrityApiStatus", b"(Landroid/webkit/WebSettings;)Landroidx/webkit/WebViewMediaIntegrityApiStatusConfig;",
  true,
)

///|
/// Returns the `WebViewMediaIntegrityApiStatusConfig` currently in use.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#getWebViewMediaIntegrityApiStatus(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::get_web_view_media_integrity_api_status(
  settings : T,
) -> WebViewMediaIntegrityApiStatusConfig {
  let value = m_web_settings_compat__get_web_view_media_integrity_api_status.invoke_static_obj_obj(
    settings.as_web_settings().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewMediaIntegrityApiStatusConfig::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WebViewMediaIntegrityApiStatusConfig::from_jobject(obj)
  }
}

///|
let m_web_settings_compat__is_algorithmic_darkening_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"isAlgorithmicDarkeningAllowed", b"(Landroid/webkit/WebSettings;)Z",
  true,
)

///|
/// Get if algorithmic darkening is allowed or not for this WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#isAlgorithmicDarkeningAllowed(android.webkit.WebSettings)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::is_algorithmic_darkening_allowed(
  settings : T,
) -> Bool {
  let value = m_web_settings_compat__is_algorithmic_darkening_allowed.invoke_static_bool_obj(
    settings.as_web_settings().as_jobject(),
  )
  value
}

///|
let m_web_settings_compat__set_algorithmic_darkening_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setAlgorithmicDarkeningAllowed", b"(Landroid/webkit/WebSettings;Z)V",
  true,
)

///|
/// Control whether algorithmic darkening is allowed.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setAlgorithmicDarkeningAllowed(android.webkit.WebSettings,%20boolean)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_algorithmic_darkening_allowed(
  settings : T,
  allow : Bool,
) -> Unit {
  let args = m_web_settings_compat__set_algorithmic_darkening_allowed.borrow_args(
    2,
  )
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, allow)
  m_web_settings_compat__set_algorithmic_darkening_allowed.invoke_static_void(
    args,
  )
  m_web_settings_compat__set_algorithmic_darkening_allowed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_attribution_registration_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setAttributionRegistrationBehavior", b"(Landroid/webkit/WebSettings;I)V",
  true,
)

///|
/// Control how WebView interacts with Attribution Reporting.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setAttributionRegistrationBehavior(android.webkit.WebSettings,%20int)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_attribution_registration_behavior(
  settings : T,
  behavior : Int32,
) -> Unit {
  let args = m_web_settings_compat__set_attribution_registration_behavior.borrow_args(
    2,
  )
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, behavior)
  m_web_settings_compat__set_attribution_registration_behavior.invoke_static_void(
    args,
  )
  m_web_settings_compat__set_attribution_registration_behavior.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_back_forward_cache_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setBackForwardCacheEnabled", b"(Landroid/webkit/WebSettings;Z)V",
  true,
)

///|
/// Enables BackForwardCache for the given `WebSettings`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setBackForwardCacheEnabled(android.webkit.WebSettings,%20boolean)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_back_forward_cache_enabled(
  settings : T,
  back_forward_cache_enabled : Bool,
) -> Unit {
  let args = m_web_settings_compat__set_back_forward_cache_enabled.borrow_args(
    2,
  )
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, back_forward_cache_enabled)
  m_web_settings_compat__set_back_forward_cache_enabled.invoke_static_void(args)
  m_web_settings_compat__set_back_forward_cache_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_cookies_included_in_should_intercept_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setCookiesIncludedInShouldInterceptRequest",
  b"(Landroid/webkit/WebSettings;Z)V", true,
)

///|
/// This method controls if the relevant `Cookie` header will be added to the `WebResourceRequest` object passed to `WebViewClient#shouldInterceptRequest(WebView, WebResourceRequest)`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setCookiesIncludedInShouldInterceptRequest(android.webkit.WebSettings,%20boolean)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_cookies_included_in_should_intercept_request(
  settings : T,
  enabled : Bool,
) -> Unit {
  let args = m_web_settings_compat__set_cookies_included_in_should_intercept_request.borrow_args(
    2,
  )
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_web_settings_compat__set_cookies_included_in_should_intercept_request.invoke_static_void(
    args,
  )
  m_web_settings_compat__set_cookies_included_in_should_intercept_request.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_disabled_action_mode_menu_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setDisabledActionModeMenuItems", b"(Landroid/webkit/WebSettings;I)V",
  true,
)

///|
/// Disables the action mode menu items according to `menuItems` flag.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setDisabledActionModeMenuItems(android.webkit.WebSettings,%20int)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_disabled_action_mode_menu_items(
  settings : T,
  menu_items : Int32,
) -> Unit {
  let args = m_web_settings_compat__set_disabled_action_mode_menu_items.borrow_args(
    2,
  )
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, menu_items)
  m_web_settings_compat__set_disabled_action_mode_menu_items.invoke_static_void(
    args,
  )
  m_web_settings_compat__set_disabled_action_mode_menu_items.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_download_favicons_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setDownloadFaviconsEnabled", b"(Landroid/webkit/WebSettings;Z)V",
  true,
)

///|
/// Sets whether the WebView will download a Favicon upon navigation.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setDownloadFaviconsEnabled(android.webkit.WebSettings,%20boolean)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_download_favicons_enabled(
  settings : T,
  enabled : Bool,
) -> Unit {
  let args = m_web_settings_compat__set_download_favicons_enabled.borrow_args(2)
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_web_settings_compat__set_download_favicons_enabled.invoke_static_void(args)
  m_web_settings_compat__set_download_favicons_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_enterprise_authentication_app_link_policy_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setEnterpriseAuthenticationAppLinkPolicyEnabled",
  b"(Landroid/webkit/WebSettings;Z)V", true,
)

///|
/// Sets whether EnterpriseAuthenticationAppLinkPolicy if set by admin is allowed to have any effect on WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setEnterpriseAuthenticationAppLinkPolicyEnabled(android.webkit.WebSettings,%20boolean)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_enterprise_authentication_app_link_policy_enabled(
  settings : T,
  enabled : Bool,
) -> Unit {
  let args = m_web_settings_compat__set_enterprise_authentication_app_link_policy_enabled.borrow_args(
    2,
  )
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_web_settings_compat__set_enterprise_authentication_app_link_policy_enabled.invoke_static_void(
    args,
  )
  m_web_settings_compat__set_enterprise_authentication_app_link_policy_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_force_dark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setForceDark", b"(Landroid/webkit/WebSettings;I)V",
  true,
)

///|
/// Set the force dark mode for this WebView.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setForceDark(android.webkit.WebSettings,%20int)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_force_dark(
  settings : T,
  force_dark_mode : Int32,
) -> Unit {
  let args = m_web_settings_compat__set_force_dark.borrow_args(2)
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, force_dark_mode)
  m_web_settings_compat__set_force_dark.invoke_static_void(args)
  m_web_settings_compat__set_force_dark.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_force_dark_strategy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setForceDarkStrategy", b"(Landroid/webkit/WebSettings;I)V",
  true,
)

///|
/// Set how WebView content should be darkened.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setForceDarkStrategy(android.webkit.WebSettings,%20int)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_force_dark_strategy(
  settings : T,
  force_dark_behavior : Int32,
) -> Unit {
  let args = m_web_settings_compat__set_force_dark_strategy.borrow_args(2)
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, force_dark_behavior)
  m_web_settings_compat__set_force_dark_strategy.invoke_static_void(args)
  m_web_settings_compat__set_force_dark_strategy.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_has_enrolled_instrument_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setHasEnrolledInstrumentEnabled", b"(Landroid/webkit/WebSettings;Z)V",
  true,
)

///|
/// Enables support for `hasEnrolledInstrument()` method in <a href="https://w3c.github.io/payment-request/">PaymentRequest for the given `WebSettings`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setHasEnrolledInstrumentEnabled(android.webkit.WebSettings,%20boolean)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_has_enrolled_instrument_enabled(
  settings : T,
  enabled : Bool,
) -> Unit {
  let args = m_web_settings_compat__set_has_enrolled_instrument_enabled.borrow_args(
    2,
  )
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_web_settings_compat__set_has_enrolled_instrument_enabled.invoke_static_void(
    args,
  )
  m_web_settings_compat__set_has_enrolled_instrument_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_hyperlink_context_menu_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setHyperlinkContextMenuItems", b"(Landroid/webkit/WebSettings;I)V",
  true,
)

///|
/// Sets which items appear in the context menu when a user long-presses a hyperlink.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setHyperlinkContextMenuItems(android.webkit.WebSettings,%20int)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_hyperlink_context_menu_items(
  settings : T,
  hyperlink_menu_items : Int32,
) -> Unit {
  let args = m_web_settings_compat__set_hyperlink_context_menu_items.borrow_args(
    2,
  )
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, hyperlink_menu_items)
  m_web_settings_compat__set_hyperlink_context_menu_items.invoke_static_void(
    args,
  )
  m_web_settings_compat__set_hyperlink_context_menu_items.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_offscreen_pre_raster : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setOffscreenPreRaster", b"(Landroid/webkit/WebSettings;Z)V",
  true,
)

///|
/// Sets whether this WebView should raster tiles when it is offscreen but attached to a window.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setOffscreenPreRaster(android.webkit.WebSettings,%20boolean)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_offscreen_pre_raster(
  settings : T,
  enabled : Bool,
) -> Unit {
  let args = m_web_settings_compat__set_offscreen_pre_raster.borrow_args(2)
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_web_settings_compat__set_offscreen_pre_raster.invoke_static_void(args)
  m_web_settings_compat__set_offscreen_pre_raster.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_payment_request_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setPaymentRequestEnabled", b"(Landroid/webkit/WebSettings;Z)V",
  true,
)

///|
/// Enables PaymentRequest for the given `WebSettings`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setPaymentRequestEnabled(android.webkit.WebSettings,%20boolean)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_payment_request_enabled(
  settings : T,
  enabled : Bool,
) -> Unit {
  let args = m_web_settings_compat__set_payment_request_enabled.borrow_args(2)
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_web_settings_compat__set_payment_request_enabled.invoke_static_void(args)
  m_web_settings_compat__set_payment_request_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_requested_with_header_origin_allow_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setRequestedWithHeaderOriginAllowList",
  b"(Landroid/webkit/WebSettings;Ljava/util/Set;)V", true,
)

///|
/// Set an allow-list of origins to receive the `X-Requested-With` HTTP header from the WebView owning the passed `WebSettings`.
/// signature: (Landroid/webkit/WebSettings;Ljava/util/Set<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setRequestedWithHeaderOriginAllowList(android.webkit.WebSettings,%20java.util.Set)>
pub fn[T0 : @AndroidWebkit.IsWebSettings, T1 : @JavaUtil.IsSet] WebSettingsCompat::set_requested_with_header_origin_allow_list(
  settings : T0,
  allow_list : T1,
) -> Unit {
  let args = m_web_settings_compat__set_requested_with_header_origin_allow_list.borrow_args(
    2,
  )
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  let held1 = allow_list.as_set().as_jobject()
  args.set_obj(1, held1)
  m_web_settings_compat__set_requested_with_header_origin_allow_list.invoke_static_void(
    args,
  )
  m_web_settings_compat__set_requested_with_header_origin_allow_list.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_web_settings_compat__set_safe_browsing_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setSafeBrowsingEnabled", b"(Landroid/webkit/WebSettings;Z)V",
  true,
)

///|
/// Sets whether Safe Browsing is enabled.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setSafeBrowsingEnabled(android.webkit.WebSettings,%20boolean)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_safe_browsing_enabled(
  settings : T,
  enabled : Bool,
) -> Unit {
  let args = m_web_settings_compat__set_safe_browsing_enabled.borrow_args(2)
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, enabled)
  m_web_settings_compat__set_safe_browsing_enabled.invoke_static_void(args)
  m_web_settings_compat__set_safe_browsing_enabled.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_speculative_loading_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setSpeculativeLoadingStatus", b"(Landroid/webkit/WebSettings;I)V",
  true,
)

///|
/// Sets whether speculative loading status for this `WebSettings`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setSpeculativeLoadingStatus(android.webkit.WebSettings,%20int)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_speculative_loading_status(
  settings : T,
  speculative_loading_status : Int32,
) -> Unit {
  let args = m_web_settings_compat__set_speculative_loading_status.borrow_args(
    2,
  )
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, speculative_loading_status)
  m_web_settings_compat__set_speculative_loading_status.invoke_static_void(args)
  m_web_settings_compat__set_speculative_loading_status.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_user_agent_metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setUserAgentMetadata", b"(Landroid/webkit/WebSettings;Landroidx/webkit/UserAgentMetadata;)V",
  true,
)

///|
/// Sets the WebView's user-agent metadata to generate user-agent client hints.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setUserAgentMetadata(android.webkit.WebSettings,%20androidx.webkit.UserAgentMetadata)>
pub fn[T0 : @AndroidWebkit.IsWebSettings, T1 : IsUserAgentMetadata] WebSettingsCompat::set_user_agent_metadata(
  settings : T0,
  metadata : T1,
) -> Unit {
  let args = m_web_settings_compat__set_user_agent_metadata.borrow_args(2)
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  let held1 = metadata.as_user_agent_metadata().as_jobject()
  args.set_obj(1, held1)
  m_web_settings_compat__set_user_agent_metadata.invoke_static_void(args)
  m_web_settings_compat__set_user_agent_metadata.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_web_settings_compat__set_web_authentication_support : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setWebAuthenticationSupport", b"(Landroid/webkit/WebSettings;I)V",
  true,
)

///|
/// Sets the support level for the given `WebSettings`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setWebAuthenticationSupport(android.webkit.WebSettings,%20int)>
pub fn[T : @AndroidWebkit.IsWebSettings] WebSettingsCompat::set_web_authentication_support(
  settings : T,
  support : Int32,
) -> Unit {
  let args = m_web_settings_compat__set_web_authentication_support.borrow_args(
    2,
  )
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, support)
  m_web_settings_compat__set_web_authentication_support.invoke_static_void(args)
  m_web_settings_compat__set_web_authentication_support.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_web_settings_compat__set_web_view_media_integrity_api_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebSettingsCompat", b"setWebViewMediaIntegrityApiStatus", b"(Landroid/webkit/WebSettings;Landroidx/webkit/WebViewMediaIntegrityApiStatusConfig;)V",
  true,
)

///|
/// Sets permissions provided through `WebViewMediaIntegrityApiStatusConfig` for using the WebView Integrity API.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebSettingsCompat#setWebViewMediaIntegrityApiStatus(android.webkit.WebSettings,%20androidx.webkit.WebViewMediaIntegrityApiStatusConfig)>
pub fn[
  T0 : @AndroidWebkit.IsWebSettings,
  T1 : IsWebViewMediaIntegrityApiStatusConfig,
] WebSettingsCompat::set_web_view_media_integrity_api_status(
  settings : T0,
  permission_config : T1,
) -> Unit {
  let args = m_web_settings_compat__set_web_view_media_integrity_api_status.borrow_args(
    2,
  )
  let held0 = settings.as_web_settings().as_jobject()
  args.set_obj(0, held0)
  let held1 = permission_config
    .as_web_view_media_integrity_api_status_config()
    .as_jobject()
  args.set_obj(1, held1)
  m_web_settings_compat__set_web_view_media_integrity_api_status.invoke_static_void(
    args,
  )
  m_web_settings_compat__set_web_view_media_integrity_api_status.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] WebSettingsCompat::cast(
  obj : T,
) -> WebSettingsCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
