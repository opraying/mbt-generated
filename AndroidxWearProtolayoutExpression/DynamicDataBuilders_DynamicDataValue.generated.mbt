///|
/// Interface defining a dynamic data value.
/// signature: <T::Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicType;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue>
/// java: androidx.wear.protolayout.expression.DynamicDataBuilders$DynamicDataValue
pub struct DynamicDataBuilders_DynamicDataValue[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for DynamicDataBuilders_DynamicDataValue[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for DynamicDataBuilders_DynamicDataValue[T] with fn from_jobject(
  obj,
) {
  DynamicDataBuilders_DynamicDataValue(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for DynamicDataBuilders_DynamicDataValue[T] with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue",
  )
}

///|
pub impl[T] Eq for DynamicDataBuilders_DynamicDataValue[T] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T] Hash for DynamicDataBuilders_DynamicDataValue[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for DynamicDataBuilders_DynamicDataValue[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicDataBuilders_DynamicDataValue with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicDataBuilders_DynamicDataValue with Eq::{equal, not_equal}

///|
pub extend DynamicDataBuilders_DynamicDataValue with Hash::{hash_combine, hash}

///|
pub extend DynamicDataBuilders_DynamicDataValue with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for DynamicDataBuilders_DynamicDataValue[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicDataBuilders_DynamicDataValue",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicDataBuilders_DynamicDataValue with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicDataBuilders_DynamicDataValue {
  fn as_dynamic_data_builders_dynamic_data_value(Self) -> DynamicDataBuilders_DynamicDataValue[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsDynamicDataBuilders_DynamicDataValue for DynamicDataBuilders_DynamicDataValue[
  T,
] with fn as_dynamic_data_builders_dynamic_data_value(self) {
  DynamicDataBuilders_DynamicDataValue::from_jobject(self.0)
}

///|
pub extend DynamicDataBuilders_DynamicDataValue with IsDynamicDataBuilders_DynamicDataValue::{
  as_dynamic_data_builders_dynamic_data_value,
}

///|
pub impl[T] @JavaLang.IsObject for DynamicDataBuilders_DynamicDataValue[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicDataBuilders_DynamicDataValue with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_data_builders_dynamic_data_value__bool_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"getBoolValue",
  b"()Z", false,
)

///|
/// Returns the boolean value stored in this `DynamicDataValue`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#getBoolValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::bool_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> Bool {
  let value = m_dynamic_data_builders_dynamic_data_value__bool_value.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__color_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"getColorValue",
  b"()I", false,
)

///|
/// Returns the color value stored in this `DynamicDataValue`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#getColorValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::color_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> Int32 {
  let value = m_dynamic_data_builders_dynamic_data_value__color_value.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__duration_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"getDurationValue",
  b"()Ljava/time/Duration;", false,
)

///|
/// Returns the `Duration` value stored in this `DynamicDataValue`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#getDurationValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::duration_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> @JavaTime.Duration {
  let value = m_dynamic_data_builders_dynamic_data_value__duration_value.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Duration::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Duration::from_jobject(obj)
  }
}

///|
let m_dynamic_data_builders_dynamic_data_value__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#getFingerprint()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::fingerprint(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> Fingerprint? {
  let value = m_dynamic_data_builders_dynamic_data_value__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_dynamic_data_builders_dynamic_data_value__float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"getFloatValue",
  b"()F", false,
)

///|
/// Returns the float value stored in this `DynamicDataValue`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#getFloatValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::float_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> Float {
  let value = m_dynamic_data_builders_dynamic_data_value__float_value.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__from_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"fromBool",
  b"(Z)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  true,
)

///|
/// Creates a boolean `DynamicDataValue`.
/// signature: (Z)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#fromBool(boolean)>
pub fn DynamicDataBuilders_DynamicDataValue::from_bool(
  constant : Bool,
) -> DynamicDataBuilders_DynamicDataValue[DynamicBuilders_DynamicBool] {
  let args = m_dynamic_data_builders_dynamic_data_value__from_bool.borrow_args(
    1,
  )
  args.set_bool(0, constant)
  let value = m_dynamic_data_builders_dynamic_data_value__from_bool.invoke_static_obj(
    args,
  )
  m_dynamic_data_builders_dynamic_data_value__from_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicDataBuilders_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicDataBuilders_DynamicDataValue::from_jobject(obj)
  }
}

