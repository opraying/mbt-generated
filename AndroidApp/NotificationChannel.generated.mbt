///|
/// A representation of settings that apply to a collection of similarly themed notifications.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel>
/// java: android.app.NotificationChannel
pub struct NotificationChannel(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationChannel with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationChannel with fn from_jobject(
  obj,
) {
  NotificationChannel(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationChannel with fn static_class_name() {
  Some(b"android/app/NotificationChannel")
}

///|
pub impl Eq for NotificationChannel with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationChannel with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationChannel with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationChannel with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationChannel with Eq::{equal, not_equal}

///|
pub extend NotificationChannel with Hash::{hash_combine, hash}

///|
pub extend NotificationChannel with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationChannel with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationChannel",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationChannel with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationChannel {
  fn as_notification_channel(Self) -> NotificationChannel
}

///|
pub impl IsNotificationChannel for NotificationChannel with fn as_notification_channel(
  self,
) {
  self
}

///|
pub extend NotificationChannel with IsNotificationChannel::{
  as_notification_channel,
}

///|
pub impl @AndroidOs.IsParcelable for NotificationChannel with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend NotificationChannel with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for NotificationChannel with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationChannel with @JavaLang.IsObject::{as_object}

///|
let f_notification_channel__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/app/NotificationChannel", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/app/NotificationChannel;>;
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#CREATOR>
pub fn NotificationChannel::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_notification_channel__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#DEFAULT_CHANNEL_ID>
pub const NotificationChannel_DEFAULT_CHANNEL_ID : String = "miscellaneous"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#EDIT_CONVERSATION>
pub const NotificationChannel_EDIT_CONVERSATION : String = "conversation"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#EDIT_IMPORTANCE>
pub const NotificationChannel_EDIT_IMPORTANCE : String = "importance"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#EDIT_LAUNCHER>
pub const NotificationChannel_EDIT_LAUNCHER : String = "launcher"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#EDIT_LOCKED_DEVICE>
pub const NotificationChannel_EDIT_LOCKED_DEVICE : String = "locked"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#EDIT_SOUND>
pub const NotificationChannel_EDIT_SOUND : String = "sound"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#EDIT_VIBRATION>
pub const NotificationChannel_EDIT_VIBRATION : String = "vibration"

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#EDIT_ZEN>
pub const NotificationChannel_EDIT_ZEN : String = "zen"

///|
let m_notification_channel__audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getAudioAttributes", b"()Landroid/media/AudioAttributes;",
  false,
)

///|
/// Returns the audio attributes for sound played by notifications posted to this channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getAudioAttributes()>
pub fn NotificationChannel::audio_attributes(
  self : NotificationChannel,
) -> @AndroidMedia.AudioAttributes? {
  let value = m_notification_channel__audio_attributes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidMedia.AudioAttributes::from_jobject(obj))
  }
}

///|
let m_notification_channel__can_bubble : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"canBubble", b"()Z", false,
)

///|
/// Returns whether notifications posted to this channel are allowed to display outside of the notification shade, in a floating window on top of other apps.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#canBubble()>
pub fn NotificationChannel::can_bubble(
  self : NotificationChannel,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_channel__can_bubble.invoke_bool_0(self.0)
  value
}

///|
pub fn NotificationChannel::can_bubble_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_channel__can_bypass_dnd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"canBypassDnd", b"()Z", false,
)

///|
/// Whether or not notifications posted to this channel can bypass the Do Not Disturb `NotificationManager#INTERRUPTION_FILTER_PRIORITY` mode when the active policy allows priority channels
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#canBypassDnd()>
pub fn NotificationChannel::can_bypass_dnd(self : NotificationChannel) -> Bool {
  let value = m_notification_channel__can_bypass_dnd.invoke_bool_0(self.0)
  value
}

///|
let m_notification_channel__can_show_badge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"canShowBadge", b"()Z", false,
)

///|
/// Returns whether notifications posted to this channel can appear as badges in a Launcher application.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#canShowBadge()>
pub fn NotificationChannel::can_show_badge(self : NotificationChannel) -> Bool {
  let value = m_notification_channel__can_show_badge.invoke_bool_0(self.0)
  value
}

