///|
/// Class holding the `Intent` and start bundle for a Custom Tabs Activity.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent>
/// java: androidx.browser.customtabs.CustomTabsIntent
pub struct CustomTabsIntent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent with fn from_jobject(obj) {
  CustomTabsIntent(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsIntent with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsIntent")
}

///|
pub impl Eq for CustomTabsIntent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsIntent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsIntent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsIntent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsIntent with Eq::{equal, not_equal}

///|
pub extend CustomTabsIntent with Hash::{hash_combine, hash}

///|
pub extend CustomTabsIntent with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsIntent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsIntent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsIntent with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsIntent {
  fn as_custom_tabs_intent(Self) -> CustomTabsIntent
}

///|
pub impl IsCustomTabsIntent for CustomTabsIntent with fn as_custom_tabs_intent(
  self,
) {
  self
}

///|
pub extend CustomTabsIntent with IsCustomTabsIntent::{as_custom_tabs_intent}

///|
pub impl @JavaLang.IsObject for CustomTabsIntent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsIntent with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_HEIGHT_ADJUSTABLE>
pub const CustomTabsIntent_ACTIVITY_HEIGHT_ADJUSTABLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_HEIGHT_DEFAULT>
pub const CustomTabsIntent_ACTIVITY_HEIGHT_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_HEIGHT_FIXED>
pub const CustomTabsIntent_ACTIVITY_HEIGHT_FIXED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_SIDE_SHEET_DECORATION_TYPE_DEFAULT>
pub const CustomTabsIntent_ACTIVITY_SIDE_SHEET_DECORATION_TYPE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_SIDE_SHEET_DECORATION_TYPE_DIVIDER>
pub const CustomTabsIntent_ACTIVITY_SIDE_SHEET_DECORATION_TYPE_DIVIDER : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_SIDE_SHEET_DECORATION_TYPE_NONE>
pub const CustomTabsIntent_ACTIVITY_SIDE_SHEET_DECORATION_TYPE_NONE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_SIDE_SHEET_DECORATION_TYPE_SHADOW>
pub const CustomTabsIntent_ACTIVITY_SIDE_SHEET_DECORATION_TYPE_SHADOW : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_SIDE_SHEET_POSITION_DEFAULT>
pub const CustomTabsIntent_ACTIVITY_SIDE_SHEET_POSITION_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_SIDE_SHEET_POSITION_END>
pub const CustomTabsIntent_ACTIVITY_SIDE_SHEET_POSITION_END : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_SIDE_SHEET_POSITION_START>
pub const CustomTabsIntent_ACTIVITY_SIDE_SHEET_POSITION_START : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_SIDE_SHEET_ROUNDED_CORNERS_POSITION_DEFAULT>
pub const CustomTabsIntent_ACTIVITY_SIDE_SHEET_ROUNDED_CORNERS_POSITION_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_SIDE_SHEET_ROUNDED_CORNERS_POSITION_NONE>
pub const CustomTabsIntent_ACTIVITY_SIDE_SHEET_ROUNDED_CORNERS_POSITION_NONE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#ACTIVITY_SIDE_SHEET_ROUNDED_CORNERS_POSITION_TOP>
pub const CustomTabsIntent_ACTIVITY_SIDE_SHEET_ROUNDED_CORNERS_POSITION_TOP : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#CLOSE_BUTTON_POSITION_DEFAULT>
pub const CustomTabsIntent_CLOSE_BUTTON_POSITION_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#CLOSE_BUTTON_POSITION_END>
pub const CustomTabsIntent_CLOSE_BUTTON_POSITION_END : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#CLOSE_BUTTON_POSITION_START>
pub const CustomTabsIntent_CLOSE_BUTTON_POSITION_START : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#COLOR_SCHEME_DARK>
pub const CustomTabsIntent_COLOR_SCHEME_DARK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#COLOR_SCHEME_LIGHT>
pub const CustomTabsIntent_COLOR_SCHEME_LIGHT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#COLOR_SCHEME_SYSTEM>
pub const CustomTabsIntent_COLOR_SCHEME_SYSTEM : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#CONTENT_TARGET_TYPE_IMAGE>
pub const CustomTabsIntent_CONTENT_TARGET_TYPE_IMAGE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#CONTENT_TARGET_TYPE_LINK>
pub const CustomTabsIntent_CONTENT_TARGET_TYPE_LINK : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_ACTION_BUTTON_BUNDLE>
pub const CustomTabsIntent_EXTRA_ACTION_BUTTON_BUNDLE : String = "android.support.customtabs.extra.ACTION_BUTTON_BUNDLE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_ACTIVITY_HEIGHT_RESIZE_BEHAVIOR>
pub const CustomTabsIntent_EXTRA_ACTIVITY_HEIGHT_RESIZE_BEHAVIOR : String = "androidx.browser.customtabs.extra.ACTIVITY_HEIGHT_RESIZE_BEHAVIOR"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_ACTIVITY_SIDE_SHEET_BREAKPOINT_DP>
pub const CustomTabsIntent_EXTRA_ACTIVITY_SIDE_SHEET_BREAKPOINT_DP : String = "androidx.browser.customtabs.extra.ACTIVITY_SIDE_SHEET_BREAKPOINT_DP"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_ACTIVITY_SIDE_SHEET_DECORATION_TYPE>
pub const CustomTabsIntent_EXTRA_ACTIVITY_SIDE_SHEET_DECORATION_TYPE : String = "androidx.browser.customtabs.extra.ACTIVITY_SIDE_SHEET_DECORATION_TYPE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_ACTIVITY_SIDE_SHEET_ENABLE_MAXIMIZATION>
pub const CustomTabsIntent_EXTRA_ACTIVITY_SIDE_SHEET_ENABLE_MAXIMIZATION : String = "androidx.browser.customtabs.extra.ACTIVITY_SIDE_SHEET_ENABLE_MAXIMIZATION"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_ACTIVITY_SIDE_SHEET_POSITION>
pub const CustomTabsIntent_EXTRA_ACTIVITY_SIDE_SHEET_POSITION : String = "androidx.browser.customtabs.extra.ACTIVITY_SIDE_SHEET_POSITION"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_ACTIVITY_SIDE_SHEET_ROUNDED_CORNERS_POSITION>
pub const CustomTabsIntent_EXTRA_ACTIVITY_SIDE_SHEET_ROUNDED_CORNERS_POSITION : String = "androidx.browser.customtabs.extra.ACTIVITY_SIDE_SHEET_ROUNDED_CORNERS_POSITION"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_CLICKED_CONTENT_TARGET_TYPE>
pub const CustomTabsIntent_EXTRA_CLICKED_CONTENT_TARGET_TYPE : String = "androidx.browser.customtabs.extra.CLICKED_CONTENT_TARGET_TYPE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_CLOSE_BUTTON_ENABLED>
pub const CustomTabsIntent_EXTRA_CLOSE_BUTTON_ENABLED : String = "androidx.browser.customtabs.extra.CLOSE_BUTTON_ENABLED"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_CLOSE_BUTTON_ICON>
pub const CustomTabsIntent_EXTRA_CLOSE_BUTTON_ICON : String = "android.support.customtabs.extra.CLOSE_BUTTON_ICON"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_CLOSE_BUTTON_POSITION>
pub const CustomTabsIntent_EXTRA_CLOSE_BUTTON_POSITION : String = "androidx.browser.customtabs.extra.CLOSE_BUTTON_POSITION"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_COLOR_SCHEME>
pub const CustomTabsIntent_EXTRA_COLOR_SCHEME : String = "androidx.browser.customtabs.extra.COLOR_SCHEME"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_COLOR_SCHEME_PARAMS>
pub const CustomTabsIntent_EXTRA_COLOR_SCHEME_PARAMS : String = "androidx.browser.customtabs.extra.COLOR_SCHEME_PARAMS"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_CONTEXT_IMAGE_ALT_TEXT>
pub const CustomTabsIntent_EXTRA_CONTEXT_IMAGE_ALT_TEXT : String = "androidx.browser.customtabs.extra.CONTEXT_IMAGE_ALT_TEXT"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_CONTEXT_IMAGE_DATA_URI>
pub const CustomTabsIntent_EXTRA_CONTEXT_IMAGE_DATA_URI : String = "androidx.browser.customtabs.extra.CONTEXT_IMAGE_DATA_URI"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_CONTEXT_IMAGE_URL>
pub const CustomTabsIntent_EXTRA_CONTEXT_IMAGE_URL : String = "androidx.browser.customtabs.extra.CONTEXT_IMAGE_URL"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_CONTEXT_LINK_TEXT>
pub const CustomTabsIntent_EXTRA_CONTEXT_LINK_TEXT : String = "androidx.browser.customtabs.extra.CONTEXT_LINK_TEXT"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_CONTEXT_LINK_URL>
pub const CustomTabsIntent_EXTRA_CONTEXT_LINK_URL : String = "androidx.browser.customtabs.extra.CONTEXT_LINK_URL"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_CUSTOM_CONTENT_ACTIONS>
pub const CustomTabsIntent_EXTRA_CUSTOM_CONTENT_ACTIONS : String = "androidx.browser.customtabs.extra.CUSTOM_CONTENT_ACTIONS"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_DEFAULT_SHARE_MENU_ITEM>
pub const CustomTabsIntent_EXTRA_DEFAULT_SHARE_MENU_ITEM : String = "android.support.customtabs.extra.SHARE_MENU_ITEM"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_DISABLE_BACKGROUND_INTERACTION>
pub const CustomTabsIntent_EXTRA_DISABLE_BACKGROUND_INTERACTION : String = "androidx.browser.customtabs.extra.DISABLE_BACKGROUND_INTERACTION"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_DISABLE_BOOKMARKS_BUTTON>
pub const CustomTabsIntent_EXTRA_DISABLE_BOOKMARKS_BUTTON : String = "org.chromium.chrome.browser.customtabs.EXTRA_DISABLE_STAR_BUTTON"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_DISABLE_DOWNLOAD_BUTTON>
pub const CustomTabsIntent_EXTRA_DISABLE_DOWNLOAD_BUTTON : String = "org.chromium.chrome.browser.customtabs.EXTRA_DISABLE_DOWNLOAD_BUTTON"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_ENABLE_EPHEMERAL_BROWSING>
pub const CustomTabsIntent_EXTRA_ENABLE_EPHEMERAL_BROWSING : String = "androidx.browser.customtabs.extra.ENABLE_EPHEMERAL_BROWSING"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_ENABLE_INSTANT_APPS>
pub const CustomTabsIntent_EXTRA_ENABLE_INSTANT_APPS : String = "android.support.customtabs.extra.EXTRA_ENABLE_INSTANT_APPS"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_ENABLE_URLBAR_HIDING>
pub const CustomTabsIntent_EXTRA_ENABLE_URLBAR_HIDING : String = "android.support.customtabs.extra.ENABLE_URLBAR_HIDING"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_EXIT_ANIMATION_BUNDLE>
pub const CustomTabsIntent_EXTRA_EXIT_ANIMATION_BUNDLE : String = "android.support.customtabs.extra.EXIT_ANIMATION_BUNDLE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_INITIAL_ACTIVITY_HEIGHT_PX>
pub const CustomTabsIntent_EXTRA_INITIAL_ACTIVITY_HEIGHT_PX : String = "androidx.browser.customtabs.extra.INITIAL_ACTIVITY_HEIGHT_PX"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_INITIAL_ACTIVITY_WIDTH_PX>
pub const CustomTabsIntent_EXTRA_INITIAL_ACTIVITY_WIDTH_PX : String = "androidx.browser.customtabs.extra.INITIAL_ACTIVITY_WIDTH_PX"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_INITIAL_NAVIGATION_CAN_LEAVE_BROWSER>
pub const CustomTabsIntent_EXTRA_INITIAL_NAVIGATION_CAN_LEAVE_BROWSER : String = "androidx.browser.customtabs.extra.INITIAL_NAVIGATION_CAN_LEAVE_BROWSER"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_MENU_ITEMS>
pub const CustomTabsIntent_EXTRA_MENU_ITEMS : String = "android.support.customtabs.extra.MENU_ITEMS"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_NAVIGATION_BAR_COLOR>
pub const CustomTabsIntent_EXTRA_NAVIGATION_BAR_COLOR : String = "androidx.browser.customtabs.extra.NAVIGATION_BAR_COLOR"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_NAVIGATION_BAR_DIVIDER_COLOR>
pub const CustomTabsIntent_EXTRA_NAVIGATION_BAR_DIVIDER_COLOR : String = "androidx.browser.customtabs.extra.NAVIGATION_BAR_DIVIDER_COLOR"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_NETWORK>
pub const CustomTabsIntent_EXTRA_NETWORK : String = "androidx.browser.customtabs.extra.NETWORK"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_OPEN_IN_BROWSER_STATE>
pub const CustomTabsIntent_EXTRA_OPEN_IN_BROWSER_STATE : String = "androidx.browser.customtabs.extra.OPEN_IN_BROWSER_STATE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_REMOTEVIEWS>
pub const CustomTabsIntent_EXTRA_REMOTEVIEWS : String = "android.support.customtabs.extra.EXTRA_REMOTEVIEWS"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_REMOTEVIEWS_CLICKED_ID>
pub const CustomTabsIntent_EXTRA_REMOTEVIEWS_CLICKED_ID : String = "android.support.customtabs.extra.EXTRA_REMOTEVIEWS_CLICKED_ID"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_REMOTEVIEWS_PENDINGINTENT>
pub const CustomTabsIntent_EXTRA_REMOTEVIEWS_PENDINGINTENT : String = "android.support.customtabs.extra.EXTRA_REMOTEVIEWS_PENDINGINTENT"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_REMOTEVIEWS_VIEW_IDS>
pub const CustomTabsIntent_EXTRA_REMOTEVIEWS_VIEW_IDS : String = "android.support.customtabs.extra.EXTRA_REMOTEVIEWS_VIEW_IDS"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_SECONDARY_TOOLBAR_COLOR>
pub const CustomTabsIntent_EXTRA_SECONDARY_TOOLBAR_COLOR : String = "android.support.customtabs.extra.SECONDARY_TOOLBAR_COLOR"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_SECONDARY_TOOLBAR_SWIPE_UP_GESTURE>
pub const CustomTabsIntent_EXTRA_SECONDARY_TOOLBAR_SWIPE_UP_GESTURE : String = "androidx.browser.customtabs.extra.SECONDARY_TOOLBAR_SWIPE_UP_GESTURE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_SEND_TO_EXTERNAL_DEFAULT_HANDLER>
pub const CustomTabsIntent_EXTRA_SEND_TO_EXTERNAL_DEFAULT_HANDLER : String = "android.support.customtabs.extra.SEND_TO_EXTERNAL_HANDLER"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_SESSION>
pub const CustomTabsIntent_EXTRA_SESSION : String = "android.support.customtabs.extra.SESSION"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_SESSION_ID>
pub const CustomTabsIntent_EXTRA_SESSION_ID : String = "android.support.customtabs.extra.SESSION_ID"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_SHARE_STATE>
pub const CustomTabsIntent_EXTRA_SHARE_STATE : String = "androidx.browser.customtabs.extra.SHARE_STATE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_TINT_ACTION_BUTTON>
pub const CustomTabsIntent_EXTRA_TINT_ACTION_BUTTON : String = "android.support.customtabs.extra.TINT_ACTION_BUTTON"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_TITLE_VISIBILITY_STATE>
pub const CustomTabsIntent_EXTRA_TITLE_VISIBILITY_STATE : String = "android.support.customtabs.extra.TITLE_VISIBILITY"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_TOOLBAR_COLOR>
pub const CustomTabsIntent_EXTRA_TOOLBAR_COLOR : String = "android.support.customtabs.extra.TOOLBAR_COLOR"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_TOOLBAR_CORNER_RADIUS_DP>
pub const CustomTabsIntent_EXTRA_TOOLBAR_CORNER_RADIUS_DP : String = "androidx.browser.customtabs.extra.TOOLBAR_CORNER_RADIUS_DP"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_TOOLBAR_ITEMS>
pub const CustomTabsIntent_EXTRA_TOOLBAR_ITEMS : String = "android.support.customtabs.extra.TOOLBAR_ITEMS"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_TRANSLATE_LANGUAGE_TAG>
pub const CustomTabsIntent_EXTRA_TRANSLATE_LANGUAGE_TAG : String = "androidx.browser.customtabs.extra.TRANSLATE_LANGUAGE_TAG"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#EXTRA_TRIGGERED_CUSTOM_CONTENT_ACTION_ID>
pub const CustomTabsIntent_EXTRA_TRIGGERED_CUSTOM_CONTENT_ACTION_ID : String = "androidx.browser.customtabs.extra.TRIGGERED_CUSTOM_CONTENT_ACTION_ID"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#KEY_DESCRIPTION>
pub const CustomTabsIntent_KEY_DESCRIPTION : String = "android.support.customtabs.customaction.DESCRIPTION"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#KEY_ICON>
pub const CustomTabsIntent_KEY_ICON : String = "android.support.customtabs.customaction.ICON"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#KEY_ID>
pub const CustomTabsIntent_KEY_ID : String = "android.support.customtabs.customaction.ID"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#KEY_MENU_ITEM_TITLE>
pub const CustomTabsIntent_KEY_MENU_ITEM_TITLE : String = "android.support.customtabs.customaction.MENU_ITEM_TITLE"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#KEY_PENDING_INTENT>
pub const CustomTabsIntent_KEY_PENDING_INTENT : String = "android.support.customtabs.customaction.PENDING_INTENT"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#NO_TITLE>
pub const CustomTabsIntent_NO_TITLE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#OPEN_IN_BROWSER_STATE_DEFAULT>
pub const CustomTabsIntent_OPEN_IN_BROWSER_STATE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#OPEN_IN_BROWSER_STATE_OFF>
pub const CustomTabsIntent_OPEN_IN_BROWSER_STATE_OFF : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#OPEN_IN_BROWSER_STATE_ON>
pub const CustomTabsIntent_OPEN_IN_BROWSER_STATE_ON : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#SHARE_STATE_DEFAULT>
pub const CustomTabsIntent_SHARE_STATE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#SHARE_STATE_OFF>
pub const CustomTabsIntent_SHARE_STATE_OFF : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#SHARE_STATE_ON>
pub const CustomTabsIntent_SHARE_STATE_ON : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#SHOW_PAGE_TITLE>
pub const CustomTabsIntent_SHOW_PAGE_TITLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#TOOLBAR_ACTION_BUTTON_ID>
pub const CustomTabsIntent_TOOLBAR_ACTION_BUTTON_ID : Int32 = 0

///|
let f_custom_tabs_intent__intent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"intent", b"Landroid/content/Intent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#intent>
pub fn CustomTabsIntent::get_intent(
  self : CustomTabsIntent,
) -> @AndroidContent.Intent? {
  match f_custom_tabs_intent__intent.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
let f_custom_tabs_intent__start_animation_bundle : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"startAnimationBundle", b"Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#startAnimationBundle>
pub fn CustomTabsIntent::get_start_animation_bundle(
  self : CustomTabsIntent,
) -> @AndroidOs.Bundle? {
  match f_custom_tabs_intent__start_animation_bundle.get_obj(self.0) {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_custom_tabs_intent__get_activity_resize_behavior : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getActivityResizeBehavior",
  b"(Landroid/content/Intent;)I", true,
)

///|
/// Gets the Custom Tab Activity's resize behavior.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getActivityResizeBehavior(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_activity_resize_behavior(
  intent : T,
) -> Int32 {
  let value = m_custom_tabs_intent__get_activity_resize_behavior.invoke_static_i32_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__get_activity_side_sheet_breakpoint_dp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getActivitySideSheetBreakpointDp",
  b"(Landroid/content/Intent;)I", true,
)

///|
/// Gets the breakpoint value in dp that will be used to decide if the Custom Tab will be displayed as a bottom sheet or as a side sheet.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getActivitySideSheetBreakpointDp(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_activity_side_sheet_breakpoint_dp(
  intent : T,
) -> Int32 {
  let value = m_custom_tabs_intent__get_activity_side_sheet_breakpoint_dp.invoke_static_i32_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__get_activity_side_sheet_decoration_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getActivitySideSheetDecorationType",
  b"(Landroid/content/Intent;)I", true,
)

///|
/// Gets the type of the decoration that will be used to separate the side sheet from the Custom Tabs embedder.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getActivitySideSheetDecorationType(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_activity_side_sheet_decoration_type(
  intent : T,
) -> Int32 {
  let value = m_custom_tabs_intent__get_activity_side_sheet_decoration_type.invoke_static_i32_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__get_activity_side_sheet_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getActivitySideSheetPosition",
  b"(Landroid/content/Intent;)I", true,
)