///|
let m_dynamic_data_builders_dynamic_data_value__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"fromByteArray",
  b"([B)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  true,
)

///|
/// Creates a `DynamicDataValue` from a byte array generated by #toDynamicDataValueByteArray()}.
/// signature: ([B)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<*>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#fromByteArray(byte[])>
pub fn DynamicDataBuilders_DynamicDataValue::from_byte_array(
  byte_array : @JniRuntime.JByteArray,
) -> DynamicDataBuilders_DynamicDataValue[@JniRuntime.JObject] {
  let value = m_dynamic_data_builders_dynamic_data_value__from_byte_array.invoke_static_obj_obj(
    byte_array.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicDataBuilders_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicDataBuilders_DynamicDataValue::from_jobject(obj)
  }
}

///|
let m_dynamic_data_builders_dynamic_data_value__from_byte_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"fromByteArray",
  b"([BII)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  true,
)

///|
/// Creates a `DynamicDataValue` from the provided byte array at the provided offset and length, that was generated by one of the `#toDynamicDataValueByteArray` overloads.
/// signature: ([BII)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<*>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#fromByteArray(byte[],%20int,%20int)>
pub fn DynamicDataBuilders_DynamicDataValue::from_byte_array_int_int(
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> DynamicDataBuilders_DynamicDataValue[@JniRuntime.JObject] {
  let args = m_dynamic_data_builders_dynamic_data_value__from_byte_array_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_data_builders_dynamic_data_value__from_byte_array_int_int.invoke_static_obj(
    args,
  )
  m_dynamic_data_builders_dynamic_data_value__from_byte_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicDataBuilders_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicDataBuilders_DynamicDataValue::from_jobject(obj)
  }
}

///|
let m_dynamic_data_builders_dynamic_data_value__from_color : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"fromColor",
  b"(I)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  true,
)

///|
/// Creates a color `DynamicDataValue`.
/// signature: (I)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#fromColor(int)>
pub fn DynamicDataBuilders_DynamicDataValue::from_color(
  constant : Int32,
) -> DynamicDataBuilders_DynamicDataValue[DynamicBuilders_DynamicColor] {
  let value = m_dynamic_data_builders_dynamic_data_value__from_color.invoke_static_obj_i32(
    constant,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicDataBuilders_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicDataBuilders_DynamicDataValue::from_jobject(obj)
  }
}

///|
let m_dynamic_data_builders_dynamic_data_value__from_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"fromDuration",
  b"(Ljava/time/Duration;)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  true,
)

///|
/// Creates a `Duration` `DynamicDataValue`.
/// signature: (Ljava/time/Duration;)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicDuration;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#fromDuration(java.time.Duration)>
pub fn[T : @JavaTime.IsDuration] DynamicDataBuilders_DynamicDataValue::from_duration(
  constant : T,
) -> DynamicDataBuilders_DynamicDataValue[DynamicBuilders_DynamicDuration] {
  let value = m_dynamic_data_builders_dynamic_data_value__from_duration.invoke_static_obj_obj(
    constant.as_duration().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicDataBuilders_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicDataBuilders_DynamicDataValue::from_jobject(obj)
  }
}

///|
let m_dynamic_data_builders_dynamic_data_value__from_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"fromFloat",
  b"(F)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  true,
)

///|
/// Creates a float `DynamicDataValue`.
/// signature: (F)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#fromFloat(float)>
pub fn DynamicDataBuilders_DynamicDataValue::from_float(
  constant : Float,
) -> DynamicDataBuilders_DynamicDataValue[DynamicBuilders_DynamicFloat] {
  let args = m_dynamic_data_builders_dynamic_data_value__from_float.borrow_args(
    1,
  )
  args.set_f32(0, constant)
  let value = m_dynamic_data_builders_dynamic_data_value__from_float.invoke_static_obj(
    args,
  )
  m_dynamic_data_builders_dynamic_data_value__from_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicDataBuilders_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicDataBuilders_DynamicDataValue::from_jobject(obj)
  }
}

///|
let m_dynamic_data_builders_dynamic_data_value__from_instant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"fromInstant",
  b"(Ljava/time/Instant;)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  true,
)