///|
let m_notification_channel__conversation_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getConversationId", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the `ShortcutInfo#getId() id` of the conversation backing this channel, if it's associated with a conversation.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getConversationId()>
pub fn NotificationChannel::conversation_id(
  self : NotificationChannel,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_notification_channel__conversation_id.invoke_string_0(self.0)
  value
}

///|
pub fn NotificationChannel::conversation_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_channel__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#describeContents()>
pub fn NotificationChannel::describe_contents(
  self : NotificationChannel,
) -> Int32 {
  let value = m_notification_channel__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_notification_channel__description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getDescription", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the user visible description of this channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getDescription()>
pub fn NotificationChannel::description(self : NotificationChannel) -> String? {
  let value = m_notification_channel__description.invoke_string_0(self.0)
  value
}

///|
let m_notification_channel__enable_lights : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"enableLights", b"(Z)V", false,
)

///|
/// Sets whether notifications posted to this channel should display notification lights, on devices that support that feature.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#enableLights(boolean)>
pub fn NotificationChannel::enable_lights(
  self : NotificationChannel,
  lights : Bool,
) -> Unit {
  m_notification_channel__enable_lights.invoke_void_bool(self.0, lights)
}

///|
let m_notification_channel__enable_vibration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"enableVibration", b"(Z)V", false,
)

///|
/// Sets whether notification posted to this channel should vibrate.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#enableVibration(boolean)>
pub fn NotificationChannel::enable_vibration(
  self : NotificationChannel,
  vibration : Bool,
) -> Unit {
  m_notification_channel__enable_vibration.invoke_void_bool(self.0, vibration)
}

///|
let m_notification_channel__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NotificationChannel::equals(
  self : NotificationChannel,
  o : T?,
) -> Bool {
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_notification_channel__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_notification_channel__group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getGroup", b"()Ljava/lang/String;", false,
)

///|
/// Returns what group this channel belongs to.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getGroup()>
pub fn NotificationChannel::group(self : NotificationChannel) -> String? {
  let value = m_notification_channel__group.invoke_string_0(self.0)
  value
}

///|
let m_notification_channel__has_user_set_importance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"hasUserSetImportance", b"()Z", false,
)

///|
/// Returns whether the user has chosen the importance of this channel, either to affirm the initial selection from the app, or changed it to be higher or lower.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#hasUserSetImportance()>
pub fn NotificationChannel::has_user_set_importance(
  self : NotificationChannel,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_notification_channel__has_user_set_importance.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn NotificationChannel::has_user_set_importance_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_channel__has_user_set_sound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"hasUserSetSound", b"()Z", false,
)

///|
/// Returns whether the user has chosen the sound of this channel.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#hasUserSetSound()>
pub fn NotificationChannel::has_user_set_sound(
  self : NotificationChannel,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_notification_channel__has_user_set_sound.invoke_bool_0(self.0)
  value
}

///|
pub fn NotificationChannel::has_user_set_sound_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_channel__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#hashCode()>
pub fn NotificationChannel::hash_code(self : NotificationChannel) -> Int32 {
  let value = m_notification_channel__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_notification_channel__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getId", b"()Ljava/lang/String;", false,
)

///|
/// Returns the id of this channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getId()>
pub fn NotificationChannel::id(self : NotificationChannel) -> String? {
  let value = m_notification_channel__id.invoke_string_0(self.0)
  value
}

///|
let m_notification_channel__importance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getImportance", b"()I", false,
)

///|
/// Returns the user specified importance e.g.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getImportance()>
pub fn NotificationChannel::importance(self : NotificationChannel) -> Int32 {
  let value = m_notification_channel__importance.invoke_i32_0(self.0)
  value
}

///|
let m_notification_channel__is_blockable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"isBlockable", b"()Z", false,
)

///|
/// Returns whether this channel is always blockable, even if the app is 'fixed' as non-blockable.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#isBlockable()>
pub fn NotificationChannel::is_blockable(
  self : NotificationChannel,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_notification_channel__is_blockable.invoke_bool_0(self.0)
  value
}

///|
pub fn NotificationChannel::is_blockable_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_notification_channel__is_conversation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"isConversation", b"()Z", false,
)

