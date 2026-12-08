///|
/// Metric corresponding to a floating point value.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedFloat>
/// java: androidx.core.app.NotificationCompat$Metric$FixedFloat
pub struct NotificationCompat_Metric_FixedFloat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedFloat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedFloat with fn from_jobject(
  obj,
) {
  NotificationCompat_Metric_FixedFloat(obj)
}

///|
pub impl @JniRuntime.JavaObject for NotificationCompat_Metric_FixedFloat with fn static_class_name() {
  Some(b"androidx/core/app/NotificationCompat$Metric$FixedFloat")
}

///|
pub impl Eq for NotificationCompat_Metric_FixedFloat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NotificationCompat_Metric_FixedFloat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NotificationCompat_Metric_FixedFloat with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NotificationCompat_Metric_FixedFloat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NotificationCompat_Metric_FixedFloat with Eq::{equal, not_equal}

///|
pub extend NotificationCompat_Metric_FixedFloat with Hash::{hash_combine, hash}

///|
pub extend NotificationCompat_Metric_FixedFloat with Show::{output, to_string}

///|
pub impl @debug.Debug for NotificationCompat_Metric_FixedFloat with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "NotificationCompat_Metric_FixedFloat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NotificationCompat_Metric_FixedFloat with @debug.Debug::{to_repr}

///|
pub(open) trait IsNotificationCompat_Metric_FixedFloat {
  fn as_notification_compat_metric_fixed_float(Self) -> NotificationCompat_Metric_FixedFloat
}

///|
pub impl IsNotificationCompat_Metric_FixedFloat for NotificationCompat_Metric_FixedFloat with fn as_notification_compat_metric_fixed_float(
  self,
) {
  self
}

///|
pub extend NotificationCompat_Metric_FixedFloat with IsNotificationCompat_Metric_FixedFloat::{
  as_notification_compat_metric_fixed_float,
}

