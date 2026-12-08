///|
/// A callback class for custom tabs client to get messages regarding events in their custom tabs.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback>
/// java: androidx.browser.customtabs.CustomTabsCallback
pub struct CustomTabsCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CustomTabsCallback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsCallback with fn from_jobject(obj) {
  CustomTabsCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for CustomTabsCallback with fn static_class_name() {
  Some(b"androidx/browser/customtabs/CustomTabsCallback")
}

///|
pub impl Eq for CustomTabsCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CustomTabsCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CustomTabsCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CustomTabsCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CustomTabsCallback with Eq::{equal, not_equal}

///|
pub extend CustomTabsCallback with Hash::{hash_combine, hash}

///|
pub extend CustomTabsCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for CustomTabsCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CustomTabsCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CustomTabsCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsCustomTabsCallback {
  fn as_custom_tabs_callback(Self) -> CustomTabsCallback
}

///|
pub impl IsCustomTabsCallback for CustomTabsCallback with fn as_custom_tabs_callback(
  self,
) {
  self
}

///|
pub extend CustomTabsCallback with IsCustomTabsCallback::{
  as_custom_tabs_callback,
}

///|
pub impl @JavaLang.IsObject for CustomTabsCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CustomTabsCallback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#ACTIVITY_LAYOUT_STATE_BOTTOM_SHEET>
pub const CustomTabsCallback_ACTIVITY_LAYOUT_STATE_BOTTOM_SHEET : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#ACTIVITY_LAYOUT_STATE_BOTTOM_SHEET_MAXIMIZED>
pub const CustomTabsCallback_ACTIVITY_LAYOUT_STATE_BOTTOM_SHEET_MAXIMIZED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#ACTIVITY_LAYOUT_STATE_FULL_SCREEN>
pub const CustomTabsCallback_ACTIVITY_LAYOUT_STATE_FULL_SCREEN : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#ACTIVITY_LAYOUT_STATE_SIDE_SHEET>
pub const CustomTabsCallback_ACTIVITY_LAYOUT_STATE_SIDE_SHEET : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#ACTIVITY_LAYOUT_STATE_SIDE_SHEET_MAXIMIZED>
pub const CustomTabsCallback_ACTIVITY_LAYOUT_STATE_SIDE_SHEET_MAXIMIZED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#ACTIVITY_LAYOUT_STATE_UNKNOWN>
pub const CustomTabsCallback_ACTIVITY_LAYOUT_STATE_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#NAVIGATION_ABORTED>
pub const CustomTabsCallback_NAVIGATION_ABORTED : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#NAVIGATION_FAILED>
pub const CustomTabsCallback_NAVIGATION_FAILED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#NAVIGATION_FINISHED>
pub const CustomTabsCallback_NAVIGATION_FINISHED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#NAVIGATION_STARTED>
pub const CustomTabsCallback_NAVIGATION_STARTED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#ONLINE_EXTRAS_KEY>
pub const CustomTabsCallback_ONLINE_EXTRAS_KEY : String = "online"

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#TAB_HIDDEN>
pub const CustomTabsCallback_TAB_HIDDEN : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#TAB_SHOWN>
pub const CustomTabsCallback_TAB_SHOWN : Int32 = 5

///|
let m_custom_tabs_callback__extra_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsCallback", b"extraCallback", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Unsupported callbacks that may be provided by the implementation.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#extraCallback(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsCallback::extra_callback(
  self : CustomTabsCallback,
  callback_name : String,
  args_ : T?,
) -> Unit {
  let args = m_custom_tabs_callback__extra_callback.borrow_args(2)
  args.set_string(0, callback_name)
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  m_custom_tabs_callback__extra_callback.invoke_void(self.0, args)
  args.drop_locals()
  m_custom_tabs_callback__extra_callback.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_custom_tabs_callback__extra_callback_with_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsCallback", b"extraCallbackWithResult",
  b"(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;", false,
)

///|
/// The same as `#extraCallback`, except that this method allows the custom tabs provider to return a result.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#extraCallbackWithResult(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsCallback::extra_callback_with_result(
  self : CustomTabsCallback,
  callback_name : String,
  args_ : T?,
) -> @AndroidOs.Bundle? {
  let args = m_custom_tabs_callback__extra_callback_with_result.borrow_args(2)
  args.set_string(0, callback_name)
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_custom_tabs_callback__extra_callback_with_result.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_custom_tabs_callback__extra_callback_with_result.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_custom_tabs_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#CustomTabsCallback()>
pub fn CustomTabsCallback::new() -> CustomTabsCallback {
  let made = m_custom_tabs_callback__new.invoke_new_0()
  match made {
    Some(obj) => CustomTabsCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CustomTabsCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_custom_tabs_callback__on_activity_layout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsCallback", b"onActivityLayout", b"(IIIIILandroid/os/Bundle;)V",
  false,
)

///|
/// Called when the Partial Custom Tab's layout has changed.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#onActivityLayout(int,%20int,%20int,%20int,%20int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsCallback::on_activity_layout(
  self : CustomTabsCallback,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
  state : Int32,
  extras : T,
) -> Unit {
  let args = m_custom_tabs_callback__on_activity_layout.borrow_args(6)
  args.set_i32(0, left)
  args.set_i32(1, top)
  args.set_i32(2, right)
  args.set_i32(3, bottom)
  args.set_i32(4, state)
  let held5 = extras.as_bundle().as_jobject()
  args.set_obj(5, held5)
  m_custom_tabs_callback__on_activity_layout.invoke_void(self.0, args)
  m_custom_tabs_callback__on_activity_layout.release_args()
  @JniRuntime.keepalive(held5)
}

///|
let m_custom_tabs_callback__on_activity_resized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsCallback", b"onActivityResized", b"(IILandroid/os/Bundle;)V",
  false,
)

