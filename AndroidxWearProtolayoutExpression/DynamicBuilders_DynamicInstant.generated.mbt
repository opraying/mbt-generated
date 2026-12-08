///|
/// Interface defining a dynamic time instant type.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicInstant
pub struct DynamicBuilders_DynamicInstant(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInstant with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInstant with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicInstant(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInstant with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant")
}

///|
pub impl Eq for DynamicBuilders_DynamicInstant with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicInstant with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicInstant with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicInstant with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicInstant with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_DynamicInstant with Hash::{hash_combine, hash}

///|
pub extend DynamicBuilders_DynamicInstant with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicInstant with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicInstant",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicInstant with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_DynamicInstant {
  fn as_dynamic_builders_dynamic_instant(Self) -> DynamicBuilders_DynamicInstant
}

///|
pub impl IsDynamicBuilders_DynamicInstant for DynamicBuilders_DynamicInstant with fn as_dynamic_builders_dynamic_instant(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicInstant with IsDynamicBuilders_DynamicInstant::{
  as_dynamic_builders_dynamic_instant,
}

///|
pub impl IsDynamicBuilders_DynamicType for DynamicBuilders_DynamicInstant with fn as_dynamic_builders_dynamic_type(
  self,
) {
  DynamicBuilders_DynamicType::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicInstant with IsDynamicBuilders_DynamicType::{
  as_dynamic_builders_dynamic_type,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicInstant with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicInstant with @JavaLang.IsObject::{as_object}

///|
let m_dynamic_builders_dynamic_instant__duration_until : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"durationUntil",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration;",
  false,
)

///|
/// Returns duration between the two `DynamicInstant` instances as a DynamicDuration}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#durationUntil(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInstant)>
pub fn[T : IsDynamicBuilders_DynamicInstant] DynamicBuilders_DynamicInstant::duration_until(
  self : DynamicBuilders_DynamicInstant,
  to : T,
) -> DynamicBuilders_DynamicDuration {
  let value = m_dynamic_builders_dynamic_instant__duration_until.invoke_obj_obj(
    self.0,
    to.as_dynamic_builders_dynamic_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicDuration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicDuration::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#getFingerprint()>
pub fn DynamicBuilders_DynamicInstant::fingerprint(
  self : DynamicBuilders_DynamicInstant,
) -> Fingerprint? {
  let value = m_dynamic_builders_dynamic_instant__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_dynamic_builders_dynamic_instant__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"from",
  b"(Landroidx/wear/protolayout/expression/DynamicDataKey;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;",
  true,
)

///|
/// Creates a `DynamicInstant` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;>;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#from(androidx.wear.protolayout.expression.DynamicDataKey)>
pub fn[T : IsDynamicDataKey] DynamicBuilders_DynamicInstant::from(
  dynamic_data_key : T,
) -> DynamicBuilders_DynamicInstant {
  let value = m_dynamic_builders_dynamic_instant__from.invoke_static_obj_obj(
    dynamic_data_key.as_dynamic_data_key().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInstant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInstant::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"fromByteArray",
  b"([B)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;", true,
)

///|
/// Creates a `DynamicInstant` from a byte array generated by #toDynamicInstantByteArray()}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#fromByteArray(byte[])>
pub fn DynamicBuilders_DynamicInstant::from_byte_array(
  byte_array : @JniRuntime.JByteArray,
) -> DynamicBuilders_DynamicInstant {
  let value = m_dynamic_builders_dynamic_instant__from_byte_array.invoke_static_obj_obj(
    byte_array.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInstant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInstant::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__from_byte_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"fromByteArray",
  b"([BII)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;",
  true,
)

///|
/// Creates a `DynamicInstant` from the provided byte array at the provided offset and length, that was generated by one of the `#toDynamicInstantByteArray` overloads.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#fromByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicInstant::from_byte_array_int_int(
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> DynamicBuilders_DynamicInstant {
  let args = m_dynamic_builders_dynamic_instant__from_byte_array_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_instant__from_byte_array_int_int.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_instant__from_byte_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInstant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInstant::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__get_day_of_month : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"getDayOfMonth",
  b"(Ljava/time/ZoneId;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Returns the day-of-month field from 1 to 31 following the ISO-8601 calendar system; As an example, the following is equal to `DynamicInt32.constant(1)`: DynamicInstant.withSecondsPrecision(Instant.ofEpochSecond(8410)) .getDayOfMonth(ZoneId.of("Europe/London"));
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#getDayOfMonth(java.time.ZoneId)>
pub fn[T : @JavaTime.IsZoneId] DynamicBuilders_DynamicInstant::get_day_of_month(
  self : DynamicBuilders_DynamicInstant,
  zone_id : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_instant__get_day_of_month.invoke_obj_obj(
    self.0,
    zone_id.as_zone_id().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__get_day_of_week : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"getDayOfWeek",
  b"(Ljava/time/ZoneId;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Returns the day-of-week field going from MONDAY (1) to SUNDAY (7) following the ISO-8601 calendar system; As an example, the following is equal to DynamicInt32.constant(4)}: DynamicInstant.withSecondsPrecision(Instant.ofEpochSecond(8410)) .getDayOfWeek(ZoneId.of("Europe/London"));
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#getDayOfWeek(java.time.ZoneId)>
pub fn[T : @JavaTime.IsZoneId] DynamicBuilders_DynamicInstant::get_day_of_week(
  self : DynamicBuilders_DynamicInstant,
  zone_id : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_instant__get_day_of_week.invoke_obj_obj(
    self.0,
    zone_id.as_zone_id().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__get_hour : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"getHour",
  b"(Ljava/time/ZoneId;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Returns the hour-of-day field from 0 to 23 following the ISO-8601 calendar system; As an example, the following is equal to `DynamicInt32.constant(3)`: DynamicInstant.withSecondsPrecision(Instant.ofEpochSecond(8410)) .getHour(ZoneId.of("Europe/London"));
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#getHour(java.time.ZoneId)>
pub fn[T : @JavaTime.IsZoneId] DynamicBuilders_DynamicInstant::get_hour(
  self : DynamicBuilders_DynamicInstant,
  zone_id : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_instant__get_hour.invoke_obj_obj(
    self.0,
    zone_id.as_zone_id().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__get_minute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"getMinute",
  b"(Ljava/time/ZoneId;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Returns the minute-of-hour field from 0 to 59 following the ISO-8601 calendar system; As an example, the following is equal to `DynamicInt32.constant(20)`: DynamicInstant.withSecondsPrecision(Instant.ofEpochSecond(8410)) .getMinute(ZoneId.of("Europe/London"));
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#getMinute(java.time.ZoneId)>
pub fn[T : @JavaTime.IsZoneId] DynamicBuilders_DynamicInstant::get_minute(
  self : DynamicBuilders_DynamicInstant,
  zone_id : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_instant__get_minute.invoke_obj_obj(
    self.0,
    zone_id.as_zone_id().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__get_month : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"getMonth",
  b"(Ljava/time/ZoneId;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Returns the month-of-year field from 1 to 12 following the ISO-8601 calendar system; As an example, the following is equal to `DynamicInt32.constant(1)`: DynamicInstant.withSecondsPrecision(Instant.ofEpochSecond(8410)) .getMonth(ZoneId.of("Europe/London"));
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#getMonth(java.time.ZoneId)>
pub fn[T : @JavaTime.IsZoneId] DynamicBuilders_DynamicInstant::get_month(
  self : DynamicBuilders_DynamicInstant,
  zone_id : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_instant__get_month.invoke_obj_obj(
    self.0,
    zone_id.as_zone_id().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__get_second : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"getSecond",
  b"(Ljava/time/ZoneId;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Returns the second-of-minute field from 0 to 59 following the ISO-8601 calendar system; As an example, the following is equal to `DynamicInt32.constant(10)`: DynamicInstant.withSecondsPrecision(Instant.ofEpochSecond(8410)) .getSecond(ZoneId.of("Europe/London"));
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#getSecond(java.time.ZoneId)>
pub fn[T : @JavaTime.IsZoneId] DynamicBuilders_DynamicInstant::get_second(
  self : DynamicBuilders_DynamicInstant,
  zone_id : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_instant__get_second.invoke_obj_obj(
    self.0,
    zone_id.as_zone_id().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__get_year : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"getYear",
  b"(Ljava/time/ZoneId;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Returns the year field following the ISO-8601 calendar system; As an example, the following is equal to `DynamicInt32.constant(1970)`: DynamicInstant.withSecondsPrecision(Instant.ofEpochSecond(8410)) .getYear(ZoneId.of("Europe/London"));
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#getYear(java.time.ZoneId)>
pub fn[T : @JavaTime.IsZoneId] DynamicBuilders_DynamicInstant::get_year(
  self : DynamicBuilders_DynamicInstant,
  zone_id : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_instant__get_year.invoke_obj_obj(
    self.0,
    zone_id.as_zone_id().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__on_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"onCondition",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/ConditionScopes$ConditionScope;",
  true,
)

///|
/// Bind the value of this `DynamicInstant` to the result of a conditional expression.
/// signature: (Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/ConditionScopes$ConditionScope<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;Ljava/time/Instant;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#onCondition(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : IsDynamicBuilders_DynamicBool] DynamicBuilders_DynamicInstant::on_condition(
  condition : T,
) -> ConditionScopes_ConditionScope[
  DynamicBuilders_DynamicInstant,
  @JavaTime.Instant,
] {
  let value = m_dynamic_builders_dynamic_instant__on_condition.invoke_static_obj_obj(
    condition.as_dynamic_builders_dynamic_bool().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ConditionScopes_ConditionScope::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConditionScopes_ConditionScope::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__platform_time_with_seconds_precision : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"platformTimeWithSecondsPrecision",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;", true,
)

///|
/// Creates a `DynamicInstant` that updates its value periodically from the system time.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#platformTimeWithSecondsPrecision()>
pub fn DynamicBuilders_DynamicInstant::platform_time_with_seconds_precision() -> DynamicBuilders_DynamicInstant {
  let value = m_dynamic_builders_dynamic_instant__platform_time_with_seconds_precision.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInstant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInstant::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__to_dynamic_instant_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"toDynamicInstantByteArray",
  b"()[B", false,
)

///|
/// Serializes the `DynamicInstant` into a new byte array that can later be used with `#fromByteArray(byte[])`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#toDynamicInstantByteArray()>
pub fn DynamicBuilders_DynamicInstant::to_dynamic_instant_byte_array(
  self : DynamicBuilders_DynamicInstant,
) -> @JniRuntime.JByteArray {
  let value = m_dynamic_builders_dynamic_instant__to_dynamic_instant_byte_array.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_instant__to_dynamic_instant_byte_array_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"toDynamicInstantByteArray",
  b"([B)I", false,
)

///|
/// Serializes the `DynamicInstant` into the provided byte array, returning the amount of bytes written, that can later be used with `DynamicInstant.fromByteArray(` byteArray, 0, bytesWritten)}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#toDynamicInstantByteArray(byte[])>
pub fn DynamicBuilders_DynamicInstant::to_dynamic_instant_byte_array_array_byte(
  self : DynamicBuilders_DynamicInstant,
  byte_array : @JniRuntime.JByteArray,
) -> Int32 {
  let value = m_dynamic_builders_dynamic_instant__to_dynamic_instant_byte_array_array_byte.invoke_i32_obj(
    self.0,
    byte_array.as_jobject(),
  )
  value
}

///|
let m_dynamic_builders_dynamic_instant__to_dynamic_instant_byte_array_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"toDynamicInstantByteArray",
  b"([BII)I", false,
)

///|
/// Serializes the `DynamicInstant` into the provided byte array, returning the amount of bytes written, limited by the provided offset and length, that can later be used with `DynamicInstant.fromByteArray(byteArray, offset,`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#toDynamicInstantByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicInstant::to_dynamic_instant_byte_array_array_byte_int_int(
  self : DynamicBuilders_DynamicInstant,
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Int32 {
  let args = m_dynamic_builders_dynamic_instant__to_dynamic_instant_byte_array_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_instant__to_dynamic_instant_byte_array_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_instant__to_dynamic_instant_byte_array_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_dynamic_builders_dynamic_instant__to_dynamic_instant_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"toDynamicInstantProto",
  b"()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInstant;",
  false,
)

///|
/// Get the protocol buffer representation of this object, without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#toDynamicInstantProto()>
pub fn DynamicBuilders_DynamicInstant::to_dynamic_instant_proto(
  self : DynamicBuilders_DynamicInstant,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInstant {
  let value = m_dynamic_builders_dynamic_instant__to_dynamic_instant_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInstant::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInstant::from_jobject(
        obj,
      )
  }
}

///|
let m_dynamic_builders_dynamic_instant__to_dynamic_instant_proto_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"toDynamicInstantProto",
  b"(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInstant;",
  false,
)

///|
/// Get the protocol buffer representation of this object, with or without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#toDynamicInstantProto(boolean)>
pub fn DynamicBuilders_DynamicInstant::to_dynamic_instant_proto_bool(
  self : DynamicBuilders_DynamicInstant,
  with_fingerprint : Bool,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInstant {
  let args = m_dynamic_builders_dynamic_instant__to_dynamic_instant_proto_bool.borrow_args(
    1,
  )
  args.set_bool(0, with_fingerprint)
  let value = m_dynamic_builders_dynamic_instant__to_dynamic_instant_proto_bool.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_instant__to_dynamic_instant_proto_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInstant::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInstant::from_jobject(
        obj,
      )
  }
}

///|
let m_dynamic_builders_dynamic_instant__with_seconds_precision : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant", b"withSecondsPrecision",
  b"(Ljava/time/Instant;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;",
  true,
)

///|
/// Creates a constant-valued `DynamicInstant` from an `Instant`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInstant#withSecondsPrecision(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] DynamicBuilders_DynamicInstant::with_seconds_precision(
  instant : T,
) -> DynamicBuilders_DynamicInstant {
  let value = m_dynamic_builders_dynamic_instant__with_seconds_precision.invoke_static_obj_obj(
    instant.as_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInstant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInstant::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicInstant::cast(
  obj : T,
) -> DynamicBuilders_DynamicInstant? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.DynamicBuilders$DynamicInstant`.
pub fn DynamicBuilders_DynamicInstant::implement(
  to_dynamic_instant_proto~ : () -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInstant raise?,
  to_dynamic_instant_proto_bool~ : (Bool) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInstant raise?,
  fingerprint? : () -> Fingerprint? raise?,
) -> DynamicBuilders_DynamicInstant raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant"],
    (__sig, __args) => {
      if __sig ==
        "toDynamicInstantProto()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInstant;" {
        Some(to_dynamic_instant_proto().as_jobject())
      } else if __sig ==
        "toDynamicInstantProto(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInstant;" &&
        __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        Some(to_dynamic_instant_proto_bool(__a0).as_jobject())
      } else if __sig ==
        "getFingerprint()Landroidx/wear/protolayout/expression/Fingerprint;" {
        match fingerprint {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  DynamicBuilders_DynamicInstant::from_jobject(__proxy)
}
