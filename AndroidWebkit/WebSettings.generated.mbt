///|
/// Manages settings state for a WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings>
/// java: android.webkit.WebSettings
pub struct WebSettings(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebSettings with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebSettings with fn from_jobject(obj) {
  WebSettings(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebSettings with fn static_class_name() {
  Some(b"android/webkit/WebSettings")
}

///|
pub impl Eq for WebSettings with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebSettings with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebSettings with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebSettings with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebSettings with Eq::{equal, not_equal}

///|
pub extend WebSettings with Hash::{hash_combine, hash}

///|
pub extend WebSettings with Show::{output, to_string}

///|
pub impl @debug.Debug for WebSettings with fn to_repr(self) {
  @debug.Repr::opaque_("WebSettings", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WebSettings with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebSettings {
  fn as_web_settings(Self) -> WebSettings
}

///|
pub impl IsWebSettings for WebSettings with fn as_web_settings(self) {
  self
}

///|
pub extend WebSettings with IsWebSettings::{as_web_settings}

///|
pub impl @JavaLang.IsObject for WebSettings with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebSettings with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#FORCE_DARK_AUTO>
pub const WebSettings_FORCE_DARK_AUTO : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#FORCE_DARK_OFF>
pub const WebSettings_FORCE_DARK_OFF : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#FORCE_DARK_ON>
pub const WebSettings_FORCE_DARK_ON : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#LOAD_CACHE_ELSE_NETWORK>
pub const WebSettings_LOAD_CACHE_ELSE_NETWORK : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#LOAD_CACHE_ONLY>
pub const WebSettings_LOAD_CACHE_ONLY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#LOAD_DEFAULT>
pub const WebSettings_LOAD_DEFAULT : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#LOAD_NORMAL>
pub const WebSettings_LOAD_NORMAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#LOAD_NO_CACHE>
pub const WebSettings_LOAD_NO_CACHE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#MENU_ITEM_NONE>
pub const WebSettings_MENU_ITEM_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#MENU_ITEM_PROCESS_TEXT>
pub const WebSettings_MENU_ITEM_PROCESS_TEXT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#MENU_ITEM_SHARE>
pub const WebSettings_MENU_ITEM_SHARE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#MENU_ITEM_WEB_SEARCH>
pub const WebSettings_MENU_ITEM_WEB_SEARCH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#MIXED_CONTENT_ALWAYS_ALLOW>
pub const WebSettings_MIXED_CONTENT_ALWAYS_ALLOW : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#MIXED_CONTENT_COMPATIBILITY_MODE>
pub const WebSettings_MIXED_CONTENT_COMPATIBILITY_MODE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#MIXED_CONTENT_NEVER_ALLOW>
pub const WebSettings_MIXED_CONTENT_NEVER_ALLOW : Int32 = 1

///|
let m_web_settings__allow_content_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getAllowContentAccess", b"()Z", false,
)

///|
/// Gets whether this WebView supports content URL access.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getAllowContentAccess()>
pub fn WebSettings::allow_content_access(self : WebSettings) -> Bool {
  let value = m_web_settings__allow_content_access.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__allow_file_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getAllowFileAccess", b"()Z", false,
)

///|
/// Gets whether this WebView supports file access.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getAllowFileAccess()>
pub fn WebSettings::allow_file_access(self : WebSettings) -> Bool {
  let value = m_web_settings__allow_file_access.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__allow_file_access_from_file_ur_ls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getAllowFileAccessFromFileURLs", b"()Z", false,
)

///|
/// Gets whether JavaScript running in the context of a file scheme URL can access content from other file scheme URLs.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getAllowFileAccessFromFileURLs()>
pub fn WebSettings::allow_file_access_from_file_ur_ls(
  self : WebSettings,
) -> Bool {
  let value = m_web_settings__allow_file_access_from_file_ur_ls.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_web_settings__allow_universal_access_from_file_ur_ls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getAllowUniversalAccessFromFileURLs", b"()Z",
  false,
)

///|
/// Gets whether JavaScript running in the context of a file scheme URL can access content from any origin.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getAllowUniversalAccessFromFileURLs()>
pub fn WebSettings::allow_universal_access_from_file_ur_ls(
  self : WebSettings,
) -> Bool {
  let value = m_web_settings__allow_universal_access_from_file_ur_ls.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_web_settings__block_network_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getBlockNetworkImage", b"()Z", false,
)

///|
/// Gets whether the WebView does not load image resources from the network.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getBlockNetworkImage()>
pub fn WebSettings::block_network_image(self : WebSettings) -> Bool {
  let value = m_web_settings__block_network_image.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__block_network_loads : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getBlockNetworkLoads", b"()Z", false,
)

///|
/// Gets whether the WebView does not load any resources from the network.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getBlockNetworkLoads()>
pub fn WebSettings::block_network_loads(self : WebSettings) -> Bool {
  let value = m_web_settings__block_network_loads.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__built_in_zoom_controls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getBuiltInZoomControls", b"()Z", false,
)

///|
/// Gets whether the zoom mechanisms built into WebView are being used.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getBuiltInZoomControls()>
pub fn WebSettings::built_in_zoom_controls(self : WebSettings) -> Bool {
  let value = m_web_settings__built_in_zoom_controls.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__cache_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getCacheMode", b"()I", false,
)

///|
/// Gets the current setting for overriding the cache mode.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getCacheMode()>
pub fn WebSettings::cache_mode(self : WebSettings) -> Int32 {
  let value = m_web_settings__cache_mode.invoke_i32_0(self.0)
  value
}

///|
let m_web_settings__cursive_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getCursiveFontFamily", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the cursive font family name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getCursiveFontFamily()>
pub fn WebSettings::cursive_font_family(self : WebSettings) -> String? {
  let value = m_web_settings__cursive_font_family.invoke_string_0(self.0)
  value
}

///|
let m_web_settings__database_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getDatabaseEnabled", b"()Z", false,
)

///|
/// Gets whether the database storage API is enabled.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getDatabaseEnabled()>
pub fn WebSettings::database_enabled(self : WebSettings) -> Bool {
  let value = m_web_settings__database_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__database_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getDatabasePath", b"()Ljava/lang/String;", false,
)

///|
/// Gets the path to where database storage API databases are saved.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getDatabasePath()>
pub fn WebSettings::database_path(self : WebSettings) -> String? {
  let value = m_web_settings__database_path.invoke_string_0(self.0)
  value
}

///|
let m_web_settings__default_fixed_font_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getDefaultFixedFontSize", b"()I", false,
)

///|
/// Gets the default fixed font size.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getDefaultFixedFontSize()>
pub fn WebSettings::default_fixed_font_size(self : WebSettings) -> Int32 {
  let value = m_web_settings__default_fixed_font_size.invoke_i32_0(self.0)
  value
}

///|
let m_web_settings__default_font_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getDefaultFontSize", b"()I", false,
)

///|
/// Gets the default font size.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getDefaultFontSize()>
pub fn WebSettings::default_font_size(self : WebSettings) -> Int32 {
  let value = m_web_settings__default_font_size.invoke_i32_0(self.0)
  value
}

///|
let m_web_settings__default_text_encoding_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getDefaultTextEncodingName", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the default text encoding name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getDefaultTextEncodingName()>
pub fn WebSettings::default_text_encoding_name(self : WebSettings) -> String? {
  let value = m_web_settings__default_text_encoding_name.invoke_string_0(self.0)
  value
}

///|
let m_web_settings__default_zoom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getDefaultZoom", b"()Landroid/webkit/WebSettings$ZoomDensity;",
  false,
)

