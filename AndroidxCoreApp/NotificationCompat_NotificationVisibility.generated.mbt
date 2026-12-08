///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.NotificationVisibility>
/// java: androidx.core.app.NotificationCompat$NotificationVisibility
pub struct NotificationCompat_NotificationVisibility(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_NotificationVisibility with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_NotificationVisibility with fn from_jobject(
  obj,
) {
  NotificationCompat_NotificationVisibility(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_NotificationVisibility with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$NotificationVisibility")
}

///|
pub impl Eq for NotificationCompat_NotificationVisibility with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_NotificationVisibility with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_NotificationVisibility with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_NotificationVisibility with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_NotificationVisibility with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_NotificationVisibility with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationCompat_NotificationVisibility with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationCompat_NotificationVisibility with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_NotificationVisibility",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_NotificationVisibility with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNotificationCompat_NotificationVisibility {
  fn as_notification_compat_notification_visibility(Self) -> NotificationCompat_NotificationVisibility
}

///|
pub impl IsNotificationCompat_NotificationVisibility for NotificationCompat_NotificationVisibility with fn as_notification_compat_notification_visibility(
  self,
) {
  self
}

///|
pub extend NotificationCompat_NotificationVisibility with IsNotificationCompat_NotificationVisibility::{
  as_notification_compat_notification_visibility,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_NotificationVisibility with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_NotificationVisibility with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for NotificationCompat_NotificationVisibility with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend NotificationCompat_NotificationVisibility with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_NotificationVisibility::cast(
  obj : T,
) -> NotificationCompat_NotificationVisibility? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.NotificationCompat$NotificationVisibility.annotationType`.
pub fn NotificationCompat_NotificationVisibility::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> NotificationCompat_NotificationVisibility raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/NotificationCompat$NotificationVisibility"],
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
  NotificationCompat_NotificationVisibility::from_jobject(__proxy)
}
