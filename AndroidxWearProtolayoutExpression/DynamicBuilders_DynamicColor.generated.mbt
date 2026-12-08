///|
/// Interface defining a dynamic color type.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicColor
pub struct DynamicBuilders_DynamicColor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicColor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicColor with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicColor(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicColor with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor")
}

///|
pub impl Eq for DynamicBuilders_DynamicColor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicColor with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicColor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicColor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicColor with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_DynamicColor with Hash::{hash_combine, hash}

///|
pub extend DynamicBuilders_DynamicColor with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicColor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicColor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicColor with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_DynamicColor {
  fn as_dynamic_builders_dynamic_color(Self) -> DynamicBuilders_DynamicColor
}

///|
pub impl IsDynamicBuilders_DynamicColor for DynamicBuilders_DynamicColor with fn as_dynamic_builders_dynamic_color(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicColor with IsDynamicBuilders_DynamicColor::{
  as_dynamic_builders_dynamic_color,
}

///|
pub impl IsDynamicBuilders_DynamicType for DynamicBuilders_DynamicColor with fn as_dynamic_builders_dynamic_type(
  self,
) {
  DynamicBuilders_DynamicType::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicColor with IsDynamicBuilders_DynamicType::{
  as_dynamic_builders_dynamic_type,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicColor with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicColor with @JavaLang.IsObject::{as_object}

///|
let m_dynamic_builders_dynamic_color__animate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"animate",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;", false,
)

///|
/// Returns a `DynamicColor` that is bound to the value of this `DynamicColor` and every time its value is changing, it animates from its current value to the new value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#animate()>
pub fn DynamicBuilders_DynamicColor::animate(
  self : DynamicBuilders_DynamicColor,
) -> DynamicBuilders_DynamicColor {
  let value = m_dynamic_builders_dynamic_color__animate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicColor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicColor::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_color__animate_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"animate",
  b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;",
  false,
)

///|
/// Returns a `DynamicColor` that is bound to the value of this `DynamicColor` and every time its value is changing, it animates from its current value to the new value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#animate(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_DynamicColor::animate_animation_spec(
  self : DynamicBuilders_DynamicColor,
  animation_spec : T,
) -> DynamicBuilders_DynamicColor {
  let value = m_dynamic_builders_dynamic_color__animate_animation_spec.invoke_obj_obj(
    self.0,
    animation_spec.as_animation_parameter_builders_animation_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicColor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicColor::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_color__animate_dynamic_data_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"animate",
  b"(Landroidx/wear/protolayout/expression/DynamicDataKey;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;",
  true,
)

///|
/// Creates a `DynamicColor` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;>;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#animate(androidx.wear.protolayout.expression.DynamicDataKey)>
pub fn[T : IsDynamicDataKey] DynamicBuilders_DynamicColor::animate_dynamic_data_key(
  dynamic_data_key : T,
) -> DynamicBuilders_DynamicColor {
  let value = m_dynamic_builders_dynamic_color__animate_dynamic_data_key.invoke_static_obj_obj(
    dynamic_data_key.as_dynamic_data_key().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicColor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicColor::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_color__animate_dynamic_data_key_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"animate",
  b"(Landroidx/wear/protolayout/expression/DynamicDataKey;Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;",
  true,
)

///|
/// Creates a `DynamicColor` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;>;Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#animate(androidx.wear.protolayout.expression.DynamicDataKey,%20androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T0 : IsDynamicDataKey, T1 : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_DynamicColor::animate_dynamic_data_key_animation_spec(
  dynamic_data_key : T0,
  animation_spec : T1,
) -> DynamicBuilders_DynamicColor {
  let args = m_dynamic_builders_dynamic_color__animate_dynamic_data_key_animation_spec.borrow_args(
    2,
  )
  let held0 = dynamic_data_key.as_dynamic_data_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = animation_spec
    .as_animation_parameter_builders_animation_spec()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_dynamic_builders_dynamic_color__animate_dynamic_data_key_animation_spec.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_color__animate_dynamic_data_key_animation_spec.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicColor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicColor::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_color__animate_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"animate",
  b"(II)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;", true,
)

///|
/// Creates a `DynamicColor` which will animate over the range of colors from start} to `end`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#animate(int,%20int)>
pub fn DynamicBuilders_DynamicColor::animate_int_int(
  start : Int32,
  end : Int32,
) -> DynamicBuilders_DynamicColor {
  let args = m_dynamic_builders_dynamic_color__animate_int_int.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let value = m_dynamic_builders_dynamic_color__animate_int_int.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_color__animate_int_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicColor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicColor::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_color__animate_int_int_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"animate",
  b"(IILandroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;",
  true,
)

///|
/// Creates a `DynamicColor` which will animate over the range of colors from start} to `end` with the given animation parameters.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#animate(int,%20int,%20androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_DynamicColor::animate_int_int_animation_spec(
  start : Int32,
  end : Int32,
  animation_spec : T,
) -> DynamicBuilders_DynamicColor {
  let args = m_dynamic_builders_dynamic_color__animate_int_int_animation_spec.borrow_args(
    3,
  )
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = animation_spec
    .as_animation_parameter_builders_animation_spec()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_dynamic_builders_dynamic_color__animate_int_int_animation_spec.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_color__animate_int_int_animation_spec.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicColor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicColor::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_color__constant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"constant",
  b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;", true,
)

///|
/// Creates a constant-valued `DynamicColor`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#constant(int)>
pub fn DynamicBuilders_DynamicColor::constant(
  constant : Int32,
) -> DynamicBuilders_DynamicColor {
  let value = m_dynamic_builders_dynamic_color__constant.invoke_static_obj_i32(
    constant,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicColor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicColor::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_color__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#getFingerprint()>
pub fn DynamicBuilders_DynamicColor::fingerprint(
  self : DynamicBuilders_DynamicColor,
) -> Fingerprint? {
  let value = m_dynamic_builders_dynamic_color__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_dynamic_builders_dynamic_color__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"from",
  b"(Landroidx/wear/protolayout/expression/DynamicDataKey;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;",
  true,
)

///|
/// Creates a `DynamicColor` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;>;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#from(androidx.wear.protolayout.expression.DynamicDataKey)>
pub fn[T : IsDynamicDataKey] DynamicBuilders_DynamicColor::from(
  dynamic_data_key : T,
) -> DynamicBuilders_DynamicColor {
  let value = m_dynamic_builders_dynamic_color__from.invoke_static_obj_obj(
    dynamic_data_key.as_dynamic_data_key().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicColor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicColor::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_color__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"fromByteArray",
  b"([B)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;", true,
)

///|
/// Creates a `DynamicColor` from a byte array generated by #toDynamicColorByteArray()}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#fromByteArray(byte[])>
pub fn DynamicBuilders_DynamicColor::from_byte_array(
  byte_array : @JniRuntime.JByteArray,
) -> DynamicBuilders_DynamicColor {
  let value = m_dynamic_builders_dynamic_color__from_byte_array.invoke_static_obj_obj(
    byte_array.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicColor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicColor::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_color__from_byte_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"fromByteArray",
  b"([BII)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;", true,
)

///|
/// Creates a `DynamicColor` from the provided byte array at the provided offset and length, that was generated by one of the `#toDynamicColorByteArray` overloads.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#fromByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicColor::from_byte_array_int_int(
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> DynamicBuilders_DynamicColor {
  let args = m_dynamic_builders_dynamic_color__from_byte_array_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_color__from_byte_array_int_int.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_color__from_byte_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicColor::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicColor::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_color__on_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"onCondition",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/ConditionScopes$ConditionScope;",
  true,
)

///|
/// Bind the value of this `DynamicColor` to the result of a conditional expression.
/// signature: (Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/ConditionScopes$ConditionScope<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicColor;Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#onCondition(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : IsDynamicBuilders_DynamicBool] DynamicBuilders_DynamicColor::on_condition(
  condition : T,
) -> ConditionScopes_ConditionScope[
  DynamicBuilders_DynamicColor,
  @JavaLang.Integer,
] {
  let value = m_dynamic_builders_dynamic_color__on_condition.invoke_static_obj_obj(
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
let m_dynamic_builders_dynamic_color__to_dynamic_color_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"toDynamicColorByteArray",
  b"()[B", false,
)

///|
/// Serializes the `DynamicColor` into a new byte array that can later be used with `#fromByteArray(byte[])`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#toDynamicColorByteArray()>
pub fn DynamicBuilders_DynamicColor::to_dynamic_color_byte_array(
  self : DynamicBuilders_DynamicColor,
) -> @JniRuntime.JByteArray {
  let value = m_dynamic_builders_dynamic_color__to_dynamic_color_byte_array.invoke_obj_0(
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
let m_dynamic_builders_dynamic_color__to_dynamic_color_byte_array_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"toDynamicColorByteArray",
  b"([B)I", false,
)

///|
/// Serializes the `DynamicColor` into the provided byte array, returning the amount of bytes written, that can later be used with `DynamicColor.fromByteArray(byteArray,` 0, bytesWritten)}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#toDynamicColorByteArray(byte[])>
pub fn DynamicBuilders_DynamicColor::to_dynamic_color_byte_array_array_byte(
  self : DynamicBuilders_DynamicColor,
  byte_array : @JniRuntime.JByteArray,
) -> Int32 {
  let value = m_dynamic_builders_dynamic_color__to_dynamic_color_byte_array_array_byte.invoke_i32_obj(
    self.0,
    byte_array.as_jobject(),
  )
  value
}

///|
let m_dynamic_builders_dynamic_color__to_dynamic_color_byte_array_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"toDynamicColorByteArray",
  b"([BII)I", false,
)

///|
/// Serializes the `DynamicColor` into the provided byte array, returning the amount of bytes written, limited by the provided offset and length, that can later be used with `DynamicColor.fromByteArray(byteArray, offset, byt`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#toDynamicColorByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicColor::to_dynamic_color_byte_array_array_byte_int_int(
  self : DynamicBuilders_DynamicColor,
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Int32 {
  let args = m_dynamic_builders_dynamic_color__to_dynamic_color_byte_array_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_color__to_dynamic_color_byte_array_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_color__to_dynamic_color_byte_array_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_dynamic_builders_dynamic_color__to_dynamic_color_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"toDynamicColorProto",
  b"()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicColor;", false,
)

///|
/// Get the protocol buffer representation of this object, without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#toDynamicColorProto()>
pub fn DynamicBuilders_DynamicColor::to_dynamic_color_proto(
  self : DynamicBuilders_DynamicColor,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicColor {
  let value = m_dynamic_builders_dynamic_color__to_dynamic_color_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicColor::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicColor::from_jobject(
        obj,
      )
  }
}

///|
let m_dynamic_builders_dynamic_color__to_dynamic_color_proto_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor", b"toDynamicColorProto",
  b"(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicColor;", false,
)

///|
/// Get the protocol buffer representation of this object, with or without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicColor#toDynamicColorProto(boolean)>
pub fn DynamicBuilders_DynamicColor::to_dynamic_color_proto_bool(
  self : DynamicBuilders_DynamicColor,
  with_fingerprint : Bool,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicColor {
  let args = m_dynamic_builders_dynamic_color__to_dynamic_color_proto_bool.borrow_args(
    1,
  )
  args.set_bool(0, with_fingerprint)
  let value = m_dynamic_builders_dynamic_color__to_dynamic_color_proto_bool.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_color__to_dynamic_color_proto_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicColor::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicColor::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicColor::cast(
  obj : T,
) -> DynamicBuilders_DynamicColor? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.DynamicBuilders$DynamicColor`.
pub fn DynamicBuilders_DynamicColor::implement(
  to_dynamic_color_proto~ : () -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicColor raise?,
  to_dynamic_color_proto_bool~ : (Bool) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicColor raise?,
  fingerprint? : () -> Fingerprint? raise?,
) -> DynamicBuilders_DynamicColor raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicColor"],
    (__sig, __args) => {
      if __sig ==
        "toDynamicColorProto()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicColor;" {
        Some(to_dynamic_color_proto().as_jobject())
      } else if __sig ==
        "toDynamicColorProto(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicColor;" &&
        __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        Some(to_dynamic_color_proto_bool(__a0).as_jobject())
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
  DynamicBuilders_DynamicColor::from_jobject(__proxy)
}
