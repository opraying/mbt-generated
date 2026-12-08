///|
/// Builder for `AnimatableFixedColor`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedColor.Builder>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$AnimatableFixedColor$Builder
pub struct DynamicBuilders_AnimatableFixedColor_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableFixedColor_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableFixedColor_Builder with fn from_jobject(
  obj,
) {
  DynamicBuilders_AnimatableFixedColor_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_AnimatableFixedColor_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedColor$Builder",
  )
}

///|
pub impl Eq for DynamicBuilders_AnimatableFixedColor_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_AnimatableFixedColor_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_AnimatableFixedColor_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_AnimatableFixedColor_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_AnimatableFixedColor_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend DynamicBuilders_AnimatableFixedColor_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend DynamicBuilders_AnimatableFixedColor_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for DynamicBuilders_AnimatableFixedColor_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "DynamicBuilders_AnimatableFixedColor_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_AnimatableFixedColor_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsDynamicBuilders_AnimatableFixedColor_Builder {
  fn as_dynamic_builders_animatable_fixed_color_builder(Self) -> DynamicBuilders_AnimatableFixedColor_Builder
}

///|
pub impl IsDynamicBuilders_AnimatableFixedColor_Builder for DynamicBuilders_AnimatableFixedColor_Builder with fn as_dynamic_builders_animatable_fixed_color_builder(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_AnimatableFixedColor_Builder with IsDynamicBuilders_AnimatableFixedColor_Builder::{
  as_dynamic_builders_animatable_fixed_color_builder,
}

///|
pub impl IsDynamicBuilders_DynamicColor_Builder for DynamicBuilders_AnimatableFixedColor_Builder with fn as_dynamic_builders_dynamic_color_builder(
  self,
) {
  DynamicBuilders_DynamicColor_Builder::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_AnimatableFixedColor_Builder with IsDynamicBuilders_DynamicColor_Builder::{
  as_dynamic_builders_dynamic_color_builder,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_AnimatableFixedColor_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_AnimatableFixedColor_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_dynamic_builders_animatable_fixed_color_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedColor$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedColor.Builder#Builder()>
pub fn DynamicBuilders_AnimatableFixedColor_Builder::new() -> DynamicBuilders_AnimatableFixedColor_Builder {
  let made = m_dynamic_builders_animatable_fixed_color_builder__new.invoke_new_0()
  match made {
    Some(obj) => DynamicBuilders_AnimatableFixedColor_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableFixedColor_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_dynamic_builders_animatable_fixed_color_builder__set_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedColor$Builder",
  b"setAnimationSpec", b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedColor$Builder;",
  false,
)

///|
/// Sets the animation parameters for duration, delay, etc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedColor.Builder#setAnimationSpec(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[T : IsAnimationParameterBuilders_AnimationSpec] DynamicBuilders_AnimatableFixedColor_Builder::set_animation_spec(
  self : DynamicBuilders_AnimatableFixedColor_Builder,
  animation_spec : T,
) -> DynamicBuilders_AnimatableFixedColor_Builder {
  let value = m_dynamic_builders_animatable_fixed_color_builder__set_animation_spec.invoke_obj_obj(
    self.0,
    animation_spec.as_animation_parameter_builders_animation_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableFixedColor_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_AnimatableFixedColor_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_animatable_fixed_color_builder__set_from_argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedColor$Builder",
  b"setFromArgb", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedColor$Builder;",
  false,
)

///|
/// Sets the color value (in ARGB format) to start animating from.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedColor.Builder#setFromArgb(int)>
pub fn DynamicBuilders_AnimatableFixedColor_Builder::set_from_argb(
  self : DynamicBuilders_AnimatableFixedColor_Builder,
  from_argb : Int32,
) -> DynamicBuilders_AnimatableFixedColor_Builder {
  let value = m_dynamic_builders_animatable_fixed_color_builder__set_from_argb.invoke_obj_i32(
    self.0,
    from_argb,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableFixedColor_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_AnimatableFixedColor_Builder::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_animatable_fixed_color_builder__set_to_argb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedColor$Builder",
  b"setToArgb", b"(I)Landroidx/wear/protolayout/expression/DynamicBuilders$AnimatableFixedColor$Builder;",
  false,
)

///|
/// Sets the color value (in ARGB format) to animate to.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.AnimatableFixedColor.Builder#setToArgb(int)>
pub fn DynamicBuilders_AnimatableFixedColor_Builder::set_to_argb(
  self : DynamicBuilders_AnimatableFixedColor_Builder,
  to_argb : Int32,
) -> DynamicBuilders_AnimatableFixedColor_Builder {
  let value = m_dynamic_builders_animatable_fixed_color_builder__set_to_argb.invoke_obj_i32(
    self.0,
    to_argb,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_AnimatableFixedColor_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => DynamicBuilders_AnimatableFixedColor_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_AnimatableFixedColor_Builder::cast(
  obj : T,
) -> DynamicBuilders_AnimatableFixedColor_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
