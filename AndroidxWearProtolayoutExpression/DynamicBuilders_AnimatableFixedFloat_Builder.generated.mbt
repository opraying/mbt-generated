///|
/// Builder for `AnimatableFixedFloat`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedFloat.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$AnimatableFixedFloat$Builder
pub struct DynamicBuilders_AnimatableFixedFloat_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableFixedFloat_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableFixedFloat_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_AnimatableFixedFloat_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableFixedFloat_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedFloat$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_AnimatableFixedFloat_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_AnimatableFixedFloat_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_AnimatableFixedFloat_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_AnimatableFixedFloat_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_AnimatableFixedFloat_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_AnimatableFixedFloat_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_AnimatableFixedFloat_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_AnimatableFixedFloat_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_AnimatableFixedFloat_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_AnimatableFixedFloat_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_AnimatableFixedFloat_Builder {
  fn as_dynamic_builders_animatable_fixed_float_builder(Self) -> DynamicBuilders_AnimatableFixedFloat_Builder
}

///|
pub impl IsDynamicBuilders_AnimatableFixedFloat_Builder for DynamicBuilders_AnimatableFixedFloat_Builder with fn as_dynamic_builders_animatable_fixed_float_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_AnimatableFixedFloat_Builder with IsDynamicBuilders_AnimatableFixedFloat_Builder::{
  as_dynamic_builders_animatable_fixed_float_builder,
}

///|
pub impl IsDynamicBuilders_DynamicFloat_Builder for DynamicBuilders_AnimatableFixedFloat_Builder with fn as_dynamic_builders_dynamic_float_builder(
  self,
) {
  DynamicBuilders_DynamicFloat_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_AnimatableFixedFloat_Builder with IsDynamicBuilders_DynamicFloat_Builder::{
  as_dynamic_builders_dynamic_float_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_AnimatableFixedFloat_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_AnimatableFixedFloat_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_animatable_fixed_float_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedFloat$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedFloat.Builder#Builder()>
pub fn DynamicBuilders_AnimatableFixedFloat_Builder::new() -> DynamicBuilders_AnimatableFixedFloat_Builder {
  let made = m_dynamic_builders_animatable_fixed_float_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_AnimatableFixedFloat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableFixedFloat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_animatable_fixed_float_builder__set_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedFloat$Builder",
  b"setAnimationSpec", b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedFloat$Builder;",
  false,
)

///|
/// Sets the animation parameters for duration, delay, etc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedFloat.Builder#setAnimationSpec(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_AnimatableFixedFloat_Builder::set_animation_spec(
  self : DynamicBuilders_AnimatableFixedFloat_Builder,
  animation_spec : T,
) -> DynamicBuilders_AnimatableFixedFloat_Builder {
  let value = m_dynamic_builders_animatable_fixed_float_builder__set_animation_spec.invoke_obj_obj(
    self.0,
    animation_spec.as_animation_parameter_builders_animation_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableFixedFloat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_AnimatableFixedFloat_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_animatable_fixed_float_builder__set_from_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedFloat$Builder",
  b"setFromValue", b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedFloat$Builder;",
  false,
)

///|
/// Sets the number to start animating from.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedFloat.Builder#setFromValue(float)>
pub fn DynamicBuilders_AnimatableFixedFloat_Builder::set_from_value(
  self : DynamicBuilders_AnimatableFixedFloat_Builder,
  from_value : Float,
) -> DynamicBuilders_AnimatableFixedFloat_Builder {
  let args = m_dynamic_builders_animatable_fixed_float_builder__set_from_value.borrow_args(
    1,
  )
  args.set_f32(0, from_value)
  let value = m_dynamic_builders_animatable_fixed_float_builder__set_from_value.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_animatable_fixed_float_builder__set_from_value.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableFixedFloat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_AnimatableFixedFloat_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_animatable_fixed_float_builder__set_to_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedFloat$Builder",
  b"setToValue", b"(F)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedFloat$Builder;",
  false,
)

///|
/// Sets the number to animate to.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedFloat.Builder#setToValue(float)>
pub fn DynamicBuilders_AnimatableFixedFloat_Builder::set_to_value(
  self : DynamicBuilders_AnimatableFixedFloat_Builder,
  to_value : Float,
) -> DynamicBuilders_AnimatableFixedFloat_Builder {
  let args = m_dynamic_builders_animatable_fixed_float_builder__set_to_value.borrow_args(
    1,
  )
  args.set_f32(0, to_value)
  let value = m_dynamic_builders_animatable_fixed_float_builder__set_to_value.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_animatable_fixed_float_builder__set_to_value.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableFixedFloat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_AnimatableFixedFloat_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_AnimatableFixedFloat_Builder::cast(
  obj : T,
) -> DynamicBuilders_AnimatableFixedFloat_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