///|
/// Called when the tab is resized.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#onActivityResized(int,%20int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsCallback::on_activity_resized(
  self : CustomTabsCallback,
  height : Int32,
  width : Int32,
  extras : T,
) -> Unit {
  let args = m_custom_tabs_callback__on_activity_resized.borrow_args(3)
  args.set_i32(0, height)
  args.set_i32(1, width)
  let held2 = extras.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_custom_tabs_callback__on_activity_resized.invoke_void(self.0, args)
  m_custom_tabs_callback__on_activity_resized.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_custom_tabs_callback__on_message_channel_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsCallback", b"onMessageChannelReady", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Called when `CustomTabsSession` has requested a postMessage channel through `CustomTabsService#requestPostMessageChannel(` CustomTabsSessionToken, android.net.Uri)} and the channel is
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#onMessageChannelReady(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsCallback::on_message_channel_ready(
  self : CustomTabsCallback,
  extras : T?,
) -> Unit {
  let held0 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_custom_tabs_callback__on_message_channel_ready.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
let m_custom_tabs_callback__on_minimized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsCallback", b"onMinimized", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Called when the Custom Tab is minimized by the user such that it covers a small part of the screen.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#onMinimized(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsCallback::on_minimized(
  self : CustomTabsCallback,
  extras : T,
) -> Unit {
  m_custom_tabs_callback__on_minimized.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_custom_tabs_callback__on_navigation_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsCallback", b"onNavigationEvent", b"(ILandroid/os/Bundle;)V",
  false,
)

///|
/// To be called when a navigation event happens.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#onNavigationEvent(int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsCallback::on_navigation_event(
  self : CustomTabsCallback,
  navigation_event : Int32,
  extras : T?,
) -> Unit {
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_custom_tabs_callback__on_navigation_event.invoke_void_i32_obj(
    self.0,
    navigation_event,
    held1,
  )
}

///|
let m_custom_tabs_callback__on_post_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsCallback", b"onPostMessage", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Called when a tab controlled by this `CustomTabsSession` has sent a postMessage.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#onPostMessage(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsCallback::on_post_message(
  self : CustomTabsCallback,
  message : String,
  extras : T?,
) -> Unit {
  let args = m_custom_tabs_callback__on_post_message.borrow_args(2)
  args.set_string(0, message)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  m_custom_tabs_callback__on_post_message.invoke_void(self.0, args)
  args.drop_locals()
  m_custom_tabs_callback__on_post_message.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_custom_tabs_callback__on_relationship_validation_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsCallback", b"onRelationshipValidationResult",
  b"(ILandroid/net/Uri;ZLandroid/os/Bundle;)V", false,
)

///|
/// Called when a relationship validation result is available.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#onRelationshipValidationResult(int,%20android.net.Uri,%20boolean,%20android.os.Bundle)>
pub fn[T1 : @AndroidNet.IsUri, T3 : @AndroidOs.IsBundle] CustomTabsCallback::on_relationship_validation_result(
  self : CustomTabsCallback,
  relation : Int32,
  requested_origin : T1,
  result : Bool,
  extras : T3?,
) -> Unit {
  let args = m_custom_tabs_callback__on_relationship_validation_result.borrow_args(
    4,
  )
  args.set_i32(0, relation)
  let held1 = requested_origin.as_uri().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, result)
  let held3 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  m_custom_tabs_callback__on_relationship_validation_result.invoke_void(
    self.0,
    args,
  )
  m_custom_tabs_callback__on_relationship_validation_result.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
}

///|
let m_custom_tabs_callback__on_unminimized : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsCallback", b"onUnminimized", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Called when the Custom Tab is unminimized by the user such that it returns back to its original state.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#onUnminimized(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsCallback::on_unminimized(
  self : CustomTabsCallback,
  extras : T,
) -> Unit {
  m_custom_tabs_callback__on_unminimized.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_custom_tabs_callback__on_warmup_completed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/browser/customtabs/CustomTabsCallback", b"onWarmupCompleted", b"(Landroid/os/Bundle;)V",
  false,
)

///|
/// Called when the browser process finished warming up initiated by `CustomTabsClient#warmup()`.
/// Docs: <https://developer.android.com/reference/androidx/browser/customtabs/CustomTabsCallback#onWarmupCompleted(android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] CustomTabsCallback::on_warmup_completed(
  self : CustomTabsCallback,
  extras : T,
) -> Unit {
  m_custom_tabs_callback__on_warmup_completed.invoke_void_obj(
    self.0,
    extras.as_bundle().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] CustomTabsCallback::cast(
  obj : T,
) -> CustomTabsCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
