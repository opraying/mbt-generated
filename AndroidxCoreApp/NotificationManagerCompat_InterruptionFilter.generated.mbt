///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationManagerCompat.InterruptionFilter>
/// java: androidx.core.app.NotificationManagerCompat$InterruptionFilter
pub struct NotificationManagerCompat_InterruptionFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationManagerCompat_InterruptionFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationManagerCompat_InterruptionFilter with fn from_jobject(
  obj,
) {
  NotificationManagerCompat_InterruptionFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationManagerCompat_InterruptionFilter with fn static_class_name() {
  Some(b"androidx/core/app/NotificationManagerCompat$InterruptionFilter")
}

///|
pub impl Eq for NotificationManagerCompat_InterruptionFilter with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationManagerCompat_InterruptionFilter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationManagerCompat_InterruptionFilter with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationManagerCompat_InterruptionFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationManagerCompat_InterruptionFilter with Eq::{
  equal,
  not_equal,
}

///|
pub extend NotificationManagerCompat_InterruptionFilter with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationManagerCompat_InterruptionFilter with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationManagerCompat_InterruptionFilter with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationManagerCompat_InterruptionFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationManagerCompat_InterruptionFilter with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNotificationManagerCompat_InterruptionFilter {
  fn as_notification_manager_compat_interruption_filter(Self) -> NotificationManagerCompat_InterruptionFilter
}

///|
pub impl IsNotificationManagerCompat_InterruptionFilter for NotificationManagerCompat_InterruptionFilter with fn as_notification_manager_compat_interruption_filter(
  self,
) {
  self
}

///|
pub extend NotificationManagerCompat_InterruptionFilter with IsNotificationManagerCompat_InterruptionFilter::{
  as_notification_manager_compat_interruption_filter,
}

///|
pub impl @JavaLang.IsObject for NotificationManagerCompat_InterruptionFilter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationManagerCompat_InterruptionFilter with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for NotificationManagerCompat_InterruptionFilter with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend NotificationManagerCompat_InterruptionFilter with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationManagerCompat_InterruptionFilter::cast(
  obj : T,
) -> NotificationManagerCompat_InterruptionFilter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.NotificationManagerCompat$InterruptionFilter.annotationType`.
pub fn NotificationManagerCompat_InterruptionFilter::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> NotificationManagerCompat_InterruptionFilter raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/NotificationManagerCompat$InterruptionFilter"],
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
  NotificationManagerCompat_InterruptionFilter::from_jobject(__proxy)
}