///|
/// Gets the position where the side sheet should be displayed on the screen.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getActivitySideSheetPosition(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_activity_side_sheet_position(
  intent : T,
) -> Int32 {
  let value = m_custom_tabs_intent__get_activity_side_sheet_position.invoke_static_i32_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__get_activity_side_sheet_rounded_corners_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getActivitySideSheetRoundedCornersPosition",
  b"(Landroid/content/Intent;)I", true,
)

///|
/// Gets the type of rounded corners that will be used for the side sheet.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getActivitySideSheetRoundedCornersPosition(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_activity_side_sheet_rounded_corners_position(
  intent : T,
) -> Int32 {
  let value = m_custom_tabs_intent__get_activity_side_sheet_rounded_corners_position.invoke_static_i32_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__get_close_button_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getCloseButtonPosition", b"(Landroid/content/Intent;)I",
  true,
)

///|
/// Gets the position of the close button.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getCloseButtonPosition(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_close_button_position(
  intent : T,
) -> Int32 {
  let value = m_custom_tabs_intent__get_close_button_position.invoke_static_i32_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__get_color_scheme_params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getColorSchemeParams", b"(Landroid/content/Intent;I)Landroidx/browser/customtabs/CustomTabColorSchemeParams;",
  true,
)

///|
/// Retrieves the instance of `CustomTabColorSchemeParams` from an Intent for a given color scheme.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getColorSchemeParams(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_color_scheme_params(
  intent : T,
  color_scheme : Int32,
) -> CustomTabColorSchemeParams {
  let args = m_custom_tabs_intent__get_color_scheme_params.borrow_args(2)
  let held0 = intent.as_intent().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, color_scheme)
  let value = m_custom_tabs_intent__get_color_scheme_params.invoke_static_obj(
    args,
  )
  m_custom_tabs_intent__get_color_scheme_params.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabColorSchemeParams::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabColorSchemeParams::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent__get_custom_content_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getCustomContentActions", b"(Landroid/content/Intent;)Ljava/util/List;",
  true,
)

