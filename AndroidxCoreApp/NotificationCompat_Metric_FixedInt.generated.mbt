///|
/// Metric corresponding to an integer value.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedInt>
/// java: androidx.core.app.NotificationCompat$Metric$FixedInt
pub struct NotificationCompat_Metric_FixedInt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedInt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedInt with fn from_jobject(
  obj,
) {
  NotificationCompat_Metric_FixedInt(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedInt with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Metric$FixedInt")
}

///|
pub impl Eq for NotificationCompat_Metric_FixedInt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Metric_FixedInt with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Metric_FixedInt with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Metric_FixedInt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Metric_FixedInt with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Metric_FixedInt with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_Metric_FixedInt with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_Metric_FixedInt with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_Metric_FixedInt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Metric_FixedInt with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Metric_FixedInt {
  fn as_notification_compat_metric_fixed_int(Self) -> NotificationCompat_Metric_FixedInt
}

///|
pub impl IsNotificationCompat_Metric_FixedInt for NotificationCompat_Metric_FixedInt with fn as_notification_compat_metric_fixed_int(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Metric_FixedInt with IsNotificationCompat_Metric_FixedInt::{
  as_notification_compat_metric_fixed_int,
}

///|
pub impl IsNotificationCompat_Metric_MetricValue for NotificationCompat_Metric_FixedInt with fn as_notification_compat_metric_metric_value(
  self,
) {
  NotificationCompat_Metric_MetricValue::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_FixedInt with IsNotificationCompat_Metric_MetricValue::{
  as_notification_compat_metric_metric_value,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Metric_FixedInt with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_FixedInt with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_metric_fixed_int__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedInt", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedInt#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NotificationCompat_Metric_FixedInt::equals(
  self : NotificationCompat_Metric_FixedInt,
  obj : T,
) -> Bool {
  let value = m_notification_compat_metric_fixed_int__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_notification_compat_metric_fixed_int__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedInt", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedInt#hashCode()>
pub fn NotificationCompat_Metric_FixedInt::hash_code(
  self : NotificationCompat_Metric_FixedInt,
) -> Int32 {
  let value = m_notification_compat_metric_fixed_int__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_metric_fixed_int__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedInt", b"<init>", b"(I)V", false,
)

///|
/// Creates a `FixedInt` instance with the specified integer value, and no unit text.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedInt#FixedInt(int)>
pub fn NotificationCompat_Metric_FixedInt::new(
  value : Int32,
) -> NotificationCompat_Metric_FixedInt {
  let made = m_notification_compat_metric_fixed_int__new.invoke_new_i32(value)
  match made {
    Some(obj) => NotificationCompat_Metric_FixedInt::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_FixedInt::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_metric_fixed_int__new_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedInt", b"<init>", b"(ILjava/lang/CharSequence;)V",
  false,
)

///|
/// Creates a `FixedInt` instance with the specified integer value.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedInt#FixedInt(int,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Metric_FixedInt::new_char_sequence(
  value : Int32,
  unit : T,
) -> NotificationCompat_Metric_FixedInt {
  let args = m_notification_compat_metric_fixed_int__new_char_sequence.borrow_args(
    2,
  )
  args.set_i32(0, value)
  let held1 = unit.to_char_sequence()
  args.set_obj(1, held1)
  let made = m_notification_compat_metric_fixed_int__new_char_sequence.invoke_new(
    args,
  )
  m_notification_compat_metric_fixed_int__new_char_sequence.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NotificationCompat_Metric_FixedInt::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_FixedInt::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_metric_fixed_int__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedInt", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedInt#toString()>
pub fn NotificationCompat_Metric_FixedInt::to_string_(
  self : NotificationCompat_Metric_FixedInt,
) -> String {
  let value = m_notification_compat_metric_fixed_int__to_string_.invoke_string_0(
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
let m_notification_compat_metric_fixed_int__unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedInt", b"getUnit", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// A unit for the value.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedInt#getUnit()>
pub fn NotificationCompat_Metric_FixedInt::unit(
  self : NotificationCompat_Metric_FixedInt,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat_metric_fixed_int__unit.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat_metric_fixed_int__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedInt", b"getValue", b"()I", false,
)

///|
/// The integer value.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedInt#getValue()>
pub fn NotificationCompat_Metric_FixedInt::value(
  self : NotificationCompat_Metric_FixedInt,
) -> Int32 {
  let value = m_notification_compat_metric_fixed_int__value.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Metric_FixedInt::cast(
  obj : T,
) -> NotificationCompat_Metric_FixedInt? {
  @JniRuntime.cast(obj.as_jobject())
}