///|
/// Gets the default zoom density of the page.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getDefaultZoom()>
pub fn WebSettings::default_zoom(
  self : WebSettings,
) -> WebSettings_ZoomDensity? {
  let value = m_web_settings__default_zoom.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebSettings_ZoomDensity::from_jobject(obj))
  }
}

///|
let m_web_settings__disabled_action_mode_menu_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getDisabledActionModeMenuItems", b"()I", false,
)

///|
/// Gets the action mode menu items that are disabled, expressed in an integer field flag.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getDisabledActionModeMenuItems()>
pub fn WebSettings::disabled_action_mode_menu_items(
  self : WebSettings,
) -> Int32 {
  let value = m_web_settings__disabled_action_mode_menu_items.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_web_settings__display_zoom_controls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getDisplayZoomControls", b"()Z", false,
)

///|
/// Gets whether the WebView displays on-screen zoom controls when using the built-in zoom mechanisms.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getDisplayZoomControls()>
pub fn WebSettings::display_zoom_controls(self : WebSettings) -> Bool {
  let value = m_web_settings__display_zoom_controls.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__dom_storage_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getDomStorageEnabled", b"()Z", false,
)

///|
/// Gets whether the DOM Storage APIs are enabled.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getDomStorageEnabled()>
pub fn WebSettings::dom_storage_enabled(self : WebSettings) -> Bool {
  let value = m_web_settings__dom_storage_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__enable_smooth_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"enableSmoothTransition", b"()Z", false,
)

///|
/// Gets whether the WebView enables smooth transition while panning or zooming.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#enableSmoothTransition()>
pub fn WebSettings::enable_smooth_transition(self : WebSettings) -> Bool {
  let value = m_web_settings__enable_smooth_transition.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__fantasy_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getFantasyFontFamily", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the fantasy font family name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getFantasyFontFamily()>
pub fn WebSettings::fantasy_font_family(self : WebSettings) -> String? {
  let value = m_web_settings__fantasy_font_family.invoke_string_0(self.0)
  value
}

///|
let m_web_settings__fixed_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getFixedFontFamily", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the fixed font family name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getFixedFontFamily()>
pub fn WebSettings::fixed_font_family(self : WebSettings) -> String? {
  let value = m_web_settings__fixed_font_family.invoke_string_0(self.0)
  value
}

///|
let m_web_settings__force_dark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getForceDark", b"()I", false,
)

///|
/// Get the force dark mode for this WebView.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getForceDark()>
pub fn WebSettings::force_dark(
  self : WebSettings,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_web_settings__force_dark.invoke_i32_0(self.0)
  value
}

///|
pub fn WebSettings::force_dark_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_web_settings__get_default_user_agent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getDefaultUserAgent", b"(Landroid/content/Context;)Ljava/lang/String;",
  true,
)

///|
/// Returns the default User-Agent used by a WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getDefaultUserAgent(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] WebSettings::get_default_user_agent(
  context : T,
) -> String? {
  let value = m_web_settings__get_default_user_agent.invoke_static_string_obj(
    context.as_context().as_jobject(),
  )
  value
}

///|
let m_web_settings__is_algorithmic_darkening_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"isAlgorithmicDarkeningAllowed", b"()Z", false,
)

