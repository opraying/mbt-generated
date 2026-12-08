///|
/// Builder for `AnimatableDynamicInt32`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableDynamicInt32.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$AnimatableDynamicInt32$Builder
pub struct DynamicBuilders_AnimatableDynamicInt32_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableDynamicInt32_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableDynamicInt32_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_AnimatableDynamicInt32_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableDynamicInt32_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableDynamicInt32$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_AnimatableDynamicInt32_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_AnimatableDynamicInt32_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_AnimatableDynamicInt32_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_AnimatableDynamicInt32_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_AnimatableDynamicInt32_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_AnimatableDynamicInt32_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_AnimatableDynamicInt32_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_AnimatableDynamicInt32_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_AnimatableDynamicInt32_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_AnimatableDynamicInt32_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_AnimatableDynamicInt32_Builder {
  fn as_dynamic_builders_animatable_dynamic_int32_builder(Self) -> DynamicBuilders_AnimatableDynamicInt32_Builder
}

///|
pub impl IsDynamicBuilders_AnimatableDynamicInt32_Builder for DynamicBuilders_AnimatableDynamicInt32_Builder with fn as_dynamic_builders_animatable_dynamic_int32_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_AnimatableDynamicInt32_Builder with IsDynamicBuilders_AnimatableDynamicInt32_Builder::{
  as_dynamic_builders_animatable_dynamic_int32_builder,
}

///|
pub impl IsDynamicBuilders_DynamicInt32_Builder for DynamicBuilders_AnimatableDynamicInt32_Builder with fn as_dynamic_builders_dynamic_int32_builder(
  self,
) {
  DynamicBuilders_DynamicInt32_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_AnimatableDynamicInt32_Builder with IsDynamicBuilders_DynamicInt32_Builder::{
  as_dynamic_builders_dynamic_int32_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_AnimatableDynamicInt32_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_AnimatableDynamicInt32_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_animatable_dynamic_int32_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableDynamicInt32$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableDynamicInt32.Builder#Builder()>
pub fn DynamicBuilders_AnimatableDynamicInt32_Builder::new() -> DynamicBuilders_AnimatableDynamicInt32_Builder {
  let made = m_dynamic_builders_animatable_dynamic_int32_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      DynamicBuilders_AnimatableDynamicInt32_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableDynamicInt32_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_animatable_dynamic_int32_builder__set_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableDynamicInt32$Builder",
  b"setAnimationSpec", b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableDynamicInt32$Builder;",
  false,
)

///|
/// Sets the animation parameters for duration, delay, etc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableDynamicInt32.Builder#setAnimationSpec(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_AnimatableDynamicInt32_Builder::set_animation_spec(
  self : DynamicBuilders_AnimatableDynamicInt32_Builder,
  animation_spec : T,
) -> DynamicBuilders_AnimatableDynamicInt32_Builder {
  let value = m_dynamic_builders_animatable_dynamic_int32_builder__set_animation_spec.invoke_obj_obj(
    self.0,
    animation_spec.as_animation_parameter_builders_animation_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableDynamicInt32_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_AnimatableDynamicInt32_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_animatable_dynamic_int32_builder__set_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableDynamicInt32$Builder",
  b"setInput", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicInt32;)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableDynamicInt32$Builder;",
  false,
)

///|
/// Sets the value to watch, and animate when it changes.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableDynamicInt32.Builder#setInput(androidx.wear.protolayout.expression.DynamicBuilders.DynamicInt32)>
pub fn[T : IsDynamicBuilders_DynamicInt32] DynamicBuilders_AnimatableDynamicInt32_Builder::set_input(
  self : DynamicBuilders_AnimatableDynamicInt32_Builder,
  input : T,
) -> DynamicBuilders_AnimatableDynamicInt32_Builder {
  let value = m_dynamic_builders_animatable_dynamic_int32_builder__set_input.invoke_obj_obj(
    self.0,
    input.as_dynamic_builders_dynamic_int32().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableDynamicInt32_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      DynamicBuilders_AnimatableDynamicInt32_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_AnimatableDynamicInt32_Builder::cast(
  obj : T,
) -> DynamicBuilders_AnimatableDynamicInt32_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
