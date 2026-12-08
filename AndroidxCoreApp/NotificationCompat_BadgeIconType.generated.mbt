///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.BadgeIconType>
/// java: androidx.core.app.NotificationCompat$BadgeIconType
pub struct NotificationCompat_BadgeIconType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BadgeIconType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BadgeIconType with fn from_jobject(
  obj,
) {
  NotificationCompat_BadgeIconType(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_BadgeIconType with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$BadgeIconType")
}

///|
pub impl Eq for NotificationCompat_BadgeIconType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_BadgeIconType with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_BadgeIconType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_BadgeIconType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_BadgeIconType with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_BadgeIconType with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_BadgeIconType with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_BadgeIconType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_BadgeIconType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_BadgeIconType with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_BadgeIconType {
  fn as_notification_compat_badge_icon_type(Self) -> NotificationCompat_BadgeIconType
}

///|
pub impl IsNotificationCompat_BadgeIconType for NotificationCompat_BadgeIconType with fn as_notification_compat_badge_icon_type(
  self,
) {
  self
}

///|
pub extend NotificationCompat_BadgeIconType with IsNotificationCompat_BadgeIconType::{
  as_notification_compat_badge_icon_type,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_BadgeIconType with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_BadgeIconType with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLangAnnotation.IsAnnotation for NotificationCompat_BadgeIconType with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend NotificationCompat_BadgeIconType with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_BadgeIconType::cast(
  obj : T,
) -> NotificationCompat_BadgeIconType? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.NotificationCompat$BadgeIconType.annotationType`.
pub fn NotificationCompat_BadgeIconType::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> NotificationCompat_BadgeIconType raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/NotificationCompat$BadgeIconType"],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  NotificationCompat_BadgeIconType::from_jobject(__proxy)
}
