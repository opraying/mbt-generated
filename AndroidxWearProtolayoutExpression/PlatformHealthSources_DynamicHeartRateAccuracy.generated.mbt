///|
/// Dynamic heart rate sensor accuracy value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.DynamicHeartRateAccuracy>
/// java: androidx.wear.protolayout.expression.PlatformHealthSources$DynamicHeartRateAccuracy
pub struct PlatformHealthSources_DynamicHeartRateAccuracy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PlatformHealthSources_DynamicHeartRateAccuracy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PlatformHealthSources_DynamicHeartRateAccuracy with fn from_jobject(
  obj,
) {
  PlatformHealthSources_DynamicHeartRateAccuracy(obj)
}

///|
pub impl @JniRuntime.JavaObject for PlatformHealthSources_DynamicHeartRateAccuracy with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/PlatformHealthSources$DynamicHeartRateAccuracy",
  )
}

///|
pub impl Eq for PlatformHealthSources_DynamicHeartRateAccuracy with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for PlatformHealthSources_DynamicHeartRateAccuracy with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PlatformHealthSources_DynamicHeartRateAccuracy with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PlatformHealthSources_DynamicHeartRateAccuracy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PlatformHealthSources_DynamicHeartRateAccuracy with Eq::{
  equal,
  not_equal,
}

///|
pub extend PlatformHealthSources_DynamicHeartRateAccuracy with Hash::{
  hash_combine,
  hash,
}

///|
pub extend PlatformHealthSources_DynamicHeartRateAccuracy with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for PlatformHealthSources_DynamicHeartRateAccuracy with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "PlatformHealthSources_DynamicHeartRateAccuracy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PlatformHealthSources_DynamicHeartRateAccuracy with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsPlatformHealthSources_DynamicHeartRateAccuracy {
  fn as_platform_health_sources_dynamic_heart_rate_accuracy(Self) -> PlatformHealthSources_DynamicHeartRateAccuracy
}

///|
pub impl IsPlatformHealthSources_DynamicHeartRateAccuracy for PlatformHealthSources_DynamicHeartRateAccuracy with fn as_platform_health_sources_dynamic_heart_rate_accuracy(
  self,
) {
  self
}

///|
pub extend PlatformHealthSources_DynamicHeartRateAccuracy with IsPlatformHealthSources_DynamicHeartRateAccuracy::{
  as_platform_health_sources_dynamic_heart_rate_accuracy,
}

///|
pub impl IsDynamicBuilders_DynamicInt32 for PlatformHealthSources_DynamicHeartRateAccuracy with fn as_dynamic_builders_dynamic_int32(
  self,
) {
  DynamicBuilders_DynamicInt32::from_jobject(self.0)
}

///|
pub extend PlatformHealthSources_DynamicHeartRateAccuracy with IsDynamicBuilders_DynamicInt32::{
  as_dynamic_builders_dynamic_int32,
}

///|
pub impl IsDynamicBuilders_DynamicType for PlatformHealthSources_DynamicHeartRateAccuracy with fn as_dynamic_builders_dynamic_type(
  self,
) {
  DynamicBuilders_DynamicType::from_jobject(self.0)
}

///|
pub extend PlatformHealthSources_DynamicHeartRateAccuracy with IsDynamicBuilders_DynamicType::{
  as_dynamic_builders_dynamic_type,
}

///|
pub impl @JavaLang.IsObject for PlatformHealthSources_DynamicHeartRateAccuracy with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PlatformHealthSources_DynamicHeartRateAccuracy with @JavaLang.IsObject::{
  as_object,
}

///|
let m_platform_health_sources_dynamic_heart_rate_accuracy__constant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources$DynamicHeartRateAccuracy",
  b"constant", b"(I)Landroidx/wear/protolayout/expression/PlatformHealthSources$DynamicHeartRateAccuracy;",
  true,
)

///|
/// Creates a constant-valued `DynamicHeartRateAccuracy`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.DynamicHeartRateAccuracy#constant(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::constant(
  val : Int32,
) -> PlatformHealthSources_DynamicHeartRateAccuracy {
  let value = m_platform_health_sources_dynamic_heart_rate_accuracy__constant.invoke_static_obj_i32(
    val,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      PlatformHealthSources_DynamicHeartRateAccuracy::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      PlatformHealthSources_DynamicHeartRateAccuracy::from_jobject(obj)
  }
}