///|
/// Retrieves the list of `CustomContentAction`s configured for the given intent.
/// signature: (Landroid/content/Intent;)Ljava/util/List<Landroidx/browser/customtabs/CustomContentAction;>;
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getCustomContentActions(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_custom_content_actions(
  intent : T,
) -> @JavaUtil.List[CustomContentAction] {
  let value = m_custom_tabs_intent__get_custom_content_actions.invoke_static_obj_obj(
    intent.as_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent__get_initial_activity_height_px : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getInitialActivityHeightPx",
  b"(Landroid/content/Intent;)I", true,
)

///|
/// Gets the Custom Tab Activity's initial height.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getInitialActivityHeightPx(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_initial_activity_height_px(
  intent : T,
) -> Int32 {
  let value = m_custom_tabs_intent__get_initial_activity_height_px.invoke_static_i32_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__get_initial_activity_width_px : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getInitialActivityWidthPx",
  b"(Landroid/content/Intent;)I", true,
)

///|
/// Gets the Custom Tab Activity's initial width.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getInitialActivityWidthPx(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_initial_activity_width_px(
  intent : T,
) -> Int32 {
  let value = m_custom_tabs_intent__get_initial_activity_width_px.invoke_static_i32_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__get_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getNetwork", b"(Landroid/content/Intent;)Landroid/net/Network;",
  true,
)

