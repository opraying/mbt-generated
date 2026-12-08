///|
/// A metric value for showing a clock time.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedTime>
/// java: androidx.core.app.NotificationCompat$Metric$FixedTime
pub struct NotificationCompat_Metric_FixedTime(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedTime with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedTime with fn from_jobject(
  obj,
) {
  NotificationCompat_Metric_FixedTime(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedTime with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Metric$FixedTime")
}

///|
pub impl Eq for NotificationCompat_Metric_FixedTime with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Metric_FixedTime with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Metric_FixedTime with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Metric_FixedTime with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Metric_FixedTime with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Metric_FixedTime with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_Metric_FixedTime with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_Metric_FixedTime with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_Metric_FixedTime",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Metric_FixedTime with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Metric_FixedTime {
  fn as_notification_compat_metric_fixed_time(Self) -> NotificationCompat_Metric_FixedTime
}

///|
pub impl IsNotificationCompat_Metric_FixedTime for NotificationCompat_Metric_FixedTime with fn as_notification_compat_metric_fixed_time(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Metric_FixedTime with IsNotificationCompat_Metric_FixedTime::{
  as_notification_compat_metric_fixed_time,
}

///|
pub impl IsNotificationCompat_Metric_MetricValue for NotificationCompat_Metric_FixedTime with fn as_notification_compat_metric_metric_value(
  self,
) {
  NotificationCompat_Metric_MetricValue::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_FixedTime with IsNotificationCompat_Metric_MetricValue::{
  as_notification_compat_metric_metric_value,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Metric_FixedTime with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_FixedTime with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_metric_fixed_time__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedTime", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedTime#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NotificationCompat_Metric_FixedTime::equals(
  self : NotificationCompat_Metric_FixedTime,
  obj : T,
) -> Bool {
  let value = m_notification_compat_metric_fixed_time__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_notification_compat_metric_fixed_time__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedTime", b"hashCode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedTime#hashCode()>
pub fn NotificationCompat_Metric_FixedTime::hash_code(
  self : NotificationCompat_Metric_FixedTime,
) -> Int32 {
  let value = m_notification_compat_metric_fixed_time__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_metric_fixed_time__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedTime", b"<init>", b"(Ljava/time/LocalTime;)V",
  false,
)

///|
/// Creates a `FixedTime` with the specified `LocalTime`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedTime#FixedTime(java.time.LocalTime)>
pub fn[T : @JavaTime.IsLocalTime] NotificationCompat_Metric_FixedTime::new(
  value : T,
) -> NotificationCompat_Metric_FixedTime {
  let made = m_notification_compat_metric_fixed_time__new.invoke_new_obj(
    value.as_local_time().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_Metric_FixedTime::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_FixedTime::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_metric_fixed_time__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedTime", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedTime#toString()>
pub fn NotificationCompat_Metric_FixedTime::to_string_(
  self : NotificationCompat_Metric_FixedTime,
) -> String {
  let value = m_notification_compat_metric_fixed_time__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_notification_compat_metric_fixed_time__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedTime", b"getValue", b"()Ljava/time/LocalTime;",
  false,
)

///|
/// The `LocalTime` value.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedTime#getValue()>
pub fn NotificationCompat_Metric_FixedTime::value(
  self : NotificationCompat_Metric_FixedTime,
) -> @JavaTime.LocalTime {
  let value = m_notification_compat_metric_fixed_time__value.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.LocalTime::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.LocalTime::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Metric_FixedTime::cast(
  obj : T,
) -> NotificationCompat_Metric_FixedTime? {
  @JniRuntime.cast(obj.as_jobject())
}
