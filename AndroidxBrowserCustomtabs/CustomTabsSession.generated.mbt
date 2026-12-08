///|
/// A class to be used for Custom Tabs related communication.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession>
/// java: androidx.browser.customtabs.CustomTabsSession
pub struct CustomTabsSession(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsSession with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsSession with fn from_jobject(obj) {
  CustomTabsSession(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsSession with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsSession")
}

///|
pub impl Eq for CustomTabsSession with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsSession with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsSession with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsSession with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsSession with Eq::{equal, not_equal}

///|
pub extend CustomTabsSession with Hash::{hash_combine, hash}

///|
pub extend CustomTabsSession with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsSession with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsSession",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsSession with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsSession {
  fn as_custom_tabs_session(Self) -> CustomTabsSession
}

///|
pub impl IsCustomTabsSession for CustomTabsSession with fn as_custom_tabs_session(
  self,
) {
  self
}

///|
pub extend CustomTabsSession with IsCustomTabsSession::{as_custom_tabs_session}

///|
pub impl @JavaLang.IsObject for CustomTabsSession with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsSession with @JavaLang.IsObject::{as_object}

///|
let m_custom_tabs_session__create_mock_session_for_testing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"createMockSessionForTesting",
  b"(Landroid/content/ComponentName;)Landroidx/browser/customtabs/CustomTabsSession;",
  true,
)

///|
/// Provides browsers a way to generate a mock `CustomTabsSession` for testing purposes.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#createMockSessionForTesting(android.content.ComponentName)>
pub fn[T : @AndroidContent.IsComponentName] CustomTabsSession::create_mock_session_for_testing(
  component_name : T,
) -> CustomTabsSession {
  let value = m_custom_tabs_session__create_mock_session_for_testing.invoke_static_obj_obj(
    component_name.as_component_name().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      CustomTabsSession::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CustomTabsSession::from_jobject(obj)
  }
}

///|
let m_custom_tabs_session__is_engagement_signals_api_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"isEngagementSignalsApiAvailable",
  b"(Landroid/os/Bundle;)Z", false,
)

///|
/// Returns whether the Engagement Signals API is available.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#isEngagementSignalsApiAvailable(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsSession::is_engagement_signals_api_available(
  self : CustomTabsSession,
  extras : T,
) -> Bool raise @JniRuntime.JniError {
  let value = m_custom_tabs_session__is_engagement_signals_api_available.invoke_bool_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_custom_tabs_session__may_launch_url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"mayLaunchUrl", b"(Landroid/net/Uri;Landroid/os/Bundle;Ljava/util/List;)Z",
  false,
)

///|
/// Tells the browser of a likely future navigation to a URL.
/// signature: (Landroid/net/Uri;Landroid/os/Bundle;Ljava/util/List<Landroid/os/Bundle;>;)Z
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#mayLaunchUrl(android.net.Uri,%20android.os.Bundle,%20java.util.List)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle, T2 : @JavaUtil.IsList] CustomTabsSession::may_launch_url(
  self : CustomTabsSession,
  url : T0?,
  extras : T1?,
  other_likely_bundles : T2?,
) -> Bool {
  let args = m_custom_tabs_session__may_launch_url.borrow_args(3)
  let held0 = match url {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match other_likely_bundles {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_list().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_custom_tabs_session__may_launch_url.invoke_bool(self.0, args)
  m_custom_tabs_session__may_launch_url.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_custom_tabs_session__post_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"postMessage", b"(Ljava/lang/String;Landroid/os/Bundle;)I",
  false,
)

///|
/// Sends a postMessage request using the origin communicated via `CustomTabsService#requestPostMessageChannel(` CustomTabsSessionToken, Uri)}.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#postMessage(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsSession::post_message(
  self : CustomTabsSession,
  message : String,
  extras : T?,
) -> Int32 {
  let args = m_custom_tabs_session__post_message.borrow_args(2)
  args.set_string(0, message)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_custom_tabs_session__post_message.invoke_i32(self.0, args)
  args.drop_locals()
  m_custom_tabs_session__post_message.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_custom_tabs_session__prefetch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"prefetch", b"(Landroid/net/Uri;Landroidx/browser/customtabs/PrefetchOptions;)V",
  false,
)

///|
/// Request the browser to start navigational prefetch to the page that will be used for future navigations.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#prefetch(android.net.Uri,%20androidx.browser.customtabs.PrefetchOptions)>
pub fn[T0 : @AndroidNet.IsUri, T1 : IsPrefetchOptions] CustomTabsSession::prefetch(
  self : CustomTabsSession,
  url : T0,
  options : T1,
) -> Unit {
  m_custom_tabs_session__prefetch.invoke_void_obj_obj(
    self.0,
    url.as_uri().as_jobject(),
    options.as_prefetch_options().as_jobject(),
  )
}

///|
let m_custom_tabs_session__prefetch_list_prefetch_options : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"prefetch", b"(Ljava/util/List;Landroidx/browser/customtabs/PrefetchOptions;)V",
  false,
)