///|
/// Gets the target network that the custom tab is currently bound to if any.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getNetwork(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_network(
  intent : T,
) -> @AndroidNet.Network? {
  let value = m_custom_tabs_intent__get_network.invoke_static_obj_obj(
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Network::from_jobject(obj))
  }
}

///|
let m_custom_tabs_intent__get_open_in_browser_button_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getOpenInBrowserButtonState",
  b"(Landroid/content/Intent;)I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getOpenInBrowserButtonState(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_open_in_browser_button_state(
  intent : T,
) -> Int32 {
  let value = m_custom_tabs_intent__get_open_in_browser_button_state.invoke_static_i32_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__get_secondary_toolbar_swipe_up_gesture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getSecondaryToolbarSwipeUpGesture",
  b"(Landroid/content/Intent;)Landroid/app/PendingIntent;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getSecondaryToolbarSwipeUpGesture(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_secondary_toolbar_swipe_up_gesture(
  intent : T,
) -> @AndroidApp.PendingIntent? {
  let value = m_custom_tabs_intent__get_secondary_toolbar_swipe_up_gesture.invoke_static_obj_obj(
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_custom_tabs_intent__get_toolbar_corner_radius_dp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getToolbarCornerRadiusDp", b"(Landroid/content/Intent;)I",
  true,
)

///|
/// Gets the toolbar's top corner radii in dp.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getToolbarCornerRadiusDp(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_toolbar_corner_radius_dp(
  intent : T,
) -> Int32 {
  let value = m_custom_tabs_intent__get_toolbar_corner_radius_dp.invoke_static_i32_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__get_translate_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getTranslateLocale", b"(Landroid/content/Intent;)Ljava/util/Locale;",
  true,
)