///|
let m_platform_health_sources_dynamic_heart_rate_accuracy__dynamic_data_value_of : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources$DynamicHeartRateAccuracy",
  b"dynamicDataValueOf", b"(I)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue;",
  true,
)

///|
/// Creates a value to be provided from a `PlatformDataProvider`.
/// signature: (I)Landroidx/wear/protolayout/expression/DynamicDataBuilders$DynamicDataValue<Landroidx/wear/protolayout/expression/PlatformHealthSources$DynamicHeartRateAccuracy;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.DynamicHeartRateAccuracy#dynamicDataValueOf(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::dynamic_data_value_of(
  val : Int32,
) -> DynamicDataBuilders_DynamicDataValue[
  PlatformHealthSources_DynamicHeartRateAccuracy,
] {
  let value = m_platform_health_sources_dynamic_heart_rate_accuracy__dynamic_data_value_of.invoke_static_obj_i32(
    val,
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
let m_platform_health_sources_dynamic_heart_rate_accuracy__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources$DynamicHeartRateAccuracy",
  b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.DynamicHeartRateAccuracy#getFingerprint()>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::fingerprint(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
) -> Fingerprint? {
  let value = m_platform_health_sources_dynamic_heart_rate_accuracy__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_platform_health_sources_dynamic_heart_rate_accuracy__to_dynamic_int32proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources$DynamicHeartRateAccuracy",
  b"toDynamicInt32Proto", b"()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInt32;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.DynamicHeartRateAccuracy#toDynamicInt32Proto()>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::to_dynamic_int32proto(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInt32 {
  let value = m_platform_health_sources_dynamic_heart_rate_accuracy__to_dynamic_int32proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInt32::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInt32::from_jobject(
        obj,
      )
  }
}

///|
let m_platform_health_sources_dynamic_heart_rate_accuracy__to_dynamic_int32proto_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/PlatformHealthSources$DynamicHeartRateAccuracy",
  b"toDynamicInt32Proto", b"(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInt32;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/PlatformHealthSources.DynamicHeartRateAccuracy#toDynamicInt32Proto(boolean)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::to_dynamic_int32proto_bool(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  with_fingerprint : Bool,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInt32 {
  let args = m_platform_health_sources_dynamic_heart_rate_accuracy__to_dynamic_int32proto_bool.borrow_args(
    1,
  )
  args.set_bool(0, with_fingerprint)
  let value = m_platform_health_sources_dynamic_heart_rate_accuracy__to_dynamic_int32proto_bool.invoke_obj(
    self.0,
    args,
  )
  m_platform_health_sources_dynamic_heart_rate_accuracy__to_dynamic_int32proto_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInt32::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInt32::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PlatformHealthSources_DynamicHeartRateAccuracy::cast(
  obj : T,
) -> PlatformHealthSources_DynamicHeartRateAccuracy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Serializes the `DynamicInt32` into a new byte array that can later be used with `#fromByteArray(byte[])`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#toDynamicInt32ByteArray()>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::to_dynamic_int32byte_array(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
) -> @JniRuntime.JByteArray {
  self.as_dynamic_builders_dynamic_int32().to_dynamic_int32byte_array()
}

///|
/// Serializes the `DynamicInt32` into the provided byte array, returning the amount of bytes written, that can later be used with `DynamicInt32.fromByteArray(byteArray,` 0, bytesWritten)}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#toDynamicInt32ByteArray(byte[])>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::to_dynamic_int32byte_array_array_byte(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  byte_array : @JniRuntime.JByteArray,
) -> Int32 {
  self
  .as_dynamic_builders_dynamic_int32()
  .to_dynamic_int32byte_array_array_byte(byte_array)
}