///|
/// Request the browser to start navigational prefetch to the pages that will be used for future navigations.
/// signature: (Ljava/util/List<Landroid/net/Uri;>;Landroidx/browser/customtabs/PrefetchOptions;)V
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#prefetch(java.util.List,%20androidx.browser.customtabs.PrefetchOptions)>
pub fn[T0 : @JavaUtil.IsList, T1 : IsPrefetchOptions] CustomTabsSession::prefetch_list_prefetch_options(
  self : CustomTabsSession,
  urls : T0,
  options : T1,
) -> Unit {
  m_custom_tabs_session__prefetch_list_prefetch_options.invoke_void_obj_obj(
    self.0,
    urls.as_list().as_jobject(),
    options.as_prefetch_options().as_jobject(),
  )
}

///|
let m_custom_tabs_session__receive_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"receiveFile", b"(Landroid/net/Uri;ILandroid/os/Bundle;)Z",
  false,
)

///|
/// Passes an URI of a file, e.g.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#receiveFile(android.net.Uri,%20int,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T2 : @AndroidOs.IsBundle] CustomTabsSession::receive_file(
  self : CustomTabsSession,
  uri : T0,
  purpose : Int32,
  extras : T2?,
) -> Bool {
  let args = m_custom_tabs_session__receive_file.borrow_args(3)
  let held0 = uri.as_uri().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, purpose)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_custom_tabs_session__receive_file.invoke_bool(self.0, args)
  m_custom_tabs_session__receive_file.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_custom_tabs_session__request_post_message_channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"requestPostMessageChannel",
  b"(Landroid/net/Uri;)Z", false,
)

///|
/// Sends a request to create a two way postMessage channel between the client and the browser.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#requestPostMessageChannel(android.net.Uri)>
pub fn[T : @AndroidNet.IsUri] CustomTabsSession::request_post_message_channel(
  self : CustomTabsSession,
  post_message_origin : T,
) -> Bool {
  let value = m_custom_tabs_session__request_post_message_channel.invoke_bool_obj(
    self.0,
    post_message_origin.as_uri().as_jobject(),
  )
  value
}

///|
let m_custom_tabs_session__request_post_message_channel_uri_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"requestPostMessageChannel",
  b"(Landroid/net/Uri;Landroid/net/Uri;Landroid/os/Bundle;)Z", false,
)

