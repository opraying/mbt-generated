///|
/// Helper class to add Android Auto extensions to notifications.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender>
/// java: androidx.core.app.NotificationCompat$CarExtender
pub struct NotificationCompat_CarExtender(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CarExtender with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CarExtender with fn from_jobject(
  obj,
) {
  NotificationCompat_CarExtender(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_CarExtender with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$CarExtender")
}

///|
pub impl Eq for NotificationCompat_CarExtender with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_CarExtender with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_CarExtender with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_CarExtender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_CarExtender with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_CarExtender with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_CarExtender with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_CarExtender with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_CarExtender",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_CarExtender with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_CarExtender {
  fn as_notification_compat_car_extender(Self) -> NotificationCompat_CarExtender
}

///|
pub impl IsNotificationCompat_CarExtender for NotificationCompat_CarExtender with fn as_notification_compat_car_extender(
  self,
) {
  self
}

///|
pub extend NotificationCompat_CarExtender with IsNotificationCompat_CarExtender::{
  as_notification_compat_car_extender,
}

///|
pub impl IsNotificationCompat_Extender for NotificationCompat_CarExtender with fn as_notification_compat_extender(
  self,
) {
  NotificationCompat_Extender::from_jobject(self.0)
}

///|
pub extend NotificationCompat_CarExtender with IsNotificationCompat_Extender::{
  as_notification_compat_extender,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_CarExtender with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_CarExtender with @JavaLang.IsObject::{as_object}

///|
let m_notification_compat_car_extender__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender", b"getColor", b"()I", false,
)

///|
/// Gets the accent color.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender#getColor()>
pub fn NotificationCompat_CarExtender::color(
  self : NotificationCompat_CarExtender,
) -> Int32 {
  let value = m_notification_compat_car_extender__color.invoke_i32_0(self.0)
  value
}

///|
let m_notification_compat_car_extender__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender", b"extend", b"(Landroidx/core/app/NotificationCompat$Builder;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Apply car extensions to a notification that is being built.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender#extend(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_CarExtender::extend_(
  self : NotificationCompat_CarExtender,
  builder : T,
) -> NotificationCompat_Builder? {
  let value = m_notification_compat_car_extender__extend_.invoke_obj_obj(
    self.0,
    builder.as_notification_compat_builder().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_Builder::from_jobject(obj))
  }
}

///|
let m_notification_compat_car_extender__large_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender", b"getLargeIcon", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Gets the large icon used in this car notification, or null if no icon has been set.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender#getLargeIcon()>
pub fn NotificationCompat_CarExtender::large_icon(
  self : NotificationCompat_CarExtender,
) -> @AndroidGraphics.Bitmap? {
  let value = m_notification_compat_car_extender__large_icon.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_notification_compat_car_extender__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender", b"<init>", b"()V", false,
)

///|
/// Create a `CarExtender` with default options.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender#CarExtender()>
pub fn NotificationCompat_CarExtender::new() -> NotificationCompat_CarExtender {
  let made = m_notification_compat_car_extender__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_CarExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CarExtender::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_car_extender__new_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender", b"<init>", b"(Landroid/app/Notification;)V",
  false,
)

///|
/// Create a `CarExtender` from the CarExtender options of an existing Notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender#CarExtender(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat_CarExtender::new_notification(
  notification : T,
) -> NotificationCompat_CarExtender {
  let made = m_notification_compat_car_extender__new_notification.invoke_new_obj(
    notification.as_notification().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_CarExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CarExtender::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_car_extender__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender", b"setColor", b"(I)Landroidx/core/app/NotificationCompat$CarExtender;",
  false,
)

///|
/// Sets the accent color to use when Android Auto presents the notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender#setColor(int)>
pub fn NotificationCompat_CarExtender::set_color(
  self : NotificationCompat_CarExtender,
  color : Int32,
) -> NotificationCompat_CarExtender {
  let value = m_notification_compat_car_extender__set_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CarExtender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_CarExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_car_extender__set_large_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender", b"setLargeIcon", b"(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$CarExtender;",
  false,
)

///|
/// Sets the large icon of the car notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender#setLargeIcon(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] NotificationCompat_CarExtender::set_large_icon(
  self : NotificationCompat_CarExtender,
  large_icon : T?,
) -> NotificationCompat_CarExtender {
  let held0 = match large_icon {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bitmap().as_jobject()
  }
  let value = m_notification_compat_car_extender__set_large_icon.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_CarExtender::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NotificationCompat_CarExtender::from_jobject(obj)
  }
}

///|
let m_notification_compat_car_extender__set_unread_conversation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender", b"setUnreadConversation",
  b"(Landroidx/core/app/NotificationCompat$CarExtender$UnreadConversation;)Landroidx/core/app/NotificationCompat$CarExtender;",
  false,
)

///|
/// Sets the unread conversation in a message notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender#setUnreadConversation(androidx.core.app.NotificationCompat.CarExtender.UnreadConversation)>
pub fn[T : IsNotificationCompat_CarExtender_UnreadConversation] NotificationCompat_CarExtender::set_unread_conversation(
  self : NotificationCompat_CarExtender,
  unread_conversation : T,
) -> NotificationCompat_CarExtender? {
  let value = m_notification_compat_car_extender__set_unread_conversation.invoke_obj_obj(
    self.0,
    unread_conversation
    .as_notification_compat_car_extender_unread_conversation()
    .as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_CarExtender::from_jobject(obj))
  }
}

///|
let m_notification_compat_car_extender__unread_conversation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$CarExtender", b"getUnreadConversation",
  b"()Landroidx/core/app/NotificationCompat$CarExtender$UnreadConversation;", false,
)

///|
/// Returns the unread conversation conveyed by this notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.CarExtender#getUnreadConversation()>
pub fn NotificationCompat_CarExtender::unread_conversation(
  self : NotificationCompat_CarExtender,
) -> NotificationCompat_CarExtender_UnreadConversation? {
  let value = m_notification_compat_car_extender__unread_conversation.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(NotificationCompat_CarExtender_UnreadConversation::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_CarExtender::cast(
  obj : T,
) -> NotificationCompat_CarExtender? {
  @JniRuntime.cast(obj.as_jobject())
}
