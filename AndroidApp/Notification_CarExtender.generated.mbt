///|
/// Helper class to add Android Auto extensions to notifications.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender>
/// java: android.app.Notification$CarExtender
pub struct Notification_CarExtender(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Notification_CarExtender with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Notification_CarExtender with fn from_jobject(
  obj,
) {
  Notification_CarExtender(obj)
}

///|
pub impl @JniRuntime.JavaObject for Notification_CarExtender with fn static_class_name() {
  Some(b"android/app/Notification$CarExtender")
}

///|
pub impl Eq for Notification_CarExtender with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Notification_CarExtender with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Notification_CarExtender with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Notification_CarExtender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Notification_CarExtender with Eq::{equal, not_equal}

///|
pub extend Notification_CarExtender with Hash::{hash_combine, hash}

///|
pub extend Notification_CarExtender with Show::{output, to_string}

///|
pub impl @debug.Debug for Notification_CarExtender with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Notification_CarExtender",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Notification_CarExtender with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotification_CarExtender {
  fn as_notification_car_extender(Self) -> Notification_CarExtender
}

///|
pub impl IsNotification_CarExtender for Notification_CarExtender with fn as_notification_car_extender(
  self,
) {
  self
}

///|
pub extend Notification_CarExtender with IsNotification_CarExtender::{
  as_notification_car_extender,
}

///|
pub impl IsNotification_Extender for Notification_CarExtender with fn as_notification_extender(
  self,
) {
  Notification_Extender::from_jobject(self.0)
}

///|
pub extend Notification_CarExtender with IsNotification_Extender::{
  as_notification_extender,
}

///|
pub impl @JavaLang.IsObject for Notification_CarExtender with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Notification_CarExtender with @JavaLang.IsObject::{as_object}

///|
let m_notification_car_extender__color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender", b"getColor", b"()I", false,
)

///|
/// Gets the accent color.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender#getColor()>
pub fn Notification_CarExtender::color(
  self : Notification_CarExtender,
) -> Int32 {
  let value = m_notification_car_extender__color.invoke_i32_0(self.0)
  value
}

///|
let m_notification_car_extender__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender", b"extend", b"(Landroid/app/Notification$Builder;)Landroid/app/Notification$Builder;",
  false,
)

///|
/// Apply car extensions to a notification that is being built.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender#extend(android.app.Notification.Builder)>
pub fn[T : IsNotification_Builder] Notification_CarExtender::extend_(
  self : Notification_CarExtender,
  builder : T,
) -> Notification_Builder? {
  let value = m_notification_car_extender__extend_.invoke_obj_obj(
    self.0,
    builder.as_notification_builder().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_Builder::from_jobject(obj))
  }
}

///|
let m_notification_car_extender__large_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender", b"getLargeIcon", b"()Landroid/graphics/Bitmap;",
  false,
)

///|
/// Gets the large icon used in this car notification, or null if no icon has been set.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender#getLargeIcon()>
pub fn Notification_CarExtender::large_icon(
  self : Notification_CarExtender,
) -> @AndroidGraphics.Bitmap? {
  let value = m_notification_car_extender__large_icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Bitmap::from_jobject(obj))
  }
}

///|
let m_notification_car_extender__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender", b"<init>", b"()V", false,
)

///|
/// Create a `CarExtender` with default options.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender#CarExtender()>
pub fn Notification_CarExtender::new() -> Notification_CarExtender {
  let made = m_notification_car_extender__new.invoke_new_0()
  match made {
    Some(obj) => Notification_CarExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_CarExtender::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_car_extender__new_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender", b"<init>", b"(Landroid/app/Notification;)V",
  false,
)

///|
/// Create a `CarExtender` from the CarExtender options of an existing Notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender#CarExtender(android.app.Notification)>
pub fn[T : IsNotification] Notification_CarExtender::new_notification(
  notif : T,
) -> Notification_CarExtender {
  let made = m_notification_car_extender__new_notification.invoke_new_obj(
    notif.as_notification().as_jobject(),
  )
  match made {
    Some(obj) => Notification_CarExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Notification_CarExtender::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_car_extender__set_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender", b"setColor", b"(I)Landroid/app/Notification$CarExtender;",
  false,
)

///|
/// Sets the accent color to use when Android Auto presents the notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender#setColor(int)>
pub fn Notification_CarExtender::set_color(
  self : Notification_CarExtender,
  color : Int32,
) -> Notification_CarExtender? {
  let value = m_notification_car_extender__set_color.invoke_obj_i32(
    self.0,
    color,
  )
  match value {
    None => None
    Some(obj) => Some(Notification_CarExtender::from_jobject(obj))
  }
}

///|
let m_notification_car_extender__set_large_icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender", b"setLargeIcon", b"(Landroid/graphics/Bitmap;)Landroid/app/Notification$CarExtender;",
  false,
)

///|
/// Sets the large icon of the car notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender#setLargeIcon(android.graphics.Bitmap)>
pub fn[T : @AndroidGraphics.IsBitmap] Notification_CarExtender::set_large_icon(
  self : Notification_CarExtender,
  large_icon : T,
) -> Notification_CarExtender? {
  let value = m_notification_car_extender__set_large_icon.invoke_obj_obj(
    self.0,
    large_icon.as_bitmap().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_CarExtender::from_jobject(obj))
  }
}

///|
let m_notification_car_extender__set_unread_conversation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender", b"setUnreadConversation", b"(Landroid/app/Notification$CarExtender$UnreadConversation;)Landroid/app/Notification$CarExtender;",
  false,
)

///|
/// Sets the unread conversation in a message notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender#setUnreadConversation(android.app.Notification.CarExtender.UnreadConversation)>
pub fn[T : IsNotification_CarExtender_UnreadConversation] Notification_CarExtender::set_unread_conversation(
  self : Notification_CarExtender,
  unread_conversation : T,
) -> Notification_CarExtender? {
  let value = m_notification_car_extender__set_unread_conversation.invoke_obj_obj(
    self.0,
    unread_conversation
    .as_notification_car_extender_unread_conversation()
    .as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Notification_CarExtender::from_jobject(obj))
  }
}

///|
let m_notification_car_extender__unread_conversation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Notification$CarExtender", b"getUnreadConversation", b"()Landroid/app/Notification$CarExtender$UnreadConversation;",
  false,
)

///|
/// Returns the unread conversation conveyed by this notification.
/// Docs: <https://developer.android.com/reference/android/app/Notification.CarExtender#getUnreadConversation()>
pub fn Notification_CarExtender::unread_conversation(
  self : Notification_CarExtender,
) -> Notification_CarExtender_UnreadConversation? {
  let value = m_notification_car_extender__unread_conversation.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(Notification_CarExtender_UnreadConversation::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Notification_CarExtender::cast(
  obj : T,
) -> Notification_CarExtender? {
  @JniRuntime.cast(obj.as_jobject())
}
