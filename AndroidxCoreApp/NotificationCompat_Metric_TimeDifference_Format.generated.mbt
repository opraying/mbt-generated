///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.TimeDifference.Format>
/// java: androidx.core.app.NotificationCompat$Metric$TimeDifference$Format
pub struct NotificationCompat_Metric_TimeDifference_Format(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_TimeDifference_Format with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_TimeDifference_Format with fn from_jobject(
  obj,
) {
  NotificationCompat_Metric_TimeDifference_Format(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_TimeDifference_Format with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Metric$TimeDifference$Format")
}

///|
pub impl Eq for NotificationCompat_Metric_TimeDifference_Format with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Metric_TimeDifference_Format with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Metric_TimeDifference_Format with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Metric_TimeDifference_Format with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Metric_TimeDifference_Format with Eq::{
  equal,
  not_equal,
}

///|
pub extend NotificationCompat_Metric_TimeDifference_Format with Hash::{
  hash_combine,
  hash,
}

///|
pub extend NotificationCompat_Metric_TimeDifference_Format with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for NotificationCompat_Metric_TimeDifference_Format with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_Metric_TimeDifference_Format",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Metric_TimeDifference_Format with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsNotificationCompat_Metric_TimeDifference_Format {
  fn as_notification_compat_metric_time_difference_format(Self) -> NotificationCompat_Metric_TimeDifference_Format
}

///|
pub impl IsNotificationCompat_Metric_TimeDifference_Format for NotificationCompat_Metric_TimeDifference_Format with fn as_notification_compat_metric_time_difference_format(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Metric_TimeDifference_Format with IsNotificationCompat_Metric_TimeDifference_Format::{
  as_notification_compat_metric_time_difference_format,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Metric_TimeDifference_Format with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_TimeDifference_Format with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for NotificationCompat_Metric_TimeDifference_Format with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_TimeDifference_Format with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Metric_TimeDifference_Format::cast(
  obj : T,
) -> NotificationCompat_Metric_TimeDifference_Format? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.app.NotificationCompat$Metric$TimeDifference$Format.annotationType`.
pub fn NotificationCompat_Metric_TimeDifference_Format::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> NotificationCompat_Metric_TimeDifference_Format raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/app/NotificationCompat$Metric$TimeDifference$Format"],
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
  NotificationCompat_Metric_TimeDifference_Format::from_jobject(__proxy)
}