///|
/// Gets the target locale for the Translate UI.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getTranslateLocale(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::get_translate_locale(
  intent : T,
) -> @JavaUtil.Locale? {
  let value = m_custom_tabs_intent__get_translate_locale.invoke_static_obj_obj(
    intent.as_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Locale::from_jobject(obj))
  }
}

///|
let m_custom_tabs_intent__is_activity_side_sheet_maximization_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"isActivitySideSheetMaximizationEnabled",
  b"(Landroid/content/Intent;)Z", true,
)

///|
/// Whether the Custom Tab Activity, when acting as a side sheet, can be maximized.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#isActivitySideSheetMaximizationEnabled(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::is_activity_side_sheet_maximization_enabled(
  intent : T,
) -> Bool {
  let value = m_custom_tabs_intent__is_activity_side_sheet_maximization_enabled.invoke_static_bool_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__is_background_interaction_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"isBackgroundInteractionEnabled",
  b"(Landroid/content/Intent;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#isBackgroundInteractionEnabled(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::is_background_interaction_enabled(
  intent : T,
) -> Bool {
  let value = m_custom_tabs_intent__is_background_interaction_enabled.invoke_static_bool_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__is_bookmarks_button_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"isBookmarksButtonEnabled", b"(Landroid/content/Intent;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#isBookmarksButtonEnabled(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::is_bookmarks_button_enabled(
  intent : T,
) -> Bool {
  let value = m_custom_tabs_intent__is_bookmarks_button_enabled.invoke_static_bool_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__is_close_button_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"isCloseButtonEnabled", b"(Landroid/content/Intent;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#isCloseButtonEnabled(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::is_close_button_enabled(
  intent : T,
) -> Bool {
  let value = m_custom_tabs_intent__is_close_button_enabled.invoke_static_bool_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__is_download_button_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"isDownloadButtonEnabled", b"(Landroid/content/Intent;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#isDownloadButtonEnabled(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::is_download_button_enabled(
  intent : T,
) -> Bool {
  let value = m_custom_tabs_intent__is_download_button_enabled.invoke_static_bool_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__is_ephemeral_browsing_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"isEphemeralBrowsingEnabled",
  b"()Z", false,
)