///|
/// Serializes the `DynamicInt32` into the provided byte array, returning the amount of bytes written, limited by the provided offset and length, that can later be used with `DynamicInt32.fromByteArray(byteArray, offset, byt`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#toDynamicInt32ByteArray(byte[],%20int,%20int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::to_dynamic_int32byte_array_array_byte_int_int(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Int32 {
  self
  .as_dynamic_builders_dynamic_int32()
  .to_dynamic_int32byte_array_array_byte_int_int(byte_array, offset, length)
}

///|
/// Returns a `DynamicInt32` that is bound to the value of this `DynamicInt32` and every time its value is changing, it animates from its current value to the new value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#animate(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T : IsAnimationParameterBuilders_AnimationSpec] PlatformHealthSources_DynamicHeartRateAccuracy::animate_animation_spec(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  animation_spec : T,
) -> DynamicBuilders_DynamicInt32 {
  self
  .as_dynamic_builders_dynamic_int32()
  .animate_animation_spec(animation_spec)
}

///|
/// Returns a `DynamicInt32` that is bound to the value of this `DynamicInt32` and every time its value is changing, it animates from its current value to the new value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#animate()>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::animate(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
) -> DynamicBuilders_DynamicInt32 {
  self.as_dynamic_builders_dynamic_int32().animate()
}

///|
/// Convert the value represented by this `DynamicInt32` into a `DynamicFloat`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#asFloat()>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::as_float(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
) -> DynamicBuilders_DynamicFloat {
  self.as_dynamic_builders_dynamic_int32().as_float()
}

///|
/// Creates a `DynamicInt32` containing the result of adding another DynamicInt32} to this `DynamicInt32`; As an example, the following is equal to `DynamicInt32.constant(13)` DynamicInt32.constant(7).plus(DynamicInt32.constant(6)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#plus(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] PlatformHealthSources_DynamicHeartRateAccuracy::plus_dynamic_int32(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicInt32 {
  self.as_dynamic_builders_dynamic_int32().plus_dynamic_int32(other)
}

///|
/// Creates a `DynamicFloat` containing the result of adding a `DynamicFloat` to this `DynamicInt32`; As an example, the following is equal to DynamicFloat.constant(13.5f)} DynamicInt32.constant(7).plus(DynamicFloat.constant(6.5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#plus(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] PlatformHealthSources_DynamicHeartRateAccuracy::plus(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  self.as_dynamic_builders_dynamic_int32().plus(other)
}

///|
/// Creates a `DynamicInt32` containing the result of adding an integer to this DynamicInt32}; As an example, the following is equal to `DynamicInt32.constant(13)` DynamicInt32.constant(7).plus(6); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#plus(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::plus_int(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Int32,
) -> DynamicBuilders_DynamicInt32 {
  self.as_dynamic_builders_dynamic_int32().plus_int(other)
}

///|
/// Creates a `DynamicFloat` containing the result of adding a float to this DynamicInt32}; As an example, the following is equal to DynamicFloat.constant(13.5f)} DynamicInt32.constant(7).plus(6.5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#plus(float)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::plus_float(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  self.as_dynamic_builders_dynamic_int32().plus_float(other)
}

///|
/// Creates a `DynamicInt32` containing the result of subtracting another DynamicInt32} from this `DynamicInt32`; As an example, the following is equal to `DynamicInt32.constant(2)` DynamicInt32.constant(7).minus(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#minus(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] PlatformHealthSources_DynamicHeartRateAccuracy::minus_dynamic_int32(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicInt32 {
  self.as_dynamic_builders_dynamic_int32().minus_dynamic_int32(other)
}

///|
/// Creates a `DynamicFloat` containing the result of subtracting a DynamicFloat} from this `DynamicInt32`; As an example, the following is equal to `DynamicFloat.constant(1.5f)` DynamicInt32.constant(7).minus(DynamicFloat.constant(5.5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#minus(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] PlatformHealthSources_DynamicHeartRateAccuracy::minus(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  self.as_dynamic_builders_dynamic_int32().minus(other)
}

///|
/// Creates a `DynamicInt32` containing the result of subtracting an integer from this `DynamicInt32`; As an example, the following is equal to DynamicInt32.constant(2)} DynamicInt32.constant(7).minus(5); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#minus(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::minus_int(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Int32,
) -> DynamicBuilders_DynamicInt32 {
  self.as_dynamic_builders_dynamic_int32().minus_int(other)
}

