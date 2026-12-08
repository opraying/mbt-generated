///|
/// Builder class for `CarExtender.UnreadConversation` objects.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender.Builder>
/// java: android.app.Notification$CarExtender$Builder
pub struct Notification_CarExtender_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_CarExtender_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_CarExtender_Builder with fn from_jobject(
  obj,
) {
  Notification_CarExtender_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_CarExtender_Builder with fn static_class_name() {
  Some(b"android/app/Notification$CarExtender$Builder")
}

///|
pub impl Eq for Notification_CarExtender_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_CarExtender_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_CarExtender_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_CarExtender_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_CarExtender_Builder with Eq::{equal, not_equal}

///|
pub extend Notification_CarExtender_Builder with Hash::{hash_combine, hash}

///|
pub extend Notification_CarExtender_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_CarExtender_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_CarExtender_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_CarExtender_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_CarExtender_Builder {
  fn as_notification_car_extender_builder(Self) -> Notification_CarExtender_Builder
}

///|
pub impl IsNotification_CarExtender_Builder for Notification_CarExtender_Builder with fn as_notification_car_extender_builder(
  self,
) {
  self
}

///|
pub extend Notification_CarExtender_Builder with IsNotification_CarExtender_Builder::{
  as_notification_car_extender_builder,
}

///|
pub impl @JavaLang.IsObject for Notification_CarExtender_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_CarExtender_Builder with @JavaLang.IsObject::{as_object}

///|
let m_notification_car_extender_builder__add_message : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender$Builder", b"addMessage", b"(Ljava/lang/String;)Landroid/app/Notification$CarExtender$Builder;",
  false,
)

///|
/// Appends a new unread message to the list of messages for this conversation.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender.Builder#addMessage(java.lang.String)>
pub fn Notification_CarExtender_Builder::add_message(
  self : Notification_CarExtender_Builder,
  message : String,
) -> Notification_CarExtender_Builder {
  let args = m_notification_car_extender_builder__add_message.borrow_args(1)
  args.set_string(0, message)
  let value = m_notification_car_extender_builder__add_message.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_notification_car_extender_builder__add_message.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_CarExtender_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_CarExtender_Builder::from_jobject(obj)
  }
}

///|
let m_notification_car_extender_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender$Builder", b"build", b"()Landroid/app/Notification$CarExtender$UnreadConversation;",
  false,
)

///|
/// Builds a new unread conversation object.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender.Builder#build()>
pub fn Notification_CarExtender_Builder::build(
  self : Notification_CarExtender_Builder,
) -> Notification_CarExtender_UnreadConversation? {
  let value = m_notification_car_extender_builder__build.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(Notification_CarExtender_UnreadConversation::from_jobject(obj))
  }
}

///|
let m_notification_car_extender_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender$Builder", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Constructs a new builder for `CarExtender.UnreadConversation`.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender.Builder#Builder(java.lang.String)>
pub fn Notification_CarExtender_Builder::new(
  name : String,
) -> Notification_CarExtender_Builder {
  let args = m_notification_car_extender_builder__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_notification_car_extender_builder__new.invoke_new(args)
  args.drop_locals()
  m_notification_car_extender_builder__new.release_args()
  match made {
    Some(obj) => Notification_CarExtender_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_CarExtender_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_car_extender_builder__set_latest_timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender$Builder", b"setLatestTimestamp", b"(J)Landroid/app/Notification$CarExtender$Builder;",
  false,
)

///|
/// Sets the timestamp of the most recent message in an unread conversation.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender.Builder#setLatestTimestamp(long)>
pub fn Notification_CarExtender_Builder::set_latest_timestamp(
  self : Notification_CarExtender_Builder,
  timestamp : Int64,
) -> Notification_CarExtender_Builder {
  let value = m_notification_car_extender_builder__set_latest_timestamp.invoke_obj_i64(
    self.0,
    timestamp,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_CarExtender_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_CarExtender_Builder::from_jobject(obj)
  }
}

///|
let m_notification_car_extender_builder__set_read_pending_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender$Builder", b"setReadPendingIntent", b"(Landroid/app/PendingIntent;)Landroid/app/Notification$CarExtender$Builder;",
  false,
)

///|
/// Sets the pending intent that will be sent once the messages in this notification are read.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender.Builder#setReadPendingIntent(android.app.PendingIntent)>
pub fn[T : IsPendingIntent] Notification_CarExtender_Builder::set_read_pending_intent(
  self : Notification_CarExtender_Builder,
  pending_intent : T,
) -> Notification_CarExtender_Builder {
  let value = m_notification_car_extender_builder__set_read_pending_intent.invoke_obj_obj(
    self.0,
    pending_intent.as_pending_intent().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_CarExtender_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_CarExtender_Builder::from_jobject(obj)
  }
}

///|
let m_notification_car_extender_builder__set_reply_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender$Builder", b"setReplyAction", b"(Landroid/app/PendingIntent;Landroid/app/RemoteInput;)Landroid/app/Notification$CarExtender$Builder;",
  false,
)

///|
/// Sets the pending intent and remote input which will convey the reply to this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender.Builder#setReplyAction(android.app.PendingIntent,%20android.app.RemoteInput)>
pub fn[T0 : IsPendingIntent, T1 : IsRemoteInput] Notification_CarExtender_Builder::set_reply_action(
  self : Notification_CarExtender_Builder,
  pending_intent : T0,
  remote_input : T1,
) -> Notification_CarExtender_Builder {
  let value = m_notification_car_extender_builder__set_reply_action.invoke_obj_obj_obj(
    self.0,
    pending_intent.as_pending_intent().as_jobject(),
    remote_input.as_remote_input().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Notification_CarExtender_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Notification_CarExtender_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_CarExtender_Builder::cast(
  obj : T,
) -> Notification_CarExtender_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
