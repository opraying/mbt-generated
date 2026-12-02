/// A superclass for the various value types used by the `Metric` class.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.MetricValue>
/// java: androidx.core.app.NotificationCompat$Metric$MetricValue
pub struct NotificationCompat_Metric_MetricValue(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_MetricValue with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_MetricValue with from_jobject(obj) {
  NotificationCompat_Metric_MetricValue(obj)
}

pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_MetricValue with static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Metric$MetricValue")
}

pub impl Eq for NotificationCompat_Metric_MetricValue with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for NotificationCompat_Metric_MetricValue with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for NotificationCompat_Metric_MetricValue with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend NotificationCompat_Metric_MetricValue with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend NotificationCompat_Metric_MetricValue with Eq::{equal, not_equal}

pub extend NotificationCompat_Metric_MetricValue with Hash::{hash_combine, hash}

pub extend NotificationCompat_Metric_MetricValue with Show::{output, to_string}

pub impl @debug.Debug for NotificationCompat_Metric_MetricValue with to_repr(self) {
  @debug.Repr::opaque_("NotificationCompat_Metric_MetricValue", @debug.Repr::literal(self.0.to_string()))
}

pub extend NotificationCompat_Metric_MetricValue with @debug.Debug::{to_repr}

pub(open) trait IsNotificationCompat_Metric_MetricValue {
  as_notification_compat_metric_metric_value(Self) -> NotificationCompat_Metric_MetricValue
}

pub impl IsNotificationCompat_Metric_MetricValue for NotificationCompat_Metric_MetricValue with as_notification_compat_metric_metric_value(self) {
  self
}

pub extend NotificationCompat_Metric_MetricValue with IsNotificationCompat_Metric_MetricValue::{as_notification_compat_metric_metric_value}

pub impl @JavaLang.IsObject for NotificationCompat_Metric_MetricValue with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend NotificationCompat_Metric_MetricValue with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Metric_MetricValue::cast(obj : T) -> NotificationCompat_Metric_MetricValue? {
  @JniRuntime.cast(obj.as_jobject())
}