///|
/// Get if algorithmic darkening is allowed or not for this WebView.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#isAlgorithmicDarkeningAllowed()>
pub fn WebSettings::is_algorithmic_darkening_allowed(
  self : WebSettings,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_web_settings__is_algorithmic_darkening_allowed.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn WebSettings::is_algorithmic_darkening_allowed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_web_settings__java_script_can_open_windows_automatically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getJavaScriptCanOpenWindowsAutomatically", b"()Z",
  false,
)

///|
/// Gets whether JavaScript can open windows automatically.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getJavaScriptCanOpenWindowsAutomatically()>
pub fn WebSettings::java_script_can_open_windows_automatically(
  self : WebSettings,
) -> Bool {
  let value = m_web_settings__java_script_can_open_windows_automatically.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_web_settings__java_script_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getJavaScriptEnabled", b"()Z", false,
)

///|
/// Gets whether JavaScript is enabled.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getJavaScriptEnabled()>
pub fn WebSettings::java_script_enabled(self : WebSettings) -> Bool {
  let value = m_web_settings__java_script_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__layout_algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getLayoutAlgorithm", b"()Landroid/webkit/WebSettings$LayoutAlgorithm;",
  false,
)

///|
/// Gets the current layout algorithm.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getLayoutAlgorithm()>
pub fn WebSettings::layout_algorithm(
  self : WebSettings,
) -> WebSettings_LayoutAlgorithm? {
  let value = m_web_settings__layout_algorithm.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebSettings_LayoutAlgorithm::from_jobject(obj))
  }
}

///|
let m_web_settings__light_touch_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getLightTouchEnabled", b"()Z", false,
)

///|
/// Gets whether light touches are enabled.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getLightTouchEnabled()>
pub fn WebSettings::light_touch_enabled(self : WebSettings) -> Bool {
  let value = m_web_settings__light_touch_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__load_with_overview_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getLoadWithOverviewMode", b"()Z", false,
)

///|
/// Gets whether this WebView loads pages in overview mode.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getLoadWithOverviewMode()>
pub fn WebSettings::load_with_overview_mode(self : WebSettings) -> Bool {
  let value = m_web_settings__load_with_overview_mode.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__loads_images_automatically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getLoadsImagesAutomatically", b"()Z", false,
)

///|
/// Gets whether the WebView loads image resources.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getLoadsImagesAutomatically()>
pub fn WebSettings::loads_images_automatically(self : WebSettings) -> Bool {
  let value = m_web_settings__loads_images_automatically.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__media_playback_requires_user_gesture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getMediaPlaybackRequiresUserGesture", b"()Z",
  false,
)

///|
/// Gets whether the WebView requires a user gesture to play media.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getMediaPlaybackRequiresUserGesture()>
pub fn WebSettings::media_playback_requires_user_gesture(
  self : WebSettings,
) -> Bool {
  let value = m_web_settings__media_playback_requires_user_gesture.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_web_settings__minimum_font_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getMinimumFontSize", b"()I", false,
)

///|
/// Gets the minimum font size.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getMinimumFontSize()>
pub fn WebSettings::minimum_font_size(self : WebSettings) -> Int32 {
  let value = m_web_settings__minimum_font_size.invoke_i32_0(self.0)
  value
}

///|
let m_web_settings__minimum_logical_font_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getMinimumLogicalFontSize", b"()I", false,
)

///|
/// Gets the minimum logical font size.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getMinimumLogicalFontSize()>
pub fn WebSettings::minimum_logical_font_size(self : WebSettings) -> Int32 {
  let value = m_web_settings__minimum_logical_font_size.invoke_i32_0(self.0)
  value
}

///|
let m_web_settings__mixed_content_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getMixedContentMode", b"()I", false,
)

///|
/// Gets the current behavior of the WebView with regard to loading insecure content from a secure origin.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getMixedContentMode()>
pub fn WebSettings::mixed_content_mode(self : WebSettings) -> Int32 {
  let value = m_web_settings__mixed_content_mode.invoke_i32_0(self.0)
  value
}

///|
let m_web_settings__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#WebSettings()>
pub fn WebSettings::new() -> WebSettings {
  let made = m_web_settings__new.invoke_new_0()
  match made {
    Some(obj) => WebSettings::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebSettings::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_web_settings__offscreen_pre_raster : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getOffscreenPreRaster", b"()Z", false,
)

///|
/// Gets whether this WebView should raster tiles when it is offscreen but attached to a window.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getOffscreenPreRaster()>
pub fn WebSettings::offscreen_pre_raster(self : WebSettings) -> Bool {
  let value = m_web_settings__offscreen_pre_raster.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__plugin_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getPluginState", b"()Landroid/webkit/WebSettings$PluginState;",
  false,
)

///|
/// Gets the current state regarding whether plugins are enabled.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getPluginState()>
pub fn WebSettings::plugin_state(
  self : WebSettings,
) -> WebSettings_PluginState? {
  let value = m_web_settings__plugin_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebSettings_PluginState::from_jobject(obj))
  }
}

///|
let m_web_settings__safe_browsing_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getSafeBrowsingEnabled", b"()Z", false,
)

///|
/// Gets whether Safe Browsing is enabled.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getSafeBrowsingEnabled()>
pub fn WebSettings::safe_browsing_enabled(self : WebSettings) -> Bool {
  let value = m_web_settings__safe_browsing_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__sans_serif_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getSansSerifFontFamily", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the sans-serif font family name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getSansSerifFontFamily()>
pub fn WebSettings::sans_serif_font_family(self : WebSettings) -> String? {
  let value = m_web_settings__sans_serif_font_family.invoke_string_0(self.0)
  value
}

///|
let m_web_settings__save_form_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getSaveFormData", b"()Z", false,
)