///|
/// Returns whether ephemeral browsing is enabled.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#isEphemeralBrowsingEnabled()>
pub fn CustomTabsIntent::is_ephemeral_browsing_enabled(
  self : CustomTabsIntent,
) -> Bool {
  let value = m_custom_tabs_intent__is_ephemeral_browsing_enabled.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_custom_tabs_intent__is_initial_navigation_allowed_to_leave_browser : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"isInitialNavigationAllowedToLeaveBrowser",
  b"(Landroid/content/Intent;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#isInitialNavigationAllowedToLeaveBrowser(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::is_initial_navigation_allowed_to_leave_browser(
  intent : T,
) -> Bool {
  let value = m_custom_tabs_intent__is_initial_navigation_allowed_to_leave_browser.invoke_static_bool_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__is_send_to_external_default_handler_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"isSendToExternalDefaultHandlerEnabled",
  b"(Landroid/content/Intent;)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#isSendToExternalDefaultHandlerEnabled(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::is_send_to_external_default_handler_enabled(
  intent : T,
) -> Bool {
  let value = m_custom_tabs_intent__is_send_to_external_default_handler_enabled.invoke_static_bool_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_intent__launch_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"launchUrl", b"(Landroid/content/Context;Landroid/net/Uri;)V",
  false,
)