///|
/// Creates an `Instant` `DynamicDataValue`.
/// signature: (Ljava/time/Instant;)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInstant;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#fromInstant(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] DynamicDataBuilders_DynamicDataValue::from_instant(
  constant : T,
) -> DynamicDataBuilders_DynamicDataValue[DynamicBuilders_DynamicInstant] {
  let value = m_dynamic_data_builders_dynamic_data_value__from_instant.invoke_static_obj_obj(
    constant.as_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicDataBuilders_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicDataBuilders_DynamicDataValue::from_jobject(obj)
  }
}

///|
let m_dynamic_data_builders_dynamic_data_value__from_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"fromInt",
  b"(I)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  true,
)

///|
/// Creates a int `DynamicDataValue`.
/// signature: (I)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#fromInt(int)>
pub fn DynamicDataBuilders_DynamicDataValue::from_int(
  constant : Int32,
) -> DynamicDataBuilders_DynamicDataValue[DynamicBuilders_DynamicInt32] {
  let value = m_dynamic_data_builders_dynamic_data_value__from_int.invoke_static_obj_i32(
    constant,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicDataBuilders_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicDataBuilders_DynamicDataValue::from_jobject(obj)
  }
}

///|
let m_dynamic_data_builders_dynamic_data_value__from_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"fromString",
  b"(Ljava/lang/String;)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  true,
)

///|
/// Creates a string `DynamicDataValue`.
/// signature: (Ljava/lang/String;)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#fromString(java.lang.String)>
pub fn DynamicDataBuilders_DynamicDataValue::from_string(
  constant : String,
) -> DynamicDataBuilders_DynamicDataValue[DynamicBuilders_DynamicString] {
  let args = m_dynamic_data_builders_dynamic_data_value__from_string.borrow_args(
    1,
  )
  args.set_string(0, constant)
  let value = m_dynamic_data_builders_dynamic_data_value__from_string.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_dynamic_data_builders_dynamic_data_value__from_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicDataBuilders_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicDataBuilders_DynamicDataValue::from_jobject(obj)
  }
}

///|
let m_dynamic_data_builders_dynamic_data_value__has_bool_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"hasBoolValue",
  b"()Z", false,
)

///|
/// Returns true if the `DynamicDataValue` contains a boolean value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#hasBoolValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::has_bool_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> Bool {
  let value = m_dynamic_data_builders_dynamic_data_value__has_bool_value.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__has_color_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"hasColorValue",
  b"()Z", false,
)

///|
/// Returns true if the `DynamicDataValue` contains a color value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#hasColorValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::has_color_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> Bool {
  let value = m_dynamic_data_builders_dynamic_data_value__has_color_value.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__has_duration_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"hasDurationValue",
  b"()Z", false,
)

///|
/// Returns true if the `DynamicDataValue` contains an `Duration` value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#hasDurationValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::has_duration_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> Bool {
  let value = m_dynamic_data_builders_dynamic_data_value__has_duration_value.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__has_float_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"hasFloatValue",
  b"()Z", false,
)

///|
/// Returns true if the `DynamicDataValue` contains a float value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#hasFloatValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::has_float_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> Bool {
  let value = m_dynamic_data_builders_dynamic_data_value__has_float_value.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__has_instant_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"hasInstantValue",
  b"()Z", false,
)

///|
/// Returns true if the `DynamicDataValue` contains an `Instant` value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#hasInstantValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::has_instant_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> Bool {
  let value = m_dynamic_data_builders_dynamic_data_value__has_instant_value.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__has_int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"hasIntValue",
  b"()Z", false,
)

///|
/// Returns true if the `DynamicDataValue` contains an int value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#hasIntValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::has_int_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> Bool {
  let value = m_dynamic_data_builders_dynamic_data_value__has_int_value.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__has_string_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"hasStringValue",
  b"()Z", false,
)

///|
/// Returns true if the `DynamicDataValue` contains a String value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#hasStringValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::has_string_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> Bool {
  let value = m_dynamic_data_builders_dynamic_data_value__has_string_value.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__instant_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"getInstantValue",
  b"()Ljava/time/Instant;", false,
)

///|
/// Returns the `Instant` value stored in this `DynamicDataValue`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#getInstantValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::instant_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> @JavaTime.Instant {
  let value = m_dynamic_data_builders_dynamic_data_value__instant_value.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_dynamic_data_builders_dynamic_data_value__int_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"getIntValue",
  b"()I", false,
)

///|
/// Returns the int value stored in this `DynamicDataValue`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#getIntValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::int_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> Int32 {
  let value = m_dynamic_data_builders_dynamic_data_value__int_value.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__string_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"getStringValue",
  b"()Ljava/lang/String;", false,
)

