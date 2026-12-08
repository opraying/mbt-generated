///|
/// A metric, used with `MetricStyle`, and which has a value and a label.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric>
/// java: androidx.core.app.NotificationCompat$Metric
pub struct NotificationCompat_Metric(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric with fn from_jobject(
  obj,
) {
  NotificationCompat_Metric(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Metric")
}

///|
pub impl Eq for NotificationCompat_Metric with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Metric with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Metric with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Metric with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Metric with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Metric with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_Metric with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_Metric with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NotificationCompat_Metric",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Metric with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Metric {
  fn as_notification_compat_metric(Self) -> NotificationCompat_Metric
}

///|
pub impl IsNotificationCompat_Metric for NotificationCompat_Metric with fn as_notification_compat_metric(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Metric with IsNotificationCompat_Metric::{
  as_notification_compat_metric,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Metric with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric with @JavaLang.IsObject::{as_object}

///|
let m_notification_compat_metric__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NotificationCompat_Metric::equals(
  self : NotificationCompat_Metric,
  obj : T,
) -> Bool {
  let value = m_notification_compat_metric__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_notification_compat_metric__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric#hashCode()>
pub fn NotificationCompat_Metric::hash_code(
  self : NotificationCompat_Metric,
) -> Int32 {
  let value = m_notification_compat_metric__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_notification_compat_metric__label : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric", b"getLabel", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// A label for the metric.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric#getLabel()>
pub fn NotificationCompat_Metric::label(
  self : NotificationCompat_Metric,
) -> @JavaLang.CharSequence {
  let value = m_notification_compat_metric__label.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_notification_compat_metric__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric", b"<init>", b"(Landroidx/core/app/NotificationCompat$Metric$MetricValue;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Creates a Metric with the specified value and label.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric#Metric(androidx.core.app.NotificationCompat.Metric.MetricValue,%20java.lang.CharSequence)>
pub fn[
  T0 : IsNotificationCompat_Metric_MetricValue,
  T1 : @JavaLang.ToCharSequence,
] NotificationCompat_Metric::new(
  value : T0,
  label : T1,
) -> NotificationCompat_Metric {
  let args = m_notification_compat_metric__new.borrow_args(2)
  let held0 = value.as_notification_compat_metric_metric_value().as_jobject()
  args.set_obj(0, held0)
  let held1 = label.to_char_sequence()
  args.set_obj(1, held1)
  let made = m_notification_compat_metric__new.invoke_new(args)
  m_notification_compat_metric__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NotificationCompat_Metric::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_metric__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric", b"<init>", b"(Landroidx/core/app/NotificationCompat$Metric$MetricValue;Ljava/lang/CharSequence;I)V",
  false,
)

///|
/// Creates a Metric with the specified value, label, and semantic style.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric#Metric(androidx.core.app.NotificationCompat.Metric.MetricValue,%20java.lang.CharSequence,%20int)>
pub fn[
  T0 : IsNotificationCompat_Metric_MetricValue,
  T1 : @JavaLang.ToCharSequence,
] NotificationCompat_Metric::new_int(
  value : T0,
  label : T1,
  semantic_style : Int32,
) -> NotificationCompat_Metric {
  let args = m_notification_compat_metric__new_int.borrow_args(3)
  let held0 = value.as_notification_compat_metric_metric_value().as_jobject()
  args.set_obj(0, held0)
  let held1 = label.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, semantic_style)
  let made = m_notification_compat_metric__new_int.invoke_new(args)
  m_notification_compat_metric__new_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NotificationCompat_Metric::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_notification_compat_metric__semantic_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric", b"getSemanticStyle", b"()I", false,
)

///|
/// Applies semantics to the metric.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric#getSemanticStyle()>
pub fn NotificationCompat_Metric::semantic_style(
  self : NotificationCompat_Metric,
) -> Int32 {
  let value = m_notification_compat_metric__semantic_style.invoke_i32_0(self.0)
  value
}

///|
let m_notification_compat_metric__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric#toString()>
pub fn NotificationCompat_Metric::to_string_(
  self : NotificationCompat_Metric,
) -> String {
  let value = m_notification_compat_metric__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_notification_compat_metric__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric", b"getValue", b"()Landroidx/core/app/NotificationCompat$Metric$MetricValue;",
  false,
)

///|
/// A value for the metric.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric#getValue()>
pub fn NotificationCompat_Metric::value(
  self : NotificationCompat_Metric,
) -> NotificationCompat_Metric_MetricValue {
  let value = m_notification_compat_metric__value.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_MetricValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => NotificationCompat_Metric_MetricValue::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Metric::cast(
  obj : T,
) -> NotificationCompat_Metric? {
  @JniRuntime.cast(obj.as_jobject())
}