///|
/// Gets whether the WebView saves form data.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getSaveFormData()>
pub fn WebSettings::save_form_data(self : WebSettings) -> Bool {
  let value = m_web_settings__save_form_data.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__save_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getSavePassword", b"()Z", false,
)

///|
/// Gets whether the WebView saves passwords.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getSavePassword()>
pub fn WebSettings::save_password(self : WebSettings) -> Bool {
  let value = m_web_settings__save_password.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__serif_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getSerifFontFamily", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the serif font family name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getSerifFontFamily()>
pub fn WebSettings::serif_font_family(self : WebSettings) -> String? {
  let value = m_web_settings__serif_font_family.invoke_string_0(self.0)
  value
}

///|
let m_web_settings__set_algorithmic_darkening_allowed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setAlgorithmicDarkeningAllowed", b"(Z)V", false,
)

///|
/// Control whether algorithmic darkening is allowed.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setAlgorithmicDarkeningAllowed(boolean)>
pub fn WebSettings::set_algorithmic_darkening_allowed(
  self : WebSettings,
  allow : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_web_settings__set_algorithmic_darkening_allowed.invoke_void_bool(
    self.0,
    allow,
  )
}

///|
pub fn WebSettings::set_algorithmic_darkening_allowed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_web_settings__set_allow_content_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setAllowContentAccess", b"(Z)V", false,
)

///|
/// Enables or disables content URL access within WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setAllowContentAccess(boolean)>
pub fn WebSettings::set_allow_content_access(
  self : WebSettings,
  allow : Bool,
) -> Unit {
  m_web_settings__set_allow_content_access.invoke_void_bool(self.0, allow)
}

///|
let m_web_settings__set_allow_file_access : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setAllowFileAccess", b"(Z)V", false,
)

///|
/// Enables or disables file access within WebView.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setAllowFileAccess(boolean)>
pub fn WebSettings::set_allow_file_access(
  self : WebSettings,
  allow : Bool,
) -> Unit {
  m_web_settings__set_allow_file_access.invoke_void_bool(self.0, allow)
}

///|
let m_web_settings__set_allow_file_access_from_file_ur_ls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setAllowFileAccessFromFileURLs", b"(Z)V", false,
)

///|
/// Sets whether cross-origin requests in the context of a file scheme URL should be allowed to access content from other file scheme URLs.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setAllowFileAccessFromFileURLs(boolean)>
pub fn WebSettings::set_allow_file_access_from_file_ur_ls(
  self : WebSettings,
  flag : Bool,
) -> Unit {
  m_web_settings__set_allow_file_access_from_file_ur_ls.invoke_void_bool(
    self.0,
    flag,
  )
}

///|
let m_web_settings__set_allow_universal_access_from_file_ur_ls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setAllowUniversalAccessFromFileURLs", b"(Z)V",
  false,
)

///|
/// Sets whether cross-origin requests in the context of a file scheme URL should be allowed to access content from any origin.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setAllowUniversalAccessFromFileURLs(boolean)>
pub fn WebSettings::set_allow_universal_access_from_file_ur_ls(
  self : WebSettings,
  flag : Bool,
) -> Unit {
  m_web_settings__set_allow_universal_access_from_file_ur_ls.invoke_void_bool(
    self.0,
    flag,
  )
}

///|
let m_web_settings__set_block_network_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setBlockNetworkImage", b"(Z)V", false,
)

///|
/// Sets whether the WebView should not load image resources from the network (resources accessed via http and https URI schemes).
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setBlockNetworkImage(boolean)>
pub fn WebSettings::set_block_network_image(
  self : WebSettings,
  flag : Bool,
) -> Unit {
  m_web_settings__set_block_network_image.invoke_void_bool(self.0, flag)
}

///|
let m_web_settings__set_block_network_loads : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setBlockNetworkLoads", b"(Z)V", false,
)

///|
/// Sets whether the WebView should not load resources from the network.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setBlockNetworkLoads(boolean)>
pub fn WebSettings::set_block_network_loads(
  self : WebSettings,
  flag : Bool,
) -> Unit {
  m_web_settings__set_block_network_loads.invoke_void_bool(self.0, flag)
}

///|
let m_web_settings__set_built_in_zoom_controls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setBuiltInZoomControls", b"(Z)V", false,
)

///|
/// Sets whether the WebView should use its built-in zoom mechanisms.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setBuiltInZoomControls(boolean)>
pub fn WebSettings::set_built_in_zoom_controls(
  self : WebSettings,
  enabled : Bool,
) -> Unit {
  m_web_settings__set_built_in_zoom_controls.invoke_void_bool(self.0, enabled)
}

///|
let m_web_settings__set_cache_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setCacheMode", b"(I)V", false,
)

///|
/// Overrides the way the cache is used.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setCacheMode(int)>
pub fn WebSettings::set_cache_mode(self : WebSettings, mode : Int32) -> Unit {
  m_web_settings__set_cache_mode.invoke_void_i32(self.0, mode)
}

///|
let m_web_settings__set_cursive_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setCursiveFontFamily", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the cursive font family name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setCursiveFontFamily(java.lang.String)>
pub fn WebSettings::set_cursive_font_family(
  self : WebSettings,
  font : String,
) -> Unit {
  let args = m_web_settings__set_cursive_font_family.borrow_args(1)
  args.set_string(0, font)
  m_web_settings__set_cursive_font_family.invoke_void(self.0, args)
  args.drop_locals()
  m_web_settings__set_cursive_font_family.release_args()
}

///|
let m_web_settings__set_database_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setDatabaseEnabled", b"(Z)V", false,
)

