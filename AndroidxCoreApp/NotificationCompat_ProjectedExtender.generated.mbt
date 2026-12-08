///|
/// Helper class to add projection-specific extensions to a notification.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProjectedExtender>
/// java: androidx.core.app.NotificationCompat$ProjectedExtender
pub struct NotificationCompat_ProjectedExtender(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ProjectedExtender with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ProjectedExtender with fn from_jobject(
  obj,
) {
  NotificationCompat_ProjectedExtender(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ProjectedExtender with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$ProjectedExtender")
}

///|
pub impl Eq for NotificationCompat_ProjectedExtender with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_ProjectedExtender with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_ProjectedExtender with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_ProjectedExtender with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_ProjectedExtender with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_ProjectedExtender with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_ProjectedExtender with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_ProjectedExtender with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_ProjectedExtender",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_ProjectedExtender with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_ProjectedExtender {
  fn as_notification_compat_projected_extender(Self) -> NotificationCompat_ProjectedExtender
}

///|
pub impl IsNotificationCompat_ProjectedExtender for NotificationCompat_ProjectedExtender with fn as_notification_compat_projected_extender(
  self,
) {
  self
}

///|
pub extend NotificationCompat_ProjectedExtender with IsNotificationCompat_ProjectedExtender::{
  as_notification_compat_projected_extender,
}

///|
pub impl IsNotificationCompat_Extender for NotificationCompat_ProjectedExtender with fn as_notification_compat_extender(
  self,
) {
  NotificationCompat_Extender::from_jobject(self.0)
}

///|
pub extend NotificationCompat_ProjectedExtender with IsNotificationCompat_Extender::{
  as_notification_compat_extender,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_ProjectedExtender with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_ProjectedExtender with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_projected_extender__content_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProjectedExtender", b"getContentIntent",
  b"()Landroid/app/PendingIntent;", false,
)

///|
/// Returns the `PendingIntent` to be fired when the notification is tapped on the Projected device.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProjectedExtender#getContentIntent()>
pub fn NotificationCompat_ProjectedExtender::content_intent(
  self : NotificationCompat_ProjectedExtender,
) -> @AndroidApp.PendingIntent? {
  let value = m_notification_compat_projected_extender__content_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_notification_compat_projected_extender__extend_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProjectedExtender", b"extend", b"(Landroidx/core/app/NotificationCompat$Builder;)Landroidx/core/app/NotificationCompat$Builder;",
  false,
)

///|
/// Applies the Project extensions to the notification builder.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProjectedExtender#extend(androidx.core.app.NotificationCompat.Builder)>
pub fn[T : IsNotificationCompat_Builder] NotificationCompat_ProjectedExtender::extend_(
  self : NotificationCompat_ProjectedExtender,
  builder : T,
) -> NotificationCompat_Builder? {
  let value = m_notification_compat_projected_extender__extend_.invoke_obj_obj(
    self.0,
    builder.as_notification_compat_builder().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_Builder::from_jobject(obj))
  }
}

///|
let m_notification_compat_projected_extender__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProjectedExtender", b"<init>", b"()V", false,
)

///|
/// Create a `ProjectedExtender` with default options.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProjectedExtender#ProjectedExtender()>
pub fn NotificationCompat_ProjectedExtender::new() -> NotificationCompat_ProjectedExtender {
  let made = m_notification_compat_projected_extender__new.invoke_new_0()
  match made {
    Some(obj) => NotificationCompat_ProjectedExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProjectedExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_projected_extender__new_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProjectedExtender", b"<init>", b"(Landroid/app/Notification;)V",
  false,
)

///|
/// Creates an `ProjectedExtender` from the extensions in a `Notification`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProjectedExtender#ProjectedExtender(android.app.Notification)>
pub fn[T : @AndroidApp.IsNotification] NotificationCompat_ProjectedExtender::new_notification(
  notification : T,
) -> NotificationCompat_ProjectedExtender {
  let made = m_notification_compat_projected_extender__new_notification.invoke_new_obj(
    notification.as_notification().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_ProjectedExtender::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProjectedExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_projected_extender__set_content_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$ProjectedExtender", b"setContentIntent",
  b"(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$ProjectedExtender;",
  false,
)

///|
/// Sets the `PendingIntent` to be opened on the Projected device when the notification is tapped on the that device.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ProjectedExtender#setContentIntent(android.app.PendingIntent)>
pub fn[T : @AndroidApp.IsPendingIntent] NotificationCompat_ProjectedExtender::set_content_intent(
  self : NotificationCompat_ProjectedExtender,
  intent : T?,
) -> NotificationCompat_ProjectedExtender {
  let held0 = match intent {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_pending_intent().as_jobject()
  }
  let value = m_notification_compat_projected_extender__set_content_intent.invoke_obj_obj(
    self.0,
    held0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_ProjectedExtender::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_ProjectedExtender::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_ProjectedExtender::cast(
  obj : T,
) -> NotificationCompat_ProjectedExtender? {
  @JniRuntime.cast(obj.as_jobject())
}