///|
pub impl IsNotificationCompat_Metric_MetricValue for NotificationCompat_Metric_FixedFloat with fn as_notification_compat_metric_metric_value(
  self,
) {
  NotificationCompat_Metric_MetricValue::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_FixedFloat with IsNotificationCompat_Metric_MetricValue::{
  as_notification_compat_metric_metric_value,
}

///|
pub impl @JavaLang.IsObject for NotificationCompat_Metric_FixedFloat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NotificationCompat_Metric_FixedFloat with @JavaLang.IsObject::{
  as_object,
}

///|
let m_notification_compat_metric_fixed_float__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedFloat", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedFloat#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NotificationCompat_Metric_FixedFloat::equals(
  self : NotificationCompat_Metric_FixedFloat,
  obj : T,
) -> Bool {
  let value = m_notification_compat_metric_fixed_float__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_notification_compat_metric_fixed_float__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedFloat", b"hashCode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedFloat#hashCode()>
pub fn NotificationCompat_Metric_FixedFloat::hash_code(
  self : NotificationCompat_Metric_FixedFloat,
) -> Int32 {
  let value = m_notification_compat_metric_fixed_float__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_metric_fixed_float__max_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedFloat", b"getMaxFractionDigits",
  b"()I", false,
)

///|
/// Maximum number of fractional digits to display.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedFloat#getMaxFractionDigits()>
pub fn NotificationCompat_Metric_FixedFloat::max_fraction_digits(
  self : NotificationCompat_Metric_FixedFloat,
) -> Int32 {
  let value = m_notification_compat_metric_fixed_float__max_fraction_digits.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_metric_fixed_float__min_fraction_digits : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedFloat", b"getMinFractionDigits",
  b"()I", false,
)

///|
/// Minimum number of fractional digits to display.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedFloat#getMinFractionDigits()>
pub fn NotificationCompat_Metric_FixedFloat::min_fraction_digits(
  self : NotificationCompat_Metric_FixedFloat,
) -> Int32 {
  let value = m_notification_compat_metric_fixed_float__min_fraction_digits.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_notification_compat_metric_fixed_float__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedFloat", b"<init>", b"(F)V",
  false,
)

///|
/// Creates a `FixedFloat` instance with no unit and 0 minimum and 3 maximum fractional digits.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedFloat#FixedFloat(float)>
pub fn NotificationCompat_Metric_FixedFloat::new(
  value : Float,
) -> NotificationCompat_Metric_FixedFloat {
  let args = m_notification_compat_metric_fixed_float__new.borrow_args(1)
  args.set_f32(0, value)
  let made = m_notification_compat_metric_fixed_float__new.invoke_new(args)
  m_notification_compat_metric_fixed_float__new.release_args()
  match made {
    Some(obj) => NotificationCompat_Metric_FixedFloat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_FixedFloat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_metric_fixed_float__new_char_sequence : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedFloat", b"<init>", b"(FLjava/lang/CharSequence;)V",
  false,
)

///|
/// Creates a `FixedFloat` instance with 0 minimum and 2 maximum fractional digits.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedFloat#FixedFloat(float,%20java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Metric_FixedFloat::new_char_sequence(
  value : Float,
  unit : T,
) -> NotificationCompat_Metric_FixedFloat {
  let args = m_notification_compat_metric_fixed_float__new_char_sequence.borrow_args(
    2,
  )
  args.set_f32(0, value)
  let held1 = unit.to_char_sequence()
  args.set_obj(1, held1)
  let made = m_notification_compat_metric_fixed_float__new_char_sequence.invoke_new(
    args,
  )
  m_notification_compat_metric_fixed_float__new_char_sequence.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NotificationCompat_Metric_FixedFloat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_FixedFloat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_metric_fixed_float__new_char_sequence_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedFloat", b"<init>", b"(FLjava/lang/CharSequence;II)V",
  false,
)

///|
/// Creates a `FixedFloat` instance.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedFloat#FixedFloat(float,%20java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] NotificationCompat_Metric_FixedFloat::new_char_sequence_int_int(
  value : Float,
  unit : T,
  min_fraction_digits : Int32,
  max_fraction_digits : Int32,
) -> NotificationCompat_Metric_FixedFloat {
  let args = m_notification_compat_metric_fixed_float__new_char_sequence_int_int.borrow_args(
    4,
  )
  args.set_f32(0, value)
  let held1 = unit.to_char_sequence()
  args.set_obj(1, held1)
  args.set_i32(2, min_fraction_digits)
  args.set_i32(3, max_fraction_digits)
  let made = m_notification_compat_metric_fixed_float__new_char_sequence_int_int.invoke_new(
    args,
  )
  m_notification_compat_metric_fixed_float__new_char_sequence_int_int.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => NotificationCompat_Metric_FixedFloat::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NotificationCompat_Metric_FixedFloat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_notification_compat_metric_fixed_float__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedFloat", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedFloat#toString()>
pub fn NotificationCompat_Metric_FixedFloat::to_string_(
  self : NotificationCompat_Metric_FixedFloat,
) -> String {
  let value = m_notification_compat_metric_fixed_float__to_string_.invoke_string_0(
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
let m_notification_compat_metric_fixed_float__unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedFloat", b"getUnit", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// The unit of measurement for the value, if required.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedFloat#getUnit()>
pub fn NotificationCompat_Metric_FixedFloat::unit(
  self : NotificationCompat_Metric_FixedFloat,
) -> @JavaLang.CharSequence? {
  let value = m_notification_compat_metric_fixed_float__unit.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_notification_compat_metric_fixed_float__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/NotificationCompat$Metric$FixedFloat", b"getValue", b"()F",
  false,
)

///|
/// The fractional value.
/// Docs: <https://developer.android.com/reference/androidx/core/app/NotificationCompat.Metric.FixedFloat#getValue()>
pub fn NotificationCompat_Metric_FixedFloat::value(
  self : NotificationCompat_Metric_FixedFloat,
) -> Float {
  let value = m_notification_compat_metric_fixed_float__value.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] NotificationCompat_Metric_FixedFloat::cast(
  obj : T,
) -> NotificationCompat_Metric_FixedFloat? {
  @JniRuntime.cast(obj.as_jobject())
}
