///|
/// Interface defining a dynamic duration type.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicDuration
pub struct DynamicBuilders_DynamicDuration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicDuration with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicDuration with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicDuration(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicDuration with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration")
}

///|
pub impl Eq for DynamicBuilders_DynamicDuration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicDuration with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicDuration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicDuration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicDuration with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_DynamicDuration with Hash::{hash_combine, hash}

///|
pub extend DynamicBuilders_DynamicDuration with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicDuration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicDuration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicDuration with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_DynamicDuration {
  fn as_dynamic_builders_dynamic_duration(Self) -> DynamicBuilders_DynamicDuration
}

///|
pub impl IsDynamicBuilders_DynamicDuration for DynamicBuilders_DynamicDuration with fn as_dynamic_builders_dynamic_duration(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicDuration with IsDynamicBuilders_DynamicDuration::{
  as_dynamic_builders_dynamic_duration,
}

///|
pub impl IsDynamicBuilders_DynamicType for DynamicBuilders_DynamicDuration with fn as_dynamic_builders_dynamic_type(
  self,
) {
  DynamicBuilders_DynamicType::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicDuration with IsDynamicBuilders_DynamicType::{
  as_dynamic_builders_dynamic_type,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicDuration with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicDuration with @JavaLang.IsObject::{as_object}

///|
let m_dynamic_builders_dynamic_duration__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#getFingerprint()>
pub fn DynamicBuilders_DynamicDuration::fingerprint(
  self : DynamicBuilders_DynamicDuration,
) -> Fingerprint? {
  let value = m_dynamic_builders_dynamic_duration__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_dynamic_builders_dynamic_duration__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"from",
  b"(Landroidx/wear/protolayout/expression/DynamicDataKey;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration;",
  true,
)

///|
/// Creates a `DynamicDuration` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration;>;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#from(androidx.wear.protolayout.expression.DynamicDataKey)>
pub fn[T : IsDynamicDataKey] DynamicBuilders_DynamicDuration::from(
  dynamic_data_key : T,
) -> DynamicBuilders_DynamicDuration {
  let value = m_dynamic_builders_dynamic_duration__from.invoke_static_obj_obj(
    dynamic_data_key.as_dynamic_data_key().as_jobject(),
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
let m_dynamic_builders_dynamic_duration__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"fromByteArray",
  b"([B)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration;",
  true,
)

///|
/// Creates a `DynamicDuration` from a byte array generated by #toDynamicDurationByteArray()}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#fromByteArray(byte[])>
pub fn DynamicBuilders_DynamicDuration::from_byte_array(
  byte_array : @JniRuntime.JByteArray,
) -> DynamicBuilders_DynamicDuration {
  let value = m_dynamic_builders_dynamic_duration__from_byte_array.invoke_static_obj_obj(
    byte_array.as_jobject(),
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
let m_dynamic_builders_dynamic_duration__from_byte_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"fromByteArray",
  b"([BII)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration;",
  true,
)

///|
/// Creates a `DynamicDuration` from the provided byte array at the provided offset and length, that was generated by one of the `#toDynamicDurationByteArray` overloads.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#fromByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicDuration::from_byte_array_int_int(
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> DynamicBuilders_DynamicDuration {
  let args = m_dynamic_builders_dynamic_duration__from_byte_array_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_duration__from_byte_array_int_int.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_duration__from_byte_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicDuration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicDuration::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_duration__hours_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"getHoursPart",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Returns the number of hours part in the duration as a `DynamicInt32`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#getHoursPart()>
pub fn DynamicBuilders_DynamicDuration::hours_part(
  self : DynamicBuilders_DynamicDuration,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_duration__hours_part.invoke_obj_0(
    self.0,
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
let m_dynamic_builders_dynamic_duration__int_days_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"getIntDaysPart",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Returns the total number of days in a duration as a `DynamicInt32`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#getIntDaysPart()>
pub fn DynamicBuilders_DynamicDuration::int_days_part(
  self : DynamicBuilders_DynamicDuration,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_duration__int_days_part.invoke_obj_0(
    self.0,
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
let m_dynamic_builders_dynamic_duration__minutes_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"getMinutesPart",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Returns the number of minutes part in the duration as a `DynamicInt32`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#getMinutesPart()>
pub fn DynamicBuilders_DynamicDuration::minutes_part(
  self : DynamicBuilders_DynamicDuration,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_duration__minutes_part.invoke_obj_0(
    self.0,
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
let m_dynamic_builders_dynamic_duration__on_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"onCondition",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/ConditionScopes$ConditionScope;",
  true,
)

///|
/// Bind the value of this `DynamicDuration` to the result of a conditional expression.
/// signature: (Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/ConditionScopes$ConditionScope<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration;Ljava/time/Duration;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#onCondition(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : IsDynamicBuilders_DynamicBool] DynamicBuilders_DynamicDuration::on_condition(
  condition : T,
) -> ConditionScopes_ConditionScope[
  DynamicBuilders_DynamicDuration,
  @JavaTime.Duration,
] {
  let value = m_dynamic_builders_dynamic_duration__on_condition.invoke_static_obj_obj(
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
let m_dynamic_builders_dynamic_duration__seconds_part : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"getSecondsPart",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Returns the number of seconds part in the duration as a `DynamicInt32`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#getSecondsPart()>
pub fn DynamicBuilders_DynamicDuration::seconds_part(
  self : DynamicBuilders_DynamicDuration,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_duration__seconds_part.invoke_obj_0(
    self.0,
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
let m_dynamic_builders_dynamic_duration__to_dynamic_duration_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"toDynamicDurationByteArray",
  b"()[B", false,
)

///|
/// Serializes the `DynamicDuration` into a new byte array that can later be used with `#fromByteArray(byte[])`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#toDynamicDurationByteArray()>
pub fn DynamicBuilders_DynamicDuration::to_dynamic_duration_byte_array(
  self : DynamicBuilders_DynamicDuration,
) -> @JniRuntime.JByteArray {
  let value = m_dynamic_builders_dynamic_duration__to_dynamic_duration_byte_array.invoke_obj_0(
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
let m_dynamic_builders_dynamic_duration__to_dynamic_duration_byte_array_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"toDynamicDurationByteArray",
  b"([B)I", false,
)

///|
/// Serializes the `DynamicDuration` into the provided byte array, returning the amount of bytes written, that can later be used with `DynamicDuration.fromByteArray(` byteArray, 0, bytesWritten)}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#toDynamicDurationByteArray(byte[])>
pub fn DynamicBuilders_DynamicDuration::to_dynamic_duration_byte_array_array_byte(
  self : DynamicBuilders_DynamicDuration,
  byte_array : @JniRuntime.JByteArray,
) -> Int32 {
  let value = m_dynamic_builders_dynamic_duration__to_dynamic_duration_byte_array_array_byte.invoke_i32_obj(
    self.0,
    byte_array.as_jobject(),
  )
  value
}

///|
let m_dynamic_builders_dynamic_duration__to_dynamic_duration_byte_array_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"toDynamicDurationByteArray",
  b"([BII)I", false,
)

///|
/// Serializes the `DynamicDuration` into the provided byte array, returning the amount of bytes written, limited by the provided offset and length, that can later be used with `DynamicDuration.fromByteArray(byteArray, offse`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#toDynamicDurationByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicDuration::to_dynamic_duration_byte_array_array_byte_int_int(
  self : DynamicBuilders_DynamicDuration,
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Int32 {
  let args = m_dynamic_builders_dynamic_duration__to_dynamic_duration_byte_array_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_duration__to_dynamic_duration_byte_array_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_duration__to_dynamic_duration_byte_array_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_dynamic_builders_dynamic_duration__to_dynamic_duration_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"toDynamicDurationProto",
  b"()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicDuration;",
  false,
)

///|
/// Get the protocol buffer representation of this object, without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#toDynamicDurationProto()>
pub fn DynamicBuilders_DynamicDuration::to_dynamic_duration_proto(
  self : DynamicBuilders_DynamicDuration,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicDuration {
  let value = m_dynamic_builders_dynamic_duration__to_dynamic_duration_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicDuration::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicDuration::from_jobject(
        obj,
      )
  }
}

///|
let m_dynamic_builders_dynamic_duration__to_dynamic_duration_proto_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"toDynamicDurationProto",
  b"(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicDuration;",
  false,
)

///|
/// Get the protocol buffer representation of this object, with or without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#toDynamicDurationProto(boolean)>
pub fn DynamicBuilders_DynamicDuration::to_dynamic_duration_proto_bool(
  self : DynamicBuilders_DynamicDuration,
  with_fingerprint : Bool,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicDuration {
  let args = m_dynamic_builders_dynamic_duration__to_dynamic_duration_proto_bool.borrow_args(
    1,
  )
  args.set_bool(0, with_fingerprint)
  let value = m_dynamic_builders_dynamic_duration__to_dynamic_duration_proto_bool.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_duration__to_dynamic_duration_proto_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicDuration::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicDuration::from_jobject(
        obj,
      )
  }
}

///|
let m_dynamic_builders_dynamic_duration__to_int_days : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"toIntDays",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Returns the total number of days in a `DynamicDuration` as a `DynamicInt32`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#toIntDays()>
pub fn DynamicBuilders_DynamicDuration::to_int_days(
  self : DynamicBuilders_DynamicDuration,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_duration__to_int_days.invoke_obj_0(
    self.0,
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
let m_dynamic_builders_dynamic_duration__to_int_hours : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"toIntHours",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Returns the total number of hours in a `DynamicDuration` as a `DynamicInt32`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#toIntHours()>
pub fn DynamicBuilders_DynamicDuration::to_int_hours(
  self : DynamicBuilders_DynamicDuration,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_duration__to_int_hours.invoke_obj_0(
    self.0,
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
let m_dynamic_builders_dynamic_duration__to_int_minutes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"toIntMinutes",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Returns the total number of minutes in a `DynamicDuration` as a DynamicInt32}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#toIntMinutes()>
pub fn DynamicBuilders_DynamicDuration::to_int_minutes(
  self : DynamicBuilders_DynamicDuration,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_duration__to_int_minutes.invoke_obj_0(
    self.0,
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
let m_dynamic_builders_dynamic_duration__to_int_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"toIntSeconds",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Returns the total number of seconds in a `DynamicDuration` as a DynamicInt32}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#toIntSeconds()>
pub fn DynamicBuilders_DynamicDuration::to_int_seconds(
  self : DynamicBuilders_DynamicDuration,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_duration__to_int_seconds.invoke_obj_0(
    self.0,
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
let m_dynamic_builders_dynamic_duration__with_seconds_precision : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration", b"withSecondsPrecision",
  b"(Ljava/time/Duration;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration;",
  true,
)

///|
/// Creates a constant-valued `DynamicDuration` from a `Duration`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicDuration#withSecondsPrecision(java.time.Duration)>
pub fn[T : @JavaTime.IsDuration] DynamicBuilders_DynamicDuration::with_seconds_precision(
  duration : T,
) -> DynamicBuilders_DynamicDuration {
  let value = m_dynamic_builders_dynamic_duration__with_seconds_precision.invoke_static_obj_obj(
    duration.as_duration().as_jobject(),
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
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicDuration::cast(
  obj : T,
) -> DynamicBuilders_DynamicDuration? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.DynamicBuilders$DynamicDuration`.
pub fn DynamicBuilders_DynamicDuration::implement(
  to_dynamic_duration_proto~ : () -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicDuration raise?,
  to_dynamic_duration_proto_bool~ : (Bool) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicDuration raise?,
  fingerprint? : () -> Fingerprint? raise?,
) -> DynamicBuilders_DynamicDuration raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration"],
    (__sig, __args) => {
      if __sig ==
        "toDynamicDurationProto()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicDuration;" {
        Some(to_dynamic_duration_proto().as_jobject())
      } else if __sig ==
        "toDynamicDurationProto(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicDuration;" &&
        __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        Some(to_dynamic_duration_proto_bool(__a0).as_jobject())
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
  DynamicBuilders_DynamicDuration::from_jobject(__proxy)
}