///|
/// Sends a request to create a two way postMessage channel between the client and the browser with specifying the target origin to communicate with.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#requestPostMessageChannel(android.net.Uri,%20android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidNet.IsUri, T2 : @AndroidOs.IsBundle] CustomTabsSession::request_post_message_channel_uri_bundle(
  self : CustomTabsSession,
  post_message_origin : T0,
  post_message_target_origin : T1?,
  extras : T2,
) -> Bool {
  let args = m_custom_tabs_session__request_post_message_channel_uri_bundle.borrow_args(
    3,
  )
  let held0 = post_message_origin.as_uri().as_jobject()
  args.set_obj(0, held0)
  let held1 = match post_message_target_origin {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_uri().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = extras.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let value = m_custom_tabs_session__request_post_message_channel_uri_bundle.invoke_bool(
    self.0,
    args,
  )
  m_custom_tabs_session__request_post_message_channel_uri_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_custom_tabs_session__set_action_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"setActionButton", b"(Landroid/graphics/Bitmap;Ljava/lang/String;)Z",
  false,
)

///|
/// This sets the action button on the toolbar with ID `CustomTabsIntent#TOOLBAR_ACTION_BUTTON_ID`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#setActionButton(android.graphics.Bitmap,%20java.lang.String)>
pub fn[T : @AndroidGraphics.IsBitmap] CustomTabsSession::set_action_button(
  self : CustomTabsSession,
  icon : T,
  description : String,
) -> Bool {
  let args = m_custom_tabs_session__set_action_button.borrow_args(2)
  let held0 = icon.as_bitmap().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, description)
  let value = m_custom_tabs_session__set_action_button.invoke_bool(self.0, args)
  args.drop_locals()
  m_custom_tabs_session__set_action_button.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_custom_tabs_session__set_engagement_signals_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"setEngagementSignalsCallback",
  b"(Landroidx/browser/customtabs/EngagementSignalsCallback;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Sets an `EngagementSignalsCallback` to receive callbacks for events related to the user's engagement with webpage within the tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#setEngagementSignalsCallback(androidx.browser.customtabs.EngagementSignalsCallback,%20android.os.Bundle)>
pub fn[T0 : IsEngagementSignalsCallback, T1 : @AndroidOs.IsBundle] CustomTabsSession::set_engagement_signals_callback(
  self : CustomTabsSession,
  callback : T0,
  extras : T1,
) -> Bool raise @JniRuntime.JniError {
  let args = m_custom_tabs_session__set_engagement_signals_callback.borrow_args(
    2,
  )
  let held0 = callback.as_engagement_signals_callback().as_jobject()
  args.set_obj(0, held0)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  let value = m_custom_tabs_session__set_engagement_signals_callback.invoke_bool(
    self.0,
    args,
  )
  m_custom_tabs_session__set_engagement_signals_callback.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
let m_custom_tabs_session__set_engagement_signals_callback_executor_engagement_signals_callback_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"setEngagementSignalsCallback",
  b"(Ljava/util/concurrent/Executor;Landroidx/browser/customtabs/EngagementSignalsCallback;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Sets an `EngagementSignalsCallback` to receive callbacks for events related to the user's engagement with webpage within the tab.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#setEngagementSignalsCallback(java.util.concurrent.Executor,%20androidx.browser.customtabs.EngagementSignalsCallback,%20android.os.Bundle)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsEngagementSignalsCallback,
  T2 : @AndroidOs.IsBundle,
] CustomTabsSession::set_engagement_signals_callback_executor_engagement_signals_callback_bundle(
  self : CustomTabsSession,
  executor : T0,
  callback : T1,
  extras : T2,
) -> Bool raise @JniRuntime.JniError {
  let args = m_custom_tabs_session__set_engagement_signals_callback_executor_engagement_signals_callback_bundle.borrow_args(
    3,
  )
  let held0 = executor.as_executor().as_jobject()
  args.set_obj(0, held0)
  let held1 = callback.as_engagement_signals_callback().as_jobject()
  args.set_obj(1, held1)
  let held2 = extras.as_bundle().as_jobject()
  args.set_obj(2, held2)
  let value = m_custom_tabs_session__set_engagement_signals_callback_executor_engagement_signals_callback_bundle.invoke_bool(
    self.0,
    args,
  )
  m_custom_tabs_session__set_engagement_signals_callback_executor_engagement_signals_callback_bundle.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
  value
}

///|
let m_custom_tabs_session__set_secondary_toolbar_swipe_up_gesture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"setSecondaryToolbarSwipeUpGesture",
  b"(Landroid/app/PendingIntent;)Z", false,
)

