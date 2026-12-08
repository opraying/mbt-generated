///|
/// A representation of settings that apply to a collection of similarly themed notifications.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat>
/// java: androidx.core.app.NotificationChannelCompat
pub struct NotificationChannelCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationChannelCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationChannelCompat with fn from_jobject(
  obj,
) {
  NotificationChannelCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationChannelCompat with fn static_class_name() {
  Some(b"androidx/core/app/NotificationChannelCompat")
}

///|
pub impl Eq for NotificationChannelCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationChannelCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationChannelCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationChannelCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationChannelCompat with Eq::{equal, not_equal}

///|
pub extend NotificationChannelCompat with Hash::{hash_combine, hash}

///|
pub extend NotificationChannelCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationChannelCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationChannelCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationChannelCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationChannelCompat {
  fn as_notification_channel_compat(Self) -> NotificationChannelCompat
}

///|
pub impl IsNotificationChannelCompat for NotificationChannelCompat with fn as_notification_channel_compat(
  self,
) {
  self
}

///|
pub extend NotificationChannelCompat with IsNotificationChannelCompat::{
  as_notification_channel_compat,
}

///|
pub impl @JavaLang.IsObject for NotificationChannelCompat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationChannelCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#DEFAULT_CHANNEL_ID>
pub const NotificationChannelCompat_DEFAULT_CHANNEL_ID : String = "miscellaneous"

///|
let m_notification_channel_compat__audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"getAudioAttributes", b"()Landroid/media/AudioAttributes;",
  false,
)

///|
/// Returns the audio attributes for sound played by notifications posted to this channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#getAudioAttributes()>
pub fn NotificationChannelCompat::audio_attributes(
  self : NotificationChannelCompat,
) -> @AndroidMedia.AudioAttributes? {
  let value = m_notification_channel_compat__audio_attributes.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidMedia.AudioAttributes::from_jobject(obj))
  }
}

///|
let m_notification_channel_compat__can_bubble : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"canBubble", b"()Z", false,
)

///|
/// Returns whether notifications posted to this channel are allowed to display outside of the notification shade, in a floating window on top of other apps.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#canBubble()>
pub fn NotificationChannelCompat::can_bubble(
  self : NotificationChannelCompat,
) -> Bool {
  let value = m_notification_channel_compat__can_bubble.invoke_bool_0(self.0)
  value
}

///|
let m_notification_channel_compat__can_bypass_dnd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"canBypassDnd", b"()Z", false,
)

///|
/// Whether or not notifications posted to this channel can bypass the Do Not Disturb `android.app.NotificationManager#INTERRUPTION_FILTER_PRIORITY` mode.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#canBypassDnd()>
pub fn NotificationChannelCompat::can_bypass_dnd(
  self : NotificationChannelCompat,
) -> Bool {
  let value = m_notification_channel_compat__can_bypass_dnd.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_channel_compat__can_show_badge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"canShowBadge", b"()Z", false,
)

///|
/// Returns whether notifications posted to this channel can appear as badges in a Launcher application.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#canShowBadge()>
pub fn NotificationChannelCompat::can_show_badge(
  self : NotificationChannelCompat,
) -> Bool {
  let value = m_notification_channel_compat__can_show_badge.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_channel_compat__conversation_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"getConversationId", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the `ShortcutInfoCompat#getId() id` of the conversation backing this channel, if it's associated with a conversation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#getConversationId()>
pub fn NotificationChannelCompat::conversation_id(
  self : NotificationChannelCompat,
) -> String? {
  let value = m_notification_channel_compat__conversation_id.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_channel_compat__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"getDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the user visible description of this channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#getDescription()>
pub fn NotificationChannelCompat::description(
  self : NotificationChannelCompat,
) -> String? {
  let value = m_notification_channel_compat__description.invoke_string_0(self.0)
  value
}

///|
let m_notification_channel_compat__group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"getGroup", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns what group this channel belongs to.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#getGroup()>
pub fn NotificationChannelCompat::group(
  self : NotificationChannelCompat,
) -> String? {
  let value = m_notification_channel_compat__group.invoke_string_0(self.0)
  value
}

///|
let m_notification_channel_compat__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"getId", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the id of this channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#getId()>
pub fn NotificationChannelCompat::id(
  self : NotificationChannelCompat,
) -> String {
  let value = m_notification_channel_compat__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_notification_channel_compat__importance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"getImportance", b"()I", false,
)

///|
/// Returns the user specified importance e.g.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#getImportance()>
pub fn NotificationChannelCompat::importance(
  self : NotificationChannelCompat,
) -> Int32 {
  let value = m_notification_channel_compat__importance.invoke_i32_0(self.0)
  value
}

///|
let m_notification_channel_compat__is_important_conversation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"isImportantConversation", b"()Z",
  false,
)

///|
/// Whether or not notifications in this conversation are considered important.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#isImportantConversation()>
pub fn NotificationChannelCompat::is_important_conversation(
  self : NotificationChannelCompat,
) -> Bool {
  let value = m_notification_channel_compat__is_important_conversation.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_channel_compat__light_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"getLightColor", b"()I", false,
)

///|
/// Returns the notification light color for notifications posted to this channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#getLightColor()>
pub fn NotificationChannelCompat::light_color(
  self : NotificationChannelCompat,
) -> Int32 {
  let value = m_notification_channel_compat__light_color.invoke_i32_0(self.0)
  value
}

///|
let m_notification_channel_compat__lockscreen_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"getLockscreenVisibility", b"()I",
  false,
)

