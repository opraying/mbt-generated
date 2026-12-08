///|
/// Class for utilities and convenience calls for opening a qualifying web page as a Trusted Web Activity.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/TrustedWebUtils>
/// java: androidx.browser.customtabs.TrustedWebUtils
pub struct TrustedWebUtils(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TrustedWebUtils with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebUtils with fn from_jobject(obj) {
  TrustedWebUtils(obj)
}

///|
pub impl @JniRuntime.JavaObject for TrustedWebUtils with fn static_class_name() {
  Some(b"androidx/browser/customtabs/TrustedWebUtils")
}

///|
pub impl Eq for TrustedWebUtils with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TrustedWebUtils with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TrustedWebUtils with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TrustedWebUtils with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TrustedWebUtils with Eq::{equal, not_equal}

///|
pub extend TrustedWebUtils with Hash::{hash_combine, hash}

///|
pub extend TrustedWebUtils with Show::{output, to_string}

///|
pub impl @debug.Debug for TrustedWebUtils with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TrustedWebUtils",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TrustedWebUtils with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrustedWebUtils {
  fn as_trusted_web_utils(Self) -> TrustedWebUtils
}

///|
pub impl IsTrustedWebUtils for TrustedWebUtils with fn as_trusted_web_utils(
  self,
) {
  self
}

///|
pub extend TrustedWebUtils with IsTrustedWebUtils::{as_trusted_web_utils}

///|
pub impl @JavaLang.IsObject for TrustedWebUtils with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TrustedWebUtils with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/TrustedWebUtils#ACTION_MANAGE_TRUSTED_WEB_ACTIVITY_DATA>
pub const TrustedWebUtils_ACTION_MANAGE_TRUSTED_WEB_ACTIVITY_DATA : String = "android.support.customtabs.action.ACTION_MANAGE_TRUSTED_WEB_ACTIVITY_DATA"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/TrustedWebUtils#EXTRA_LAUNCH_AS_TRUSTED_WEB_ACTIVITY>
pub const TrustedWebUtils_EXTRA_LAUNCH_AS_TRUSTED_WEB_ACTIVITY : String = "android.support.customtabs.extra.LAUNCH_AS_TRUSTED_WEB_ACTIVITY"

///|
let m_trusted_web_utils__are_splash_screens_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/TrustedWebUtils", b"areSplashScreensSupported", b"(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z",
  true,
)

///|
/// Returns whether the splash screens feature is supported by the given package.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/TrustedWebUtils#areSplashScreensSupported(android.content.Context,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] TrustedWebUtils::are_splash_screens_supported(
  context : T,
  package_name : String,
  version : String,
) -> Bool {
  let args = m_trusted_web_utils__are_splash_screens_supported.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, package_name)
  args.set_string(2, version)
  let value = m_trusted_web_utils__are_splash_screens_supported.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_trusted_web_utils__are_splash_screens_supported.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_trusted_web_utils__launch_as_trusted_web_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/TrustedWebUtils", b"launchAsTrustedWebActivity",
  b"(Landroid/content/Context;Landroidx/browser/customtabs/CustomTabsIntent;Landroid/net/Uri;)V",
  true,
)

///|
/// Launch the given `CustomTabsIntent` as a Trusted Web Activity.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/TrustedWebUtils#launchAsTrustedWebActivity(android.content.Context,%20androidx.browser.customtabs.CustomTabsIntent,%20android.net.Uri)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsCustomTabsIntent,
  T2 : @AndroidNet.IsUri,
] TrustedWebUtils::launch_as_trusted_web_activity(
  context : T0,
  custom_tabs_intent : T1,
  uri : T2,
) -> Unit {
  let args = m_trusted_web_utils__launch_as_trusted_web_activity.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = custom_tabs_intent.as_custom_tabs_intent().as_jobject()
  args.set_obj(1, held1)
  let held2 = uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  m_trusted_web_utils__launch_as_trusted_web_activity.invoke_static_void(args)
  m_trusted_web_utils__launch_as_trusted_web_activity.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_trusted_web_utils__launch_browser_site_settings : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/TrustedWebUtils", b"launchBrowserSiteSettings", b"(Landroid/content/Context;Landroidx/browser/customtabs/CustomTabsSession;Landroid/net/Uri;)V",
  true,
)

///|
/// Open the site settings for given url in the web browser.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/TrustedWebUtils#launchBrowserSiteSettings(android.content.Context,%20androidx.browser.customtabs.CustomTabsSession,%20android.net.Uri)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : IsCustomTabsSession,
  T2 : @AndroidNet.IsUri,
] TrustedWebUtils::launch_browser_site_settings(
  context : T0,
  session : T1,
  uri : T2,
) -> Unit {
  let args = m_trusted_web_utils__launch_browser_site_settings.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = session.as_custom_tabs_session().as_jobject()
  args.set_obj(1, held1)
  let held2 = uri.as_uri().as_jobject()
  args.set_obj(2, held2)
  m_trusted_web_utils__launch_browser_site_settings.invoke_static_void(args)
  m_trusted_web_utils__launch_browser_site_settings.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_trusted_web_utils__transfer_splash_image : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/TrustedWebUtils", b"transferSplashImage", b"(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Landroidx/browser/customtabs/CustomTabsSession;)Z",
  true,
)

///|
/// Transfers the splash image to a Custom Tabs provider.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/TrustedWebUtils#transferSplashImage(android.content.Context,%20java.io.File,%20java.lang.String,%20java.lang.String,%20androidx.browser.customtabs.CustomTabsSession)>
pub fn[
  T0 : @AndroidContent.IsContext,
  T1 : @JavaIo.IsFile,
  T4 : IsCustomTabsSession,
] TrustedWebUtils::transfer_splash_image(
  context : T0,
  file : T1,
  file_provider_authority : String,
  package_name : String,
  session : T4,
) -> Bool {
  let args = m_trusted_web_utils__transfer_splash_image.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = file.as_file().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, file_provider_authority)
  args.set_string(3, package_name)
  let held4 = session.as_custom_tabs_session().as_jobject()
  args.set_obj(4, held4)
  let value = m_trusted_web_utils__transfer_splash_image.invoke_static_bool(
    args,
  )
  args.drop_locals()
  m_trusted_web_utils__transfer_splash_image.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held4)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] TrustedWebUtils::cast(
  obj : T,
) -> TrustedWebUtils? {
  @JniRuntime.cast(obj.as_jobject())
}