///|
/// Creates a `DynamicFloat` containing the result of subtracting a float from this `DynamicInt32`; As an example, the following is equal to DynamicFloat.constant(1.5f)} DynamicInt32.constant(7).minus(5.5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#minus(float)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::minus_float(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  self.as_dynamic_builders_dynamic_int32().minus_float(other)
}

///|
/// Creates a `DynamicInt32` containing the result of multiplying this DynamicInt32} by another `DynamicInt32`; As an example, the following is equal to `DynamicInt32.constant(35)` DynamicInt32.constant(7).times(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#times(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] PlatformHealthSources_DynamicHeartRateAccuracy::times_dynamic_int32(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicInt32 {
  self.as_dynamic_builders_dynamic_int32().times_dynamic_int32(other)
}

///|
/// Creates a `DynamicFloat` containing the result of multiplying this DynamicInt32} by a `DynamicFloat`; As an example, the following is equal to DynamicFloat.constant(38.5f)} DynamicInt32.constant(7).times(DynamicFloat.constant(5.5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#times(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] PlatformHealthSources_DynamicHeartRateAccuracy::times(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  self.as_dynamic_builders_dynamic_int32().times(other)
}

///|
/// Creates a `DynamicInt32` containing the result of multiplying this DynamicInt32} by an integer; As an example, the following is equal to DynamicInt32.constant(35)} DynamicInt32.constant(7).times(5); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#times(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::times_int(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Int32,
) -> DynamicBuilders_DynamicInt32 {
  self.as_dynamic_builders_dynamic_int32().times_int(other)
}

///|
/// Creates a `DynamicFloat` containing the result of multiplying this DynamicInt32} by a float; As an example, the following is equal to DynamicFloat.constant(38.5f)} DynamicInt32.constant(7).times(5.5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#times(float)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::times_float(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  self.as_dynamic_builders_dynamic_int32().times_float(other)
}

///|
/// Creates a `DynamicInt32` containing the result of dividing this DynamicInt32} by another `DynamicInt32`; As an example, the following is equal to `DynamicInt32.constant(1)` DynamicInt32.constant(7).div(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#div(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] PlatformHealthSources_DynamicHeartRateAccuracy::div_dynamic_int32(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicInt32 {
  self.as_dynamic_builders_dynamic_int32().div_dynamic_int32(other)
}

///|
/// Creates a `DynamicFloat` containing the result of dividing this DynamicInt32} by a `DynamicFloat`; As an example, the following is equal to DynamicFloat.constant(1.4f)} DynamicInt32.constant(7).div(DynamicFloat.constant(5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#div(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] PlatformHealthSources_DynamicHeartRateAccuracy::div(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  self.as_dynamic_builders_dynamic_int32().div(other)
}

///|
/// Creates a `DynamicInt32` containing the result of dividing this DynamicInt32} by an integer; As an example, the following is equal to DynamicInt32.constant(1)} DynamicInt32.constant(7).div(5); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#div(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::div_int(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Int32,
) -> DynamicBuilders_DynamicInt32 {
  self.as_dynamic_builders_dynamic_int32().div_int(other)
}

///|
/// Creates a `DynamicFloat` containing the result of dividing this DynamicInt32} by a float; As an example, the following is equal to DynamicFloat.constant(1.4f)} DynamicInt32.constant(7).div(5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#div(float)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::div_float(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  self.as_dynamic_builders_dynamic_int32().div_float(other)
}

///|
/// Creates a `DynamicInt32` containing the reminder of dividing this DynamicInt32} by another `DynamicInt32`; As an example, the following is equal to `DynamicInt32.constant(2)` DynamicInt32.constant(7).rem(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#rem(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] PlatformHealthSources_DynamicHeartRateAccuracy::rem_dynamic_int32(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicInt32 {
  self.as_dynamic_builders_dynamic_int32().rem_dynamic_int32(other)
}

///|
/// Creates a `DynamicFloat` containing the reminder of dividing this DynamicInt32} by a `DynamicFloat`; As an example, the following is equal to DynamicFloat.constant(1.5f)} DynamicInt32.constant(7).rem(DynamicInt32.constant(5.5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#rem(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] PlatformHealthSources_DynamicHeartRateAccuracy::rem(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  self.as_dynamic_builders_dynamic_int32().rem(other)
}

