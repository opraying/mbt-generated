///|
/// Interface defining a dynamic float type.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicFloat
pub struct DynamicBuilders_DynamicFloat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicFloat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicFloat with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicFloat(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicFloat with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat")
}

///|
pub impl Eq for DynamicBuilders_DynamicFloat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicFloat with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicFloat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicFloat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicFloat with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_DynamicFloat with Hash::{hash_combine, hash}

///|
pub extend DynamicBuilders_DynamicFloat with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicFloat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicFloat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicFloat with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_DynamicFloat {
  fn as_dynamic_builders_dynamic_float(Self) -> DynamicBuilders_DynamicFloat
}

///|
pub impl IsDynamicBuilders_DynamicFloat for DynamicBuilders_DynamicFloat with fn as_dynamic_builders_dynamic_float(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicFloat with IsDynamicBuilders_DynamicFloat::{
  as_dynamic_builders_dynamic_float,
}

///|
pub impl IsDynamicBuilders_DynamicType for DynamicBuilders_DynamicFloat with fn as_dynamic_builders_dynamic_type(
  self,
) {
  DynamicBuilders_DynamicType::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicFloat with IsDynamicBuilders_DynamicType::{
  as_dynamic_builders_dynamic_type,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicFloat with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicFloat with @JavaLang.IsObject::{as_object}

///|
let m_dynamic_builders_dynamic_float__animate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"animate",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", false,
)

///|
/// Returns a `DynamicFloat` that is bound to the value of this `DynamicFloat` and every time its value is changing, it animates from its current value to the new value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#animate()>
pub fn DynamicBuilders_DynamicFloat::animate(
  self : DynamicBuilders_DynamicFloat,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__animate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__animate_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"animate",
  b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Returns a `DynamicFloat` that is bound to the value of this `DynamicFloat` and every time its value is changing, it animates from its current value to the new value.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#animate(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_DynamicFloat::animate_animation_spec(
  self : DynamicBuilders_DynamicFloat,
  animation_spec : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__animate_animation_spec.invoke_obj_obj(
    self.0,
    animation_spec.as_animation_parameter_builders_animation_spec().as_jobject(),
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
let m_dynamic_builders_dynamic_float__animate_dynamic_data_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"animate",
  b"(Landroidx/wear/protolayout/expression/DynamicDataKey;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  true,
)

///|
/// Creates a `DynamicFloat` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;>;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#animate(androidx.wear.protolayout.expression.DynamicDataKey)>
pub fn[T : IsDynamicDataKey] DynamicBuilders_DynamicFloat::animate_dynamic_data_key(
  dynamic_data_key : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__animate_dynamic_data_key.invoke_static_obj_obj(
    dynamic_data_key.as_dynamic_data_key().as_jobject(),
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
let m_dynamic_builders_dynamic_float__animate_dynamic_data_key_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"animate",
  b"(Landroidx/wear/protolayout/expression/DynamicDataKey;Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  true,
)

///|
/// Creates a `DynamicFloat` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;>;Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#animate(androidx.wear.protolayout.expression.DynamicDataKey,%20androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T0 : IsDynamicDataKey, T1 : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_DynamicFloat::animate_dynamic_data_key_animation_spec(
  dynamic_data_key : T0,
  animation_spec : T1,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_float__animate_dynamic_data_key_animation_spec.borrow_args(
    2,
  )
  let held0 = dynamic_data_key.as_dynamic_data_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = animation_spec
    .as_animation_parameter_builders_animation_spec()
    .as_jobject()
  args.set_obj(1, held1)
  let value = m_dynamic_builders_dynamic_float__animate_dynamic_data_key_animation_spec.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_float__animate_dynamic_data_key_animation_spec.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__animate_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"animate",
  b"(FF)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", true,
)

///|
/// Creates a `DynamicFloat` which will animate over the range of floats from start} to `end`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#animate(float,%20float)>
pub fn DynamicBuilders_DynamicFloat::animate_float_float(
  start : Float,
  end : Float,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_float__animate_float_float.borrow_args(
    2,
  )
  args.set_f32(0, start)
  args.set_f32(1, end)
  let value = m_dynamic_builders_dynamic_float__animate_float_float.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_float__animate_float_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__animate_float_float_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"animate",
  b"(FFLandroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  true,
)

///|
/// Creates a `DynamicFloat` which will animate over the range of floats from start} to `end` with the given animation parameters.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#animate(float,%20float,%20androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_DynamicFloat::animate_float_float_animation_spec(
  start : Float,
  end : Float,
  animation_spec : T,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_float__animate_float_float_animation_spec.borrow_args(
    3,
  )
  args.set_f32(0, start)
  args.set_f32(1, end)
  let held2 = animation_spec
    .as_animation_parameter_builders_animation_spec()
    .as_jobject()
  args.set_obj(2, held2)
  let value = m_dynamic_builders_dynamic_float__animate_float_float_animation_spec.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_float__animate_float_float_animation_spec.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__as_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"asInt",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;", false,
)

///|
/// Returns a `DynamicInt32` which holds the largest integer value that is smaller than or equal to this `DynamicFloat`, i.e.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#asInt()>
pub fn DynamicBuilders_DynamicFloat::as_int(
  self : DynamicBuilders_DynamicFloat,
) -> DynamicBuilders_DynamicInt32 {
  let value = m_dynamic_builders_dynamic_float__as_int.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicInt32::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicInt32::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__constant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"constant",
  b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", true,
)

///|
/// Creates a constant-valued `DynamicFloat`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#constant(float)>
pub fn DynamicBuilders_DynamicFloat::constant(
  constant : Float,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_float__constant.borrow_args(1)
  args.set_f32(0, constant)
  let value = m_dynamic_builders_dynamic_float__constant.invoke_static_obj(args)
  m_dynamic_builders_dynamic_float__constant.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__div : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"div", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of dividing this DynamicFloat} by another `DynamicFloat`; As an example, the following is equal to `DynamicFloat.constant(1.4f)` DynamicFloat.constant(7f).div(DynamicFloat.constant(5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#div(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicFloat::div(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__div.invoke_obj_obj(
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
let m_dynamic_builders_dynamic_float__div_dynamic_int32 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"div", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of dividing this DynamicFloat} by a `DynamicInt32`; As an example, the following is equal to DynamicFloat.constant(1.4f)} DynamicFloat.constant(7f).div(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#div(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicFloat::div_dynamic_int32(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__div_dynamic_int32.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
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
let m_dynamic_builders_dynamic_float__div_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"div", b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of dividing this DynamicFloat} by a float; As an example, the following is equal to DynamicFloat.constant(1.4f)} DynamicFloat.constant(7f).div(5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#div(float)>
pub fn DynamicBuilders_DynamicFloat::div_float(
  self : DynamicBuilders_DynamicFloat,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_float__div_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_float__div_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__div_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__eq : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"eq", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicFloat` and `other` are equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#eq(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicFloat::eq(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_float__eq.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_float().as_jobject(),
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
let m_dynamic_builders_dynamic_float__eq_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"eq", b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicFloat` and `other` are equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#eq(float)>
pub fn DynamicBuilders_DynamicFloat::eq_float(
  self : DynamicBuilders_DynamicFloat,
  other : Float,
) -> DynamicBuilders_DynamicBool {
  let args = m_dynamic_builders_dynamic_float__eq_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_float__eq_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__eq_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#getFingerprint()>
pub fn DynamicBuilders_DynamicFloat::fingerprint(
  self : DynamicBuilders_DynamicFloat,
) -> Fingerprint? {
  let value = m_dynamic_builders_dynamic_float__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_dynamic_builders_dynamic_float__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"format",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;", false,
)

///|
/// Returns a `DynamicString` that contains the formatted value of this DynamicFloat} (with default formatting parameters).
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#format()>
pub fn DynamicBuilders_DynamicFloat::format(
  self : DynamicBuilders_DynamicFloat,
) -> DynamicBuilders_DynamicString {
  let value = m_dynamic_builders_dynamic_float__format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicString::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicString::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__format_float_formatter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"format",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat$FloatFormatter;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;",
  false,
)

///|
/// Returns a `DynamicString` that contains the formatted value of this DynamicFloat}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#format(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat.FloatFormatter)>
pub fn[T : IsDynamicBuilders_DynamicFloat_FloatFormatter] DynamicBuilders_DynamicFloat::format_float_formatter(
  self : DynamicBuilders_DynamicFloat,
  formatter : T,
) -> DynamicBuilders_DynamicString {
  let value = m_dynamic_builders_dynamic_float__format_float_formatter.invoke_obj_obj(
    self.0,
    formatter.as_dynamic_builders_dynamic_float_float_formatter().as_jobject(),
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
let m_dynamic_builders_dynamic_float__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"from",
  b"(Landroidx/wear/protolayout/expression/DynamicDataKey;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  true,
)

///|
/// Creates a `DynamicFloat` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;>;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#from(androidx.wear.protolayout.expression.DynamicDataKey)>
pub fn[T : IsDynamicDataKey] DynamicBuilders_DynamicFloat::from(
  dynamic_data_key : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__from.invoke_static_obj_obj(
    dynamic_data_key.as_dynamic_data_key().as_jobject(),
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
let m_dynamic_builders_dynamic_float__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"fromByteArray",
  b"([B)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", true,
)

///|
/// Creates a `DynamicFloat` from a byte array generated by #toDynamicFloatByteArray()}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#fromByteArray(byte[])>
pub fn DynamicBuilders_DynamicFloat::from_byte_array(
  byte_array : @JniRuntime.JByteArray,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__from_byte_array.invoke_static_obj_obj(
    byte_array.as_jobject(),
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
let m_dynamic_builders_dynamic_float__from_byte_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"fromByteArray",
  b"([BII)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", true,
)

///|
/// Creates a `DynamicFloat` from the provided byte array at the provided offset and length, that was generated by one of the `#toDynamicFloatByteArray` overloads.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#fromByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicFloat::from_byte_array_int_int(
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_float__from_byte_array_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_float__from_byte_array_int_int.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_float__from_byte_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__gt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"gt", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicFloat` is greater than `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#gt(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicFloat::gt(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_float__gt.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_float().as_jobject(),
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
let m_dynamic_builders_dynamic_float__gt_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"gt", b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicFloat` is greater than `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#gt(float)>
pub fn DynamicBuilders_DynamicFloat::gt_float(
  self : DynamicBuilders_DynamicFloat,
  other : Float,
) -> DynamicBuilders_DynamicBool {
  let args = m_dynamic_builders_dynamic_float__gt_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_float__gt_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__gt_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__gte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"gte", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicFloat` is greater than or equal to `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#gte(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicFloat::gte(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_float__gte.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_float().as_jobject(),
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
let m_dynamic_builders_dynamic_float__gte_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"gte", b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicFloat` is greater than or equal to `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#gte(float)>
pub fn DynamicBuilders_DynamicFloat::gte_float(
  self : DynamicBuilders_DynamicFloat,
  other : Float,
) -> DynamicBuilders_DynamicBool {
  let args = m_dynamic_builders_dynamic_float__gte_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_float__gte_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__gte_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__lt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"lt", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicFloat` is less than `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#lt(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicFloat::lt(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_float__lt.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_float().as_jobject(),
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
let m_dynamic_builders_dynamic_float__lt_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"lt", b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicFloat` is less than `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#lt(float)>
pub fn DynamicBuilders_DynamicFloat::lt_float(
  self : DynamicBuilders_DynamicFloat,
  other : Float,
) -> DynamicBuilders_DynamicBool {
  let args = m_dynamic_builders_dynamic_float__lt_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_float__lt_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__lt_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__lte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"lte", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicFloat` is less than or equal to `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#lte(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicFloat::lte(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_float__lte.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_float().as_jobject(),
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
let m_dynamic_builders_dynamic_float__lte_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"lte", b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicFloat` is less than or equal to `other`, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#lte(float)>
pub fn DynamicBuilders_DynamicFloat::lte_float(
  self : DynamicBuilders_DynamicFloat,
  other : Float,
) -> DynamicBuilders_DynamicBool {
  let args = m_dynamic_builders_dynamic_float__lte_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_float__lte_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__lte_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__minus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"minus",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of subtracting another DynamicFloat} from this `DynamicFloat`; As an example, the following is equal to `DynamicFloat.constant(2f)` DynamicFloat.constant(7f).minus(DynamicFloat.constant(5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#minus(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicFloat::minus(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__minus.invoke_obj_obj(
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
let m_dynamic_builders_dynamic_float__minus_dynamic_int32 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"minus",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of subtracting a DynamicInt32} from this `DynamicFloat`; As an example, the following is equal to `DynamicFloat.constant(2f)` DynamicFloat.constant(7f).minus(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#minus(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicFloat::minus_dynamic_int32(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__minus_dynamic_int32.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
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
let m_dynamic_builders_dynamic_float__minus_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"minus",
  b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", false,
)

///|
/// Creates a `DynamicFloat` containing the result of subtracting a float from this `DynamicFloat`; As an example, the following is equal to DynamicFloat.constant(2f)} DynamicFloat.constant(7f).minus(5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#minus(float)>
pub fn DynamicBuilders_DynamicFloat::minus_float(
  self : DynamicBuilders_DynamicFloat,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_float__minus_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_float__minus_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__minus_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__ne : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"ne", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicFloat` and `other` are not equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#ne(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicFloat::ne(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_float__ne.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_float().as_jobject(),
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
let m_dynamic_builders_dynamic_float__ne_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"ne", b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicFloat` and `other` are not equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#ne(float)>
pub fn DynamicBuilders_DynamicFloat::ne_float(
  self : DynamicBuilders_DynamicFloat,
  other : Float,
) -> DynamicBuilders_DynamicBool {
  let args = m_dynamic_builders_dynamic_float__ne_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_float__ne_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__ne_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__on_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"onCondition",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/ConditionScopes$ConditionScope;",
  true,
)

///|
/// Bind the value of this `DynamicFloat` to the result of a conditional expression.
/// signature: (Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/ConditionScopes$ConditionScope<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;Ljava/lang/Float;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#onCondition(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : IsDynamicBuilders_DynamicBool] DynamicBuilders_DynamicFloat::on_condition(
  condition : T,
) -> ConditionScopes_ConditionScope[
  DynamicBuilders_DynamicFloat,
  @JavaLang.JFloat,
] {
  let value = m_dynamic_builders_dynamic_float__on_condition.invoke_static_obj_obj(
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
let m_dynamic_builders_dynamic_float__plus : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"plus",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of adding another DynamicFloat} to this `DynamicFloat`; As an example, the following is equal to `DynamicFloat.constant(12f)` DynamicFloat.constant(7f).plus(DynamicFloat.constant(5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#plus(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicFloat::plus(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__plus.invoke_obj_obj(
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
let m_dynamic_builders_dynamic_float__plus_dynamic_int32 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"plus",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of adding a `DynamicInt32` to this `DynamicFloat`; As an example, the following is equal to DynamicFloat.constant(12f)} DynamicFloat.constant(7f).plus(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#plus(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicFloat::plus_dynamic_int32(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__plus_dynamic_int32.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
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
let m_dynamic_builders_dynamic_float__plus_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"plus",
  b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", false,
)

///|
/// Creates a `DynamicFloat` containing the result of adding a float to this DynamicFloat}; As an example, the following is equal to DynamicFloat.constant(12f)} DynamicFloat.constant(7f).plus(5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#plus(float)>
pub fn DynamicBuilders_DynamicFloat::plus_float(
  self : DynamicBuilders_DynamicFloat,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_float__plus_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_float__plus_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__plus_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__rem : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"rem", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the reminder of dividing this DynamicFloat} by another `DynamicFloat`; As an example, the following is equal to `DynamicFloat.constant(1.5f)` DynamicFloat.constant(7f).rem(DynamicFloat.constant(5.5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#rem(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicFloat::rem(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__rem.invoke_obj_obj(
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
let m_dynamic_builders_dynamic_float__rem_dynamic_int32 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"rem", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the reminder of dividing this DynamicFloat} by a `DynamicInt32`; As an example, the following is equal to DynamicFloat.constant(2f)} DynamicFloat.constant(7f).rem(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#rem(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicFloat::rem_dynamic_int32(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__rem_dynamic_int32.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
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
let m_dynamic_builders_dynamic_float__rem_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"rem", b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the reminder of dividing this DynamicFloat} by a float; As an example, the following is equal to DynamicFloat.constant(1.5f)} DynamicFloat.constant(7f).rem(5.5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#rem(float)>
pub fn DynamicBuilders_DynamicFloat::rem_float(
  self : DynamicBuilders_DynamicFloat,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_float__rem_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_float__rem_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__rem_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__times : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"times",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of multiplying this DynamicFloat} by another `DynamicFloat`; As an example, the following is equal to `DynamicFloat.constant(35f)` DynamicFloat.constant(7f).times(DynamicFloat.constant(5f)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#times(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_DynamicFloat::times(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__times.invoke_obj_obj(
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
let m_dynamic_builders_dynamic_float__times_dynamic_int32 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"times",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;",
  false,
)

///|
/// Creates a `DynamicFloat` containing the result of multiplying this DynamicFloat} by a `DynamicInt32`; As an example, the following is equal to DynamicFloat.constant(35f)} DynamicFloat.constant(7f).times(DynamicInt32.constant(5)); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#times(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_DynamicFloat::times_dynamic_int32(
  self : DynamicBuilders_DynamicFloat,
  other : T,
) -> DynamicBuilders_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__times_dynamic_int32.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_int32().as_jobject(),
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
let m_dynamic_builders_dynamic_float__times_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"times",
  b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;", false,
)

///|
/// Creates a `DynamicFloat` containing the result of multiplying this DynamicFloat} by a float; As an example, the following is equal to DynamicFloat.constant(35f)} DynamicFloat.constant(7f).times(5f); The
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#times(float)>
pub fn DynamicBuilders_DynamicFloat::times_float(
  self : DynamicBuilders_DynamicFloat,
  other : Float,
) -> DynamicBuilders_DynamicFloat {
  let args = m_dynamic_builders_dynamic_float__times_float.borrow_args(1)
  args.set_f32(0, other)
  let value = m_dynamic_builders_dynamic_float__times_float.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__times_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicFloat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicFloat::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_float__to_dynamic_float_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"toDynamicFloatByteArray",
  b"()[B", false,
)

///|
/// Serializes the `DynamicFloat` into a new byte array that can later be used with `#fromByteArray(byte[])`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#toDynamicFloatByteArray()>
pub fn DynamicBuilders_DynamicFloat::to_dynamic_float_byte_array(
  self : DynamicBuilders_DynamicFloat,
) -> @JniRuntime.JByteArray {
  let value = m_dynamic_builders_dynamic_float__to_dynamic_float_byte_array.invoke_obj_0(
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
let m_dynamic_builders_dynamic_float__to_dynamic_float_byte_array_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"toDynamicFloatByteArray",
  b"([B)I", false,
)

///|
/// Serializes the `DynamicFloat` into the provided byte array, returning the amount of bytes written, that can later be used with `DynamicFloat.fromByteArray(byteArray,` 0, bytesWritten)}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#toDynamicFloatByteArray(byte[])>
pub fn DynamicBuilders_DynamicFloat::to_dynamic_float_byte_array_array_byte(
  self : DynamicBuilders_DynamicFloat,
  byte_array : @JniRuntime.JByteArray,
) -> Int32 {
  let value = m_dynamic_builders_dynamic_float__to_dynamic_float_byte_array_array_byte.invoke_i32_obj(
    self.0,
    byte_array.as_jobject(),
  )
  value
}

///|
let m_dynamic_builders_dynamic_float__to_dynamic_float_byte_array_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"toDynamicFloatByteArray",
  b"([BII)I", false,
)

///|
/// Serializes the `DynamicFloat` into the provided byte array, returning the amount of bytes written, limited by the provided offset and length, that can later be used with `DynamicFloat.fromByteArray(byteArray, offset, byt`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#toDynamicFloatByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicFloat::to_dynamic_float_byte_array_array_byte_int_int(
  self : DynamicBuilders_DynamicFloat,
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Int32 {
  let args = m_dynamic_builders_dynamic_float__to_dynamic_float_byte_array_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_float__to_dynamic_float_byte_array_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__to_dynamic_float_byte_array_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_dynamic_builders_dynamic_float__to_dynamic_float_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"toDynamicFloatProto",
  b"()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicFloat;", false,
)

///|
/// Get the protocol buffer representation of this object, without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#toDynamicFloatProto()>
pub fn DynamicBuilders_DynamicFloat::to_dynamic_float_proto(
  self : DynamicBuilders_DynamicFloat,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicFloat {
  let value = m_dynamic_builders_dynamic_float__to_dynamic_float_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicFloat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicFloat::from_jobject(
        obj,
      )
  }
}

///|
let m_dynamic_builders_dynamic_float__to_dynamic_float_proto_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat", b"toDynamicFloatProto",
  b"(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicFloat;", false,
)

///|
/// Get the protocol buffer representation of this object, with or without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicFloat#toDynamicFloatProto(boolean)>
pub fn DynamicBuilders_DynamicFloat::to_dynamic_float_proto_bool(
  self : DynamicBuilders_DynamicFloat,
  with_fingerprint : Bool,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicFloat {
  let args = m_dynamic_builders_dynamic_float__to_dynamic_float_proto_bool.borrow_args(
    1,
  )
  args.set_bool(0, with_fingerprint)
  let value = m_dynamic_builders_dynamic_float__to_dynamic_float_proto_bool.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_float__to_dynamic_float_proto_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicFloat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicFloat::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicFloat::cast(
  obj : T,
) -> DynamicBuilders_DynamicFloat? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.DynamicBuilders$DynamicFloat`.
pub fn DynamicBuilders_DynamicFloat::implement(
  to_dynamic_float_proto~ : () -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicFloat raise?,
  to_dynamic_float_proto_bool~ : (Bool) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicFloat raise?,
  fingerprint? : () -> Fingerprint? raise?,
) -> DynamicBuilders_DynamicFloat raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat"],
    (__sig, __args) => {
      if __sig ==
        "toDynamicFloatProto()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicFloat;" {
        Some(to_dynamic_float_proto().as_jobject())
      } else if __sig ==
        "toDynamicFloatProto(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicFloat;" &&
        __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        Some(to_dynamic_float_proto_bool(__a0).as_jobject())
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
  DynamicBuilders_DynamicFloat::from_jobject(__proxy)
}