///|
/// Whether or not this channel represents a conversation.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#isConversation()>
pub fn NotificationChannel::is_conversation(
  self : NotificationChannel,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification_channel__is_conversation.invoke_bool_0(self.0)
  value
}

///|
pub fn NotificationChannel::is_conversation_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_channel__is_demoted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"isDemoted", b"()Z", false,
)

///|
/// Returns whether the user has decided that this channel does not represent a conversation.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#isDemoted()>
pub fn NotificationChannel::is_demoted(
  self : NotificationChannel,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_notification_channel__is_demoted.invoke_bool_0(self.0)
  value
}

///|
pub fn NotificationChannel::is_demoted_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_notification_channel__is_important_conversation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"isImportantConversation", b"()Z", false,
)

///|
/// Whether or not notifications in this conversation are considered important.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#isImportantConversation()>
pub fn NotificationChannel::is_important_conversation(
  self : NotificationChannel,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_notification_channel__is_important_conversation.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn NotificationChannel::is_important_conversation_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_channel__light_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getLightColor", b"()I", false,
)

///|
/// Returns the notification light color for notifications posted to this channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getLightColor()>
pub fn NotificationChannel::light_color(self : NotificationChannel) -> Int32 {
  let value = m_notification_channel__light_color.invoke_i32_0(self.0)
  value
}

///|
let m_notification_channel__lockscreen_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getLockscreenVisibility", b"()I", false,
)

///|
/// Returns whether or not notifications posted to this channel are shown on the lockscreen in full or redacted form.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getLockscreenVisibility()>
pub fn NotificationChannel::lockscreen_visibility(
  self : NotificationChannel,
) -> Int32 {
  let value = m_notification_channel__lockscreen_visibility.invoke_i32_0(self.0)
  value
}

///|
let m_notification_channel__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getName", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Returns the user visible name of this channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getName()>
pub fn NotificationChannel::name(
  self : NotificationChannel,
) -> @JavaLang.CharSequence? {
  let value = m_notification_channel__name.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_channel__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"<init>", b"(Ljava/lang/String;Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// Creates a notification channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#NotificationChannel(java.lang.String,%20java.lang.CharSequence,%20int)>
pub fn[T : @JavaLang.ToCharSequence] NotificationChannel::new(
  id : String,
  name : T,
  importance : Int32,
) -> NotificationChannel {
  let args = m_notification_channel__new.borrow_args(3)
  args.set_string(0, id)
  let held1 = name.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, importance)
  let made = m_notification_channel__new.invoke_new(args)
  args.drop_locals()
  m_notification_channel__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NotificationChannel::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationChannel::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_channel__parent_channel_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getParentChannelId", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the `#getId() id` of the parent notification channel to this channel, if it's a conversation related channel.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getParentChannelId()>
pub fn NotificationChannel::parent_channel_id(
  self : NotificationChannel,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_notification_channel__parent_channel_id.invoke_string_0(self.0)
  value
}

///|
pub fn NotificationChannel::parent_channel_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_channel__set_allow_bubbles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setAllowBubbles", b"(Z)V", false,
)

///|
/// As of Android 11 this value is no longer respected.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setAllowBubbles(boolean)>
pub fn NotificationChannel::set_allow_bubbles(
  self : NotificationChannel,
  allow_bubbles : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_notification_channel__set_allow_bubbles.invoke_void_bool(
    self.0,
    allow_bubbles,
  )
}

///|
pub fn NotificationChannel::set_allow_bubbles_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_notification_channel__set_blockable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setBlockable", b"(Z)V", false,
)

///|
/// Allows users to block notifications sent through this channel, if this channel belongs to a package that otherwise would have notifications "fixed" as enabled.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setBlockable(boolean)>
pub fn NotificationChannel::set_blockable(
  self : NotificationChannel,
  blockable : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_notification_channel__set_blockable.invoke_void_bool(self.0, blockable)
}

///|
pub fn NotificationChannel::set_blockable_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_notification_channel__set_bypass_dnd : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setBypassDnd", b"(Z)V", false,
)