///|
/// Returns whether or not notifications posted to this channel are shown on the lockscreen in full or redacted form.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#getLockscreenVisibility()>
pub fn NotificationChannelCompat::lockscreen_visibility(
  self : NotificationChannelCompat,
) -> Int32 {
  let value = m_notification_channel_compat__lockscreen_visibility.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_channel_compat__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"getName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the user visible name of this channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#getName()>
pub fn NotificationChannelCompat::name(
  self : NotificationChannelCompat,
) -> @JavaLang.CharSequence? {
  let value = m_notification_channel_compat__name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_channel_compat__parent_channel_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"getParentChannelId", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the `#getId() id` of the parent notification channel to this channel, if it's a conversation related channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#getParentChannelId()>
pub fn NotificationChannelCompat::parent_channel_id(
  self : NotificationChannelCompat,
) -> String? {
  let value = m_notification_channel_compat__parent_channel_id.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_channel_compat__should_show_lights : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"shouldShowLights", b"()Z", false,
)

///|
/// Returns whether notifications posted to this channel trigger notification lights.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#shouldShowLights()>
pub fn NotificationChannelCompat::should_show_lights(
  self : NotificationChannelCompat,
) -> Bool {
  let value = m_notification_channel_compat__should_show_lights.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_channel_compat__should_vibrate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"shouldVibrate", b"()Z", false,
)

///|
/// Returns whether notifications posted to this channel always vibrate.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#shouldVibrate()>
pub fn NotificationChannelCompat::should_vibrate(
  self : NotificationChannelCompat,
) -> Bool {
  let value = m_notification_channel_compat__should_vibrate.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_channel_compat__sound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"getSound", b"()Landroid/net/Uri;",
  false,
)

///|
/// Returns the notification sound for this channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#getSound()>
pub fn NotificationChannelCompat::sound(
  self : NotificationChannelCompat,
) -> @AndroidNet.Uri? {
  let value = m_notification_channel_compat__sound.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_notification_channel_compat__to_builder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"toBuilder", b"()Landroidx/core/app/NotificationChannelCompat$Builder;",
  false,
)

///|
/// Creates a `Builder` instance with all the writeable property values of this instance.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#toBuilder()>
pub fn NotificationChannelCompat::to_builder(
  self : NotificationChannelCompat,
) -> NotificationChannelCompat_Builder {
  let value = m_notification_channel_compat__to_builder.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationChannelCompat_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationChannelCompat_Builder::from_jobject(obj)
  }
}

///|
let m_notification_channel_compat__vibration_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationChannelCompat", b"getVibrationPattern", b"()[J",
  false,
)

///|
/// Returns the vibration pattern for notifications posted to this channel.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationChannelCompat#getVibrationPattern()>
pub fn NotificationChannelCompat::vibration_pattern(
  self : NotificationChannelCompat,
) -> @JniRuntime.JLongArray? {
  let value = m_notification_channel_compat__vibration_pattern.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JLongArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationChannelCompat::cast(
  obj : T,
) -> NotificationChannelCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
