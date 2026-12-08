///|
/// Helper class to add wearable extensions to notifications.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender>
/// java: androidx.core.app.NotificationCompat$WearableExtender
pub struct NotificationCompat_WearableExtender(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_WearableExtender with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_WearableExtender with fn from_jobject(
  obj,
) {
  NotificationCompat_WearableExtender(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_WearableExtender with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$WearableExtender")
}

///|
pub impl Eq for NotificationCompat_WearableExtender with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_WearableExtender with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_WearableExtender with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_WearableExtender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_WearableExtender with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_WearableExtender with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_WearableExtender with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_WearableExtender with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_WearableExtender",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_WearableExtender with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_WearableExtender {
  fn as_notification_compat_wearable_extender(Self) -> NotificationCompat_WearableExtender
}

///|
pub impl IsNotificationCompat_WearableExtender for NotificationCompat_WearableExtender with fn as_notification_compat_wearable_extender(
  self,
) {
  self
}

///|
pub extend NotificationCompat_WearableExtender with IsNotificationCompat_WearableExtender::{
  as_notification_compat_wearable_extender,
}

///|
pub impl IsNotificationCompat_Extender for NotificationCompat_WearableExtender with fn as_notification_compat_extender(
  self,
) {
  NotificationCompat_Extender::from_jobject(self.0)
}

///|
pub extend NotificationCompat_WearableExtender with IsNotificationCompat_Extender::{
  as_notification_compat_extender,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_WearableExtender with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_WearableExtender with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#SCREEN_TIMEOUT_LONG>
pub const NotificationCompat_WearableExtender_SCREEN_TIMEOUT_LONG : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#SCREEN_TIMEOUT_SHORT>
pub const NotificationCompat_WearableExtender_SCREEN_TIMEOUT_SHORT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#SIZE_DEFAULT>
pub const NotificationCompat_WearableExtender_SIZE_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#SIZE_FULL_SCREEN>
pub const NotificationCompat_WearableExtender_SIZE_FULL_SCREEN : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#SIZE_LARGE>
pub const NotificationCompat_WearableExtender_SIZE_LARGE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#SIZE_MEDIUM>
pub const NotificationCompat_WearableExtender_SIZE_MEDIUM : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#SIZE_SMALL>
pub const NotificationCompat_WearableExtender_SIZE_SMALL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#SIZE_XSMALL>
pub const NotificationCompat_WearableExtender_SIZE_XSMALL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#UNSET_ACTION_INDEX>
pub const NotificationCompat_WearableExtender_UNSET_ACTION_INDEX : Int32 = -1

///|
let m_notification_compat_wearable_extender__actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getActions", b"()Ljava/util/List;",
  false,
)

///|
/// Get the wearable actions present on this notification.
/// signature: ()Ljava/util/List<Landroidx/core/app/NotificationCompat$Action;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getActions()>
pub fn NotificationCompat_WearableExtender::actions(
  self : NotificationCompat_WearableExtender,
) -> @JavaUtil.List[NotificationCompat_Action] {
  let value = m_notification_compat_wearable_extender__actions.invoke_obj_0(
    self.0,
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
let m_notification_compat_wearable_extender__add_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"addAction", b"(Landroidx/core/app/NotificationCompat$Action;)Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Add a wearable action to this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#addAction(androidx.core.app.NotificationCompat.Action)>
pub fn[T : IsNotificationCompat_Action] NotificationCompat_WearableExtender::add_action(
  self : NotificationCompat_WearableExtender,
  action : T,
) -> NotificationCompat_WearableExtender? {
  let value = m_notification_compat_wearable_extender__add_action.invoke_obj_obj(
    self.0,
    action.as_notification_compat_action().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_WearableExtender::from_jobject(obj))
  }
}

///|
let m_notification_compat_wearable_extender__add_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"addActions", b"(Ljava/util/List;)Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Adds wearable actions to this notification.
/// signature: (Ljava/util/List<Landroidx/core/app/NotificationCompat$Action;>;)Landroidx/core/app/NotificationCompat$WearableExtender;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#addActions(java.util.List)>
pub fn[T : @JavaUtil.IsList] NotificationCompat_WearableExtender::add_actions(
  self : NotificationCompat_WearableExtender,
  actions : T,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__add_actions.invoke_obj_obj(
    self.0,
    actions.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__add_page : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"addPage", b"(Landroid/app/Notification;)Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Add an additional page of content to display with this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#addPage(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat_WearableExtender::add_page(
  self : NotificationCompat_WearableExtender,
  page : T,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__add_page.invoke_obj_obj(
    self.0,
    page.as_notification().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__add_pages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"addPages", b"(Ljava/util/List;)Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Add additional pages of content to display with this notification.
/// signature: (Ljava/util/List<Landroid/app/Notification;>;)Landroidx/core/app/NotificationCompat$WearableExtender;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#addPages(java.util.List)>
pub fn[T : @JavaUtil.IsList] NotificationCompat_WearableExtender::add_pages(
  self : NotificationCompat_WearableExtender,
  pages : T,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__add_pages.invoke_obj_obj(
    self.0,
    pages.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getBackground", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Get a background image to be displayed behind the notification content.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getBackground()>
pub fn NotificationCompat_WearableExtender::background(
  self : NotificationCompat_WearableExtender,
) -> @AndroidGraphics.Bitmap? {
  let value = m_notification_compat_wearable_extender__background.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_notification_compat_wearable_extender__bridge_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getBridgeTag", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the bridge tag of the notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getBridgeTag()>
pub fn NotificationCompat_WearableExtender::bridge_tag(
  self : NotificationCompat_WearableExtender,
) -> String? {
  let value = m_notification_compat_wearable_extender__bridge_tag.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__clear_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"clearActions", b"()Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Clear all wearable actions present on this builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#clearActions()>
pub fn NotificationCompat_WearableExtender::clear_actions(
  self : NotificationCompat_WearableExtender,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__clear_actions.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__clear_pages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"clearPages", b"()Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Clear all additional pages present on this builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#clearPages()>
pub fn NotificationCompat_WearableExtender::clear_pages(
  self : NotificationCompat_WearableExtender,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__clear_pages.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"clone", b"()Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#clone()>
pub fn NotificationCompat_WearableExtender::clone(
  self : NotificationCompat_WearableExtender,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__clone.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__content_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getContentAction",
  b"()I", false,
)

///|
/// Get the index of the notification action, if any, that was specified as the primary action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getContentAction()>
pub fn NotificationCompat_WearableExtender::content_action(
  self : NotificationCompat_WearableExtender,
) -> Int32 {
  let value = m_notification_compat_wearable_extender__content_action.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__content_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getContentIcon", b"()I",
  false,
)

///|
/// Get an icon that goes with the content of this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getContentIcon()>
pub fn NotificationCompat_WearableExtender::content_icon(
  self : NotificationCompat_WearableExtender,
) -> Int32 {
  let value = m_notification_compat_wearable_extender__content_icon.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__content_icon_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getContentIconGravity",
  b"()I", false,
)

///|
/// Get the gravity that the content icon should have within the notification display.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getContentIconGravity()>
pub fn NotificationCompat_WearableExtender::content_icon_gravity(
  self : NotificationCompat_WearableExtender,
) -> Int32 {
  let value = m_notification_compat_wearable_extender__content_icon_gravity.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__content_intent_available_offline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getContentIntentAvailableOffline",
  b"()Z", false,
)

///|
/// Get whether the content intent is available when the wearable device is not connected to a companion device.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getContentIntentAvailableOffline()>
pub fn NotificationCompat_WearableExtender::content_intent_available_offline(
  self : NotificationCompat_WearableExtender,
) -> Bool {
  let value = m_notification_compat_wearable_extender__content_intent_available_offline.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__custom_content_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getCustomContentHeight",
  b"()I", false,
)

///|
/// Get the custom height in pixels for the display of this notification's content.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getCustomContentHeight()>
pub fn NotificationCompat_WearableExtender::custom_content_height(
  self : NotificationCompat_WearableExtender,
) -> Int32 {
  let value = m_notification_compat_wearable_extender__custom_content_height.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__custom_size_preset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getCustomSizePreset",
  b"()I", false,
)

///|
/// Get the custom size preset for the display of this notification out of the available presets found in `NotificationCompat.WearableExtender`, e.g.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getCustomSizePreset()>
pub fn NotificationCompat_WearableExtender::custom_size_preset(
  self : NotificationCompat_WearableExtender,
) -> Int32 {
  let value = m_notification_compat_wearable_extender__custom_size_preset.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__dismissal_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getDismissalId", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the dismissal id of the notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getDismissalId()>
pub fn NotificationCompat_WearableExtender::dismissal_id(
  self : NotificationCompat_WearableExtender,
) -> String? {
  let value = m_notification_compat_wearable_extender__dismissal_id.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__display_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getDisplayIntent",
  b"()Landroid/app/PendingIntent;", false,
)

///|
/// Get the intent to launch inside of an activity view when displaying this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getDisplayIntent()>
pub fn NotificationCompat_WearableExtender::display_intent(
  self : NotificationCompat_WearableExtender,
) -> @AndroidApp.PendingIntent? {
  let value = m_notification_compat_wearable_extender__display_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_notification_compat_wearable_extender__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"extend", b"(Landroidx/core/app/NotificationCompat$Builder;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Apply wearable extensions to a notification that is being built.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#extend(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_WearableExtender::extend_(
  self : NotificationCompat_WearableExtender,
  builder : T,
) -> NotificationCompat_Builder? {
  let value = m_notification_compat_wearable_extender__extend_.invoke_obj_obj(
    self.0,
    builder.as_notification_compat_builder().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_Builder::from_jobject(obj))
  }
}

///|
let m_notification_compat_wearable_extender__gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getGravity", b"()I",
  false,
)

///|
/// Get the gravity that this notification should have within the available viewport space.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getGravity()>
pub fn NotificationCompat_WearableExtender::gravity(
  self : NotificationCompat_WearableExtender,
) -> Int32 {
  let value = m_notification_compat_wearable_extender__gravity.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__hint_ambient_big_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getHintAmbientBigPicture",
  b"()Z", false,
)

///|
/// Get a hint that this notification's `BigPictureStyle` (if present) should be converted to low-bit and displayed in ambient mode, especially useful for barcodes and qr codes, as well
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getHintAmbientBigPicture()>
pub fn NotificationCompat_WearableExtender::hint_ambient_big_picture(
  self : NotificationCompat_WearableExtender,
) -> Bool {
  let value = m_notification_compat_wearable_extender__hint_ambient_big_picture.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__hint_avoid_background_clipping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getHintAvoidBackgroundClipping",
  b"()Z", false,
)

///|
/// Get a hint that this notification's background should not be clipped if possible, and should instead be resized to fully display on the screen, retaining the aspect ratio of the image.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getHintAvoidBackgroundClipping()>
pub fn NotificationCompat_WearableExtender::hint_avoid_background_clipping(
  self : NotificationCompat_WearableExtender,
) -> Bool {
  let value = m_notification_compat_wearable_extender__hint_avoid_background_clipping.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__hint_content_intent_launches_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getHintContentIntentLaunchesActivity",
  b"()Z", false,
)

///|
/// Get a hint that this notification's content intent will launch an `Activity` directly, telling the platform that it can generate the appropriate transitions
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getHintContentIntentLaunchesActivity()>
pub fn NotificationCompat_WearableExtender::hint_content_intent_launches_activity(
  self : NotificationCompat_WearableExtender,
) -> Bool {
  let value = m_notification_compat_wearable_extender__hint_content_intent_launches_activity.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__hint_hide_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getHintHideIcon", b"()Z",
  false,
)

///|
/// Get a hint that this notification's icon should not be displayed.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getHintHideIcon()>
pub fn NotificationCompat_WearableExtender::hint_hide_icon(
  self : NotificationCompat_WearableExtender,
) -> Bool {
  let value = m_notification_compat_wearable_extender__hint_hide_icon.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__hint_screen_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getHintScreenTimeout",
  b"()I", false,
)

///|
/// Get the duration, in milliseconds, that the screen should remain on for when this notification is displayed.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getHintScreenTimeout()>
pub fn NotificationCompat_WearableExtender::hint_screen_timeout(
  self : NotificationCompat_WearableExtender,
) -> Int32 {
  let value = m_notification_compat_wearable_extender__hint_screen_timeout.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__hint_show_background_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getHintShowBackgroundOnly",
  b"()Z", false,
)

///|
/// Get a visual hint that only the background image of this notification should be displayed, and other semantic content should be hidden.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getHintShowBackgroundOnly()>
pub fn NotificationCompat_WearableExtender::hint_show_background_only(
  self : NotificationCompat_WearableExtender,
) -> Bool {
  let value = m_notification_compat_wearable_extender__hint_show_background_only.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_wearable_extender__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"<init>", b"()V", false,
)

///|
/// Create a `NotificationCompat.WearableExtender` with default options.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#WearableExtender()>
pub fn NotificationCompat_WearableExtender::new() -> NotificationCompat_WearableExtender {
  let made = m_notification_compat_wearable_extender__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_wearable_extender__new_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"<init>", b"(Landroid/app/Notification;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#WearableExtender(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat_WearableExtender::new_notification(
  notification : T,
) -> NotificationCompat_WearableExtender {
  let made = m_notification_compat_wearable_extender__new_notification.invoke_new_obj(
    notification.as_notification().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_wearable_extender__pages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getPages", b"()Ljava/util/List;",
  false,
)

///|
/// Get the array of additional pages of content for displaying this notification.
/// signature: ()Ljava/util/List<Landroid/app/Notification;>;
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getPages()>
pub fn NotificationCompat_WearableExtender::pages(
  self : NotificationCompat_WearableExtender,
) -> @JavaUtil.List[@AndroidApp.Notification] {
  let value = m_notification_compat_wearable_extender__pages.invoke_obj_0(
    self.0,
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
let m_notification_compat_wearable_extender__set_background : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setBackground", b"(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Set a background image to be displayed behind the notification content.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setBackground(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] NotificationCompat_WearableExtender::set_background(
  self : NotificationCompat_WearableExtender,
  background : T?,
) -> NotificationCompat_WearableExtender {
  let held0 = match background {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  let value = m_notification_compat_wearable_extender__set_background.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_bridge_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setBridgeTag", b"(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Sets a bridge tag for this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setBridgeTag(java.lang.String)>
pub fn NotificationCompat_WearableExtender::set_bridge_tag(
  self : NotificationCompat_WearableExtender,
  bridge_tag : String?,
) -> NotificationCompat_WearableExtender {
  let args = m_notification_compat_wearable_extender__set_bridge_tag.borrow_args(
    1,
  )
  args.set_string_opt(0, bridge_tag)
  let value = m_notification_compat_wearable_extender__set_bridge_tag.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_compat_wearable_extender__set_bridge_tag.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_content_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setContentAction",
  b"(I)Landroidx/core/app/NotificationCompat$WearableExtender;", false,
)

///|
/// Set an action from this notification's actions as the primary action.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setContentAction(int)>
pub fn NotificationCompat_WearableExtender::set_content_action(
  self : NotificationCompat_WearableExtender,
  action_index : Int32,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__set_content_action.invoke_obj_i32(
    self.0,
    action_index,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_content_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setContentIcon", b"(I)Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Set an icon that goes with the content of this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setContentIcon(int)>
pub fn NotificationCompat_WearableExtender::set_content_icon(
  self : NotificationCompat_WearableExtender,
  icon : Int32,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__set_content_icon.invoke_obj_i32(
    self.0,
    icon,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_content_icon_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setContentIconGravity",
  b"(I)Landroidx/core/app/NotificationCompat$WearableExtender;", false,
)

///|
/// Set the gravity that the content icon should have within the notification display.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setContentIconGravity(int)>
pub fn NotificationCompat_WearableExtender::set_content_icon_gravity(
  self : NotificationCompat_WearableExtender,
  content_icon_gravity : Int32,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__set_content_icon_gravity.invoke_obj_i32(
    self.0,
    content_icon_gravity,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_content_intent_available_offline : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setContentIntentAvailableOffline",
  b"(Z)Landroidx/core/app/NotificationCompat$WearableExtender;", false,
)

///|
/// Set whether the content intent is available when the wearable device is not connected to a companion device.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setContentIntentAvailableOffline(boolean)>
pub fn NotificationCompat_WearableExtender::set_content_intent_available_offline(
  self : NotificationCompat_WearableExtender,
  content_intent_available_offline : Bool,
) -> NotificationCompat_WearableExtender {
  let args = m_notification_compat_wearable_extender__set_content_intent_available_offline.borrow_args(
    1,
  )
  args.set_bool(0, content_intent_available_offline)
  let value = m_notification_compat_wearable_extender__set_content_intent_available_offline.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_wearable_extender__set_content_intent_available_offline.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_custom_content_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setCustomContentHeight",
  b"(I)Landroidx/core/app/NotificationCompat$WearableExtender;", false,
)

///|
/// Set the custom height in pixels for the display of this notification's content.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setCustomContentHeight(int)>
pub fn NotificationCompat_WearableExtender::set_custom_content_height(
  self : NotificationCompat_WearableExtender,
  height : Int32,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__set_custom_content_height.invoke_obj_i32(
    self.0,
    height,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_custom_size_preset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setCustomSizePreset",
  b"(I)Landroidx/core/app/NotificationCompat$WearableExtender;", false,
)

///|
/// Set the custom size preset for the display of this notification out of the available presets found in `NotificationCompat.WearableExtender`, e.g.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setCustomSizePreset(int)>
pub fn NotificationCompat_WearableExtender::set_custom_size_preset(
  self : NotificationCompat_WearableExtender,
  size_preset : Int32,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__set_custom_size_preset.invoke_obj_i32(
    self.0,
    size_preset,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_dismissal_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setDismissalId", b"(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Sets the dismissal id for this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setDismissalId(java.lang.String)>
pub fn NotificationCompat_WearableExtender::set_dismissal_id(
  self : NotificationCompat_WearableExtender,
  dismissal_id : String?,
) -> NotificationCompat_WearableExtender {
  let args = m_notification_compat_wearable_extender__set_dismissal_id.borrow_args(
    1,
  )
  args.set_string_opt(0, dismissal_id)
  let value = m_notification_compat_wearable_extender__set_dismissal_id.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_compat_wearable_extender__set_dismissal_id.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_display_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setDisplayIntent",
  b"(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Set an intent to launch inside of an activity view when displaying this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setDisplayIntent(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] NotificationCompat_WearableExtender::set_display_intent(
  self : NotificationCompat_WearableExtender,
  intent : T?,
) -> NotificationCompat_WearableExtender {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_notification_compat_wearable_extender__set_display_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_gravity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setGravity", b"(I)Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Set the gravity that this notification should have within the available viewport space.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setGravity(int)>
pub fn NotificationCompat_WearableExtender::set_gravity(
  self : NotificationCompat_WearableExtender,
  gravity : Int32,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__set_gravity.invoke_obj_i32(
    self.0,
    gravity,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_hint_ambient_big_picture : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setHintAmbientBigPicture",
  b"(Z)Landroidx/core/app/NotificationCompat$WearableExtender;", false,
)

///|
/// Set a hint that this notification's `BigPictureStyle` (if present) should be converted to low-bit and displayed in ambient mode, especially useful for barcodes and qr codes, as well
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setHintAmbientBigPicture(boolean)>
pub fn NotificationCompat_WearableExtender::set_hint_ambient_big_picture(
  self : NotificationCompat_WearableExtender,
  hint_ambient_big_picture : Bool,
) -> NotificationCompat_WearableExtender {
  let args = m_notification_compat_wearable_extender__set_hint_ambient_big_picture.borrow_args(
    1,
  )
  args.set_bool(0, hint_ambient_big_picture)
  let value = m_notification_compat_wearable_extender__set_hint_ambient_big_picture.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_wearable_extender__set_hint_ambient_big_picture.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_hint_avoid_background_clipping : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setHintAvoidBackgroundClipping",
  b"(Z)Landroidx/core/app/NotificationCompat$WearableExtender;", false,
)

///|
/// Set a hint that this notification's background should not be clipped if possible, and should instead be resized to fully display on the screen, retaining the aspect ratio of the image.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setHintAvoidBackgroundClipping(boolean)>
pub fn NotificationCompat_WearableExtender::set_hint_avoid_background_clipping(
  self : NotificationCompat_WearableExtender,
  hint_avoid_background_clipping : Bool,
) -> NotificationCompat_WearableExtender {
  let args = m_notification_compat_wearable_extender__set_hint_avoid_background_clipping.borrow_args(
    1,
  )
  args.set_bool(0, hint_avoid_background_clipping)
  let value = m_notification_compat_wearable_extender__set_hint_avoid_background_clipping.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_wearable_extender__set_hint_avoid_background_clipping.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_hint_content_intent_launches_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setHintContentIntentLaunchesActivity",
  b"(Z)Landroidx/core/app/NotificationCompat$WearableExtender;", false,
)

///|
/// Set a hint that this notification's content intent will launch an `Activity` directly, telling the platform that it can generate the appropriate transitions.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setHintContentIntentLaunchesActivity(boolean)>
pub fn NotificationCompat_WearableExtender::set_hint_content_intent_launches_activity(
  self : NotificationCompat_WearableExtender,
  hint_content_intent_launches_activity : Bool,
) -> NotificationCompat_WearableExtender {
  let args = m_notification_compat_wearable_extender__set_hint_content_intent_launches_activity.borrow_args(
    1,
  )
  args.set_bool(0, hint_content_intent_launches_activity)
  let value = m_notification_compat_wearable_extender__set_hint_content_intent_launches_activity.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_wearable_extender__set_hint_content_intent_launches_activity.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_hint_hide_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setHintHideIcon", b"(Z)Landroidx/core/app/NotificationCompat$WearableExtender;",
  false,
)

///|
/// Set a hint that this notification's icon should not be displayed.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setHintHideIcon(boolean)>
pub fn NotificationCompat_WearableExtender::set_hint_hide_icon(
  self : NotificationCompat_WearableExtender,
  hint_hide_icon : Bool,
) -> NotificationCompat_WearableExtender {
  let args = m_notification_compat_wearable_extender__set_hint_hide_icon.borrow_args(
    1,
  )
  args.set_bool(0, hint_hide_icon)
  let value = m_notification_compat_wearable_extender__set_hint_hide_icon.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_wearable_extender__set_hint_hide_icon.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_hint_screen_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setHintScreenTimeout",
  b"(I)Landroidx/core/app/NotificationCompat$WearableExtender;", false,
)

///|
/// Set a hint that the screen should remain on for at least this duration when this notification is displayed on the screen.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setHintScreenTimeout(int)>
pub fn NotificationCompat_WearableExtender::set_hint_screen_timeout(
  self : NotificationCompat_WearableExtender,
  timeout : Int32,
) -> NotificationCompat_WearableExtender {
  let value = m_notification_compat_wearable_extender__set_hint_screen_timeout.invoke_obj_i32(
    self.0,
    timeout,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_hint_show_background_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setHintShowBackgroundOnly",
  b"(Z)Landroidx/core/app/NotificationCompat$WearableExtender;", false,
)

///|
/// Set a visual hint that only the background image of this notification should be displayed, and other semantic content should be hidden.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setHintShowBackgroundOnly(boolean)>
pub fn NotificationCompat_WearableExtender::set_hint_show_background_only(
  self : NotificationCompat_WearableExtender,
  hint_show_background_only : Bool,
) -> NotificationCompat_WearableExtender {
  let args = m_notification_compat_wearable_extender__set_hint_show_background_only.borrow_args(
    1,
  )
  args.set_bool(0, hint_show_background_only)
  let value = m_notification_compat_wearable_extender__set_hint_show_background_only.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_wearable_extender__set_hint_show_background_only.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__set_start_scroll_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"setStartScrollBottom",
  b"(Z)Landroidx/core/app/NotificationCompat$WearableExtender;", false,
)

///|
/// Set whether the scrolling position for the contents of this notification should start at the bottom of the contents instead of the top when the contents are too long to display within
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#setStartScrollBottom(boolean)>
pub fn NotificationCompat_WearableExtender::set_start_scroll_bottom(
  self : NotificationCompat_WearableExtender,
  start_scroll_bottom : Bool,
) -> NotificationCompat_WearableExtender {
  let args = m_notification_compat_wearable_extender__set_start_scroll_bottom.borrow_args(
    1,
  )
  args.set_bool(0, start_scroll_bottom)
  let value = m_notification_compat_wearable_extender__set_start_scroll_bottom.invoke_obj(
    self.0,
    args,
  )
  m_notification_compat_wearable_extender__set_start_scroll_bottom.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_WearableExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_WearableExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_wearable_extender__start_scroll_bottom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$WearableExtender", b"getStartScrollBottom",
  b"()Z", false,
)

///|
/// Get whether the scrolling position for the contents of this notification should start at the bottom of the contents instead of the top when the contents are too long to display within
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.WearableExtender#getStartScrollBottom()>
pub fn NotificationCompat_WearableExtender::start_scroll_bottom(
  self : NotificationCompat_WearableExtender,
) -> Bool {
  let value = m_notification_compat_wearable_extender__start_scroll_bottom.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_WearableExtender::cast(
  obj : T,
) -> NotificationCompat_WearableExtender? {
  @JniRuntime.cast(obj.as_jobject())
}
