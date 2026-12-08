///|
/// A class which holds the unread messages from a conversation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation>
/// java: androidx.core.app.NotificationCompat$CarExtender$UnreadConversation
pub struct NotificationCompat_CarExtender_UnreadConversation(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CarExtender_UnreadConversation with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CarExtender_UnreadConversation with fn from_jobject(
  obj,
) {
  NotificationCompat_CarExtender_UnreadConversation(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CarExtender_UnreadConversation with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation")
}

///|
pub impl Eq for NotificationCompat_CarExtender_UnreadConversation with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_CarExtender_UnreadConversation with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_CarExtender_UnreadConversation with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation with Eq::{
  equal,
  not_equal,
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationCompat_CarExtender_UnreadConversation with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_CarExtender_UnreadConversation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNotificationCompat_CarExtender_UnreadConversation {
  fn as_notification_compat_car_extender_unread_conversation(Self) -> NotificationCompat_CarExtender_UnreadConversation
}

///|
pub impl IsNotificationCompat_CarExtender_UnreadConversation for NotificationCompat_CarExtender_UnreadConversation with fn as_notification_compat_car_extender_unread_conversation(
  self,
) {
  self
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation with IsNotificationCompat_CarExtender_UnreadConversation::{
  as_notification_compat_car_extender_unread_conversation,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_CarExtender_UnreadConversation with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_car_extender_unread_conversation__latest_timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation", b"getLatestTimestamp",
  b"()J", false,
)

///|
/// Gets the timestamp of the conversation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation#getLatestTimestamp()>
pub fn NotificationCompat_CarExtender_UnreadConversation::latest_timestamp(
  self : NotificationCompat_CarExtender_UnreadConversation,
) -> Int64 {
  let value = m_notification_compat_car_extender_unread_conversation__latest_timestamp.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_car_extender_unread_conversation__messages : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation", b"getMessages",
  b"()[Ljava/lang/String;", false,
)

///|
/// Gets the list of messages conveyed by this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation#getMessages()>
pub fn NotificationCompat_CarExtender_UnreadConversation::messages(
  self : NotificationCompat_CarExtender_UnreadConversation,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_notification_compat_car_extender_unread_conversation__messages.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_notification_compat_car_extender_unread_conversation__participant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation", b"getParticipant",
  b"()Ljava/lang/String;", false,
)

///|
/// Gets the firs participant in the conversation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation#getParticipant()>
pub fn NotificationCompat_CarExtender_UnreadConversation::participant(
  self : NotificationCompat_CarExtender_UnreadConversation,
) -> String? {
  let value = m_notification_compat_car_extender_unread_conversation__participant.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_car_extender_unread_conversation__participants : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation", b"getParticipants",
  b"()[Ljava/lang/String;", false,
)

///|
/// Gets the participants in the conversation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation#getParticipants()>
pub fn NotificationCompat_CarExtender_UnreadConversation::participants(
  self : NotificationCompat_CarExtender_UnreadConversation,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_notification_compat_car_extender_unread_conversation__participants.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_notification_compat_car_extender_unread_conversation__read_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation", b"getReadPendingIntent",
  b"()Landroid/app/PendingIntent;", false,
)

///|
/// Gets the pending intent that Android Auto will send after it reads aloud all messages in this object's message list.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation#getReadPendingIntent()>
pub fn NotificationCompat_CarExtender_UnreadConversation::read_pending_intent(
  self : NotificationCompat_CarExtender_UnreadConversation,
) -> @AndroidApp.PendingIntent? {
  let value = m_notification_compat_car_extender_unread_conversation__read_pending_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_notification_compat_car_extender_unread_conversation__remote_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation", b"getRemoteInput",
  b"()Landroidx/core/app/RemoteInput;", false,
)

///|
/// Gets the remote input that will be used to convey the response to a message list, or null if no such remote input exists.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation#getRemoteInput()>
pub fn NotificationCompat_CarExtender_UnreadConversation::remote_input(
  self : NotificationCompat_CarExtender_UnreadConversation,
) -> RemoteInput? {
  let value = m_notification_compat_car_extender_unread_conversation__remote_input.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(RemoteInput::from_jobject(obj))
  }
}

///|
let m_notification_compat_car_extender_unread_conversation__reply_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation", b"getReplyPendingIntent",
  b"()Landroid/app/PendingIntent;", false,
)

///|
/// Gets the pending intent that will be triggered when the user replies to this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation#getReplyPendingIntent()>
pub fn NotificationCompat_CarExtender_UnreadConversation::reply_pending_intent(
  self : NotificationCompat_CarExtender_UnreadConversation,
) -> @AndroidApp.PendingIntent? {
  let value = m_notification_compat_car_extender_unread_conversation__reply_pending_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_CarExtender_UnreadConversation::cast(
  obj : T,
) -> NotificationCompat_CarExtender_UnreadConversation? {
  @JniRuntime.cast(obj.as_jobject())
}