///|
/// Convenience method to launch a Custom Tabs Activity.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#launchUrl(android.content.Context,%20android.net.Uri)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidNet.IsUri] CustomTabsIntent::launch_url(
  self : CustomTabsIntent,
  context : T0,
  url : T1,
) -> Unit {
  m_custom_tabs_intent__launch_url.invoke_void_obj_obj(
    self.0,
    context.as_context().as_jobject(),
    url.as_uri().as_jobject(),
  )
}

///|
let m_custom_tabs_intent__max_toolbar_items : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"getMaxToolbarItems", b"()I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#getMaxToolbarItems()>
pub fn CustomTabsIntent::max_toolbar_items() -> Int32 {
  let value = m_custom_tabs_intent__max_toolbar_items.invoke_static_i32_0()
  value
}

///|
let m_custom_tabs_intent__set_always_use_browser_ui : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"setAlwaysUseBrowserUI", b"(Landroid/content/Intent;)Landroid/content/Intent;",
  true,
)

///|
/// Adds the necessary flags and extras to signal any browser supporting custom tabs to use the browser UI at all times and avoid showing custom tab like UI.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#setAlwaysUseBrowserUI(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::set_always_use_browser_ui(
  intent : T?,
) -> @AndroidContent.Intent {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_custom_tabs_intent__set_always_use_browser_ui.invoke_static_obj_obj(
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidContent.Intent::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidContent.Intent::from_jobject(obj)
  }
}

///|
let m_custom_tabs_intent__should_always_use_browser_ui : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsIntent", b"shouldAlwaysUseBrowserUI", b"(Landroid/content/Intent;)Z",
  true,
)

///|
/// Whether a browser receiving the given intent should always use browser UI and avoid using any custom tabs UI.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsIntent#shouldAlwaysUseBrowserUI(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsIntent::should_always_use_browser_ui(
  intent : T,
) -> Bool {
  let value = m_custom_tabs_intent__should_always_use_browser_ui.invoke_static_bool_obj(
    intent.as_intent().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsIntent::cast(
  obj : T,
) -> CustomTabsIntent? {
  @JniRuntime.cast(obj.as_jobject())
}
