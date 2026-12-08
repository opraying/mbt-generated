///|
/// Abstract service class for implementing Custom Tabs related functionality.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService>
/// java: androidx.browser.customtabs.CustomTabsService
pub struct CustomTabsService(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsService with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsService with fn from_jobject(obj) {
  CustomTabsService(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsService with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsService")
}

///|
pub impl Eq for CustomTabsService with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsService with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsService with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsService with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsService with Eq::{equal, not_equal}

///|
pub extend CustomTabsService with Hash::{hash_combine, hash}

///|
pub extend CustomTabsService with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsService with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsService",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsService with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsService {
  fn as_custom_tabs_service(Self) -> CustomTabsService
}

///|
pub impl IsCustomTabsService for CustomTabsService with fn as_custom_tabs_service(
  self,
) {
  self
}

///|
pub extend CustomTabsService with IsCustomTabsService::{as_custom_tabs_service}

///|
pub impl @AndroidApp.IsService for CustomTabsService with fn as_service(self) {
  @AndroidApp.Service::from_jobject(self.0)
}

///|
pub extend CustomTabsService with @AndroidApp.IsService::{as_service}

///|
pub impl @AndroidContent.IsComponentCallbacks for CustomTabsService with fn as_component_callbacks(
  self,
) {
  @AndroidContent.ComponentCallbacks::from_jobject(self.0)
}

///|
pub extend CustomTabsService with @AndroidContent.IsComponentCallbacks::{
  as_component_callbacks,
}

///|
pub impl @AndroidContent.IsComponentCallbacks2 for CustomTabsService with fn as_component_callbacks2(
  self,
) {
  @AndroidContent.ComponentCallbacks2::from_jobject(self.0)
}

///|
pub extend CustomTabsService with @AndroidContent.IsComponentCallbacks2::{
  as_component_callbacks2,
}

///|
pub impl @AndroidContent.IsContext for CustomTabsService with fn as_context(
  self,
) {
  @AndroidContent.Context::from_jobject(self.0)
}

///|
pub extend CustomTabsService with @AndroidContent.IsContext::{as_context}

///|
pub impl @AndroidContent.IsContextWrapper for CustomTabsService with fn as_context_wrapper(
  self,
) {
  @AndroidContent.ContextWrapper::from_jobject(self.0)
}

///|
pub extend CustomTabsService with @AndroidContent.IsContextWrapper::{
  as_context_wrapper,
}

///|
pub impl @JavaLang.IsObject for CustomTabsService with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsService with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#ACTION_CUSTOM_TABS_CONNECTION>
pub const CustomTabsService_ACTION_CUSTOM_TABS_CONNECTION : String = "android.support.customtabs.action.CustomTabsService"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#CATEGORY_AUTH_TAB>
pub const CustomTabsService_CATEGORY_AUTH_TAB : String = "androidx.browser.auth.category.AuthTab"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#CATEGORY_COLOR_SCHEME_CUSTOMIZATION>
pub const CustomTabsService_CATEGORY_COLOR_SCHEME_CUSTOMIZATION : String = "androidx.browser.customtabs.category.ColorSchemeCustomization"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#CATEGORY_EPHEMERAL_BROWSING>
pub const CustomTabsService_CATEGORY_EPHEMERAL_BROWSING : String = "androidx.browser.customtabs.category.EphemeralBrowsing"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#CATEGORY_NAVBAR_COLOR_CUSTOMIZATION>
pub const CustomTabsService_CATEGORY_NAVBAR_COLOR_CUSTOMIZATION : String = "androidx.browser.customtabs.category.NavBarColorCustomization"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#CATEGORY_SET_NETWORK>
pub const CustomTabsService_CATEGORY_SET_NETWORK : String = "androidx.browser.customtabs.category.SetNetwork"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#CATEGORY_TRUSTED_WEB_ACTIVITY_IMMERSIVE_MODE>
pub const CustomTabsService_CATEGORY_TRUSTED_WEB_ACTIVITY_IMMERSIVE_MODE : String = "androidx.browser.trusted.category.ImmersiveMode"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#CATEGORY_WEB_SHARE_TARGET_V2>
pub const CustomTabsService_CATEGORY_WEB_SHARE_TARGET_V2 : String = "androidx.browser.trusted.category.WebShareTargetV2"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#FILE_PURPOSE_TRUSTED_WEB_ACTIVITY_SPLASH_IMAGE>
pub const CustomTabsService_FILE_PURPOSE_TRUSTED_WEB_ACTIVITY_SPLASH_IMAGE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#KEY_SUCCESS>
pub const CustomTabsService_KEY_SUCCESS : String = "androidx.browser.customtabs.SUCCESS"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#KEY_URL>
pub const CustomTabsService_KEY_URL : String = "android.support.customtabs.otherurls.URL"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#RELATION_HANDLE_ALL_URLS>
pub const CustomTabsService_RELATION_HANDLE_ALL_URLS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#RELATION_USE_AS_ORIGIN>
pub const CustomTabsService_RELATION_USE_AS_ORIGIN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#RESULT_FAILURE_DISALLOWED>
pub const CustomTabsService_RESULT_FAILURE_DISALLOWED : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#RESULT_FAILURE_MESSAGING_ERROR>
pub const CustomTabsService_RESULT_FAILURE_MESSAGING_ERROR : Int32 = -3

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#RESULT_FAILURE_REMOTE_ERROR>
pub const CustomTabsService_RESULT_FAILURE_REMOTE_ERROR : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#RESULT_SUCCESS>
pub const CustomTabsService_RESULT_SUCCESS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#TRUSTED_WEB_ACTIVITY_CATEGORY>
pub const CustomTabsService_TRUSTED_WEB_ACTIVITY_CATEGORY : String = "androidx.browser.trusted.category.TrustedWebActivities"

///|
let m_custom_tabs_service__clean_up_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"cleanUpSession", b"(Landroidx/browser/auth/AuthTabSessionToken;)Z",
  false,
)

