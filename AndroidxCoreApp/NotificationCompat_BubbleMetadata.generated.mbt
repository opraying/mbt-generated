///|
/// Encapsulates the information needed to display a notification as a bubble.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata>
/// java: androidx.core.app.NotificationCompat$BubbleMetadata
pub struct NotificationCompat_BubbleMetadata(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BubbleMetadata with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BubbleMetadata with fn from_jobject(
  obj,
) {
  NotificationCompat_BubbleMetadata(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BubbleMetadata with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$BubbleMetadata")
}

///|
pub impl Eq for NotificationCompat_BubbleMetadata with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_BubbleMetadata with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_BubbleMetadata with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_BubbleMetadata with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_BubbleMetadata with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_BubbleMetadata with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_BubbleMetadata with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_BubbleMetadata with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_BubbleMetadata",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_BubbleMetadata with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_BubbleMetadata {
  fn as_notification_compat_bubble_metadata(Self) -> NotificationCompat_BubbleMetadata
}

///|
pub impl IsNotificationCompat_BubbleMetadata for NotificationCompat_BubbleMetadata with fn as_notification_compat_bubble_metadata(
  self,
) {
  self
}

///|
pub extend NotificationCompat_BubbleMetadata with IsNotificationCompat_BubbleMetadata::{
  as_notification_compat_bubble_metadata,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_BubbleMetadata with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_BubbleMetadata with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_bubble_metadata__auto_expand_bubble : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata", b"getAutoExpandBubble",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata#getAutoExpandBubble()>
pub fn NotificationCompat_BubbleMetadata::auto_expand_bubble(
  self : NotificationCompat_BubbleMetadata,
) -> Bool {
  let value = m_notification_compat_bubble_metadata__auto_expand_bubble.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_bubble_metadata__delete_intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata", b"getDeleteIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata#getDeleteIntent()>
pub fn NotificationCompat_BubbleMetadata::delete_intent(
  self : NotificationCompat_BubbleMetadata,
) -> @AndroidApp.PendingIntent? {
  let value = m_notification_compat_bubble_metadata__delete_intent.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_notification_compat_bubble_metadata__desired_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata", b"getDesiredHeight", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata#getDesiredHeight()>
pub fn NotificationCompat_BubbleMetadata::desired_height(
  self : NotificationCompat_BubbleMetadata,
) -> Int32 {
  let value = m_notification_compat_bubble_metadata__desired_height.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_bubble_metadata__desired_height_res_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata", b"getDesiredHeightResId",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata#getDesiredHeightResId()>
pub fn NotificationCompat_BubbleMetadata::desired_height_res_id(
  self : NotificationCompat_BubbleMetadata,
) -> Int32 {
  let value = m_notification_compat_bubble_metadata__desired_height_res_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_bubble_metadata__from_platform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata", b"fromPlatform", b"(Landroid/app/Notification$BubbleMetadata;)Landroidx/core/app/NotificationCompat$BubbleMetadata;",
  true,
)

///|
/// Converts a platform-level `Notification.BubbleMetadata` to a `NotificationCompat.BubbleMetadata`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata#fromPlatform(android.app.Notification.BubbleMetadata)>
pub fn[T : @AndroidApp.IsNotification_BubbleMetadata] NotificationCompat_BubbleMetadata::from_platform(
  platform_metadata : T?,
) -> NotificationCompat_BubbleMetadata? {
  let held0 = match platform_metadata {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_notification_bubble_metadata().as_jobject()
  }
  let value = m_notification_compat_bubble_metadata__from_platform.invoke_static_obj_obj(
    held0,
  )
  match value {
    None => None
    Some(obj) => Some(NotificationCompat_BubbleMetadata::from_jobject(obj))
  }
}

///|
let m_notification_compat_bubble_metadata__icon : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata", b"getIcon", b"()Landroidx/core/graphics/drawable/IconCompat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata#getIcon()>
pub fn NotificationCompat_BubbleMetadata::icon(
  self : NotificationCompat_BubbleMetadata,
) -> @AndroidxCoreGraphicsDrawable.IconCompat? {
  let value = m_notification_compat_bubble_metadata__icon.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxCoreGraphicsDrawable.IconCompat::from_jobject(obj))
  }
}

///|
let m_notification_compat_bubble_metadata__intent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata", b"getIntent", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata#getIntent()>
pub fn NotificationCompat_BubbleMetadata::intent(
  self : NotificationCompat_BubbleMetadata,
) -> @AndroidApp.PendingIntent? {
  let value = m_notification_compat_bubble_metadata__intent.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidApp.PendingIntent::from_jobject(obj))
  }
}

///|
let m_notification_compat_bubble_metadata__is_notification_suppressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata", b"isNotificationSuppressed",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata#isNotificationSuppressed()>
pub fn NotificationCompat_BubbleMetadata::is_notification_suppressed(
  self : NotificationCompat_BubbleMetadata,
) -> Bool {
  let value = m_notification_compat_bubble_metadata__is_notification_suppressed.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_bubble_metadata__set_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata", b"setFlags", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata#setFlags(int)>
pub fn NotificationCompat_BubbleMetadata::set_flags(
  self : NotificationCompat_BubbleMetadata,
  flags : Int32,
) -> Unit {
  m_notification_compat_bubble_metadata__set_flags.invoke_void_i32(
    self.0,
    flags,
  )
}

///|
let m_notification_compat_bubble_metadata__shortcut_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata", b"getShortcutId", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata#getShortcutId()>
pub fn NotificationCompat_BubbleMetadata::shortcut_id(
  self : NotificationCompat_BubbleMetadata,
) -> String? {
  let value = m_notification_compat_bubble_metadata__shortcut_id.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_bubble_metadata__to_platform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$BubbleMetadata", b"toPlatform", b"(Landroidx/core/app/NotificationCompat$BubbleMetadata;)Landroid/app/Notification$BubbleMetadata;",
  true,
)

///|
/// Converts a `NotificationCompat.BubbleMetadata` to a platform-level `Notification.BubbleMetadata`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BubbleMetadata#toPlatform(androidx.core.app.NotificationCompat.BubbleMetadata)>
pub fn[T : IsNotificationCompat_BubbleMetadata] NotificationCompat_BubbleMetadata::to_platform(
  compat_metadata : T?,
) -> @AndroidApp.Notification_BubbleMetadata? {
  let held0 = match compat_metadata {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_notification_compat_bubble_metadata().as_jobject()
  }
  let value = m_notification_compat_bubble_metadata__to_platform.invoke_static_obj_obj(
    held0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidApp.Notification_BubbleMetadata::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_BubbleMetadata::cast(
  obj : T,
) -> NotificationCompat_BubbleMetadata? {
  @JniRuntime.cast(obj.as_jobject())
}
