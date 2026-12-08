///|
/// A metric value for showing a date.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedDate>
/// java: androidx.core.app.NotificationCompat$Metric$FixedDate
pub struct NotificationCompat_Metric_FixedDate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedDate with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedDate with fn from_jobject(
  obj,
) {
  NotificationCompat_Metric_FixedDate(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedDate with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Metric$FixedDate")
}

///|
pub impl Eq for NotificationCompat_Metric_FixedDate with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Metric_FixedDate with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Metric_FixedDate with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Metric_FixedDate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Metric_FixedDate with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Metric_FixedDate with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_Metric_FixedDate with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_Metric_FixedDate with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_Metric_FixedDate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Metric_FixedDate with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Metric_FixedDate {
  fn as_notification_compat_metric_fixed_date(Self) -> NotificationCompat_Metric_FixedDate
}

///|
pub impl IsNotificationCompat_Metric_FixedDate for NotificationCompat_Metric_FixedDate with fn as_notification_compat_metric_fixed_date(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Metric_FixedDate with IsNotificationCompat_Metric_FixedDate::{
  as_notification_compat_metric_fixed_date,
}

///|
pub impl IsNotificationCompat_Metric_MetricValue for NotificationCompat_Metric_FixedDate with fn as_notification_compat_metric_metric_value(
  self,
) {
  NotificationCompat_Metric_MetricValue::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_FixedDate with IsNotificationCompat_Metric_MetricValue::{
  as_notification_compat_metric_metric_value,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Metric_FixedDate with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_FixedDate with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedDate#FORMAT_AUTOMATIC>
pub const NotificationCompat_Metric_FixedDate_FORMAT_AUTOMATIC : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedDate#FORMAT_LONG_DATE>
pub const NotificationCompat_Metric_FixedDate_FORMAT_LONG_DATE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedDate#FORMAT_SHORT_DATE>
pub const NotificationCompat_Metric_FixedDate_FORMAT_SHORT_DATE : Int32 = 2

///|
let m_notification_compat_metric_fixed_date__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedDate", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedDate#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NotificationCompat_Metric_FixedDate::equals(
  self : NotificationCompat_Metric_FixedDate,
  obj : T,
) -> Bool {
  let value = m_notification_compat_metric_fixed_date__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_notification_compat_metric_fixed_date__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedDate", b"getFormat", b"()I",
  false,
)

///|
/// The formatting option for the `LocalDate` value.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedDate#getFormat()>
pub fn NotificationCompat_Metric_FixedDate::format(
  self : NotificationCompat_Metric_FixedDate,
) -> Int32 {
  let value = m_notification_compat_metric_fixed_date__format.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_metric_fixed_date__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedDate", b"hashCode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedDate#hashCode()>
pub fn NotificationCompat_Metric_FixedDate::hash_code(
  self : NotificationCompat_Metric_FixedDate,
) -> Int32 {
  let value = m_notification_compat_metric_fixed_date__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_metric_fixed_date__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedDate", b"<init>", b"(Ljava/time/LocalDate;)V",
  false,
)

///|
/// Creates a `FixedDate` where the `LocalDate` will be displayed with `#FORMAT_AUTOMATIC`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedDate#FixedDate(java.time.LocalDate)>
pub fn[T : @JavaTime.IsLocalDate] NotificationCompat_Metric_FixedDate::new(
  value : T,
) -> NotificationCompat_Metric_FixedDate {
  let made = m_notification_compat_metric_fixed_date__new.invoke_new_obj(
    value.as_local_date().as_jobject(),
  )
  match made {
    Some(obj) => NotificationCompat_Metric_FixedDate::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_FixedDate::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_metric_fixed_date__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedDate", b"<init>", b"(Ljava/time/LocalDate;I)V",
  false,
)

///|
/// Creates a `FixedDate` where the `LocalDate` will be displayed in the specified formatting option.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedDate#FixedDate(java.time.LocalDate,%20int)>
pub fn[T : @JavaTime.IsLocalDate] NotificationCompat_Metric_FixedDate::new_int(
  value : T,
  format : Int32,
) -> NotificationCompat_Metric_FixedDate {
  let args = m_notification_compat_metric_fixed_date__new_int.borrow_args(2)
  let held0 = value.as_local_date().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  let made = m_notification_compat_metric_fixed_date__new_int.invoke_new(args)
  m_notification_compat_metric_fixed_date__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => NotificationCompat_Metric_FixedDate::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_FixedDate::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_metric_fixed_date__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedDate", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedDate#toString()>
pub fn NotificationCompat_Metric_FixedDate::to_string_(
  self : NotificationCompat_Metric_FixedDate,
) -> String {
  let value = m_notification_compat_metric_fixed_date__to_string_.invoke_string_0(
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
let m_notification_compat_metric_fixed_date__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedDate", b"getValue", b"()Ljava/time/LocalDate;",
  false,
)

///|
/// The `LocalDate` value.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedDate#getValue()>
pub fn NotificationCompat_Metric_FixedDate::value(
  self : NotificationCompat_Metric_FixedDate,
) -> @JavaTime.LocalDate {
  let value = m_notification_compat_metric_fixed_date__value.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.LocalDate::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.LocalDate::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Metric_FixedDate::cast(
  obj : T,
) -> NotificationCompat_Metric_FixedDate? {
  @JniRuntime.cast(obj.as_jobject())
}