///|
/// Sets whether the database storage API is enabled.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setDatabaseEnabled(boolean)>
pub fn WebSettings::set_database_enabled(
  self : WebSettings,
  flag : Bool,
) -> Unit {
  m_web_settings__set_database_enabled.invoke_void_bool(self.0, flag)
}

///|
let m_web_settings__set_database_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setDatabasePath", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the path to where database storage API databases should be saved.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setDatabasePath(java.lang.String)>
pub fn WebSettings::set_database_path(
  self : WebSettings,
  database_path : String,
) -> Unit {
  let args = m_web_settings__set_database_path.borrow_args(1)
  args.set_string(0, database_path)
  m_web_settings__set_database_path.invoke_void(self.0, args)
  args.drop_locals()
  m_web_settings__set_database_path.release_args()
}

///|
let m_web_settings__set_default_fixed_font_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setDefaultFixedFontSize", b"(I)V", false,
)

///|
/// Sets the default fixed font size.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setDefaultFixedFontSize(int)>
pub fn WebSettings::set_default_fixed_font_size(
  self : WebSettings,
  size : Int32,
) -> Unit {
  m_web_settings__set_default_fixed_font_size.invoke_void_i32(self.0, size)
}

///|
let m_web_settings__set_default_font_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setDefaultFontSize", b"(I)V", false,
)

///|
/// Sets the default font size.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setDefaultFontSize(int)>
pub fn WebSettings::set_default_font_size(
  self : WebSettings,
  size : Int32,
) -> Unit {
  m_web_settings__set_default_font_size.invoke_void_i32(self.0, size)
}

///|
let m_web_settings__set_default_text_encoding_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setDefaultTextEncodingName", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the default text encoding name to use when decoding html pages.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setDefaultTextEncodingName(java.lang.String)>
pub fn WebSettings::set_default_text_encoding_name(
  self : WebSettings,
  encoding : String,
) -> Unit {
  let args = m_web_settings__set_default_text_encoding_name.borrow_args(1)
  args.set_string(0, encoding)
  m_web_settings__set_default_text_encoding_name.invoke_void(self.0, args)
  args.drop_locals()
  m_web_settings__set_default_text_encoding_name.release_args()
}

///|
let m_web_settings__set_default_zoom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setDefaultZoom", b"(Landroid/webkit/WebSettings$ZoomDensity;)V",
  false,
)

///|
/// Sets the default zoom density of the page.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setDefaultZoom(android.webkit.WebSettings.ZoomDensity)>
pub fn[T : IsWebSettings_ZoomDensity] WebSettings::set_default_zoom(
  self : WebSettings,
  zoom : T,
) -> Unit {
  m_web_settings__set_default_zoom.invoke_void_obj(
    self.0,
    zoom.as_web_settings_zoom_density().as_jobject(),
  )
}

///|
let m_web_settings__set_disabled_action_mode_menu_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setDisabledActionModeMenuItems", b"(I)V", false,
)

///|
/// Disables the action mode menu items according to `menuItems` flag.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setDisabledActionModeMenuItems(int)>
pub fn WebSettings::set_disabled_action_mode_menu_items(
  self : WebSettings,
  menu_items : Int32,
) -> Unit {
  m_web_settings__set_disabled_action_mode_menu_items.invoke_void_i32(
    self.0,
    menu_items,
  )
}

///|
let m_web_settings__set_display_zoom_controls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setDisplayZoomControls", b"(Z)V", false,
)

///|
/// Sets whether the WebView should display on-screen zoom controls when using the built-in zoom mechanisms.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setDisplayZoomControls(boolean)>
pub fn WebSettings::set_display_zoom_controls(
  self : WebSettings,
  enabled : Bool,
) -> Unit {
  m_web_settings__set_display_zoom_controls.invoke_void_bool(self.0, enabled)
}

///|
let m_web_settings__set_dom_storage_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setDomStorageEnabled", b"(Z)V", false,
)

///|
/// Sets whether the DOM storage API is enabled.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setDomStorageEnabled(boolean)>
pub fn WebSettings::set_dom_storage_enabled(
  self : WebSettings,
  flag : Bool,
) -> Unit {
  m_web_settings__set_dom_storage_enabled.invoke_void_bool(self.0, flag)
}

///|
let m_web_settings__set_enable_smooth_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setEnableSmoothTransition", b"(Z)V", false,
)

///|
/// Sets whether the WebView will enable smooth transition while panning or zooming or while the window hosting the WebView does not have focus.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setEnableSmoothTransition(boolean)>
pub fn WebSettings::set_enable_smooth_transition(
  self : WebSettings,
  enable : Bool,
) -> Unit {
  m_web_settings__set_enable_smooth_transition.invoke_void_bool(self.0, enable)
}

///|
let m_web_settings__set_fantasy_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setFantasyFontFamily", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the fantasy font family name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setFantasyFontFamily(java.lang.String)>
pub fn WebSettings::set_fantasy_font_family(
  self : WebSettings,
  font : String,
) -> Unit {
  let args = m_web_settings__set_fantasy_font_family.borrow_args(1)
  args.set_string(0, font)
  m_web_settings__set_fantasy_font_family.invoke_void(self.0, args)
  args.drop_locals()
  m_web_settings__set_fantasy_font_family.release_args()
}

