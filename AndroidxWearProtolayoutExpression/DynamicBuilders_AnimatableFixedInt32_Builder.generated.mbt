///|
/// Builder for `AnimatableFixedInt32`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedInt32.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$AnimatableFixedInt32$Builder
pub struct DynamicBuilders_AnimatableFixedInt32_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableFixedInt32_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableFixedInt32_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_AnimatableFixedInt32_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableFixedInt32_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedInt32$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_AnimatableFixedInt32_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_AnimatableFixedInt32_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_AnimatableFixedInt32_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_AnimatableFixedInt32_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_AnimatableFixedInt32_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_AnimatableFixedInt32_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_AnimatableFixedInt32_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_AnimatableFixedInt32_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_AnimatableFixedInt32_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_AnimatableFixedInt32_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_AnimatableFixedInt32_Builder {
  fn as_dynamic_builders_animatable_fixed_int32_builder(Self) -> DynamicBuilders_AnimatableFixedInt32_Builder
}

///|
pub impl IsDynamicBuilders_AnimatableFixedInt32_Builder for DynamicBuilders_AnimatableFixedInt32_Builder with fn as_dynamic_builders_animatable_fixed_int32_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_AnimatableFixedInt32_Builder with IsDynamicBuilders_AnimatableFixedInt32_Builder::{
  as_dynamic_builders_animatable_fixed_int32_builder,
}

///|
pub impl IsDynamicBuilders_DynamicInt32_Builder for DynamicBuilders_AnimatableFixedInt32_Builder with fn as_dynamic_builders_dynamic_int32_builder(
  self,
) {
  DynamicBuilders_DynamicInt32_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_AnimatableFixedInt32_Builder with IsDynamicBuilders_DynamicInt32_Builder::{
  as_dynamic_builders_dynamic_int32_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_AnimatableFixedInt32_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_AnimatableFixedInt32_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_animatable_fixed_int32_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedInt32$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedInt32.Builder#Builder()>
pub fn DynamicBuilders_AnimatableFixedInt32_Builder::new() -> DynamicBuilders_AnimatableFixedInt32_Builder {
  let made = m_dynamic_builders_animatable_fixed_int32_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_AnimatableFixedInt32_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableFixedInt32_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_animatable_fixed_int32_builder__set_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedInt32$Builder",
  b"setAnimationSpec", b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedInt32$Builder;",
  false,
)

///|
/// Sets the animation parameters for duration, delay, etc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedInt32.Builder#setAnimationSpec(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_AnimatableFixedInt32_Builder::set_animation_spec(
  self : DynamicBuilders_AnimatableFixedInt32_Builder,
  animation_spec : T,
) -> DynamicBuilders_AnimatableFixedInt32_Builder {
  let value = m_dynamic_builders_animatable_fixed_int32_builder__set_animation_spec.invoke_obj_obj(
    self.0,
    animation_spec.as_animation_parameter_builders_animation_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableFixedInt32_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_AnimatableFixedInt32_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_animatable_fixed_int32_builder__set_from_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedInt32$Builder",
  b"setFromValue", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedInt32$Builder;",
  false,
)

///|
/// Sets the value to start animating from.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedInt32.Builder#setFromValue(int)>
pub fn DynamicBuilders_AnimatableFixedInt32_Builder::set_from_value(
  self : DynamicBuilders_AnimatableFixedInt32_Builder,
  from_value : Int32,
) -> DynamicBuilders_AnimatableFixedInt32_Builder {
  let value = m_dynamic_builders_animatable_fixed_int32_builder__set_from_value.invoke_obj_i32(
    self.0,
    from_value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableFixedInt32_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_AnimatableFixedInt32_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_animatable_fixed_int32_builder__set_to_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedInt32$Builder",
  b"setToValue", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedInt32$Builder;",
  false,
)

///|
/// Sets the value to animate to.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedInt32.Builder#setToValue(int)>
pub fn DynamicBuilders_AnimatableFixedInt32_Builder::set_to_value(
  self : DynamicBuilders_AnimatableFixedInt32_Builder,
  to_value : Int32,
) -> DynamicBuilders_AnimatableFixedInt32_Builder {
  let value = m_dynamic_builders_animatable_fixed_int32_builder__set_to_value.invoke_obj_i32(
    self.0,
    to_value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableFixedInt32_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_AnimatableFixedInt32_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_AnimatableFixedInt32_Builder::cast(
  obj : T,
) -> DynamicBuilders_AnimatableFixedInt32_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
