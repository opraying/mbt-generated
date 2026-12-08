///|
/// Metric corresponding to a text value.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedText>
/// java: androidx.core.app.NotificationCompat$Metric$FixedText
pub struct NotificationCompat_Metric_FixedText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedText with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedText with fn from_jobject(
  obj,
) {
  NotificationCompat_Metric_FixedText(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedText with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Metric$FixedText")
}

///|
pub impl Eq for NotificationCompat_Metric_FixedText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Metric_FixedText with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Metric_FixedText with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Metric_FixedText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Metric_FixedText with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Metric_FixedText with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_Metric_FixedText with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_Metric_FixedText with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_Metric_FixedText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Metric_FixedText with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Metric_FixedText {
  fn as_notification_compat_metric_fixed_text(Self) -> NotificationCompat_Metric_FixedText
}

///|
pub impl IsNotificationCompat_Metric_FixedText for NotificationCompat_Metric_FixedText with fn as_notification_compat_metric_fixed_text(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Metric_FixedText with IsNotificationCompat_Metric_FixedText::{
  as_notification_compat_metric_fixed_text,
}

///|
pub impl IsNotificationCompat_Metric_MetricValue for NotificationCompat_Metric_FixedText with fn as_notification_compat_metric_metric_value(
  self,
) {
  NotificationCompat_Metric_MetricValue::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_FixedText with IsNotificationCompat_Metric_MetricValue::{
  as_notification_compat_metric_metric_value,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Metric_FixedText with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_FixedText with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_metric_fixed_text__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedText", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedText#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NotificationCompat_Metric_FixedText::equals(
  self : NotificationCompat_Metric_FixedText,
  obj : T,
) -> Bool {
  let value = m_notification_compat_metric_fixed_text__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_notification_compat_metric_fixed_text__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedText", b"hashCode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedText#hashCode()>
pub fn NotificationCompat_Metric_FixedText::hash_code(
  self : NotificationCompat_Metric_FixedText,
) -> Int32 {
  let value = m_notification_compat_metric_fixed_text__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_metric_fixed_text__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedText", b"<init>", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Creates a `FixedText` instance with the specified text.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedText#FixedText(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Metric_FixedText::new(
  value : T,
) -> NotificationCompat_Metric_FixedText {
  let made = m_notification_compat_metric_fixed_text__new.invoke_new_obj(
    value.to_char_sequence(),
  )
  match made {
    Some(obj) => NotificationCompat_Metric_FixedText::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_FixedText::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_metric_fixed_text__new_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedText", b"<init>", b"(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Creates a `FixedText` instance with the specified text.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedText#FixedText(java.lang.CharSequence,%20java.lang.CharSequence)>
pub fn[T0 : @JavaLang.ToCharSequence, T1 : @JavaLang.ToCharSequence] NotificationCompat_Metric_FixedText::new_char_sequence(
  value : T0,
  unit : T1,
) -> NotificationCompat_Metric_FixedText {
  let args = m_notification_compat_metric_fixed_text__new_char_sequence.borrow_args(
    2,
  )
  let held0 = value.to_char_sequence()
  args.set_obj(0, held0)
  let held1 = unit.to_char_sequence()
  args.set_obj(1, held1)
  let made = m_notification_compat_metric_fixed_text__new_char_sequence.invoke_new(
    args,
  )
  m_notification_compat_metric_fixed_text__new_char_sequence.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NotificationCompat_Metric_FixedText::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_FixedText::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_metric_fixed_text__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedText", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedText#toString()>
pub fn NotificationCompat_Metric_FixedText::to_string_(
  self : NotificationCompat_Metric_FixedText,
) -> String {
  let value = m_notification_compat_metric_fixed_text__to_string_.invoke_string_0(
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
let m_notification_compat_metric_fixed_text__unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedText", b"getUnit", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// A unit for the value.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedText#getUnit()>
pub fn NotificationCompat_Metric_FixedText::unit(
  self : NotificationCompat_Metric_FixedText,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat_metric_fixed_text__unit.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat_metric_fixed_text__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedText", b"getValue", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// The text value.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedText#getValue()>
pub fn NotificationCompat_Metric_FixedText::value(
  self : NotificationCompat_Metric_FixedText,
) -> @JavaLang.CharSequence {
  let value = m_notification_compat_metric_fixed_text__value.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Metric_FixedText::cast(
  obj : T,
) -> NotificationCompat_Metric_FixedText? {
  @JniRuntime.cast(obj.as_jobject())
}