///|
/// Creates a `DynamicInt32` containing the reminder of dividing this DynamicInt32} by an integer; As an example, the following is equal to DynamicInt32.constant(2)} DynamicInt32.constant(7).rem(5); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#rem(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::rem_int(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Int32,
) -> DynamicBuilders_DynamicInt32 {
  self.as_dynamic_builders_dynamic_int32().rem_int(other)
}

///|
/// Creates a `DynamicInt32` containing the reminder of dividing this DynamicInt32} by a float; As an example, the following is equal to DynamicFloat.constant(1.5f)} DynamicInt32.constant(7).rem(5.5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#rem(float)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::rem_float(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  self.as_dynamic_builders_dynamic_int32().rem_float(other)
}

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` and `other` are equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#eq(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] PlatformHealthSources_DynamicHeartRateAccuracy::eq(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicBool {
  self.as_dynamic_builders_dynamic_int32().eq(other)
}

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` and `other` are equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#eq(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::eq_int(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Int32,
) -> DynamicBuilders_DynamicBool {
  self.as_dynamic_builders_dynamic_int32().eq_int(other)
}

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` and `other` are not equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#ne(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] PlatformHealthSources_DynamicHeartRateAccuracy::ne(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicBool {
  self.as_dynamic_builders_dynamic_int32().ne(other)
}

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` and `other` are not equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#ne(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::ne_int(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Int32,
) -> DynamicBuilders_DynamicBool {
  self.as_dynamic_builders_dynamic_int32().ne_int(other)
}

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is less than `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#lt(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] PlatformHealthSources_DynamicHeartRateAccuracy::lt(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicBool {
  self.as_dynamic_builders_dynamic_int32().lt(other)
}

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is less than `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#lt(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::lt_int(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Int32,
) -> DynamicBuilders_DynamicBool {
  self.as_dynamic_builders_dynamic_int32().lt_int(other)
}

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is less than or equal to `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#lte(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] PlatformHealthSources_DynamicHeartRateAccuracy::lte(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicBool {
  self.as_dynamic_builders_dynamic_int32().lte(other)
}

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is less than or equal to `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#lte(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::lte_int(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Int32,
) -> DynamicBuilders_DynamicBool {
  self.as_dynamic_builders_dynamic_int32().lte_int(other)
}

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is greater than `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#gt(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] PlatformHealthSources_DynamicHeartRateAccuracy::gt(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicBool {
  self.as_dynamic_builders_dynamic_int32().gt(other)
}

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is greater than `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#gt(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::gt_int(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Int32,
) -> DynamicBuilders_DynamicBool {
  self.as_dynamic_builders_dynamic_int32().gt_int(other)
}

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is greater than or equal to `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#gte(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] PlatformHealthSources_DynamicHeartRateAccuracy::gte(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : T,
) -> DynamicBuilders_DynamicBool {
  self.as_dynamic_builders_dynamic_int32().gte(other)
}

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is greater than or equal to `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#gte(int)>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::gte_int(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  other : Int32,
) -> DynamicBuilders_DynamicBool {
  self.as_dynamic_builders_dynamic_int32().gte_int(other)
}

///|
/// Returns a `DynamicString` that contains the formatted value of this DynamicInt32} (with default formatting parameters).
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#format()>
pub fn PlatformHealthSources_DynamicHeartRateAccuracy::format(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
) -> DynamicBuilders_DynamicString {
  self.as_dynamic_builders_dynamic_int32().format()
}

///|
/// Returns a `DynamicString` that contains the formatted value of this DynamicInt32}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#format(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32.IntFormatter)>
pub fn[T : IsDynamicBuilders_DynamicInt32_IntFormatter] PlatformHealthSources_DynamicHeartRateAccuracy::format_int_formatter(
  self : PlatformHealthSources_DynamicHeartRateAccuracy,
  formatter : T,
) -> DynamicBuilders_DynamicString {
  self.as_dynamic_builders_dynamic_int32().format_int_formatter(formatter)
}