///|
/// Sets whether or not notifications posted to this channel can interrupt the user in `android.app.NotificationManager.Policy#INTERRUPTION_FILTER_PRIORITY` mode.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setBypassDnd(boolean)>
pub fn NotificationChannel::set_bypass_dnd(
  self : NotificationChannel,
  bypass_dnd : Bool,
) -> Unit {
  m_notification_channel__set_bypass_dnd.invoke_void_bool(self.0, bypass_dnd)
}

///|
let m_notification_channel__set_conversation_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setConversationId", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Sets this channel as being converastion-centric.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setConversationId(java.lang.String,%20java.lang.String)>
pub fn NotificationChannel::set_conversation_id(
  self : NotificationChannel,
  parent_channel_id : String,
  conversation_id : String,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_notification_channel__set_conversation_id.borrow_args(2)
  args.set_string(0, parent_channel_id)
  args.set_string(1, conversation_id)
  m_notification_channel__set_conversation_id.invoke_void(self.0, args)
  args.drop_locals()
  m_notification_channel__set_conversation_id.release_args()
}

///|
pub fn NotificationChannel::set_conversation_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_notification_channel__set_description : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setDescription", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Sets the user visible description of this channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setDescription(java.lang.String)>
pub fn NotificationChannel::set_description(
  self : NotificationChannel,
  description : String,
) -> Unit {
  let args = m_notification_channel__set_description.borrow_args(1)
  args.set_string(0, description)
  m_notification_channel__set_description.invoke_void(self.0, args)
  args.drop_locals()
  m_notification_channel__set_description.release_args()
}

///|
let m_notification_channel__set_group : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setGroup", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets what group this channel belongs to.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setGroup(java.lang.String)>
pub fn NotificationChannel::set_group(
  self : NotificationChannel,
  group_id : String,
) -> Unit {
  let args = m_notification_channel__set_group.borrow_args(1)
  args.set_string(0, group_id)
  m_notification_channel__set_group.invoke_void(self.0, args)
  args.drop_locals()
  m_notification_channel__set_group.release_args()
}

///|
let m_notification_channel__set_importance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setImportance", b"(I)V", false,
)

///|
/// Sets the level of interruption of this notification channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setImportance(int)>
pub fn NotificationChannel::set_importance(
  self : NotificationChannel,
  importance : Int32,
) -> Unit {
  m_notification_channel__set_importance.invoke_void_i32(self.0, importance)
}

///|
let m_notification_channel__set_light_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setLightColor", b"(I)V", false,
)

///|
/// Sets the notification light color for notifications posted to this channel, if lights are `#enableLights(boolean) enabled` on this channel and the device supports that feature.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setLightColor(int)>
pub fn NotificationChannel::set_light_color(
  self : NotificationChannel,
  argb : Int32,
) -> Unit {
  m_notification_channel__set_light_color.invoke_void_i32(self.0, argb)
}

///|
let m_notification_channel__set_lockscreen_visibility : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setLockscreenVisibility", b"(I)V", false,
)

///|
/// Sets whether notifications posted to this channel appear on the lockscreen or not, and if so, whether they appear in a redacted form.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setLockscreenVisibility(int)>
pub fn NotificationChannel::set_lockscreen_visibility(
  self : NotificationChannel,
  lockscreen_visibility : Int32,
) -> Unit {
  m_notification_channel__set_lockscreen_visibility.invoke_void_i32(
    self.0,
    lockscreen_visibility,
  )
}

///|
let m_notification_channel__set_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setName", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Sets the user visible name of this channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setName(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationChannel::set_name(
  self : NotificationChannel,
  name : T,
) -> Unit {
  m_notification_channel__set_name.invoke_void_obj(
    self.0,
    name.to_char_sequence(),
  )
}

///|
let m_notification_channel__set_show_badge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setShowBadge", b"(Z)V", false,
)

///|
/// Sets whether notifications posted to this channel can appear as application icon badges in a Launcher.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setShowBadge(boolean)>
pub fn NotificationChannel::set_show_badge(
  self : NotificationChannel,
  show_badge : Bool,
) -> Unit {
  m_notification_channel__set_show_badge.invoke_void_bool(self.0, show_badge)
}

///|
let m_notification_channel__set_sound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setSound", b"(Landroid/net/Uri;Landroid/media/AudioAttributes;)V",
  false,
)