///|
let m_web_settings__set_fixed_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setFixedFontFamily", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the fixed font family name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setFixedFontFamily(java.lang.String)>
pub fn WebSettings::set_fixed_font_family(
  self : WebSettings,
  font : String,
) -> Unit {
  let args = m_web_settings__set_fixed_font_family.borrow_args(1)
  args.set_string(0, font)
  m_web_settings__set_fixed_font_family.invoke_void(self.0, args)
  args.drop_locals()
  m_web_settings__set_fixed_font_family.release_args()
}

///|
let m_web_settings__set_force_dark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setForceDark", b"(I)V", false,
)

///|
/// Set the force dark mode for this WebView.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setForceDark(int)>
pub fn WebSettings::set_force_dark(
  self : WebSettings,
  force_dark : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_web_settings__set_force_dark.invoke_void_i32(self.0, force_dark)
}

///|
pub fn WebSettings::set_force_dark_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_web_settings__set_geolocation_database_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setGeolocationDatabasePath", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the path where the Geolocation databases should be saved.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setGeolocationDatabasePath(java.lang.String)>
pub fn WebSettings::set_geolocation_database_path(
  self : WebSettings,
  database_path : String,
) -> Unit {
  let args = m_web_settings__set_geolocation_database_path.borrow_args(1)
  args.set_string(0, database_path)
  m_web_settings__set_geolocation_database_path.invoke_void(self.0, args)
  args.drop_locals()
  m_web_settings__set_geolocation_database_path.release_args()
}

///|
let m_web_settings__set_geolocation_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setGeolocationEnabled", b"(Z)V", false,
)

///|
/// Sets whether Geolocation is enabled.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setGeolocationEnabled(boolean)>
pub fn WebSettings::set_geolocation_enabled(
  self : WebSettings,
  flag : Bool,
) -> Unit {
  m_web_settings__set_geolocation_enabled.invoke_void_bool(self.0, flag)
}

///|
let m_web_settings__set_java_script_can_open_windows_automatically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setJavaScriptCanOpenWindowsAutomatically", b"(Z)V",
  false,
)

///|
/// Tells JavaScript to open windows automatically.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setJavaScriptCanOpenWindowsAutomatically(boolean)>
pub fn WebSettings::set_java_script_can_open_windows_automatically(
  self : WebSettings,
  flag : Bool,
) -> Unit {
  m_web_settings__set_java_script_can_open_windows_automatically.invoke_void_bool(
    self.0,
    flag,
  )
}

///|
let m_web_settings__set_java_script_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setJavaScriptEnabled", b"(Z)V", false,
)

///|
/// Tells the WebView to enable JavaScript execution.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setJavaScriptEnabled(boolean)>
pub fn WebSettings::set_java_script_enabled(
  self : WebSettings,
  flag : Bool,
) -> Unit {
  m_web_settings__set_java_script_enabled.invoke_void_bool(self.0, flag)
}

///|
let m_web_settings__set_layout_algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setLayoutAlgorithm", b"(Landroid/webkit/WebSettings$LayoutAlgorithm;)V",
  false,
)

///|
/// Sets the underlying layout algorithm.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setLayoutAlgorithm(android.webkit.WebSettings.LayoutAlgorithm)>
pub fn[T : IsWebSettings_LayoutAlgorithm] WebSettings::set_layout_algorithm(
  self : WebSettings,
  l : T,
) -> Unit {
  m_web_settings__set_layout_algorithm.invoke_void_obj(
    self.0,
    l.as_web_settings_layout_algorithm().as_jobject(),
  )
}

///|
let m_web_settings__set_light_touch_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setLightTouchEnabled", b"(Z)V", false,
)

///|
/// Enables using light touches to make a selection and activate mouseovers.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setLightTouchEnabled(boolean)>
pub fn WebSettings::set_light_touch_enabled(
  self : WebSettings,
  enabled : Bool,
) -> Unit {
  m_web_settings__set_light_touch_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_web_settings__set_load_with_overview_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setLoadWithOverviewMode", b"(Z)V", false,
)

///|
/// Sets whether the WebView loads pages in overview mode, that is, zooms out the content to fit on screen by width.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setLoadWithOverviewMode(boolean)>
pub fn WebSettings::set_load_with_overview_mode(
  self : WebSettings,
  overview : Bool,
) -> Unit {
  m_web_settings__set_load_with_overview_mode.invoke_void_bool(self.0, overview)
}

///|
let m_web_settings__set_loads_images_automatically : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setLoadsImagesAutomatically", b"(Z)V", false,
)

///|
/// Sets whether the WebView should load image resources.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setLoadsImagesAutomatically(boolean)>
pub fn WebSettings::set_loads_images_automatically(
  self : WebSettings,
  flag : Bool,
) -> Unit {
  m_web_settings__set_loads_images_automatically.invoke_void_bool(self.0, flag)
}

///|
let m_web_settings__set_media_playback_requires_user_gesture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setMediaPlaybackRequiresUserGesture", b"(Z)V",
  false,
)

///|
/// Sets whether the WebView requires a user gesture to play media.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setMediaPlaybackRequiresUserGesture(boolean)>
pub fn WebSettings::set_media_playback_requires_user_gesture(
  self : WebSettings,
  require : Bool,
) -> Unit {
  m_web_settings__set_media_playback_requires_user_gesture.invoke_void_bool(
    self.0,
    require,
  )
}

///|
let m_web_settings__set_minimum_font_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setMinimumFontSize", b"(I)V", false,
)

///|
/// Sets the minimum font size.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setMinimumFontSize(int)>
pub fn WebSettings::set_minimum_font_size(
  self : WebSettings,
  size : Int32,
) -> Unit {
  m_web_settings__set_minimum_font_size.invoke_void_i32(self.0, size)
}

