///|
/// Interface defining a dynamic int32 type.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicInt32
pub struct DynamicBuilders_DynamicInt32(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInt32 with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInt32 with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicInt32(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicInt32 with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32")
}

///|
pub impl Eq for DynamicBuilders_DynamicInt32 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicInt32 with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicInt32 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicInt32 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicInt32 with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_DynamicInt32 with Hash::{hash_combine, hash}

///|
pub extend DynamicBuilders_DynamicInt32 with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicInt32 with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicInt32",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicInt32 with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_DynamicInt32 {
  fn as_dynamic_builders_dynamic_int32(Self) -> DynamicBuilders_DynamicInt32
}

///|
pub impl IsDynamicBuilders_DynamicInt32 for DynamicBuilders_DynamicInt32 with fn as_dynamic_builders_dynamic_int32(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicInt32 with IsDynamicBuilders_DynamicInt32::{
  as_dynamic_builders_dynamic_int32,
}

///|
pub impl IsDynamicBuilders_DynamicType for DynamicBuilders_DynamicInt32 with fn as_dynamic_builders_dynamic_type(
  self,
) {
  DynamicBuilders_DynamicType::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicInt32 with IsDynamicBuilders_DynamicType::{
  as_dynamic_builders_dynamic_type,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicInt32 with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicInt32 with @JavaLang.IsObject::{as_object}

///|
let m_dynamic_builders_dynamic_int32__animate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"animate",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Returns a `DynamicInt32` that is bound to the value of this `DynamicInt32` and every time its value is changing, it animates from its current value to the new value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#animate()>
pub fn DynamicBuilders_DynamicInt32::animate(
  self : DynamicBuilders_DynamicInt32,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__animate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__animate_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"animate",
  b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Returns a `DynamicInt32` that is bound to the value of this `DynamicInt32` and every time its value is changing, it animates from its current value to the new value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#animate(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_DynamicInt32::animate_animation_spec(
  self : DynamicBuilders_DynamicInt32,
  animation_spec : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__animate_animation_spec.invoke_obj_obj(
    self.0,
    animation_spec.as_animation_parameter_builders_animation_spec().as_jobject(),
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
let m_dynamic_builders_dynamic_int32__animate_dynamic_data_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"animate",
  b"(Landroidx/wear/protolayout/expression/DynamicDataKey;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  true,
)

///|
/// Creates a `DynamicInt32` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;>;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#animate(androidx.wear.protolayout.expression.DynamicDataKey)>
pub fn[T : IsDynamicDataKey] DynamicBuilders_DynamicInt32::animate_dynamic_data_key(
  dynamic_data_key : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__animate_dynamic_data_key.invoke_static_obj_obj(
    dynamic_data_key.as_dynamic_data_key().as_jobject(),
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
let m_dynamic_builders_dynamic_int32__animate_dynamic_data_key_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"animate",
  b"(Landroidx/wear/protolayout/expression/DynamicDataKey;Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  true,
)

///|
/// Creates a `DynamicInt32` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;>;Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#animate(androidx.wear.protolayout.expression.DynamicDataKey,%20androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T0 : IsDynamicDataKey, T1 : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_DynamicInt32::animate_dynamic_data_key_animation_spec(
  dynamic_data_key : T0,
  animation_spec : T1,
) -> DynamicBuilders_DynamicInt32 {
  let args = m_dynamic_builders_dynamic_int32__animate_dynamic_data_key_animation_spec.borrow_args(
    2,
  )
  let held0 = dynamic_data_key.as_dynamic_data_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = animation_spec
    .as_animation_parameter_builders_animation_spec()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_dynamic_builders_dynamic_int32__animate_dynamic_data_key_animation_spec.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_int32__animate_dynamic_data_key_animation_spec.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__animate_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"animate",
  b"(II)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", true,
)

///|
/// Creates a `DynamicInt32` which will animate from `start` to `end`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#animate(int,%20int)>
pub fn DynamicBuilders_DynamicInt32::animate_int_int(
  start : Int32,
  end : Int32,
) -> DynamicBuilders_DynamicInt32 {
  let args = m_dynamic_builders_dynamic_int32__animate_int_int.borrow_args(2)
  args.set_i32(0, start)
  args.set_i32(1, end)
  let value = m_dynamic_builders_dynamic_int32__animate_int_int.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_int32__animate_int_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__animate_int_int_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"animate",
  b"(IILandroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  true,
)

///|
/// Creates a `DynamicInt32` which will animate from `start` to `end` with the given animation parameters.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#animate(int,%20int,%20androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_DynamicInt32::animate_int_int_animation_spec(
  start : Int32,
  end : Int32,
  animation_spec : T,
) -> DynamicBuilders_DynamicInt32 {
  let args = m_dynamic_builders_dynamic_int32__animate_int_int_animation_spec.borrow_args(
    3,
  )
  args.set_i32(0, start)
  args.set_i32(1, end)
  let held2 = animation_spec
    .as_animation_parameter_builders_animation_spec()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_dynamic_builders_dynamic_int32__animate_int_int_animation_spec.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_int32__animate_int_int_animation_spec.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__as_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"asFloat",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", false,
)

///|
/// Convert the value represented by this `DynamicInt32` into a `DynamicFloat`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#asFloat()>
pub fn DynamicBuilders_DynamicInt32::as_float(
  self : DynamicBuilders_DynamicInt32,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_int32__as_float.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__constant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"constant",
  b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", true,
)

///|
/// Creates a constant-valued `DynamicInt32`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#constant(int)>
pub fn DynamicBuilders_DynamicInt32::constant(
  constant : Int32,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__constant.invoke_static_obj_i32(
    constant,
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
let m_dynamic_builders_dynamic_int32__div : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"div", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of dividing this DynamicInt32} by a `DynamicFloat`; As an example, the following is equal to DynamicFloat.constant(1.4f)} DynamicInt32.constant(7).div(DynamicFloat.constant(5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#div(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicInt32::div(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_int32__div.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__div_dynamic_int32 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"div", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Creates a `DynamicInt32` containing the result of dividing this DynamicInt32} by another `DynamicInt32`; As an example, the following is equal to `DynamicInt32.constant(1)` DynamicInt32.constant(7).div(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#div(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicInt32::div_dynamic_int32(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__div_dynamic_int32.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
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
let m_dynamic_builders_dynamic_int32__div_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"div", b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of dividing this DynamicInt32} by a float; As an example, the following is equal to DynamicFloat.constant(1.4f)} DynamicInt32.constant(7).div(5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#div(float)>
pub fn DynamicBuilders_DynamicInt32::div_float(
  self : DynamicBuilders_DynamicInt32,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_int32__div_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_int32__div_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_int32__div_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__div_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"div", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Creates a `DynamicInt32` containing the result of dividing this DynamicInt32} by an integer; As an example, the following is equal to DynamicInt32.constant(1)} DynamicInt32.constant(7).div(5); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#div(int)>
pub fn DynamicBuilders_DynamicInt32::div_int(
  self : DynamicBuilders_DynamicInt32,
  other : Int32,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__div_int.invoke_obj_i32(
    self.0,
    other,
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
let m_dynamic_builders_dynamic_int32__eq : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"eq", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` and `other` are equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#eq(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicInt32::eq(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_int32__eq.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__eq_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"eq", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` and `other` are equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#eq(int)>
pub fn DynamicBuilders_DynamicInt32::eq_int(
  self : DynamicBuilders_DynamicInt32,
  other : Int32,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_int32__eq_int.invoke_obj_i32(
    self.0,
    other,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#getFingerprint()>
pub fn DynamicBuilders_DynamicInt32::fingerprint(
  self : DynamicBuilders_DynamicInt32,
) -> Fingerprint? {
  let value = m_dynamic_builders_dynamic_int32__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_dynamic_builders_dynamic_int32__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"format",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;", false,
)

///|
/// Returns a `DynamicString` that contains the formatted value of this DynamicInt32} (with default formatting parameters).
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#format()>
pub fn DynamicBuilders_DynamicInt32::format(
  self : DynamicBuilders_DynamicInt32,
) -> DynamicBuilders_DynamicString {
  let value = m_dynamic_builders_dynamic_int32__format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicString::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicString::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__format_int_formatter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"format",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32$IntFormatter;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;",
  false,
)

///|
/// Returns a `DynamicString` that contains the formatted value of this DynamicInt32}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#format(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32.IntFormatter)>
pub fn[T : IsDynamicBuilders_DynamicInt32_IntFormatter] DynamicBuilders_DynamicInt32::format_int_formatter(
  self : DynamicBuilders_DynamicInt32,
  formatter : T,
) -> DynamicBuilders_DynamicString {
  let value = m_dynamic_builders_dynamic_int32__format_int_formatter.invoke_obj_obj(
    self.0,
    formatter.as_dynamic_builders_dynamic_int32_int_formatter().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicString::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicString::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"from",
  b"(Landroidx/wear/protolayout/expression/DynamicDataKey;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  true,
)

///|
/// Creates a `DynamicInt32` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;>;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#from(androidx.wear.protolayout.expression.DynamicDataKey)>
pub fn[T : IsDynamicDataKey] DynamicBuilders_DynamicInt32::from(
  dynamic_data_key : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__from.invoke_static_obj_obj(
    dynamic_data_key.as_dynamic_data_key().as_jobject(),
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
let m_dynamic_builders_dynamic_int32__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"fromByteArray",
  b"([B)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", true,
)

///|
/// Creates a `DynamicInt32` from a byte array generated by #toDynamicInt32ByteArray()}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#fromByteArray(byte[])>
pub fn DynamicBuilders_DynamicInt32::from_byte_array(
  byte_array : @JniRuntime.JByteArray,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__from_byte_array.invoke_static_obj_obj(
    byte_array.as_jobject(),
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
let m_dynamic_builders_dynamic_int32__from_byte_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"fromByteArray",
  b"([BII)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", true,
)

///|
/// Creates a `DynamicInt32` from the provided byte array at the provided offset and length, that was generated by one of the `#toDynamicInt32ByteArray` overloads.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#fromByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicInt32::from_byte_array_int_int(
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> DynamicBuilders_DynamicInt32 {
  let args = m_dynamic_builders_dynamic_int32__from_byte_array_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_int32__from_byte_array_int_int.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_int32__from_byte_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__gt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"gt", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is greater than `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#gt(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicInt32::gt(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_int32__gt.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__gt_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"gt", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is greater than `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#gt(int)>
pub fn DynamicBuilders_DynamicInt32::gt_int(
  self : DynamicBuilders_DynamicInt32,
  other : Int32,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_int32__gt_int.invoke_obj_i32(
    self.0,
    other,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__gte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"gte", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is greater than or equal to `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#gte(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicInt32::gte(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_int32__gte.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__gte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"gte", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is greater than or equal to `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#gte(int)>
pub fn DynamicBuilders_DynamicInt32::gte_int(
  self : DynamicBuilders_DynamicInt32,
  other : Int32,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_int32__gte_int.invoke_obj_i32(
    self.0,
    other,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__lt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"lt", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is less than `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#lt(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicInt32::lt(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_int32__lt.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__lt_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"lt", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is less than `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#lt(int)>
pub fn DynamicBuilders_DynamicInt32::lt_int(
  self : DynamicBuilders_DynamicInt32,
  other : Int32,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_int32__lt_int.invoke_obj_i32(
    self.0,
    other,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__lte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"lte", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is less than or equal to `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#lte(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicInt32::lte(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_int32__lte.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__lte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"lte", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` is less than or equal to `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#lte(int)>
pub fn DynamicBuilders_DynamicInt32::lte_int(
  self : DynamicBuilders_DynamicInt32,
  other : Int32,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_int32__lte_int.invoke_obj_i32(
    self.0,
    other,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__minus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"minus",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of subtracting a DynamicFloat} from this `DynamicInt32`; As an example, the following is equal to `DynamicFloat.constant(1.5f)` DynamicInt32.constant(7).minus(DynamicFloat.constant(5.5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#minus(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicInt32::minus(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_int32__minus.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__minus_dynamic_int32 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"minus",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Creates a `DynamicInt32` containing the result of subtracting another DynamicInt32} from this `DynamicInt32`; As an example, the following is equal to `DynamicInt32.constant(2)` DynamicInt32.constant(7).minus(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#minus(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicInt32::minus_dynamic_int32(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__minus_dynamic_int32.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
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
let m_dynamic_builders_dynamic_int32__minus_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"minus",
  b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", false,
)

///|
/// Creates a `DynamicFloat` containing the result of subtracting a float from this `DynamicInt32`; As an example, the following is equal to DynamicFloat.constant(1.5f)} DynamicInt32.constant(7).minus(5.5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#minus(float)>
pub fn DynamicBuilders_DynamicInt32::minus_float(
  self : DynamicBuilders_DynamicInt32,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_int32__minus_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_int32__minus_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_int32__minus_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__minus_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"minus",
  b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Creates a `DynamicInt32` containing the result of subtracting an integer from this `DynamicInt32`; As an example, the following is equal to DynamicInt32.constant(2)} DynamicInt32.constant(7).minus(5); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#minus(int)>
pub fn DynamicBuilders_DynamicInt32::minus_int(
  self : DynamicBuilders_DynamicInt32,
  other : Int32,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__minus_int.invoke_obj_i32(
    self.0,
    other,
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
let m_dynamic_builders_dynamic_int32__ne : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"ne", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` and `other` are not equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#ne(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicInt32::ne(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_int32__ne.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__ne_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"ne", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicInt32` and `other` are not equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#ne(int)>
pub fn DynamicBuilders_DynamicInt32::ne_int(
  self : DynamicBuilders_DynamicInt32,
  other : Int32,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_int32__ne_int.invoke_obj_i32(
    self.0,
    other,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__on_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"onCondition",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/ConditionScopes$ConditionScope;",
  true,
)

///|
/// Bind the value of this `DynamicInt32` to the result of a conditional expression.
/// signature: (Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/ConditionScopes$ConditionScope<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#onCondition(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : IsDynamicBuilders_DynamicBool] DynamicBuilders_DynamicInt32::on_condition(
  condition : T,
) -> ConditionScopes_ConditionScope[
  DynamicBuilders_DynamicInt32,
  @JavaLang.Integer,
] {
  let value = m_dynamic_builders_dynamic_int32__on_condition.invoke_static_obj_obj(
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
let m_dynamic_builders_dynamic_int32__plus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"plus",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of adding a `DynamicFloat` to this `DynamicInt32`; As an example, the following is equal to DynamicFloat.constant(13.5f)} DynamicInt32.constant(7).plus(DynamicFloat.constant(6.5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#plus(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicInt32::plus(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_int32__plus.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__plus_dynamic_int32 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"plus",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Creates a `DynamicInt32` containing the result of adding another DynamicInt32} to this `DynamicInt32`; As an example, the following is equal to `DynamicInt32.constant(13)` DynamicInt32.constant(7).plus(DynamicInt32.constant(6)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#plus(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicInt32::plus_dynamic_int32(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__plus_dynamic_int32.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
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
let m_dynamic_builders_dynamic_int32__plus_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"plus",
  b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", false,
)

///|
/// Creates a `DynamicFloat` containing the result of adding a float to this DynamicInt32}; As an example, the following is equal to DynamicFloat.constant(13.5f)} DynamicInt32.constant(7).plus(6.5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#plus(float)>
pub fn DynamicBuilders_DynamicInt32::plus_float(
  self : DynamicBuilders_DynamicInt32,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_int32__plus_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_int32__plus_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_int32__plus_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__plus_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"plus",
  b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Creates a `DynamicInt32` containing the result of adding an integer to this DynamicInt32}; As an example, the following is equal to `DynamicInt32.constant(13)` DynamicInt32.constant(7).plus(6); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#plus(int)>
pub fn DynamicBuilders_DynamicInt32::plus_int(
  self : DynamicBuilders_DynamicInt32,
  other : Int32,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__plus_int.invoke_obj_i32(
    self.0,
    other,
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
let m_dynamic_builders_dynamic_int32__rem : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"rem", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the reminder of dividing this DynamicInt32} by a `DynamicFloat`; As an example, the following is equal to DynamicFloat.constant(1.5f)} DynamicInt32.constant(7).rem(DynamicInt32.constant(5.5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#rem(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicInt32::rem(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_int32__rem.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__rem_dynamic_int32 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"rem", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Creates a `DynamicInt32` containing the reminder of dividing this DynamicInt32} by another `DynamicInt32`; As an example, the following is equal to `DynamicInt32.constant(2)` DynamicInt32.constant(7).rem(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#rem(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicInt32::rem_dynamic_int32(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__rem_dynamic_int32.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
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
let m_dynamic_builders_dynamic_int32__rem_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"rem", b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicInt32` containing the reminder of dividing this DynamicInt32} by a float; As an example, the following is equal to DynamicFloat.constant(1.5f)} DynamicInt32.constant(7).rem(5.5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#rem(float)>
pub fn DynamicBuilders_DynamicInt32::rem_float(
  self : DynamicBuilders_DynamicInt32,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_int32__rem_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_int32__rem_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_int32__rem_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__rem_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"rem", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Creates a `DynamicInt32` containing the reminder of dividing this DynamicInt32} by an integer; As an example, the following is equal to DynamicInt32.constant(2)} DynamicInt32.constant(7).rem(5); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#rem(int)>
pub fn DynamicBuilders_DynamicInt32::rem_int(
  self : DynamicBuilders_DynamicInt32,
  other : Int32,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__rem_int.invoke_obj_i32(
    self.0,
    other,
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
let m_dynamic_builders_dynamic_int32__times : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"times",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of multiplying this DynamicInt32} by a `DynamicFloat`; As an example, the following is equal to DynamicFloat.constant(38.5f)} DynamicInt32.constant(7).times(DynamicFloat.constant(5.5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#times(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicInt32::times(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_int32__times.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__times_dynamic_int32 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"times",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;",
  false,
)

///|
/// Creates a `DynamicInt32` containing the result of multiplying this DynamicInt32} by another `DynamicInt32`; As an example, the following is equal to `DynamicInt32.constant(35)` DynamicInt32.constant(7).times(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#times(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicInt32::times_dynamic_int32(
  self : DynamicBuilders_DynamicInt32,
  other : T,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__times_dynamic_int32.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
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
let m_dynamic_builders_dynamic_int32__times_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"times",
  b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", false,
)

///|
/// Creates a `DynamicFloat` containing the result of multiplying this DynamicInt32} by a float; As an example, the following is equal to DynamicFloat.constant(38.5f)} DynamicInt32.constant(7).times(5.5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#times(float)>
pub fn DynamicBuilders_DynamicInt32::times_float(
  self : DynamicBuilders_DynamicInt32,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_int32__times_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_int32__times_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_int32__times_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_int32__times_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"times",
  b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Creates a `DynamicInt32` containing the result of multiplying this DynamicInt32} by an integer; As an example, the following is equal to DynamicInt32.constant(35)} DynamicInt32.constant(7).times(5); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#times(int)>
pub fn DynamicBuilders_DynamicInt32::times_int(
  self : DynamicBuilders_DynamicInt32,
  other : Int32,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__times_int.invoke_obj_i32(
    self.0,
    other,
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
let m_dynamic_builders_dynamic_int32__to_dynamic_int32byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"toDynamicInt32ByteArray",
  b"()[B", false,
)

///|
/// Serializes the `DynamicInt32` into a new byte array that can later be used with `#fromByteArray(byte[])`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#toDynamicInt32ByteArray()>
pub fn DynamicBuilders_DynamicInt32::to_dynamic_int32byte_array(
  self : DynamicBuilders_DynamicInt32,
) -> @JniRuntime.JByteArray {
  let value = m_dynamic_builders_dynamic_int32__to_dynamic_int32byte_array.invoke_obj_0(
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
let m_dynamic_builders_dynamic_int32__to_dynamic_int32byte_array_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"toDynamicInt32ByteArray",
  b"([B)I", false,
)

///|
/// Serializes the `DynamicInt32` into the provided byte array, returning the amount of bytes written, that can later be used with `DynamicInt32.fromByteArray(byteArray,` 0, bytesWritten)}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#toDynamicInt32ByteArray(byte[])>
pub fn DynamicBuilders_DynamicInt32::to_dynamic_int32byte_array_array_byte(
  self : DynamicBuilders_DynamicInt32,
  byte_array : @JniRuntime.JByteArray,
) -> Int32 {
  let value = m_dynamic_builders_dynamic_int32__to_dynamic_int32byte_array_array_byte.invoke_i32_obj(
    self.0,
    byte_array.as_jobject(),
  )
  value
}

///|
let m_dynamic_builders_dynamic_int32__to_dynamic_int32byte_array_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"toDynamicInt32ByteArray",
  b"([BII)I", false,
)

///|
/// Serializes the `DynamicInt32` into the provided byte array, returning the amount of bytes written, limited by the provided offset and length, that can later be used with `DynamicInt32.fromByteArray(byteArray, offset, byt`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#toDynamicInt32ByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicInt32::to_dynamic_int32byte_array_array_byte_int_int(
  self : DynamicBuilders_DynamicInt32,
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Int32 {
  let args = m_dynamic_builders_dynamic_int32__to_dynamic_int32byte_array_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_int32__to_dynamic_int32byte_array_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_int32__to_dynamic_int32byte_array_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_dynamic_builders_dynamic_int32__to_dynamic_int32proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"toDynamicInt32Proto",
  b"()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInt32;", false,
)

///|
/// Get the protocol buffer representation of this object, without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#toDynamicInt32Proto()>
pub fn DynamicBuilders_DynamicInt32::to_dynamic_int32proto(
  self : DynamicBuilders_DynamicInt32,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_int32__to_dynamic_int32proto.invoke_obj_0(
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
let m_dynamic_builders_dynamic_int32__to_dynamic_int32proto_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32", b"toDynamicInt32Proto",
  b"(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInt32;", false,
)

///|
/// Get the protocol buffer representation of this object, with or without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicInt32#toDynamicInt32Proto(boolean)>
pub fn DynamicBuilders_DynamicInt32::to_dynamic_int32proto_bool(
  self : DynamicBuilders_DynamicInt32,
  with_fingerprint : Bool,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInt32 {
  let args = m_dynamic_builders_dynamic_int32__to_dynamic_int32proto_bool.borrow_args(
    1,
  )
  args.set_bool(0, with_fingerprint)
  let value = m_dynamic_builders_dynamic_int32__to_dynamic_int32proto_bool.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_int32__to_dynamic_int32proto_bool.release_args()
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
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicInt32::cast(
  obj : T,
) -> DynamicBuilders_DynamicInt32? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.DynamicBuilders$DynamicInt32`.
pub fn DynamicBuilders_DynamicInt32::implement(
  to_dynamic_int32proto~ : () -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInt32 raise?,
  to_dynamic_int32proto_bool~ : (Bool) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicInt32 raise?,
  fingerprint? : () -> Fingerprint? raise?,
) -> DynamicBuilders_DynamicInt32 raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32"],
    (__sig, __args) => {
      if __sig ==
        "toDynamicInt32Proto()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInt32;" {
        Some(to_dynamic_int32proto().as_jobject())
      } else if __sig ==
        "toDynamicInt32Proto(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicInt32;" &&
        __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        Some(to_dynamic_int32proto_bool(__a0).as_jobject())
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
  DynamicBuilders_DynamicInt32::from_jobject(__proxy)
}
