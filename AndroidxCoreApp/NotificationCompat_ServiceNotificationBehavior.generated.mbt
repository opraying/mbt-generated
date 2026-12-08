///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.ServiceNotificationBehavior>
/// java: androidx.core.app.NotificationCompat$ServiceNotificationBehavior
pub struct NotificationCompat_ServiceNotificationBehavior(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ServiceNotificationBehavior with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ServiceNotificationBehavior with fn from_jobject(
  obj,
) {
  NotificationCompat_ServiceNotificationBehavior(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_ServiceNotificationBehavior with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$ServiceNotificationBehavior")
}

///|
pub impl Eq for NotificationCompat_ServiceNotificationBehavior with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_ServiceNotificationBehavior with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_ServiceNotificationBehavior with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_ServiceNotificationBehavior with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_ServiceNotificationBehavior with Eq::{
  equal,
  not_equal,
}

///|
pub extend NotificationCompat_ServiceNotificationBehavior with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationCompat_ServiceNotificationBehavior with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationCompat_ServiceNotificationBehavior with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_ServiceNotificationBehavior",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_ServiceNotificationBehavior with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNotificationCompat_ServiceNotificationBehavior {
  fn as_notification_compat_service_notification_behavior(Self) -> NotificationCompat_ServiceNotificationBehavior
}

///|
pub impl IsNotificationCompat_ServiceNotificationBehavior for NotificationCompat_ServiceNotificationBehavior with fn as_notification_compat_service_notification_behavior(
  self,
) {
  self
}

///|
pub extend NotificationCompat_ServiceNotificationBehavior with IsNotificationCompat_ServiceNotificationBehavior::{
  as_notification_compat_service_notification_behavior,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_ServiceNotificationBehavior with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_ServiceNotificationBehavior with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for NotificationCompat_ServiceNotificationBehavior with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend NotificationCompat_ServiceNotificationBehavior with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_ServiceNotificationBehavior::cast(
  obj : T,
) -> NotificationCompat_ServiceNotificationBehavior? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.NotificationCompat$ServiceNotificationBehavior.annotationType`.
pub fn NotificationCompat_ServiceNotificationBehavior::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> NotificationCompat_ServiceNotificationBehavior raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/NotificationCompat$ServiceNotificationBehavior"],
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
  NotificationCompat_ServiceNotificationBehavior::from_jobject(__proxy)
}
