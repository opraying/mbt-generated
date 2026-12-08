///|
/// Helper class to add wearable extensions to notifications.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender>
/// java: android.app.Notification$WearableExtender
pub struct Notification_WearableExtender(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_WearableExtender with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_WearableExtender with fn from_jobject(
  obj,
) {
  Notification_WearableExtender(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_WearableExtender with fn static_class_name() {
  Some(b"android/app/Notification$WearableExtender")
}

///|
pub impl Eq for Notification_WearableExtender with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_WearableExtender with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_WearableExtender with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_WearableExtender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_WearableExtender with Eq::{equal, not_equal}

///|
pub extend Notification_WearableExtender with Hash::{hash_combine, hash}

///|
pub extend Notification_WearableExtender with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_WearableExtender with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_WearableExtender",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_WearableExtender with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_WearableExtender {
  fn as_notification_wearable_extender(Self) -> Notification_WearableExtender
}

///|
pub impl IsNotification_WearableExtender for Notification_WearableExtender with fn as_notification_wearable_extender(
  self,
) {
  self
}

///|
pub extend Notification_WearableExtender with IsNotification_WearableExtender::{
  as_notification_wearable_extender,
}

///|
pub impl IsNotification_Extender for Notification_WearableExtender with fn as_notification_extender(
  self,
) {
  Notification_Extender::from_jobject(self.0)
}

///|
pub extend Notification_WearableExtender with IsNotification_Extender::{
  as_notification_extender,
}

///|
pub impl @JavaLang.IsObject for Notification_WearableExtender with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_WearableExtender with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#SCREEN_TIMEOUT_LONG>
pub const Notification_WearableExtender_SCREEN_TIMEOUT_LONG : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#SCREEN_TIMEOUT_SHORT>
pub const Notification_WearableExtender_SCREEN_TIMEOUT_SHORT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#SIZE_DEFAULT>
pub const Notification_WearableExtender_SIZE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#SIZE_FULL_SCREEN>
pub const Notification_WearableExtender_SIZE_FULL_SCREEN : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#SIZE_LARGE>
pub const Notification_WearableExtender_SIZE_LARGE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#SIZE_MEDIUM>
pub const Notification_WearableExtender_SIZE_MEDIUM : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#SIZE_SMALL>
pub const Notification_WearableExtender_SIZE_SMALL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#SIZE_XSMALL>
pub const Notification_WearableExtender_SIZE_XSMALL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#UNSET_ACTION_INDEX>
pub const Notification_WearableExtender_UNSET_ACTION_INDEX : Int32 = -1

///|
let m_notification_wearable_extender__actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getActions", b"()Ljava/util/List;",
  false,
)

///|
/// Get the wearable actions present on this notification.
/// signature: ()Ljava/util/List<Landroid/app/Notification$Action;>;
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getActions()>
pub fn Notification_WearableExtender::actions(
  self : Notification_WearableExtender,
) -> @JavaUtil.List[Notification_Action]? {
  let value = m_notification_wearable_extender__actions.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__add_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"addAction", b"(Landroid/app/Notification$Action;)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Add a wearable action to this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#addAction(android.app.Notification.Action)>
pub fn[T : IsNotification_Action] Notification_WearableExtender::add_action(
  self : Notification_WearableExtender,
  action : T,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__add_action.invoke_obj_obj(
    self.0,
    action.as_notification_action().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__add_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"addActions", b"(Ljava/util/List;)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Adds wearable actions to this notification.
/// signature: (Ljava/util/List<Landroid/app/Notification$Action;>;)Landroid/app/Notification$WearableExtender;
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#addActions(java.util.List)>
pub fn[T : @JavaUtil.IsList] Notification_WearableExtender::add_actions(
  self : Notification_WearableExtender,
  actions : T,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__add_actions.invoke_obj_obj(
    self.0,
    actions.as_list().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__add_page : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"addPage", b"(Landroid/app/Notification;)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Add an additional page of content to display with this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#addPage(android.app.Notification)>
pub fn[T : IsNotification] Notification_WearableExtender::add_page(
  self : Notification_WearableExtender,
  page : T,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__add_page.invoke_obj_obj(
    self.0,
    page.as_notification().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__add_pages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"addPages", b"(Ljava/util/List;)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Add additional pages of content to display with this notification.
/// signature: (Ljava/util/List<Landroid/app/Notification;>;)Landroid/app/Notification$WearableExtender;
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#addPages(java.util.List)>
pub fn[T : @JavaUtil.IsList] Notification_WearableExtender::add_pages(
  self : Notification_WearableExtender,
  pages : T,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__add_pages.invoke_obj_obj(
    self.0,
    pages.as_list().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__bridge_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getBridgeTag", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the bridge tag of the notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getBridgeTag()>
pub fn Notification_WearableExtender::bridge_tag(
  self : Notification_WearableExtender,
) -> String? {
  let value = m_notification_wearable_extender__bridge_tag.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__clear_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"clearActions", b"()Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Clear all wearable actions present on this builder.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#clearActions()>
pub fn Notification_WearableExtender::clear_actions(
  self : Notification_WearableExtender,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__clear_actions.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__clear_pages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"clearPages", b"()Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Clear all additional pages present on this builder.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#clearPages()>
pub fn Notification_WearableExtender::clear_pages(
  self : Notification_WearableExtender,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__clear_pages.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"clone", b"()Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#clone()>
pub fn Notification_WearableExtender::clone(
  self : Notification_WearableExtender,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__clone.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__content_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getContentAction", b"()I", false,
)

///|
/// Get the index of the notification action, if any, that was specified as the primary action.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getContentAction()>
pub fn Notification_WearableExtender::content_action(
  self : Notification_WearableExtender,
) -> Int32 {
  let value = m_notification_wearable_extender__content_action.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__content_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getContentIcon", b"()I", false,
)

///|
/// Get an icon that goes with the content of this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getContentIcon()>
pub fn Notification_WearableExtender::content_icon(
  self : Notification_WearableExtender,
) -> Int32 {
  let value = m_notification_wearable_extender__content_icon.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__content_icon_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getContentIconGravity", b"()I",
  false,
)

///|
/// Get the gravity that the content icon should have within the notification display.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getContentIconGravity()>
pub fn Notification_WearableExtender::content_icon_gravity(
  self : Notification_WearableExtender,
) -> Int32 {
  let value = m_notification_wearable_extender__content_icon_gravity.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__content_intent_available_offline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getContentIntentAvailableOffline",
  b"()Z", false,
)

///|
/// Get whether the content intent is available when the wearable device is not connected to a companion device.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getContentIntentAvailableOffline()>
pub fn Notification_WearableExtender::content_intent_available_offline(
  self : Notification_WearableExtender,
) -> Bool {
  let value = m_notification_wearable_extender__content_intent_available_offline.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__custom_content_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getCustomContentHeight", b"()I",
  false,
)

///|
/// Get the custom height in pixels for the display of this notification's content.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getCustomContentHeight()>
pub fn Notification_WearableExtender::custom_content_height(
  self : Notification_WearableExtender,
) -> Int32 {
  let value = m_notification_wearable_extender__custom_content_height.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__custom_size_preset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getCustomSizePreset", b"()I", false,
)

///|
/// Get the custom size preset for the display of this notification out of the available presets found in `android.app.Notification.WearableExtender`, e.g.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getCustomSizePreset()>
pub fn Notification_WearableExtender::custom_size_preset(
  self : Notification_WearableExtender,
) -> Int32 {
  let value = m_notification_wearable_extender__custom_size_preset.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__dismissal_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getDismissalId", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the dismissal id of the notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getDismissalId()>
pub fn Notification_WearableExtender::dismissal_id(
  self : Notification_WearableExtender,
) -> String? {
  let value = m_notification_wearable_extender__dismissal_id.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__display_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getDisplayIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Get the intent to launch inside of an activity view when displaying this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getDisplayIntent()>
pub fn Notification_WearableExtender::display_intent(
  self : Notification_WearableExtender,
) -> PendingIntent? {
  let value = m_notification_wearable_extender__display_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(PendingIntent::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"extend", b"(Landroid/app/Notification$Builder;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Apply wearable extensions to a notification that is being built.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#extend(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_WearableExtender::extend_(
  self : Notification_WearableExtender,
  builder : T,
) -> Notification_Builder? {
  let value = m_notification_wearable_extender__extend_.invoke_obj_obj(
    self.0,
    builder.as_notification_builder().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_Builder::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getGravity", b"()I", false,
)

///|
/// Get the gravity that this notification should have within the available viewport space.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getGravity()>
pub fn Notification_WearableExtender::gravity(
  self : Notification_WearableExtender,
) -> Int32 {
  let value = m_notification_wearable_extender__gravity.invoke_i32_0(self.0)
  value
}

///|
let m_notification_wearable_extender__hint_ambient_big_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getHintAmbientBigPicture", b"()Z",
  false,
)

///|
/// Get a hint that this notification's `BigPictureStyle` (if present) should be converted to low-bit and displayed in ambient mode, especially useful for barcodes and qr codes, as well
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getHintAmbientBigPicture()>
pub fn Notification_WearableExtender::hint_ambient_big_picture(
  self : Notification_WearableExtender,
) -> Bool {
  let value = m_notification_wearable_extender__hint_ambient_big_picture.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__hint_avoid_background_clipping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getHintAvoidBackgroundClipping",
  b"()Z", false,
)

///|
/// Get a hint that this notification's background should not be clipped if possible, and should instead be resized to fully display on the screen, retaining the aspect ratio of the image.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getHintAvoidBackgroundClipping()>
pub fn Notification_WearableExtender::hint_avoid_background_clipping(
  self : Notification_WearableExtender,
) -> Bool {
  let value = m_notification_wearable_extender__hint_avoid_background_clipping.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__hint_content_intent_launches_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getHintContentIntentLaunchesActivity",
  b"()Z", false,
)

///|
/// Get a hint that this notification's content intent will launch an `Activity` directly, telling the platform that it can generate the appropriate transitions
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getHintContentIntentLaunchesActivity()>
pub fn Notification_WearableExtender::hint_content_intent_launches_activity(
  self : Notification_WearableExtender,
) -> Bool {
  let value = m_notification_wearable_extender__hint_content_intent_launches_activity.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__hint_hide_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getHintHideIcon", b"()Z", false,
)

///|
/// Get a hint that this notification's icon should not be displayed.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getHintHideIcon()>
pub fn Notification_WearableExtender::hint_hide_icon(
  self : Notification_WearableExtender,
) -> Bool {
  let value = m_notification_wearable_extender__hint_hide_icon.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__hint_screen_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getHintScreenTimeout", b"()I",
  false,
)

///|
/// Get the duration, in milliseconds, that the screen should remain on for when this notification is displayed.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getHintScreenTimeout()>
pub fn Notification_WearableExtender::hint_screen_timeout(
  self : Notification_WearableExtender,
) -> Int32 {
  let value = m_notification_wearable_extender__hint_screen_timeout.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__hint_show_background_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getHintShowBackgroundOnly", b"()Z",
  false,
)

///|
/// Get a visual hint that only the background image of this notification should be displayed, and other semantic content should be hidden.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getHintShowBackgroundOnly()>
pub fn Notification_WearableExtender::hint_show_background_only(
  self : Notification_WearableExtender,
) -> Bool {
  let value = m_notification_wearable_extender__hint_show_background_only.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_wearable_extender__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"<init>", b"()V", false,
)

///|
/// Create a `android.app.Notification.WearableExtender` with default options.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#WearableExtender()>
pub fn Notification_WearableExtender::new() -> Notification_WearableExtender {
  let made = m_notification_wearable_extender__new.invoke_new_0()
  match made {
    Some(obj) => Notification_WearableExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_WearableExtender::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_wearable_extender__new_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"<init>", b"(Landroid/app/Notification;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#WearableExtender(android.app.Notification)>
pub fn[T : IsNotification] Notification_WearableExtender::new_notification(
  notif : T,
) -> Notification_WearableExtender {
  let made = m_notification_wearable_extender__new_notification.invoke_new_obj(
    notif.as_notification().as_jobject(),
  )
  match made {
    Some(obj) => Notification_WearableExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_WearableExtender::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_wearable_extender__pages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getPages", b"()Ljava/util/List;",
  false,
)

///|
/// Get the array of additional pages of content for displaying this notification.
/// signature: ()Ljava/util/List<Landroid/app/Notification;>;
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getPages()>
pub fn Notification_WearableExtender::pages(
  self : Notification_WearableExtender,
) -> @JavaUtil.List[Notification]? {
  let value = m_notification_wearable_extender__pages.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_bridge_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setBridgeTag", b"(Ljava/lang/String;)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Sets a bridge tag for this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setBridgeTag(java.lang.String)>
pub fn Notification_WearableExtender::set_bridge_tag(
  self : Notification_WearableExtender,
  bridge_tag : String,
) -> Notification_WearableExtender? {
  let args = m_notification_wearable_extender__set_bridge_tag.borrow_args(1)
  args.set_string(0, bridge_tag)
  let value = m_notification_wearable_extender__set_bridge_tag.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_wearable_extender__set_bridge_tag.release_args()
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_content_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setContentAction", b"(I)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Set an action from this notification's actions as the primary action.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setContentAction(int)>
pub fn Notification_WearableExtender::set_content_action(
  self : Notification_WearableExtender,
  action_index : Int32,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__set_content_action.invoke_obj_i32(
    self.0,
    action_index,
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_content_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setContentIcon", b"(I)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Set an icon that goes with the content of this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setContentIcon(int)>
pub fn Notification_WearableExtender::set_content_icon(
  self : Notification_WearableExtender,
  icon : Int32,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__set_content_icon.invoke_obj_i32(
    self.0,
    icon,
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_content_icon_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setContentIconGravity", b"(I)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Set the gravity that the content icon should have within the notification display.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setContentIconGravity(int)>
pub fn Notification_WearableExtender::set_content_icon_gravity(
  self : Notification_WearableExtender,
  content_icon_gravity : Int32,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__set_content_icon_gravity.invoke_obj_i32(
    self.0,
    content_icon_gravity,
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_content_intent_available_offline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setContentIntentAvailableOffline",
  b"(Z)Landroid/app/Notification$WearableExtender;", false,
)

///|
/// Set whether the content intent is available when the wearable device is not connected to a companion device.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setContentIntentAvailableOffline(boolean)>
pub fn Notification_WearableExtender::set_content_intent_available_offline(
  self : Notification_WearableExtender,
  content_intent_available_offline : Bool,
) -> Notification_WearableExtender? {
  let args = m_notification_wearable_extender__set_content_intent_available_offline.borrow_args(
    1,
  )
  args.set_bool(0, content_intent_available_offline)
  let value = m_notification_wearable_extender__set_content_intent_available_offline.invoke_obj(
    self.0,
    args,
  )
  m_notification_wearable_extender__set_content_intent_available_offline.release_args()
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_custom_content_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setCustomContentHeight", b"(I)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Set the custom height in pixels for the display of this notification's content.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setCustomContentHeight(int)>
pub fn Notification_WearableExtender::set_custom_content_height(
  self : Notification_WearableExtender,
  height : Int32,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__set_custom_content_height.invoke_obj_i32(
    self.0,
    height,
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_custom_size_preset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setCustomSizePreset", b"(I)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Set the custom size preset for the display of this notification out of the available presets found in `android.app.Notification.WearableExtender`, e.g.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setCustomSizePreset(int)>
pub fn Notification_WearableExtender::set_custom_size_preset(
  self : Notification_WearableExtender,
  size_preset : Int32,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__set_custom_size_preset.invoke_obj_i32(
    self.0,
    size_preset,
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_dismissal_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setDismissalId", b"(Ljava/lang/String;)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Sets the dismissal id for this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setDismissalId(java.lang.String)>
pub fn Notification_WearableExtender::set_dismissal_id(
  self : Notification_WearableExtender,
  dismissal_id : String,
) -> Notification_WearableExtender? {
  let args = m_notification_wearable_extender__set_dismissal_id.borrow_args(1)
  args.set_string(0, dismissal_id)
  let value = m_notification_wearable_extender__set_dismissal_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_wearable_extender__set_dismissal_id.release_args()
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_display_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setDisplayIntent", b"(Landroid/app/PendingIntent;)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Set an intent to launch inside of an activity view when displaying this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setDisplayIntent(android.app.PendingIntent)>
pub fn[T : IsPendingIntent] Notification_WearableExtender::set_display_intent(
  self : Notification_WearableExtender,
  intent : T,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__set_display_intent.invoke_obj_obj(
    self.0,
    intent.as_pending_intent().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setGravity", b"(I)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Set the gravity that this notification should have within the available viewport space.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setGravity(int)>
pub fn Notification_WearableExtender::set_gravity(
  self : Notification_WearableExtender,
  gravity : Int32,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__set_gravity.invoke_obj_i32(
    self.0,
    gravity,
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_hint_ambient_big_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setHintAmbientBigPicture", b"(Z)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Set a hint that this notification's `BigPictureStyle` (if present) should be converted to low-bit and displayed in ambient mode, especially useful for barcodes and qr codes, as well
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setHintAmbientBigPicture(boolean)>
pub fn Notification_WearableExtender::set_hint_ambient_big_picture(
  self : Notification_WearableExtender,
  hint_ambient_big_picture : Bool,
) -> Notification_WearableExtender? {
  let args = m_notification_wearable_extender__set_hint_ambient_big_picture.borrow_args(
    1,
  )
  args.set_bool(0, hint_ambient_big_picture)
  let value = m_notification_wearable_extender__set_hint_ambient_big_picture.invoke_obj(
    self.0,
    args,
  )
  m_notification_wearable_extender__set_hint_ambient_big_picture.release_args()
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_hint_avoid_background_clipping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setHintAvoidBackgroundClipping",
  b"(Z)Landroid/app/Notification$WearableExtender;", false,
)

///|
/// Set a hint that this notification's background should not be clipped if possible, and should instead be resized to fully display on the screen, retaining the aspect ratio of the image.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setHintAvoidBackgroundClipping(boolean)>
pub fn Notification_WearableExtender::set_hint_avoid_background_clipping(
  self : Notification_WearableExtender,
  hint_avoid_background_clipping : Bool,
) -> Notification_WearableExtender? {
  let args = m_notification_wearable_extender__set_hint_avoid_background_clipping.borrow_args(
    1,
  )
  args.set_bool(0, hint_avoid_background_clipping)
  let value = m_notification_wearable_extender__set_hint_avoid_background_clipping.invoke_obj(
    self.0,
    args,
  )
  m_notification_wearable_extender__set_hint_avoid_background_clipping.release_args()
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_hint_content_intent_launches_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setHintContentIntentLaunchesActivity",
  b"(Z)Landroid/app/Notification$WearableExtender;", false,
)

///|
/// Set a hint that this notification's content intent will launch an `Activity` directly, telling the platform that it can generate the appropriate transitions.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setHintContentIntentLaunchesActivity(boolean)>
pub fn Notification_WearableExtender::set_hint_content_intent_launches_activity(
  self : Notification_WearableExtender,
  hint_content_intent_launches_activity : Bool,
) -> Notification_WearableExtender? {
  let args = m_notification_wearable_extender__set_hint_content_intent_launches_activity.borrow_args(
    1,
  )
  args.set_bool(0, hint_content_intent_launches_activity)
  let value = m_notification_wearable_extender__set_hint_content_intent_launches_activity.invoke_obj(
    self.0,
    args,
  )
  m_notification_wearable_extender__set_hint_content_intent_launches_activity.release_args()
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_hint_hide_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setHintHideIcon", b"(Z)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Set a hint that this notification's icon should not be displayed.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setHintHideIcon(boolean)>
pub fn Notification_WearableExtender::set_hint_hide_icon(
  self : Notification_WearableExtender,
  hint_hide_icon : Bool,
) -> Notification_WearableExtender? {
  let args = m_notification_wearable_extender__set_hint_hide_icon.borrow_args(1)
  args.set_bool(0, hint_hide_icon)
  let value = m_notification_wearable_extender__set_hint_hide_icon.invoke_obj(
    self.0,
    args,
  )
  m_notification_wearable_extender__set_hint_hide_icon.release_args()
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_hint_screen_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setHintScreenTimeout", b"(I)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Set a hint that the screen should remain on for at least this duration when this notification is displayed on the screen.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setHintScreenTimeout(int)>
pub fn Notification_WearableExtender::set_hint_screen_timeout(
  self : Notification_WearableExtender,
  timeout : Int32,
) -> Notification_WearableExtender? {
  let value = m_notification_wearable_extender__set_hint_screen_timeout.invoke_obj_i32(
    self.0,
    timeout,
  )
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_hint_show_background_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setHintShowBackgroundOnly", b"(Z)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Set a visual hint that only the background image of this notification should be displayed, and other semantic content should be hidden.
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setHintShowBackgroundOnly(boolean)>
pub fn Notification_WearableExtender::set_hint_show_background_only(
  self : Notification_WearableExtender,
  hint_show_background_only : Bool,
) -> Notification_WearableExtender? {
  let args = m_notification_wearable_extender__set_hint_show_background_only.borrow_args(
    1,
  )
  args.set_bool(0, hint_show_background_only)
  let value = m_notification_wearable_extender__set_hint_show_background_only.invoke_obj(
    self.0,
    args,
  )
  m_notification_wearable_extender__set_hint_show_background_only.release_args()
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__set_start_scroll_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"setStartScrollBottom", b"(Z)Landroid/app/Notification$WearableExtender;",
  false,
)

///|
/// Set whether the scrolling position for the contents of this notification should start at the bottom of the contents instead of the top when the contents are too long to display within
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#setStartScrollBottom(boolean)>
pub fn Notification_WearableExtender::set_start_scroll_bottom(
  self : Notification_WearableExtender,
  start_scroll_bottom : Bool,
) -> Notification_WearableExtender? {
  let args = m_notification_wearable_extender__set_start_scroll_bottom.borrow_args(
    1,
  )
  args.set_bool(0, start_scroll_bottom)
  let value = m_notification_wearable_extender__set_start_scroll_bottom.invoke_obj(
    self.0,
    args,
  )
  m_notification_wearable_extender__set_start_scroll_bottom.release_args()
  match value {
    None => None
    Some(obj) => Some(Notification_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_wearable_extender__start_scroll_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$WearableExtender", b"getStartScrollBottom", b"()Z",
  false,
)

///|
/// Get whether the scrolling position for the contents of this notification should start at the bottom of the contents instead of the top when the contents are too long to display within
/// Docs: <https://developer.android.com/reference/android/app/Notification.WearableExtender#getStartScrollBottom()>
pub fn Notification_WearableExtender::start_scroll_bottom(
  self : Notification_WearableExtender,
) -> Bool {
  let value = m_notification_wearable_extender__start_scroll_bottom.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_WearableExtender::cast(
  obj : T,
) -> Notification_WearableExtender? {
  @JniRuntime.cast(obj.as_jobject())
}