///|
/// Sets a `PendingIntent` object to be sent when the user swipes up from the secondary (bottom) toolbar.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#setSecondaryToolbarSwipeUpGesture(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] CustomTabsSession::set_secondary_toolbar_swipe_up_gesture(
  self : CustomTabsSession,
  pending_intent : T?,
) -> Bool {
  let held0 = match pending_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_custom_tabs_session__set_secondary_toolbar_swipe_up_gesture.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
let m_custom_tabs_session__set_secondary_toolbar_views : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"setSecondaryToolbarViews",
  b"(Landroid/widget/RemoteViews;[ILandroid/app/PendingIntent;)Z", false,
)

///|
/// Updates the `RemoteViews` of the secondary toolbar in an existing custom tab session.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#setSecondaryToolbarViews(android.widget.RemoteViews,%20int[],%20android.app.PendingIntent)>
pub fn[T0 : @AndroidWidget.IsRemoteViews, T2 : @AndroidApp.IsPendingIntent] CustomTabsSession::set_secondary_toolbar_views(
  self : CustomTabsSession,
  remote_views : T0?,
  clickable_i_ds : @JniRuntime.JIntArray?,
  pending_intent : T2?,
) -> Bool {
  let args = m_custom_tabs_session__set_secondary_toolbar_views.borrow_args(3)
  let held0 = match remote_views {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_remote_views().as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match clickable_i_ds {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match pending_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_custom_tabs_session__set_secondary_toolbar_views.invoke_bool(
    self.0,
    args,
  )
  m_custom_tabs_session__set_secondary_toolbar_views.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_custom_tabs_session__set_toolbar_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"setToolbarItem", b"(ILandroid/graphics/Bitmap;Ljava/lang/String;)Z",
  false,
)

///|
/// Updates the visuals for toolbar items.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#setToolbarItem(int,%20android.graphics.Bitmap,%20java.lang.String)>
pub fn[T : @AndroidGraphics.IsBitmap] CustomTabsSession::set_toolbar_item(
  self : CustomTabsSession,
  id : Int32,
  icon : T,
  description : String,
) -> Bool {
  let args = m_custom_tabs_session__set_toolbar_item.borrow_args(3)
  args.set_i32(0, id)
  let held1 = icon.as_bitmap().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, description)
  let value = m_custom_tabs_session__set_toolbar_item.invoke_bool(self.0, args)
  args.drop_locals()
  m_custom_tabs_session__set_toolbar_item.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_custom_tabs_session__validate_relationship : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsSession", b"validateRelationship", b"(ILandroid/net/Uri;Landroid/os/Bundle;)Z",
  false,
)

///|
/// Requests to validate a relationship between the application and an origin.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsSession#validateRelationship(int,%20android.net.Uri,%20android.os.Bundle)>
pub fn[T1 : @AndroidNet.IsUri, T2 : @AndroidOs.IsBundle] CustomTabsSession::validate_relationship(
  self : CustomTabsSession,
  relation : Int32,
  origin : T1,
  extras : T2?,
) -> Bool {
  let args = m_custom_tabs_session__validate_relationship.borrow_args(3)
  args.set_i32(0, relation)
  let held1 = origin.as_uri().as_jobject()
  args.set_obj(1, held1)
  let held2 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_custom_tabs_session__validate_relationship.invoke_bool(
    self.0,
    args,
  )
  m_custom_tabs_session__validate_relationship.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsSession::cast(
  obj : T,
) -> CustomTabsSession? {
  @JniRuntime.cast(obj.as_jobject())
}