///|
let m_web_settings__set_minimum_logical_font_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setMinimumLogicalFontSize", b"(I)V", false,
)

///|
/// Sets the minimum logical font size.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setMinimumLogicalFontSize(int)>
pub fn WebSettings::set_minimum_logical_font_size(
  self : WebSettings,
  size : Int32,
) -> Unit {
  m_web_settings__set_minimum_logical_font_size.invoke_void_i32(self.0, size)
}

///|
let m_web_settings__set_mixed_content_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setMixedContentMode", b"(I)V", false,
)

///|
/// Configures the WebView's behavior when a secure origin attempts to load a resource from an insecure origin.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setMixedContentMode(int)>
pub fn WebSettings::set_mixed_content_mode(
  self : WebSettings,
  mode : Int32,
) -> Unit {
  m_web_settings__set_mixed_content_mode.invoke_void_i32(self.0, mode)
}

///|
let m_web_settings__set_need_initial_focus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setNeedInitialFocus", b"(Z)V", false,
)

///|
/// Tells the WebView whether it needs to set a node to have focus when `WebView#requestFocus(int, android.graphics.Rect)` is called.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setNeedInitialFocus(boolean)>
pub fn WebSettings::set_need_initial_focus(
  self : WebSettings,
  flag : Bool,
) -> Unit {
  m_web_settings__set_need_initial_focus.invoke_void_bool(self.0, flag)
}

///|
let m_web_settings__set_offscreen_pre_raster : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setOffscreenPreRaster", b"(Z)V", false,
)

///|
/// Sets whether this WebView should raster tiles when it is offscreen but attached to a window.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setOffscreenPreRaster(boolean)>
pub fn WebSettings::set_offscreen_pre_raster(
  self : WebSettings,
  enabled : Bool,
) -> Unit {
  m_web_settings__set_offscreen_pre_raster.invoke_void_bool(self.0, enabled)
}

///|
let m_web_settings__set_plugin_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setPluginState", b"(Landroid/webkit/WebSettings$PluginState;)V",
  false,
)

///|
/// Tells the WebView to enable, disable, or have plugins on demand.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setPluginState(android.webkit.WebSettings.PluginState)>
pub fn[T : IsWebSettings_PluginState] WebSettings::set_plugin_state(
  self : WebSettings,
  state : T,
) -> Unit {
  m_web_settings__set_plugin_state.invoke_void_obj(
    self.0,
    state.as_web_settings_plugin_state().as_jobject(),
  )
}

///|
let m_web_settings__set_render_priority : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setRenderPriority", b"(Landroid/webkit/WebSettings$RenderPriority;)V",
  false,
)

///|
/// Sets the priority of the Render thread.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setRenderPriority(android.webkit.WebSettings.RenderPriority)>
pub fn[T : IsWebSettings_RenderPriority] WebSettings::set_render_priority(
  self : WebSettings,
  priority : T,
) -> Unit {
  m_web_settings__set_render_priority.invoke_void_obj(
    self.0,
    priority.as_web_settings_render_priority().as_jobject(),
  )
}

///|
let m_web_settings__set_safe_browsing_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setSafeBrowsingEnabled", b"(Z)V", false,
)

///|
/// Sets whether Safe Browsing is enabled.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setSafeBrowsingEnabled(boolean)>
pub fn WebSettings::set_safe_browsing_enabled(
  self : WebSettings,
  enabled : Bool,
) -> Unit {
  m_web_settings__set_safe_browsing_enabled.invoke_void_bool(self.0, enabled)
}

///|
let m_web_settings__set_sans_serif_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setSansSerifFontFamily", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the sans-serif font family name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setSansSerifFontFamily(java.lang.String)>
pub fn WebSettings::set_sans_serif_font_family(
  self : WebSettings,
  font : String,
) -> Unit {
  let args = m_web_settings__set_sans_serif_font_family.borrow_args(1)
  args.set_string(0, font)
  m_web_settings__set_sans_serif_font_family.invoke_void(self.0, args)
  args.drop_locals()
  m_web_settings__set_sans_serif_font_family.release_args()
}

///|
let m_web_settings__set_save_form_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setSaveFormData", b"(Z)V", false,
)

///|
/// Sets whether the WebView should save form data.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setSaveFormData(boolean)>
pub fn WebSettings::set_save_form_data(self : WebSettings, save : Bool) -> Unit {
  m_web_settings__set_save_form_data.invoke_void_bool(self.0, save)
}

///|
let m_web_settings__set_save_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setSavePassword", b"(Z)V", false,
)

///|
/// Sets whether the WebView should save passwords.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setSavePassword(boolean)>
pub fn WebSettings::set_save_password(self : WebSettings, save : Bool) -> Unit {
  m_web_settings__set_save_password.invoke_void_bool(self.0, save)
}

///|
let m_web_settings__set_serif_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setSerifFontFamily", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the serif font family name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setSerifFontFamily(java.lang.String)>
pub fn WebSettings::set_serif_font_family(
  self : WebSettings,
  font : String,
) -> Unit {
  let args = m_web_settings__set_serif_font_family.borrow_args(1)
  args.set_string(0, font)
  m_web_settings__set_serif_font_family.invoke_void(self.0, args)
  args.drop_locals()
  m_web_settings__set_serif_font_family.release_args()
}

