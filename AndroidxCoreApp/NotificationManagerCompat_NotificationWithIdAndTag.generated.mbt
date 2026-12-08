///|
/// Helper class which encapsulates a Notification, its id, and optionally a tag, for use when batch-posting a number of notifications.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat.NotificationWithIdAndTag>
/// java: androidx.core.app.NotificationManagerCompat$NotificationWithIdAndTag
pub struct NotificationManagerCompat_NotificationWithIdAndTag(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for NotificationManagerCompat_NotificationWithIdAndTag with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationManagerCompat_NotificationWithIdAndTag with fn from_jobject(
  obj,
) {
  NotificationManagerCompat_NotificationWithIdAndTag(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationManagerCompat_NotificationWithIdAndTag with fn static_class_name() {
  Some(b"androidx/core/app/NotificationManagerCompat$NotificationWithIdAndTag")
}

///|
pub impl Eq for NotificationManagerCompat_NotificationWithIdAndTag with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationManagerCompat_NotificationWithIdAndTag with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationManagerCompat_NotificationWithIdAndTag with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationManagerCompat_NotificationWithIdAndTag with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationManagerCompat_NotificationWithIdAndTag with Eq::{
  equal,
  not_equal,
}

///|
pub extend NotificationManagerCompat_NotificationWithIdAndTag with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationManagerCompat_NotificationWithIdAndTag with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationManagerCompat_NotificationWithIdAndTag with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationManagerCompat_NotificationWithIdAndTag",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationManagerCompat_NotificationWithIdAndTag with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNotificationManagerCompat_NotificationWithIdAndTag {
  fn as_notification_manager_compat_notification_with_id_and_tag(Self) -> NotificationManagerCompat_NotificationWithIdAndTag
}

///|
pub impl IsNotificationManagerCompat_NotificationWithIdAndTag for NotificationManagerCompat_NotificationWithIdAndTag with fn as_notification_manager_compat_notification_with_id_and_tag(
  self,
) {
  self
}

///|
pub extend NotificationManagerCompat_NotificationWithIdAndTag with IsNotificationManagerCompat_NotificationWithIdAndTag::{
  as_notification_manager_compat_notification_with_id_and_tag,
}

///|
pub impl @JavaLang.IsObject for NotificationManagerCompat_NotificationWithIdAndTag with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationManagerCompat_NotificationWithIdAndTag with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_manager_compat_notification_with_id_and_tag__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat$NotificationWithIdAndTag", b"<init>",
  b"(ILandroid/app/Notification;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat.NotificationWithIdAndTag#NotificationWithIdAndTag(int,%20android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationManagerCompat_NotificationWithIdAndTag::new(
  id : Int32,
  notification : T,
) -> NotificationManagerCompat_NotificationWithIdAndTag {
  let args = m_notification_manager_compat_notification_with_id_and_tag__new.borrow_args(
    2,
  )
  args.set_i32(0, id)
  let held1 = notification.as_notification().as_jobject()
  args.set_obj(1, held1)
  let made = m_notification_manager_compat_notification_with_id_and_tag__new.invoke_new(
    args,
  )
  m_notification_manager_compat_notification_with_id_and_tag__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) =>
      NotificationManagerCompat_NotificationWithIdAndTag::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationManagerCompat_NotificationWithIdAndTag::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_manager_compat_notification_with_id_and_tag__new_string_int_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationManagerCompat$NotificationWithIdAndTag", b"<init>",
  b"(Ljava/lang/String;ILandroid/app/Notification;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat.NotificationWithIdAndTag#NotificationWithIdAndTag(java.lang.String,%20int,%20android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationManagerCompat_NotificationWithIdAndTag::new_string_int_notification(
  tag : String?,
  id : Int32,
  notification : T,
) -> NotificationManagerCompat_NotificationWithIdAndTag {
  let args = m_notification_manager_compat_notification_with_id_and_tag__new_string_int_notification.borrow_args(
    3,
  )
  args.set_string_opt(0, tag)
  args.set_i32(1, id)
  let held2 = notification.as_notification().as_jobject()
  args.set_obj(2, held2)
  let made = m_notification_manager_compat_notification_with_id_and_tag__new_string_int_notification.invoke_new(
    args,
  )
  args.drop_locals()
  m_notification_manager_compat_notification_with_id_and_tag__new_string_int_notification.release_args()
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) =>
      NotificationManagerCompat_NotificationWithIdAndTag::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationManagerCompat_NotificationWithIdAndTag::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationManagerCompat_NotificationWithIdAndTag::cast(
  obj : T,
) -> NotificationManagerCompat_NotificationWithIdAndTag? {
  @JniRuntime.cast(obj.as_jobject())
}
