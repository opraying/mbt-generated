///|
/// Builder class for `CarExtender.UnreadConversation` objects.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation.Builder>
/// java: androidx.core.app.NotificationCompat$CarExtender$UnreadConversation$Builder
pub struct NotificationCompat_CarExtender_UnreadConversation_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CarExtender_UnreadConversation_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CarExtender_UnreadConversation_Builder with fn from_jobject(
  obj,
) {
  NotificationCompat_CarExtender_UnreadConversation_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CarExtender_UnreadConversation_Builder with fn static_class_name() {
  Some(
    b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation$Builder",
  )
}

///|
pub impl Eq for NotificationCompat_CarExtender_UnreadConversation_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_CarExtender_UnreadConversation_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_CarExtender_UnreadConversation_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationCompat_CarExtender_UnreadConversation_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_CarExtender_UnreadConversation_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNotificationCompat_CarExtender_UnreadConversation_Builder {
  fn as_notification_compat_car_extender_unread_conversation_builder(Self) -> NotificationCompat_CarExtender_UnreadConversation_Builder
}

///|
pub impl IsNotificationCompat_CarExtender_UnreadConversation_Builder for NotificationCompat_CarExtender_UnreadConversation_Builder with fn as_notification_compat_car_extender_unread_conversation_builder(
  self,
) {
  self
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation_Builder with IsNotificationCompat_CarExtender_UnreadConversation_Builder::{
  as_notification_compat_car_extender_unread_conversation_builder,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_CarExtender_UnreadConversation_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_CarExtender_UnreadConversation_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_car_extender_unread_conversation_builder__add_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation$Builder",
  b"addMessage", b"(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$CarExtender$UnreadConversation$Builder;",
  false,
)

///|
/// Appends a new unread message to the list of messages for this conversation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation.Builder#addMessage(java.lang.String)>
pub fn NotificationCompat_CarExtender_UnreadConversation_Builder::add_message(
  self : NotificationCompat_CarExtender_UnreadConversation_Builder,
  message : String?,
) -> NotificationCompat_CarExtender_UnreadConversation_Builder {
  let args = m_notification_compat_car_extender_unread_conversation_builder__add_message.borrow_args(
    1,
  )
  args.set_string_opt(0, message)
  let value = m_notification_compat_car_extender_unread_conversation_builder__add_message.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_compat_car_extender_unread_conversation_builder__add_message.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CarExtender_UnreadConversation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      NotificationCompat_CarExtender_UnreadConversation_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_notification_compat_car_extender_unread_conversation_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation$Builder",
  b"build", b"()Landroidx/core/app/NotificationCompat$CarExtender$UnreadConversation;",
  false,
)

///|
/// Builds a new unread conversation object.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation.Builder#build()>
pub fn NotificationCompat_CarExtender_UnreadConversation_Builder::build(
  self : NotificationCompat_CarExtender_UnreadConversation_Builder,
) -> NotificationCompat_CarExtender_UnreadConversation {
  let value = m_notification_compat_car_extender_unread_conversation_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CarExtender_UnreadConversation::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      NotificationCompat_CarExtender_UnreadConversation::from_jobject(obj)
  }
}

///|
let m_notification_compat_car_extender_unread_conversation_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation$Builder",
  b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Constructs a new builder for `CarExtender.UnreadConversation`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation.Builder#Builder(java.lang.String)>
pub fn NotificationCompat_CarExtender_UnreadConversation_Builder::new(
  name : String,
) -> NotificationCompat_CarExtender_UnreadConversation_Builder {
  let args = m_notification_compat_car_extender_unread_conversation_builder__new.borrow_args(
    1,
  )
  args.set_string(0, name)
  let made = m_notification_compat_car_extender_unread_conversation_builder__new.invoke_new(
    args,
  )
  args.drop_locals()
  m_notification_compat_car_extender_unread_conversation_builder__new.release_args()
  match made {
    Some(obj) =>
      NotificationCompat_CarExtender_UnreadConversation_Builder::from_jobject(
        obj,
      )
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CarExtender_UnreadConversation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_car_extender_unread_conversation_builder__set_latest_timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation$Builder",
  b"setLatestTimestamp", b"(J)Landroidx/core/app/NotificationCompat$CarExtender$UnreadConversation$Builder;",
  false,
)

///|
/// Sets the timestamp of the most recent message in an unread conversation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation.Builder#setLatestTimestamp(long)>
pub fn NotificationCompat_CarExtender_UnreadConversation_Builder::set_latest_timestamp(
  self : NotificationCompat_CarExtender_UnreadConversation_Builder,
  timestamp : Int64,
) -> NotificationCompat_CarExtender_UnreadConversation_Builder {
  let value = m_notification_compat_car_extender_unread_conversation_builder__set_latest_timestamp.invoke_obj_i64(
    self.0,
    timestamp,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CarExtender_UnreadConversation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      NotificationCompat_CarExtender_UnreadConversation_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_notification_compat_car_extender_unread_conversation_builder__set_read_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation$Builder",
  b"setReadPendingIntent", b"(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$CarExtender$UnreadConversation$Builder;",
  false,
)

///|
/// Sets the pending intent that will be sent once the messages in this notification are read.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation.Builder#setReadPendingIntent(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] NotificationCompat_CarExtender_UnreadConversation_Builder::set_read_pending_intent(
  self : NotificationCompat_CarExtender_UnreadConversation_Builder,
  pending_intent : T?,
) -> NotificationCompat_CarExtender_UnreadConversation_Builder {
  let held0 = match pending_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_notification_compat_car_extender_unread_conversation_builder__set_read_pending_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CarExtender_UnreadConversation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      NotificationCompat_CarExtender_UnreadConversation_Builder::from_jobject(
        obj,
      )
  }
}

///|
let m_notification_compat_car_extender_unread_conversation_builder__set_reply_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender$UnreadConversation$Builder",
  b"setReplyAction", b"(Landroid/app/PendingIntent;Landroidx/core/app/RemoteInput;)Landroidx/core/app/NotificationCompat$CarExtender$UnreadConversation$Builder;",
  false,
)

///|
/// Sets the pending intent and remote input which will convey the reply to this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender.UnreadConversation.Builder#setReplyAction(android.app.PendingIntent,%20androidx.core.app.RemoteInput)>
pub fn[T0 : @AndroidApp.IsPendingIntent, T1 : IsRemoteInput] NotificationCompat_CarExtender_UnreadConversation_Builder::set_reply_action(
  self : NotificationCompat_CarExtender_UnreadConversation_Builder,
  pending_intent : T0?,
  remote_input : T1?,
) -> NotificationCompat_CarExtender_UnreadConversation_Builder {
  let held0 = match pending_intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let held1 = match remote_input {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_remote_input().as_jobject()
  }
  let value = m_notification_compat_car_extender_unread_conversation_builder__set_reply_action.invoke_obj_obj_obj(
    self.0,
    held0,
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CarExtender_UnreadConversation_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      NotificationCompat_CarExtender_UnreadConversation_Builder::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_CarExtender_UnreadConversation_Builder::cast(
  obj : T,
) -> NotificationCompat_CarExtender_UnreadConversation_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