///|
let m_web_settings__set_standard_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setStandardFontFamily", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the standard font family name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setStandardFontFamily(java.lang.String)>
pub fn WebSettings::set_standard_font_family(
  self : WebSettings,
  font : String,
) -> Unit {
  let args = m_web_settings__set_standard_font_family.borrow_args(1)
  args.set_string(0, font)
  m_web_settings__set_standard_font_family.invoke_void(self.0, args)
  args.drop_locals()
  m_web_settings__set_standard_font_family.release_args()
}

///|
let m_web_settings__set_support_multiple_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setSupportMultipleWindows", b"(Z)V", false,
)

///|
/// Sets whether the WebView whether supports multiple windows.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setSupportMultipleWindows(boolean)>
pub fn WebSettings::set_support_multiple_windows(
  self : WebSettings,
  support : Bool,
) -> Unit {
  m_web_settings__set_support_multiple_windows.invoke_void_bool(self.0, support)
}

///|
let m_web_settings__set_support_zoom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setSupportZoom", b"(Z)V", false,
)

///|
/// Sets whether the WebView should support zooming using its on-screen zoom controls and gestures.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setSupportZoom(boolean)>
pub fn WebSettings::set_support_zoom(
  self : WebSettings,
  support : Bool,
) -> Unit {
  m_web_settings__set_support_zoom.invoke_void_bool(self.0, support)
}

///|
let m_web_settings__set_text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setTextSize", b"(Landroid/webkit/WebSettings$TextSize;)V",
  false,
)

///|
/// Sets the text size of the page.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setTextSize(android.webkit.WebSettings.TextSize)>
pub fn[T : IsWebSettings_TextSize] WebSettings::set_text_size(
  self : WebSettings,
  t : T,
) -> Unit {
  m_web_settings__set_text_size.invoke_void_obj(
    self.0,
    t.as_web_settings_text_size().as_jobject(),
  )
}

///|
let m_web_settings__set_text_zoom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setTextZoom", b"(I)V", false,
)

///|
/// Sets the text zoom of the page in percent.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setTextZoom(int)>
pub fn WebSettings::set_text_zoom(
  self : WebSettings,
  text_zoom : Int32,
) -> Unit {
  m_web_settings__set_text_zoom.invoke_void_i32(self.0, text_zoom)
}

///|
let m_web_settings__set_use_wide_view_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setUseWideViewPort", b"(Z)V", false,
)

///|
/// Sets whether the WebView should enable support for the &quot;viewport&quot; HTML meta tag or should use a wide viewport.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setUseWideViewPort(boolean)>
pub fn WebSettings::set_use_wide_view_port(
  self : WebSettings,
  use_ : Bool,
) -> Unit {
  m_web_settings__set_use_wide_view_port.invoke_void_bool(self.0, use_)
}

///|
let m_web_settings__set_user_agent_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"setUserAgentString", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the WebView's user-agent string.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#setUserAgentString(java.lang.String)>
pub fn WebSettings::set_user_agent_string(
  self : WebSettings,
  ua : String?,
) -> Unit {
  let args = m_web_settings__set_user_agent_string.borrow_args(1)
  args.set_string_opt(0, ua)
  m_web_settings__set_user_agent_string.invoke_void(self.0, args)
  args.drop_locals()
  m_web_settings__set_user_agent_string.release_args()
}

///|
let m_web_settings__standard_font_family : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getStandardFontFamily", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the standard font family name.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getStandardFontFamily()>
pub fn WebSettings::standard_font_family(self : WebSettings) -> String? {
  let value = m_web_settings__standard_font_family.invoke_string_0(self.0)
  value
}

///|
let m_web_settings__support_multiple_windows : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"supportMultipleWindows", b"()Z", false,
)

///|
/// Gets whether the WebView supports multiple windows.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#supportMultipleWindows()>
pub fn WebSettings::support_multiple_windows(self : WebSettings) -> Bool {
  let value = m_web_settings__support_multiple_windows.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__support_zoom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"supportZoom", b"()Z", false,
)

///|
/// Gets whether the WebView supports zoom.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#supportZoom()>
pub fn WebSettings::support_zoom(self : WebSettings) -> Bool {
  let value = m_web_settings__support_zoom.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__text_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getTextSize", b"()Landroid/webkit/WebSettings$TextSize;",
  false,
)

///|
/// Gets the text size of the page.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getTextSize()>
pub fn WebSettings::text_size(self : WebSettings) -> WebSettings_TextSize? {
  let value = m_web_settings__text_size.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(WebSettings_TextSize::from_jobject(obj))
  }
}

///|
let m_web_settings__text_zoom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getTextZoom", b"()I", false,
)

///|
/// Gets the text zoom of the page in percent.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getTextZoom()>
pub fn WebSettings::text_zoom(self : WebSettings) -> Int32 {
  let value = m_web_settings__text_zoom.invoke_i32_0(self.0)
  value
}

///|
let m_web_settings__use_wide_view_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getUseWideViewPort", b"()Z", false,
)

///|
/// Gets whether the WebView supports the &quot;viewport&quot; HTML meta tag or will use a wide viewport.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getUseWideViewPort()>
pub fn WebSettings::use_wide_view_port(self : WebSettings) -> Bool {
  let value = m_web_settings__use_wide_view_port.invoke_bool_0(self.0)
  value
}

///|
let m_web_settings__user_agent_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebSettings", b"getUserAgentString", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the WebView's user-agent string.
/// Docs: <https://developer.android.com/reference/android/webkit/WebSettings#getUserAgentString()>
pub fn WebSettings::user_agent_string(self : WebSettings) -> String? {
  let value = m_web_settings__user_agent_string.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WebSettings::cast(obj : T) -> WebSettings? {
  @JniRuntime.cast(obj.as_jobject())
}