///|
/// Sets the sound that should be played for notifications posted to this channel and its audio attributes.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setSound(android.net.Uri,%20android.media.AudioAttributes)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidMedia.IsAudioAttributes] NotificationChannel::set_sound(
  self : NotificationChannel,
  sound : T0,
  audio_attributes : T1,
) -> Unit {
  m_notification_channel__set_sound.invoke_void_obj_obj(
    self.0,
    sound.as_uri().as_jobject(),
    audio_attributes.as_audio_attributes().as_jobject(),
  )
}

///|
let m_notification_channel__set_vibration_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setVibrationEffect", b"(Landroid/os/VibrationEffect;)V",
  false,
)

///|
/// Sets a `VibrationEffect` for notifications posted to this channel.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setVibrationEffect(android.os.VibrationEffect)>
pub fn[T : @AndroidOs.IsVibrationEffect] NotificationChannel::set_vibration_effect(
  self : NotificationChannel,
  effect : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let held0 = match effect {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_vibration_effect().as_jobject()
  }
  m_notification_channel__set_vibration_effect.invoke_void_obj(self.0, held0)
}

///|
pub fn NotificationChannel::set_vibration_effect_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_channel__set_vibration_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"setVibrationPattern", b"([J)V", false,
)

///|
/// Sets the vibration pattern for notifications posted to this channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#setVibrationPattern(long[])>
pub fn NotificationChannel::set_vibration_pattern(
  self : NotificationChannel,
  vibration_pattern : @JniRuntime.JLongArray,
) -> Unit {
  m_notification_channel__set_vibration_pattern.invoke_void_obj(
    self.0,
    vibration_pattern.as_jobject(),
  )
}

///|
let m_notification_channel__should_show_lights : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"shouldShowLights", b"()Z", false,
)

///|
/// Returns whether notifications posted to this channel trigger notification lights.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#shouldShowLights()>
pub fn NotificationChannel::should_show_lights(
  self : NotificationChannel,
) -> Bool {
  let value = m_notification_channel__should_show_lights.invoke_bool_0(self.0)
  value
}

///|
let m_notification_channel__should_vibrate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"shouldVibrate", b"()Z", false,
)

///|
/// Returns whether notifications posted to this channel always vibrate.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#shouldVibrate()>
pub fn NotificationChannel::should_vibrate(self : NotificationChannel) -> Bool {
  let value = m_notification_channel__should_vibrate.invoke_bool_0(self.0)
  value
}

///|
let m_notification_channel__sound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getSound", b"()Landroid/net/Uri;", false,
)

///|
/// Returns the notification sound for this channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getSound()>
pub fn NotificationChannel::sound(
  self : NotificationChannel,
) -> @AndroidNet.Uri? {
  let value = m_notification_channel__sound.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Uri::from_jobject(obj))
  }
}

///|
let m_notification_channel__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#toString()>
pub fn NotificationChannel::to_string_(self : NotificationChannel) -> String? {
  let value = m_notification_channel__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_notification_channel__vibration_effect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getVibrationEffect", b"()Landroid/os/VibrationEffect;",
  false,
)

///|
/// Returns the `VibrationEffect` for notifications posted to this channel.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getVibrationEffect()>
pub fn NotificationChannel::vibration_effect(
  self : NotificationChannel,
) -> @AndroidOs.VibrationEffect? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_notification_channel__vibration_effect.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.VibrationEffect::from_jobject(obj))
  }
}

///|
pub fn NotificationChannel::vibration_effect_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_notification_channel__vibration_pattern : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"getVibrationPattern", b"()[J", false,
)

///|
/// Returns the vibration pattern for notifications posted to this channel.
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#getVibrationPattern()>
pub fn NotificationChannel::vibration_pattern(
  self : NotificationChannel,
) -> @JniRuntime.JLongArray? {
  let value = m_notification_channel__vibration_pattern.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JLongArray::from_jobject(obj))
  }
}

///|
let m_notification_channel__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/NotificationChannel", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/app/NotificationChannel#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] NotificationChannel::write_to_parcel(
  self : NotificationChannel,
  dest : T,
  flags : Int32,
) -> Unit {
  m_notification_channel__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationChannel::cast(
  obj : T,
) -> NotificationChannel? {
  @JniRuntime.cast(obj.as_jobject())
}