///|
/// Returns the String value stored in this `DynamicDataValue`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#getStringValue()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::string_value(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> String {
  let value = m_dynamic_data_builders_dynamic_data_value__string_value.invoke_string_0(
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
let m_dynamic_data_builders_dynamic_data_value__to_dynamic_data_value_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"toDynamicDataValueByteArray",
  b"()[B", false,
)

///|
/// Serializes the `DynamicDataValue` into a new byte array that can later be used with `#fromByteArray(byte[])`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#toDynamicDataValueByteArray()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::to_dynamic_data_value_byte_array(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> @JniRuntime.JByteArray {
  let value = m_dynamic_data_builders_dynamic_data_value__to_dynamic_data_value_byte_array.invoke_obj_0(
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
let m_dynamic_data_builders_dynamic_data_value__to_dynamic_data_value_byte_array_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"toDynamicDataValueByteArray",
  b"([B)I", false,
)

///|
/// Serializes the `DynamicDataValue` into the provided byte array, returning the amount of bytes written, that can later be used with DynamicDataValue.fromByteArray(byteArray, 0, bytesWritten)}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#toDynamicDataValueByteArray(byte[])>
pub fn[T] DynamicDataBuilders_DynamicDataValue::to_dynamic_data_value_byte_array_array_byte(
  self : DynamicDataBuilders_DynamicDataValue[T],
  byte_array : @JniRuntime.JByteArray,
) -> Int32 {
  let value = m_dynamic_data_builders_dynamic_data_value__to_dynamic_data_value_byte_array_array_byte.invoke_i32_obj(
    self.0,
    byte_array.as_jobject(),
  )
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__to_dynamic_data_value_byte_array_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"toDynamicDataValueByteArray",
  b"([BII)I", false,
)

///|
/// Serializes the `DynamicDataValue` into the provided byte array, returning the amount of bytes written, limited by the provided offset and length, that can later be used with `DynamicDataValue.fromByteArray(byteArray, off`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#toDynamicDataValueByteArray(byte[],%20int,%20int)>
pub fn[T] DynamicDataBuilders_DynamicDataValue::to_dynamic_data_value_byte_array_array_byte_int_int(
  self : DynamicDataBuilders_DynamicDataValue[T],
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Int32 {
  let args = m_dynamic_data_builders_dynamic_data_value__to_dynamic_data_value_byte_array_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_data_builders_dynamic_data_value__to_dynamic_data_value_byte_array_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_dynamic_data_builders_dynamic_data_value__to_dynamic_data_value_byte_array_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_dynamic_data_builders_dynamic_data_value__to_dynamic_data_value_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue", b"toDynamicDataValueProto",
  b"()Landroidx/wear/protolayout/expression/proto/DynamicDataProto$DynamicDataValue;",
  false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicDataBuilders.DynamicDataValue#toDynamicDataValueProto()>
pub fn[T] DynamicDataBuilders_DynamicDataValue::to_dynamic_data_value_proto(
  self : DynamicDataBuilders_DynamicDataValue[T],
) -> @AndroidxWearProtolayoutExpressionProto.DynamicDataProto_DynamicDataValue {
  let value = m_dynamic_data_builders_dynamic_data_value__to_dynamic_data_value_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicDataProto_DynamicDataValue::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicDataProto_DynamicDataValue::from_jobject(
        obj,
      )
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] DynamicDataBuilders_DynamicDataValue::cast(
  obj : W,
) -> DynamicDataBuilders_DynamicDataValue[T]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.DynamicDataBuilders$DynamicDataValue`.
pub fn[T] DynamicDataBuilders_DynamicDataValue::implement(
  to_dynamic_data_value_proto~ : () -> @AndroidxWearProtolayoutExpressionProto.DynamicDataProto_DynamicDataValue raise?,
  fingerprint? : () -> Fingerprint? raise?,
) -> DynamicDataBuilders_DynamicDataValue[T] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue",
    ],
    (__sig, _args) => {
      if __sig ==
        "toDynamicDataValueProto()Landroidx/wear/protolayout/expression/proto/DynamicDataProto$DynamicDataValue;" {
        Some(to_dynamic_data_value_proto().as_jobject())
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
  DynamicDataBuilders_DynamicDataValue::from_jobject(__proxy)
}
