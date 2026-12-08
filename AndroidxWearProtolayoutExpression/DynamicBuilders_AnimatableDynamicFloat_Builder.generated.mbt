///|
/// Builder for `AnimatableDynamicFloat`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableDynamicFloat.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$AnimatableDynamicFloat$Builder
pub struct DynamicBuilders_AnimatableDynamicFloat_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableDynamicFloat_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableDynamicFloat_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_AnimatableDynamicFloat_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableDynamicFloat_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableDynamicFloat$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_AnimatableDynamicFloat_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_AnimatableDynamicFloat_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_AnimatableDynamicFloat_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_AnimatableDynamicFloat_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_AnimatableDynamicFloat_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_AnimatableDynamicFloat_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_AnimatableDynamicFloat_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_AnimatableDynamicFloat_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_AnimatableDynamicFloat_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_AnimatableDynamicFloat_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_AnimatableDynamicFloat_Builder {
  fn as_dynamic_builders_animatable_dynamic_float_builder(Self) -> DynamicBuilders_AnimatableDynamicFloat_Builder
}

///|
pub impl IsDynamicBuilders_AnimatableDynamicFloat_Builder for DynamicBuilders_AnimatableDynamicFloat_Builder with fn as_dynamic_builders_animatable_dynamic_float_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_AnimatableDynamicFloat_Builder with IsDynamicBuilders_AnimatableDynamicFloat_Builder::{
  as_dynamic_builders_animatable_dynamic_float_builder,
}

///|
pub impl IsDynamicBuilders_DynamicFloat_Builder for DynamicBuilders_AnimatableDynamicFloat_Builder with fn as_dynamic_builders_dynamic_float_builder(
  self,
) {
  DynamicBuilders_DynamicFloat_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_AnimatableDynamicFloat_Builder with IsDynamicBuilders_DynamicFloat_Builder::{
  as_dynamic_builders_dynamic_float_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_AnimatableDynamicFloat_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_AnimatableDynamicFloat_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_animatable_dynamic_float_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableDynamicFloat$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableDynamicFloat.Builder#Builder()>
pub fn DynamicBuilders_AnimatableDynamicFloat_Builder::new() -> DynamicBuilders_AnimatableDynamicFloat_Builder {
  let made = m_dynamic_builders_animatable_dynamic_float_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      DynamicBuilders_AnimatableDynamicFloat_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableDynamicFloat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_animatable_dynamic_float_builder__set_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableDynamicFloat$Builder",
  b"setAnimationSpec", b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableDynamicFloat$Builder;",
  false,
)

///|
/// Sets the animation parameters for duration, delay, etc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableDynamicFloat.Builder#setAnimationSpec(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_AnimatableDynamicFloat_Builder::set_animation_spec(
  self : DynamicBuilders_AnimatableDynamicFloat_Builder,
  animation_spec : T,
) -> DynamicBuilders_AnimatableDynamicFloat_Builder {
  let value = m_dynamic_builders_animatable_dynamic_float_builder__set_animation_spec.invoke_obj_obj(
    self.0,
    animation_spec.as_animation_parameter_builders_animation_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableDynamicFloat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_AnimatableDynamicFloat_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_animatable_dynamic_float_builder__set_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableDynamicFloat$Builder",
  b"setInput", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicFloat;)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableDynamicFloat$Builder;",
  false,
)

///|
/// Sets the value to watch, and animate when it changes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableDynamicFloat.Builder#setInput(androidx.wear.protolayout.expression.DynamicBuilders.DynamicFloat)>
pub fn[T : IsDynamicBuilders_DynamicFloat] DynamicBuilders_AnimatableDynamicFloat_Builder::set_input(
  self : DynamicBuilders_AnimatableDynamicFloat_Builder,
  input : T,
) -> DynamicBuilders_AnimatableDynamicFloat_Builder {
  let value = m_dynamic_builders_animatable_dynamic_float_builder__set_input.invoke_obj_obj(
    self.0,
    input.as_dynamic_builders_dynamic_float().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableDynamicFloat_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_AnimatableDynamicFloat_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_AnimatableDynamicFloat_Builder::cast(
  obj : T,
) -> DynamicBuilders_AnimatableDynamicFloat_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