///|
/// Called when the client side `IBinder` for this `AuthTabSessionToken` is dead.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#cleanUpSession(androidx.browser.auth.AuthTabSessionToken)>
pub fn[T : @AndroidxBrowserAuth.IsAuthTabSessionToken] CustomTabsService::clean_up_session(
  self : CustomTabsService,
  session_token : T,
) -> Bool {
  let value = m_custom_tabs_service__clean_up_session.invoke_bool_obj(
    self.0,
    session_token.as_auth_tab_session_token().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_service__clean_up_session_custom_tabs_session_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"cleanUpSession", b"(Landroidx/browser/customtabs/CustomTabsSessionToken;)Z",
  false,
)

///|
/// Called when the client side `IBinder` for this `CustomTabsSessionToken` is dead.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#cleanUpSession(androidx.browser.customtabs.CustomTabsSessionToken)>
pub fn[T : IsCustomTabsSessionToken] CustomTabsService::clean_up_session_custom_tabs_session_token(
  self : CustomTabsService,
  session_token : T,
) -> Bool {
  let value = m_custom_tabs_service__clean_up_session_custom_tabs_session_token.invoke_bool_obj(
    self.0,
    session_token.as_custom_tabs_session_token().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_service__extra_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"extraCommand", b"(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;",
  false,
)

///|
/// Unsupported commands that may be provided by the implementation.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#extraCommand(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsService::extra_command(
  self : CustomTabsService,
  command_name : String,
  args_ : T?,
) -> @AndroidOs.Bundle? {
  let args = m_custom_tabs_service__extra_command.borrow_args(2)
  args.set_string(0, command_name)
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_custom_tabs_service__extra_command.invoke_obj(self.0, args)
  args.drop_locals()
  m_custom_tabs_service__extra_command.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_custom_tabs_service__is_engagement_signals_api_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"isEngagementSignalsApiAvailable",
  b"(Landroidx/browser/customtabs/CustomTabsSessionToken;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Returns whether the Engagement Signals API is available.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#isEngagementSignalsApiAvailable(androidx.browser.customtabs.CustomTabsSessionToken,%20android.os.Bundle)>
pub fn[T0 : IsCustomTabsSessionToken, T1 : @AndroidOs.IsBundle] CustomTabsService::is_engagement_signals_api_available(
  self : CustomTabsService,
  session_token : T0,
  extras : T1,
) -> Bool {
  let args = m_custom_tabs_service__is_engagement_signals_api_available.borrow_args(
    2,
  )
  let held0 = session_token.as_custom_tabs_session_token().as_jobject()
  args.set_obj(0, held0)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let value = m_custom_tabs_service__is_engagement_signals_api_available.invoke_bool(
    self.0,
    args,
  )
  m_custom_tabs_service__is_engagement_signals_api_available.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_custom_tabs_service__may_launch_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"mayLaunchUrl", b"(Landroidx/browser/customtabs/CustomTabsSessionToken;Landroid/net/Uri;Landroid/os/Bundle;Ljava/util/List;)Z",
  false,
)

///|
/// Tells the browser of a likely future navigation to a URL.
/// signature: (Landroidx/browser/customtabs/CustomTabsSessionToken;Landroid/net/Uri;Landroid/os/Bundle;Ljava/util/List<Landroid/os/Bundle;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#mayLaunchUrl(androidx.browser.customtabs.CustomTabsSessionToken,%20android.net.Uri,%20android.os.Bundle,%20java.util.List)>
pub fn[
  T0 : IsCustomTabsSessionToken,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidOs.IsBundle,
  T3 : @JavaUtil.IsList,
] CustomTabsService::may_launch_url(
  self : CustomTabsService,
  session_token : T0,
  url : T1?,
  extras : T2?,
  other_likely_bundles : T3?,
) -> Bool {
  let args = m_custom_tabs_service__may_launch_url.borrow_args(4)
  let held0 = session_token.as_custom_tabs_session_token().as_jobject()
  args.set_obj(0, held0)
  let held1 = match url {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = match other_likely_bundles {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_custom_tabs_service__may_launch_url.invoke_bool(self.0, args)
  m_custom_tabs_service__may_launch_url.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_custom_tabs_service__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#CustomTabsService()>
pub fn CustomTabsService::new() -> CustomTabsService {
  let made = m_custom_tabs_service__new.invoke_new_0()
  match made {
    Some(obj) => CustomTabsService::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CustomTabsService::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_custom_tabs_service__new_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"newSession", b"(Landroidx/browser/customtabs/CustomTabsSessionToken;)Z",
  false,
)

///|
/// Creates a new session through an ICustomTabsService with the optional callback.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#newSession(androidx.browser.customtabs.CustomTabsSessionToken)>
pub fn[T : IsCustomTabsSessionToken] CustomTabsService::new_session(
  self : CustomTabsService,
  session_token : T,
) -> Bool {
  let value = m_custom_tabs_service__new_session.invoke_bool_obj(
    self.0,
    session_token.as_custom_tabs_session_token().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_service__on_bind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"onBind", b"(Landroid/content/Intent;)Landroid/os/IBinder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#onBind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::on_bind(
  self : CustomTabsService,
  intent : T?,
) -> @AndroidOs.IBinder {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  let value = m_custom_tabs_service__on_bind.invoke_obj_obj(self.0, held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.IBinder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.IBinder::from_jobject(obj)
  }
}

///|
let m_custom_tabs_service__post_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"postMessage", b"(Landroidx/browser/customtabs/CustomTabsSessionToken;Ljava/lang/String;Landroid/os/Bundle;)I",
  false,
)

///|
/// Sends a postMessage request using the origin communicated via `CustomTabsService#requestPostMessageChannel(` CustomTabsSessionToken, Uri)}.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#postMessage(androidx.browser.customtabs.CustomTabsSessionToken,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : IsCustomTabsSessionToken, T2 : @AndroidOs.IsBundle] CustomTabsService::post_message(
  self : CustomTabsService,
  session_token : T0,
  message : String,
  extras : T2?,
) -> Int32 {
  let args = m_custom_tabs_service__post_message.borrow_args(3)
  let held0 = session_token.as_custom_tabs_session_token().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, message)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_custom_tabs_service__post_message.invoke_i32(self.0, args)
  args.drop_locals()
  m_custom_tabs_service__post_message.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_custom_tabs_service__prefetch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"prefetch", b"(Landroidx/browser/customtabs/CustomTabsSessionToken;Landroid/net/Uri;Landroidx/browser/customtabs/PrefetchOptions;)V",
  false,
)

///|
/// Request the browser to start navigational prefetch to the page that will be used for future navigations.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#prefetch(androidx.browser.customtabs.CustomTabsSessionToken,%20android.net.Uri,%20androidx.browser.customtabs.PrefetchOptions)>
pub fn[
  T0 : IsCustomTabsSessionToken,
  T1 : @AndroidNet.IsUri,
  T2 : IsPrefetchOptions,
] CustomTabsService::prefetch(
  self : CustomTabsService,
  session_token : T0,
  url : T1,
  options : T2,
) -> Unit {
  let args = m_custom_tabs_service__prefetch.borrow_args(3)
  let held0 = session_token.as_custom_tabs_session_token().as_jobject()
  args.set_obj(0, held0)
  let held1 = url.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = options.as_prefetch_options().as_jobject()
  args.set_obj(2, held2)
  m_custom_tabs_service__prefetch.invoke_void(self.0, args)
  m_custom_tabs_service__prefetch.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_custom_tabs_service__prefetch_list_prefetch_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"prefetch", b"(Landroidx/browser/customtabs/CustomTabsSessionToken;Ljava/util/List;Landroidx/browser/customtabs/PrefetchOptions;)V",
  false,
)

///|
/// Request the browser to start navigational prefetch to the page that will be used for future navigations.
/// signature: (Landroidx/browser/customtabs/CustomTabsSessionToken;Ljava/util/List<Landroid/net/Uri;>;Landroidx/browser/customtabs/PrefetchOptions;)V
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#prefetch(androidx.browser.customtabs.CustomTabsSessionToken,%20java.util.List,%20androidx.browser.customtabs.PrefetchOptions)>
pub fn[
  T0 : IsCustomTabsSessionToken,
  T1 : @JavaUtil.IsList,
  T2 : IsPrefetchOptions,
] CustomTabsService::prefetch_list_prefetch_options(
  self : CustomTabsService,
  session_token : T0,
  urls : T1,
  options : T2,
) -> Unit {
  let args = m_custom_tabs_service__prefetch_list_prefetch_options.borrow_args(
    3,
  )
  let held0 = session_token.as_custom_tabs_session_token().as_jobject()
  args.set_obj(0, held0)
  let held1 = urls.as_list().as_jobject()
  args.set_obj(1, held1)
  let held2 = options.as_prefetch_options().as_jobject()
  args.set_obj(2, held2)
  m_custom_tabs_service__prefetch_list_prefetch_options.invoke_void(
    self.0,
    args,
  )
  m_custom_tabs_service__prefetch_list_prefetch_options.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_custom_tabs_service__receive_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"receiveFile", b"(Landroidx/browser/customtabs/CustomTabsSessionToken;Landroid/net/Uri;ILandroid/os/Bundle;)Z",
  false,
)

///|
/// Receive a file from client by given Uri, e.g.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#receiveFile(androidx.browser.customtabs.CustomTabsSessionToken,%20android.net.Uri,%20int,%20android.os.Bundle)>
pub fn[
  T0 : IsCustomTabsSessionToken,
  T1 : @AndroidNet.IsUri,
  T3 : @AndroidOs.IsBundle,
] CustomTabsService::receive_file(
  self : CustomTabsService,
  session_token : T0,
  uri : T1,
  purpose : Int32,
  extras : T3?,
) -> Bool {
  let args = m_custom_tabs_service__receive_file.borrow_args(4)
  let held0 = session_token.as_custom_tabs_session_token().as_jobject()
  args.set_obj(0, held0)
  let held1 = uri.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, purpose)
  let held3 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_custom_tabs_service__receive_file.invoke_bool(self.0, args)
  m_custom_tabs_service__receive_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_custom_tabs_service__register_auth_tab_session : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"registerAuthTabSession", b"(Landroidx/browser/auth/AuthTabSessionToken;)Z",
  false,
)

///|
/// Creates a new Auth Tab session through an ICustomTabsService with the optional callback.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#registerAuthTabSession(androidx.browser.auth.AuthTabSessionToken)>
pub fn[T : @AndroidxBrowserAuth.IsAuthTabSessionToken] CustomTabsService::register_auth_tab_session(
  self : CustomTabsService,
  session_token : T,
) -> Bool {
  let value = m_custom_tabs_service__register_auth_tab_session.invoke_bool_obj(
    self.0,
    session_token.as_auth_tab_session_token().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_service__request_post_message_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"requestPostMessageChannel",
  b"(Landroidx/browser/customtabs/CustomTabsSessionToken;Landroid/net/Uri;)Z", false,
)

///|
/// Sends a request to create a two way postMessage channel between the client and the browser linked with the given `CustomTabsSession`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#requestPostMessageChannel(androidx.browser.customtabs.CustomTabsSessionToken,%20android.net.Uri)>
pub fn[T0 : IsCustomTabsSessionToken, T1 : @AndroidNet.IsUri] CustomTabsService::request_post_message_channel(
  self : CustomTabsService,
  session_token : T0,
  post_message_origin : T1,
) -> Bool {
  let args = m_custom_tabs_service__request_post_message_channel.borrow_args(2)
  let held0 = session_token.as_custom_tabs_session_token().as_jobject()
  args.set_obj(0, held0)
  let held1 = post_message_origin.as_uri().as_jobject()
  args.set_obj(1, held1)
  let value = m_custom_tabs_service__request_post_message_channel.invoke_bool(
    self.0,
    args,
  )
  m_custom_tabs_service__request_post_message_channel.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_custom_tabs_service__request_post_message_channel_uri_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"requestPostMessageChannel",
  b"(Landroidx/browser/customtabs/CustomTabsSessionToken;Landroid/net/Uri;Landroid/net/Uri;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Same as above method with specifying the target origin to establish communication with.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#requestPostMessageChannel(androidx.browser.customtabs.CustomTabsSessionToken,%20android.net.Uri,%20android.net.Uri,%20android.os.Bundle)>
pub fn[
  T0 : IsCustomTabsSessionToken,
  T1 : @AndroidNet.IsUri,
  T2 : @AndroidNet.IsUri,
  T3 : @AndroidOs.IsBundle,
] CustomTabsService::request_post_message_channel_uri_bundle(
  self : CustomTabsService,
  session_token : T0,
  post_message_origin : T1,
  post_message_target_origin : T2?,
  extras : T3,
) -> Bool {
  let args = m_custom_tabs_service__request_post_message_channel_uri_bundle.borrow_args(
    4,
  )
  let held0 = session_token.as_custom_tabs_session_token().as_jobject()
  args.set_obj(0, held0)
  let held1 = post_message_origin.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = match post_message_target_origin {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(2, held2)
  let held3 = extras.as_bundle().as_jobject()
  args.set_obj(3, held3)
  let value = m_custom_tabs_service__request_post_message_channel_uri_bundle.invoke_bool(
    self.0,
    args,
  )
  m_custom_tabs_service__request_post_message_channel_uri_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_custom_tabs_service__set_engagement_signals_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"setEngagementSignalsCallback",
  b"(Landroidx/browser/customtabs/CustomTabsSessionToken;Landroidx/browser/customtabs/EngagementSignalsCallback;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Sets an `EngagementSignalsCallback` to execute callbacks for events related to the user's engagement with the webpage within the tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#setEngagementSignalsCallback(androidx.browser.customtabs.CustomTabsSessionToken,%20androidx.browser.customtabs.EngagementSignalsCallback,%20android.os.Bundle)>
pub fn[
  T0 : IsCustomTabsSessionToken,
  T1 : IsEngagementSignalsCallback,
  T2 : @AndroidOs.IsBundle,
] CustomTabsService::set_engagement_signals_callback(
  self : CustomTabsService,
  session_token : T0,
  callback : T1,
  extras : T2,
) -> Bool {
  let args = m_custom_tabs_service__set_engagement_signals_callback.borrow_args(
    3,
  )
  let held0 = session_token.as_custom_tabs_session_token().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_engagement_signals_callback().as_jobject()
  args.set_obj(1, held1)
  let held2 = extras.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let value = m_custom_tabs_service__set_engagement_signals_callback.invoke_bool(
    self.0,
    args,
  )
  m_custom_tabs_service__set_engagement_signals_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_custom_tabs_service__update_visuals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"updateVisuals", b"(Landroidx/browser/customtabs/CustomTabsSessionToken;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Updates the visuals of custom tabs for the given session.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#updateVisuals(androidx.browser.customtabs.CustomTabsSessionToken,%20android.os.Bundle)>
pub fn[T0 : IsCustomTabsSessionToken, T1 : @AndroidOs.IsBundle] CustomTabsService::update_visuals(
  self : CustomTabsService,
  session_token : T0,
  bundle : T1?,
) -> Bool {
  let args = m_custom_tabs_service__update_visuals.borrow_args(2)
  let held0 = session_token.as_custom_tabs_session_token().as_jobject()
  args.set_obj(0, held0)
  let held1 = match bundle {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_custom_tabs_service__update_visuals.invoke_bool(self.0, args)
  m_custom_tabs_service__update_visuals.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_custom_tabs_service__validate_relationship : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"validateRelationship", b"(Landroidx/browser/customtabs/CustomTabsSessionToken;ILandroid/net/Uri;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Request to validate a relationship between the application and an origin.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#validateRelationship(androidx.browser.customtabs.CustomTabsSessionToken,%20int,%20android.net.Uri,%20android.os.Bundle)>
pub fn[
  T0 : IsCustomTabsSessionToken,
  T2 : @AndroidNet.IsUri,
  T3 : @AndroidOs.IsBundle,
] CustomTabsService::validate_relationship(
  self : CustomTabsService,
  session_token : T0,
  relation : Int32,
  origin : T2,
  extras : T3?,
) -> Bool {
  let args = m_custom_tabs_service__validate_relationship.borrow_args(4)
  let held0 = session_token.as_custom_tabs_session_token().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, relation)
  let held2 = origin.as_uri().as_jobject()
  args.set_obj(2, held2)
  let held3 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_custom_tabs_service__validate_relationship.invoke_bool(
    self.0,
    args,
  )
  m_custom_tabs_service__validate_relationship.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_custom_tabs_service__warmup : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsService", b"warmup", b"(J)Z", false,
)

///|
/// Warms up the browser process asynchronously.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsService#warmup(long)>
pub fn CustomTabsService::warmup(
  self : CustomTabsService,
  flags : Int64,
) -> Bool {
  let args = m_custom_tabs_service__warmup.borrow_args(1)
  args.set_i64(0, flags)
  let value = m_custom_tabs_service__warmup.invoke_bool(self.0, args)
  m_custom_tabs_service__warmup.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsService::cast(
  obj : T,
) -> CustomTabsService? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Return the application that owns this service.
/// Docs: <https://developer.android.com/reference/android/app/Service#getApplication()>
pub fn CustomTabsService::application(
  self : CustomTabsService,
) -> @AndroidApp.Application? {
  self.as_service().application()
}

///|
/// Called by the system when the service is first created.
/// Docs: <https://developer.android.com/reference/android/app/Service#onCreate()>
pub fn CustomTabsService::on_create(self : CustomTabsService) -> Unit {
  self.as_service().on_create()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onStart(android.content.Intent,%20int)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::on_start(
  self : CustomTabsService,
  intent : T,
  start_id : Int32,
) -> Unit {
  self.as_service().on_start(intent, start_id)
}

///|
/// Called by the system every time a client explicitly starts the service by calling `android.content.Context#startService`, providing the arguments it supplied and a unique integer token
/// Docs: <https://developer.android.com/reference/android/app/Service#onStartCommand(android.content.Intent,%20int,%20int)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::on_start_command(
  self : CustomTabsService,
  intent : T,
  flags : Int32,
  start_id : Int32,
) -> Int32 {
  self.as_service().on_start_command(intent, flags, start_id)
}

///|
/// Called by the system to notify a Service that it is no longer used and is being removed.
/// Docs: <https://developer.android.com/reference/android/app/Service#onDestroy()>
pub fn CustomTabsService::on_destroy(self : CustomTabsService) -> Unit {
  self.as_service().on_destroy()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onConfigurationChanged(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] CustomTabsService::on_configuration_changed(
  self : CustomTabsService,
  new_config : T,
) -> Unit {
  self.as_service().on_configuration_changed(new_config)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onLowMemory()>
pub fn CustomTabsService::on_low_memory(self : CustomTabsService) -> Unit {
  self.as_service().on_low_memory()
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#onTrimMemory(int)>
pub fn CustomTabsService::on_trim_memory(
  self : CustomTabsService,
  level : Int32,
) -> Unit {
  self.as_service().on_trim_memory(level)
}

///|
/// Called when all clients have disconnected from a particular interface published by the service.
/// Docs: <https://developer.android.com/reference/android/app/Service#onUnbind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::on_unbind(
  self : CustomTabsService,
  intent : T,
) -> Bool {
  self.as_service().on_unbind(intent)
}

///|
/// Called when new clients have connected to the service, after it had previously been notified that all had disconnected in its `#onUnbind`.
/// Docs: <https://developer.android.com/reference/android/app/Service#onRebind(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::on_rebind(
  self : CustomTabsService,
  intent : T,
) -> Unit {
  self.as_service().on_rebind(intent)
}

///|
/// This is called if the service is currently running and the user has removed a task that comes from the service's application.
/// Docs: <https://developer.android.com/reference/android/app/Service#onTaskRemoved(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::on_task_removed(
  self : CustomTabsService,
  root_intent : T,
) -> Unit {
  self.as_service().on_task_removed(root_intent)
}

///|
/// Stop the service, if it was previously started.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopSelf()>
pub fn CustomTabsService::stop_self(self : CustomTabsService) -> Unit {
  self.as_service().stop_self()
}

///|
/// Old version of `#stopSelfResult` that doesn't return a result.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopSelf(int)>
pub fn CustomTabsService::stop_self_int(
  self : CustomTabsService,
  start_id : Int32,
) -> Unit {
  self.as_service().stop_self_int(start_id)
}

///|
/// Stop the service if the most recent time it was started was startId.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopSelfResult(int)>
pub fn CustomTabsService::stop_self_result(
  self : CustomTabsService,
  start_id : Int32,
) -> Bool {
  self.as_service().stop_self_result(start_id)
}

///|
/// If your service is started (running through `Context#startService(Intent)`), then also make this service run in the foreground, supplying the ongoing notification to be shown to the
/// Docs: <https://developer.android.com/reference/android/app/Service#startForeground(int,%20android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] CustomTabsService::start_foreground(
  self : CustomTabsService,
  id : Int32,
  notification : T,
) -> Unit {
  self.as_service().start_foreground(id, notification)
}

///|
/// An overloaded version of `#startForeground(int, Notification)` with additional foregroundServiceType parameter.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#startForeground(int,%20android.app.Notification,%20int)>
pub fn[T : @AndroidApp.IsNotification] CustomTabsService::start_foreground_int(
  self : CustomTabsService,
  id : Int32,
  notification : T,
  foreground_service_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_service()
  .start_foreground_int(id, notification, foreground_service_type)
}

///|
/// Legacy version of `#stopForeground(int)`.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopForeground(boolean)>
pub fn CustomTabsService::stop_foreground(
  self : CustomTabsService,
  remove_notification : Bool,
) -> Unit {
  self.as_service().stop_foreground(remove_notification)
}

///|
/// Remove this service from foreground state, allowing it to be killed if more memory is needed.
/// Docs: <https://developer.android.com/reference/android/app/Service#stopForeground(int)>
pub fn CustomTabsService::stop_foreground_int(
  self : CustomTabsService,
  notification_behavior : Int32,
) -> Unit {
  self.as_service().stop_foreground_int(notification_behavior)
}

///|
/// If the service has become a foreground service by calling `#startForeground(int, Notification)` or `#startForeground(int, Notification, int)`, `#getForegroundServiceType()` returns
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#getForegroundServiceType()>
pub fn CustomTabsService::foreground_service_type(
  self : CustomTabsService,
) -> Int32 raise @JniRuntime.JniError {
  self.as_service().foreground_service_type()
}

///|
/// Print the Service's state into the given stream.
/// Docs: <https://developer.android.com/reference/android/app/Service#dump(java.io.FileDescriptor,%20java.io.PrintWriter,%20java.lang.String[])>
pub fn[T0 : @JavaIo.IsFileDescriptor, T1 : @JavaIo.IsPrintWriter] CustomTabsService::dump(
  self : CustomTabsService,
  fd : T0,
  writer : T1,
  args_ : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit {
  self.as_service().dump(fd, writer, args_)
}

///|
/// Docs: <https://developer.android.com/reference/android/app/Service#attachBaseContext(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] CustomTabsService::attach_base_context(
  self : CustomTabsService,
  new_base : T,
) -> Unit {
  self.as_service().attach_base_context(new_base)
}

///|
/// Callback called on timeout for `ServiceInfo#FOREGROUND_SERVICE_TYPE_SHORT_SERVICE`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#onTimeout(int)>
pub fn CustomTabsService::on_timeout(
  self : CustomTabsService,
  start_id : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_service().on_timeout(start_id)
}

///|
/// Callback called when a particular foreground service type has timed out.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/Service#onTimeout(int,%20int)>
pub fn CustomTabsService::on_timeout_int(
  self : CustomTabsService,
  start_id : Int32,
  fgs_type : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_service().on_timeout_int(start_id, fgs_type)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getBaseContext()>
pub fn CustomTabsService::base_context(
  self : CustomTabsService,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().base_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAssets()>
pub fn CustomTabsService::assets(
  self : CustomTabsService,
) -> @AndroidContentRes.AssetManager {
  self.as_context_wrapper().assets()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getResources()>
pub fn CustomTabsService::resources(
  self : CustomTabsService,
) -> @AndroidContentRes.Resources {
  self.as_context_wrapper().resources()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getContentResolver()>
pub fn CustomTabsService::content_resolver(
  self : CustomTabsService,
) -> @AndroidContent.ContentResolver {
  self.as_context_wrapper().content_resolver()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainLooper()>
pub fn CustomTabsService::main_looper(
  self : CustomTabsService,
) -> @AndroidOs.Looper {
  self.as_context_wrapper().main_looper()
}

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getMainExecutor()>
pub fn CustomTabsService::main_executor(
  self : CustomTabsService,
) -> @JavaUtilConcurrent.Executor? raise @JniRuntime.JniError {
  self.as_context_wrapper().main_executor()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getApplicationContext()>
pub fn CustomTabsService::application_context(
  self : CustomTabsService,
) -> @AndroidContent.Context {
  self.as_context_wrapper().application_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setTheme(int)>
pub fn CustomTabsService::set_theme(
  self : CustomTabsService,
  resid : Int32,
) -> Unit {
  self.as_context_wrapper().set_theme(resid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getTheme()>
pub fn CustomTabsService::theme(
  self : CustomTabsService,
) -> @AndroidContentRes.Resources_Theme {
  self.as_context_wrapper().theme()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getClassLoader()>
pub fn CustomTabsService::class_loader(
  self : CustomTabsService,
) -> @JavaLang.ClassLoader {
  self.as_context_wrapper().class_loader()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageName()>
pub fn CustomTabsService::package_name(self : CustomTabsService) -> String {
  self.as_context_wrapper().package_name()
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getOpPackageName()>
pub fn CustomTabsService::op_package_name(
  self : CustomTabsService,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().op_package_name()
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionTag()>
pub fn CustomTabsService::attribution_tag(
  self : CustomTabsService,
) -> String? raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_tag()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getParams()>
pub fn CustomTabsService::params(
  self : CustomTabsService,
) -> @AndroidContent.ContextParams? raise @JniRuntime.JniError {
  self.as_context_wrapper().params()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageResourcePath()>
pub fn CustomTabsService::package_resource_path(
  self : CustomTabsService,
) -> String? {
  self.as_context_wrapper().package_resource_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getPackageCodePath()>
pub fn CustomTabsService::package_code_path(
  self : CustomTabsService,
) -> String? {
  self.as_context_wrapper().package_code_path()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSharedPreferences(java.lang.String,%20int)>
pub fn CustomTabsService::get_shared_preferences(
  self : CustomTabsService,
  name : String,
  mode : Int32,
) -> @AndroidContent.SharedPreferences {
  self.as_context_wrapper().get_shared_preferences(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveSharedPreferencesFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] CustomTabsService::move_shared_preferences_from(
  self : CustomTabsService,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_shared_preferences_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteSharedPreferences(java.lang.String)>
pub fn CustomTabsService::delete_shared_preferences(
  self : CustomTabsService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_shared_preferences(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileInput(java.lang.String)>
pub fn CustomTabsService::open_file_input(
  self : CustomTabsService,
  name : String,
) -> @JavaIo.FileInputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_input(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#openFileOutput(java.lang.String,%20int)>
pub fn CustomTabsService::open_file_output(
  self : CustomTabsService,
  name : String,
  mode : Int32,
) -> @JavaIo.FileOutputStream? raise @JniRuntime.JniError {
  self.as_context_wrapper().open_file_output(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteFile(java.lang.String)>
pub fn CustomTabsService::delete_file(
  self : CustomTabsService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_file(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFileStreamPath(java.lang.String)>
pub fn CustomTabsService::get_file_stream_path(
  self : CustomTabsService,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_file_stream_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#fileList()>
pub fn CustomTabsService::file_list(
  self : CustomTabsService,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().file_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDataDir()>
pub fn CustomTabsService::data_dir(self : CustomTabsService) -> @JavaIo.File? {
  self.as_context_wrapper().data_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getFilesDir()>
pub fn CustomTabsService::files_dir(self : CustomTabsService) -> @JavaIo.File {
  self.as_context_wrapper().files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getNoBackupFilesDir()>
pub fn CustomTabsService::no_backup_files_dir(
  self : CustomTabsService,
) -> @JavaIo.File? {
  self.as_context_wrapper().no_backup_files_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDir(java.lang.String)>
pub fn CustomTabsService::get_external_files_dir(
  self : CustomTabsService,
  type_ : String?,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_external_files_dir(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalFilesDirs(java.lang.String)>
pub fn CustomTabsService::get_external_files_dirs(
  self : CustomTabsService,
  type_ : String,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().get_external_files_dirs(type_)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDir()>
pub fn CustomTabsService::obb_dir(self : CustomTabsService) -> @JavaIo.File? {
  self.as_context_wrapper().obb_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getObbDirs()>
pub fn CustomTabsService::obb_dirs(
  self : CustomTabsService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().obb_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCacheDir()>
pub fn CustomTabsService::cache_dir(self : CustomTabsService) -> @JavaIo.File {
  self.as_context_wrapper().cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getCodeCacheDir()>
pub fn CustomTabsService::code_cache_dir(
  self : CustomTabsService,
) -> @JavaIo.File? {
  self.as_context_wrapper().code_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDir()>
pub fn CustomTabsService::external_cache_dir(
  self : CustomTabsService,
) -> @JavaIo.File? {
  self.as_context_wrapper().external_cache_dir()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalCacheDirs()>
pub fn CustomTabsService::external_cache_dirs(
  self : CustomTabsService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_cache_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getExternalMediaDirs()>
pub fn CustomTabsService::external_media_dirs(
  self : CustomTabsService,
) -> @JniRuntime.JObjectArray[@JavaIo.File]? {
  self.as_context_wrapper().external_media_dirs()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDir(java.lang.String,%20int)>
pub fn CustomTabsService::get_dir(
  self : CustomTabsService,
  name : String,
  mode : Int32,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_dir(name, mode)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#moveDatabaseFrom(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] CustomTabsService::move_database_from(
  self : CustomTabsService,
  source_context : T,
  name : String,
) -> Bool {
  self.as_context_wrapper().move_database_from(source_context, name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#deleteDatabase(java.lang.String)>
pub fn CustomTabsService::delete_database(
  self : CustomTabsService,
  name : String,
) -> Bool {
  self.as_context_wrapper().delete_database(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDatabasePath(java.lang.String)>
pub fn CustomTabsService::get_database_path(
  self : CustomTabsService,
  name : String,
) -> @JavaIo.File? {
  self.as_context_wrapper().get_database_path(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#databaseList()>
pub fn CustomTabsService::database_list(
  self : CustomTabsService,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  self.as_context_wrapper().database_list()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaper()>
pub fn CustomTabsService::wallpaper(
  self : CustomTabsService,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#peekWallpaper()>
pub fn CustomTabsService::peek_wallpaper(
  self : CustomTabsService,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context_wrapper().peek_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumWidth()>
pub fn CustomTabsService::wallpaper_desired_minimum_width(
  self : CustomTabsService,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_width()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getWallpaperDesiredMinimumHeight()>
pub fn CustomTabsService::wallpaper_desired_minimum_height(
  self : CustomTabsService,
) -> Int32 {
  self.as_context_wrapper().wallpaper_desired_minimum_height()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] CustomTabsService::set_wallpaper(
  self : CustomTabsService,
  bitmap : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper(bitmap)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#setWallpaper(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] CustomTabsService::set_wallpaper_input_stream(
  self : CustomTabsService,
  data : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().set_wallpaper_input_stream(data)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#clearWallpaper()>
pub fn CustomTabsService::clear_wallpaper(
  self : CustomTabsService,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().clear_wallpaper()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::start_activity(
  self : CustomTabsService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().start_activity(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivity(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] CustomTabsService::start_activity_bundle(
  self : CustomTabsService,
  intent : T0,
  options : T1?,
) -> Unit {
  self.as_context_wrapper().start_activity_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[])>
pub fn CustomTabsService::start_activities(
  self : CustomTabsService,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
) -> Unit {
  self.as_context_wrapper().start_activities(intents)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startActivities(android.content.Intent[],%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsService::start_activities_bundle(
  self : CustomTabsService,
  intents : @JniRuntime.JObjectArray[@AndroidContent.Intent],
  options : T?,
) -> Unit {
  self.as_context_wrapper().start_activities_bundle(intents, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int)>
pub fn[T0 : @AndroidContent.IsIntentSender, T1 : @AndroidContent.IsIntent] CustomTabsService::start_intent_sender(
  self : CustomTabsService,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .start_intent_sender(
    intent, fill_in_intent, flags_mask, flags_values, extra_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startIntentSender(android.content.IntentSender,%20android.content.Intent,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntentSender,
  T1 : @AndroidContent.IsIntent,
  T5 : @AndroidOs.IsBundle,
] CustomTabsService::start_intent_sender_bundle(
  self : CustomTabsService,
  intent : T0,
  fill_in_intent : T1?,
  flags_mask : Int32,
  flags_values : Int32,
  extra_flags : Int32,
  options : T5?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .start_intent_sender_bundle(
    intent, fill_in_intent, flags_mask, flags_values, extra_flags, options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::send_broadcast(
  self : CustomTabsService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::send_broadcast_string(
  self : CustomTabsService,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_broadcast_string(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] CustomTabsService::send_broadcast_string_bundle(
  self : CustomTabsService,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_broadcast_string_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::send_ordered_broadcast(
  self : CustomTabsService,
  intent : T,
  receiver_permission : String?,
) -> Unit {
  self.as_context_wrapper().send_ordered_broadcast(intent, receiver_permission)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T2 : @AndroidOs.IsBundle] CustomTabsService::send_ordered_broadcast_bundle(
  self : CustomTabsService,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle(intent, receiver_permission, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] CustomTabsService::send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
  self : CustomTabsService,
  intent : T0,
  receiver_permission : String?,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, result_receiver, scheduler, initial_code, initial_data,
    initial_extras,
  )
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20android.os.Bundle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @AndroidOs.IsBundle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] CustomTabsService::send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
  self : CustomTabsService,
  intent : T0,
  receiver_permission : String?,
  options : T2?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_bundle_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, options, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] CustomTabsService::send_broadcast_as_user(
  self : CustomTabsService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] CustomTabsService::send_broadcast_as_user_string(
  self : CustomTabsService,
  intent : T0,
  user : T1,
  receiver_permission : String,
) -> Unit {
  self
  .as_context_wrapper()
  .send_broadcast_as_user_string(intent, user, receiver_permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] CustomTabsService::send_ordered_broadcast_as_user(
  self : CustomTabsService,
  intent : T0,
  user : T1,
  receiver_permission : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_as_user(
    intent, user, receiver_permission, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @AndroidContent.IsBroadcastReceiver,
  T4 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
] CustomTabsService::send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
  self : CustomTabsService,
  intent : T0,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T3?,
  scheduler : T4?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T7?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_string_broadcast_receiver_handler_int_string_bundle(
    intent, receiver_permission, receiver_app_op, result_receiver, scheduler, initial_code,
    initial_data, initial_extras,
  )
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendOrderedBroadcast(android.content.Intent,%20int,%20java.lang.String,%20java.lang.String,%20android.content.BroadcastReceiver,%20android.os.Handler,%20java.lang.String,%20android.os.Bundle,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T4 : @AndroidContent.IsBroadcastReceiver,
  T5 : @AndroidOs.IsHandler,
  T7 : @AndroidOs.IsBundle,
  T8 : @AndroidOs.IsBundle,
] CustomTabsService::send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
  self : CustomTabsService,
  intent : T0,
  initial_code : Int32,
  receiver_permission : String?,
  receiver_app_op : String?,
  result_receiver : T4?,
  scheduler : T5?,
  initial_data : String?,
  initial_extras : T7?,
  options : T8?,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .send_ordered_broadcast_int_string_string_broadcast_receiver_handler_string_bundle_bundle(
    intent, initial_code, receiver_permission, receiver_app_op, result_receiver,
    scheduler, initial_data, initial_extras, options,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::send_sticky_broadcast(
  self : CustomTabsService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast(intent)
}

///|
/// Perform a `#sendBroadcast(Intent)` that is "sticky," meaning the Intent you are sending stays around after the broadcast is complete, so that others can quickly retrieve that data through
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcast(android.content.Intent,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsBundle] CustomTabsService::send_sticky_broadcast_bundle(
  self : CustomTabsService,
  intent : T0,
  options : T1?,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().send_sticky_broadcast_bundle(intent, options)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcast(android.content.Intent,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsBroadcastReceiver,
  T2 : @AndroidOs.IsHandler,
  T5 : @AndroidOs.IsBundle,
] CustomTabsService::send_sticky_ordered_broadcast(
  self : CustomTabsService,
  intent : T0,
  result_receiver : T1?,
  scheduler : T2?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T5?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast(
    intent, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcast(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::remove_sticky_broadcast(
  self : CustomTabsService,
  intent : T,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast(intent)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] CustomTabsService::send_sticky_broadcast_as_user(
  self : CustomTabsService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().send_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#sendStickyOrderedBroadcastAsUser(android.content.Intent,%20android.os.UserHandle,%20android.content.BroadcastReceiver,%20android.os.Handler,%20int,%20java.lang.String,%20android.os.Bundle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidOs.IsUserHandle,
  T2 : @AndroidContent.IsBroadcastReceiver,
  T3 : @AndroidOs.IsHandler,
  T6 : @AndroidOs.IsBundle,
] CustomTabsService::send_sticky_ordered_broadcast_as_user(
  self : CustomTabsService,
  intent : T0,
  user : T1,
  result_receiver : T2?,
  scheduler : T3?,
  initial_code : Int32,
  initial_data : String?,
  initial_extras : T6?,
) -> Unit {
  self
  .as_context_wrapper()
  .send_sticky_ordered_broadcast_as_user(
    intent, user, result_receiver, scheduler, initial_code, initial_data, initial_extras,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#removeStickyBroadcastAsUser(android.content.Intent,%20android.os.UserHandle)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidOs.IsUserHandle] CustomTabsService::remove_sticky_broadcast_as_user(
  self : CustomTabsService,
  intent : T0,
  user : T1,
) -> Unit {
  self.as_context_wrapper().remove_sticky_broadcast_as_user(intent, user)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] CustomTabsService::register_receiver(
  self : CustomTabsService,
  receiver : T0?,
  filter : T1,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver(receiver, filter)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
] CustomTabsService::register_receiver_int(
  self : CustomTabsService,
  receiver : T0?,
  filter : T1,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self.as_context_wrapper().register_receiver_int(receiver, filter, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] CustomTabsService::register_receiver_string_handler(
  self : CustomTabsService,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler(
    receiver, filter, broadcast_permission, scheduler,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerReceiver(android.content.BroadcastReceiver,%20android.content.IntentFilter,%20java.lang.String,%20android.os.Handler,%20int)>
pub fn[
  T0 : @AndroidContent.IsBroadcastReceiver,
  T1 : @AndroidContent.IsIntentFilter,
  T3 : @AndroidOs.IsHandler,
] CustomTabsService::register_receiver_string_handler_int(
  self : CustomTabsService,
  receiver : T0?,
  filter : T1,
  broadcast_permission : String?,
  scheduler : T3?,
  flags : Int32,
) -> @AndroidContent.Intent? {
  self
  .as_context_wrapper()
  .register_receiver_string_handler_int(
    receiver, filter, broadcast_permission, scheduler, flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterReceiver(android.content.BroadcastReceiver)>
pub fn[T : @AndroidContent.IsBroadcastReceiver] CustomTabsService::unregister_receiver(
  self : CustomTabsService,
  receiver : T,
) -> Unit {
  self.as_context_wrapper().unregister_receiver(receiver)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::start_service(
  self : CustomTabsService,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startForegroundService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::start_foreground_service(
  self : CustomTabsService,
  service : T,
) -> @AndroidContent.ComponentName? {
  self.as_context_wrapper().start_foreground_service(service)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#stopService(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::stop_service(
  self : CustomTabsService,
  name : T,
) -> Bool {
  self.as_context_wrapper().stop_service(name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20int)>
pub fn[T0 : @AndroidContent.IsIntent, T1 : @AndroidContent.IsServiceConnection] CustomTabsService::bind_service(
  self : CustomTabsService,
  service : T0,
  conn : T1,
  flags : Int32,
) -> Bool {
  self.as_context_wrapper().bind_service(service, conn, flags)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
] CustomTabsService::bind_service_bind_service_flags(
  self : CustomTabsService,
  service : T0,
  conn : T1,
  flags : T2,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags(service, conn, flags)
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20int,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] CustomTabsService::bind_service_int_executor_service_connection(
  self : CustomTabsService,
  service : T0,
  flags : Int32,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_int_executor_service_connection(service, flags, executor, conn)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @AndroidContent.IsServiceConnection,
] CustomTabsService::bind_service_bind_service_flags_executor_service_connection(
  self : CustomTabsService,
  service : T0,
  flags : T1,
  executor : T2,
  conn : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_bind_service_flags_executor_service_connection(
    service, flags, executor, conn,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindIsolatedService(android.content.Intent,%20int,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] CustomTabsService::bind_isolated_service(
  self : CustomTabsService,
  service : T0,
  flags : Int32,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_isolated_service(service, flags, instance_name, executor, conn)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20int,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T3 : @AndroidOs.IsUserHandle,
] CustomTabsService::bind_service_as_user(
  self : CustomTabsService,
  service : T0,
  conn : T1,
  flags : Int32,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().bind_service_as_user(service, conn, flags, user)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#bindServiceAsUser(android.content.Intent,%20android.content.ServiceConnection,%20android.content.Context.BindServiceFlags,%20android.os.UserHandle)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsServiceConnection,
  T2 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @AndroidOs.IsUserHandle,
] CustomTabsService::bind_service_as_user_bind_service_flags_user_handle(
  self : CustomTabsService,
  service : T0,
  conn : T1,
  flags : T2,
  user : T3,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .bind_service_as_user_bind_service_flags_user_handle(
    service, conn, flags, user,
  )
}

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#updateServiceGroup(android.content.ServiceConnection,%20int,%20int)>
pub fn[T : @AndroidContent.IsServiceConnection] CustomTabsService::update_service_group(
  self : CustomTabsService,
  conn : T,
  group : Int32,
  importance : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().update_service_group(conn, group, importance)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unbindService(android.content.ServiceConnection)>
pub fn[T : @AndroidContent.IsServiceConnection] CustomTabsService::unbind_service(
  self : CustomTabsService,
  conn : T,
) -> Unit {
  self.as_context_wrapper().unbind_service(conn)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#startInstrumentation(android.content.ComponentName,%20java.lang.String,%20android.os.Bundle)>
pub fn[T0 : @AndroidContent.IsComponentName, T2 : @AndroidOs.IsBundle] CustomTabsService::start_instrumentation(
  self : CustomTabsService,
  class_name : T0,
  profile_file : String?,
  arguments : T2?,
) -> Bool {
  self
  .as_context_wrapper()
  .start_instrumentation(class_name, profile_file, arguments)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemService(java.lang.String)>
pub fn CustomTabsService::get_system_service(
  self : CustomTabsService,
  name : String,
) -> @JavaLang.Object? {
  self.as_context_wrapper().get_system_service(name)
}

///|
/// signature: (Ljava/lang/Class<*>;)Ljava/lang/String;
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getSystemServiceName(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] CustomTabsService::get_system_service_name(
  self : CustomTabsService,
  service_class : T,
) -> String? {
  self.as_context_wrapper().get_system_service_name(service_class)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkPermission(java.lang.String,%20int,%20int)>
pub fn CustomTabsService::check_permission(
  self : CustomTabsService,
  permission : String,
  pid : Int32,
  uid : Int32,
) -> Int32 {
  self.as_context_wrapper().check_permission(permission, pid, uid)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingPermission(java.lang.String)>
pub fn CustomTabsService::check_calling_permission(
  self : CustomTabsService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfPermission(java.lang.String)>
pub fn CustomTabsService::check_calling_or_self_permission(
  self : CustomTabsService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_calling_or_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkSelfPermission(java.lang.String)>
pub fn CustomTabsService::check_self_permission(
  self : CustomTabsService,
  permission : String,
) -> Int32 {
  self.as_context_wrapper().check_self_permission(permission)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforcePermission(java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn CustomTabsService::enforce_permission(
  self : CustomTabsService,
  permission : String,
  pid : Int32,
  uid : Int32,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_permission(permission, pid, uid, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingPermission(java.lang.String,%20java.lang.String)>
pub fn CustomTabsService::enforce_calling_permission(
  self : CustomTabsService,
  permission : String,
  message : String?,
) -> Unit {
  self.as_context_wrapper().enforce_calling_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfPermission(java.lang.String,%20java.lang.String)>
pub fn CustomTabsService::enforce_calling_or_self_permission(
  self : CustomTabsService,
  permission : String,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_permission(permission, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#grantUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] CustomTabsService::grant_uri_permission(
  self : CustomTabsService,
  to_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().grant_uri_permission(to_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] CustomTabsService::revoke_uri_permission(
  self : CustomTabsService,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self.as_context_wrapper().revoke_uri_permission(uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeUriPermission(java.lang.String,%20android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] CustomTabsService::revoke_uri_permission_string_uri_int(
  self : CustomTabsService,
  target_package : String,
  uri : T,
  mode_flags : Int32,
) -> Unit {
  self
  .as_context_wrapper()
  .revoke_uri_permission_string_uri_int(target_package, uri, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] CustomTabsService::check_uri_permission(
  self : CustomTabsService,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_uri_permission(uri, pid, uid, mode_flags)
}

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkContentUriPermissionFull(android.net.Uri,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] CustomTabsService::check_content_uri_permission_full(
  self : CustomTabsService,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_content_uri_permission_full(uri, pid, uid, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;III)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermissions(java.util.List,%20int,%20int,%20int)>
pub fn[T : @JavaUtil.IsList] CustomTabsService::check_uri_permissions(
  self : CustomTabsService,
  uris : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_uri_permissions(uris, pid, uid, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] CustomTabsService::check_calling_uri_permission(
  self : CustomTabsService,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self.as_context_wrapper().check_calling_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] CustomTabsService::check_calling_uri_permissions(
  self : CustomTabsService,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self.as_context_wrapper().check_calling_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermission(android.net.Uri,%20int)>
pub fn[T : @AndroidNet.IsUri] CustomTabsService::check_calling_or_self_uri_permission(
  self : CustomTabsService,
  uri : T,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permission(uri, mode_flags)
}

///|
/// signature: (Ljava/util/List<Landroid/net/Uri;>;I)[I
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkCallingOrSelfUriPermissions(java.util.List,%20int)>
pub fn[T : @JavaUtil.IsList] CustomTabsService::check_calling_or_self_uri_permissions(
  self : CustomTabsService,
  uris : T,
  mode_flags : Int32,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .check_calling_or_self_uri_permissions(uris, mode_flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#checkUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int)>
pub fn[T : @AndroidNet.IsUri] CustomTabsService::check_uri_permission_string_string_int_int_int(
  self : CustomTabsService,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
) -> Int32 {
  self
  .as_context_wrapper()
  .check_uri_permission_string_string_int_int_int(
    uri, read_permission, write_permission, pid, uid, mode_flags,
  )
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] CustomTabsService::enforce_uri_permission(
  self : CustomTabsService,
  uri : T,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission(uri, pid, uid, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] CustomTabsService::enforce_calling_uri_permission(
  self : CustomTabsService,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceCallingOrSelfUriPermission(android.net.Uri,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] CustomTabsService::enforce_calling_or_self_uri_permission(
  self : CustomTabsService,
  uri : T,
  mode_flags : Int32,
  message : String,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_calling_or_self_uri_permission(uri, mode_flags, message)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#enforceUriPermission(android.net.Uri,%20java.lang.String,%20java.lang.String,%20int,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidNet.IsUri] CustomTabsService::enforce_uri_permission_string_string_int_int_int_string(
  self : CustomTabsService,
  uri : T?,
  read_permission : String?,
  write_permission : String?,
  pid : Int32,
  uid : Int32,
  mode_flags : Int32,
  message : String?,
) -> Unit {
  self
  .as_context_wrapper()
  .enforce_uri_permission_string_string_int_int_int_string(
    uri, read_permission, write_permission, pid, uid, mode_flags, message,
  )
}

///|
/// signature: (Ljava/util/Collection<Ljava/lang/String;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#revokeSelfPermissionsOnKill(java.util.Collection)>
pub fn[T : @JavaUtil.IsCollection] CustomTabsService::revoke_self_permissions_on_kill(
  self : CustomTabsService,
  permissions : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().revoke_self_permissions_on_kill(permissions)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createPackageContext(java.lang.String,%20int)>
pub fn CustomTabsService::create_package_context(
  self : CustomTabsService,
  package_name : String,
  flags : Int32,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_package_context(package_name, flags)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContextForSplit(java.lang.String)>
pub fn CustomTabsService::create_context_for_split(
  self : CustomTabsService,
  split_name : String,
) -> @AndroidContent.Context? raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context_for_split(split_name)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createConfigurationContext(android.content.res.Configuration)>
pub fn[T : @AndroidContentRes.IsConfiguration] CustomTabsService::create_configuration_context(
  self : CustomTabsService,
  override_configuration : T,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_configuration_context(override_configuration)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceContext(int)>
pub fn CustomTabsService::create_device_context(
  self : CustomTabsService,
  device_id : Int32,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_device_context(device_id)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createWindowContext(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsService::create_window_context(
  self : CustomTabsService,
  type_ : Int32,
  options : T?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_window_context(type_, options)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createContext(android.content.ContextParams)>
pub fn[T : @AndroidContent.IsContextParams] CustomTabsService::create_context(
  self : CustomTabsService,
  context_params : T,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_context(context_params)
}

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createAttributionContext(java.lang.String)>
pub fn CustomTabsService::create_attribution_context(
  self : CustomTabsService,
  attribution_tag : String?,
) -> @AndroidContent.Context raise @JniRuntime.JniError {
  self.as_context_wrapper().create_attribution_context(attribution_tag)
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getAttributionSource()>
pub fn CustomTabsService::attribution_source(
  self : CustomTabsService,
) -> @AndroidContent.AttributionSource raise @JniRuntime.JniError {
  self.as_context_wrapper().attribution_source()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isRestricted()>
pub fn CustomTabsService::is_restricted(self : CustomTabsService) -> Bool {
  self.as_context_wrapper().is_restricted()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#getDeviceId()>
pub fn CustomTabsService::device_id(
  self : CustomTabsService,
) -> Int32 raise @JniRuntime.JniError {
  self.as_context_wrapper().device_id()
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerDeviceIdChangeListener(java.util.concurrent.Executor,%20java.util.function.IntConsumer)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : @JavaUtilFunction.IsIntConsumer,
] CustomTabsService::register_device_id_change_listener(
  self : CustomTabsService,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context_wrapper()
  .register_device_id_change_listener(executor, listener)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterDeviceIdChangeListener(java.util.function.IntConsumer)>
pub fn[T : @JavaUtilFunction.IsIntConsumer] CustomTabsService::unregister_device_id_change_listener(
  self : CustomTabsService,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_context_wrapper().unregister_device_id_change_listener(listener)
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#createDeviceProtectedStorageContext()>
pub fn CustomTabsService::create_device_protected_storage_context(
  self : CustomTabsService,
) -> @AndroidContent.Context? {
  self.as_context_wrapper().create_device_protected_storage_context()
}

///|
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isDeviceProtectedStorage()>
pub fn CustomTabsService::is_device_protected_storage(
  self : CustomTabsService,
) -> Bool {
  self.as_context_wrapper().is_device_protected_storage()
}

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#isUiContext()>
pub fn CustomTabsService::is_ui_context(
  self : CustomTabsService,
) -> Bool raise @JniRuntime.JniError {
  self.as_context_wrapper().is_ui_context()
}

///|
/// Add a new `ComponentCallbacks` to the base application of the Context, which will be called at the same times as the ComponentCallbacks methods of activities and other components are
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#registerComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] CustomTabsService::register_component_callbacks(
  self : CustomTabsService,
  callback : T,
) -> Unit {
  self.as_context_wrapper().register_component_callbacks(callback)
}

///|
/// Remove a `ComponentCallbacks` object that was previously registered with `#registerComponentCallbacks(ComponentCallbacks)`.
/// Docs: <https://developer.android.com/reference/android/content/ContextWrapper#unregisterComponentCallbacks(android.content.ComponentCallbacks)>
pub fn[T : @AndroidContent.IsComponentCallbacks] CustomTabsService::unregister_component_callbacks(
  self : CustomTabsService,
  callback : T,
) -> Unit {
  self.as_context_wrapper().unregister_component_callbacks(callback)
}

///|
/// Return a localized, styled CharSequence from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getText(int)>
pub fn CustomTabsService::get_text(
  self : CustomTabsService,
  res_id : Int32,
) -> @JavaLang.CharSequence {
  self.as_context().get_text(res_id)
}

///|
/// Returns a localized string from the application's package's default string table.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int)>
pub fn CustomTabsService::get_string(
  self : CustomTabsService,
  res_id : Int32,
) -> String {
  self.as_context().get_string(res_id)
}

///|
/// Returns a localized formatted string from the application's package's default string table, substituting the format arguments as defined in `java.util.Formatter` and `java.lang.String#format`.
/// Docs: <https://developer.android.com/reference/android/content/Context#getString(int,%20java.lang.Object[])>
pub fn CustomTabsService::get_string_array_object(
  self : CustomTabsService,
  res_id : Int32,
  format_args : @JniRuntime.JObjectArray[@JavaLang.Object],
) -> String {
  self.as_context().get_string_array_object(res_id, format_args)
}

///|
/// Returns a color associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColor(int)>
pub fn CustomTabsService::get_color(
  self : CustomTabsService,
  id : Int32,
) -> Int32 {
  self.as_context().get_color(id)
}

///|
/// Returns a drawable object associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getDrawable(int)>
pub fn CustomTabsService::get_drawable(
  self : CustomTabsService,
  id : Int32,
) -> @AndroidGraphicsDrawable.Drawable? {
  self.as_context().get_drawable(id)
}

///|
/// Returns a color state list associated with a particular resource ID and styled for the current theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#getColorStateList(int)>
pub fn CustomTabsService::get_color_state_list(
  self : CustomTabsService,
  id : Int32,
) -> @AndroidContentRes.ColorStateList {
  self.as_context().get_color_state_list(id)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int[])>
pub fn CustomTabsService::obtain_styled_attributes(
  self : CustomTabsService,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes(attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(int,%20int[])>
pub fn CustomTabsService::obtain_styled_attributes_int_array_int(
  self : CustomTabsService,
  resid : Int32,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_int_array_int(resid, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[])>
pub fn[T : @AndroidUtil.IsAttributeSet] CustomTabsService::obtain_styled_attributes_attribute_set_array_int(
  self : CustomTabsService,
  set : T?,
  attrs : @JniRuntime.JIntArray,
) -> @AndroidContentRes.TypedArray {
  self.as_context().obtain_styled_attributes_attribute_set_array_int(set, attrs)
}

///|
/// Retrieve styled attribute information in this Context's theme.
/// Docs: <https://developer.android.com/reference/android/content/Context#obtainStyledAttributes(android.util.AttributeSet,%20int[],%20int,%20int)>
pub fn[T : @AndroidUtil.IsAttributeSet] CustomTabsService::obtain_styled_attributes_attribute_set_array_int_int_int(
  self : CustomTabsService,
  set : T?,
  attrs : @JniRuntime.JIntArray,
  def_style_attr : Int32,
  def_style_res : Int32,
) -> @AndroidContentRes.TypedArray {
  self
  .as_context()
  .obtain_styled_attributes_attribute_set_array_int_int_int(
    set, attrs, def_style_attr, def_style_res,
  )
}

///|
/// Broadcast the given intent to all interested BroadcastReceivers, allowing an array of required permissions to be enforced.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#sendBroadcastWithMultiplePermissions(android.content.Intent,%20java.lang.String[])>
pub fn[T : @AndroidContent.IsIntent] CustomTabsService::send_broadcast_with_multiple_permissions(
  self : CustomTabsService,
  intent : T,
  receiver_permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Unit raise @JniRuntime.JniError {
  self
  .as_context()
  .send_broadcast_with_multiple_permissions(intent, receiver_permissions)
}

///|
/// See `#bindIsolatedService(Intent, int, String, Executor,ServiceConnection)` Call `BindServiceFlags#of(long)` to obtain a BindServiceFlags object.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#bindIsolatedService(android.content.Intent,%20android.content.Context.BindServiceFlags,%20java.lang.String,%20java.util.concurrent.Executor,%20android.content.ServiceConnection)>
pub fn[
  T0 : @AndroidContent.IsIntent,
  T1 : @AndroidContent.IsContext_BindServiceFlags,
  T3 : @JavaUtilConcurrent.IsExecutor,
  T4 : @AndroidContent.IsServiceConnection,
] CustomTabsService::bind_isolated_service_bind_service_flags_string_executor_service_connection(
  self : CustomTabsService,
  service : T0,
  flags : T1,
  instance_name : String,
  executor : T3,
  conn : T4,
) -> Bool raise @JniRuntime.JniError {
  self
  .as_context()
  .bind_isolated_service_bind_service_flags_string_executor_service_connection(
    service, flags, instance_name, executor, conn,
  )
}

///|
/// Return the handle to a system-level service by class.
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;)TT;
/// Docs: <https://developer.android.com/reference/android/content/Context#getSystemService(java.lang.Class)>
pub fn[T : @JniRuntime.JavaObject] CustomTabsService::get_system_service_class(
  self : CustomTabsService,
  service_class : @JavaLang.Class[T],
) -> T? {
  self.as_context().get_system_service_class(service_class)
}

///|
/// Triggers the asynchronous revocation of a runtime permission.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/Context#revokeSelfPermissionOnKill(java.lang.String)>
pub fn CustomTabsService::revoke_self_permission_on_kill(
  self : CustomTabsService,
  perm_name : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_context().revoke_self_permission_on_kill(perm_name)
}
