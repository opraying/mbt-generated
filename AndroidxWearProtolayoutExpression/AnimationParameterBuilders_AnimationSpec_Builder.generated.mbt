///|
/// Builder for `AnimationSpec`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec.Builder>
/// java: androidx.wear.protolayout.expression.AnimationParameterBuilders$AnimationSpec$Builder
pub struct AnimationParameterBuilders_AnimationSpec_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_AnimationSpec_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_AnimationSpec_Builder with fn from_jobject(
  obj,
) {
  AnimationParameterBuilders_AnimationSpec_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_AnimationSpec_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec$Builder",
  )
}

///|
pub impl Eq for AnimationParameterBuilders_AnimationSpec_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterBuilders_AnimationSpec_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterBuilders_AnimationSpec_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterBuilders_AnimationSpec_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterBuilders_AnimationSpec_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AnimationParameterBuilders_AnimationSpec_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationParameterBuilders_AnimationSpec_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationParameterBuilders_AnimationSpec_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterBuilders_AnimationSpec_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterBuilders_AnimationSpec_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAnimationParameterBuilders_AnimationSpec_Builder {
  fn as_animation_parameter_builders_animation_spec_builder(Self) -> AnimationParameterBuilders_AnimationSpec_Builder
}

///|
pub impl IsAnimationParameterBuilders_AnimationSpec_Builder for AnimationParameterBuilders_AnimationSpec_Builder with fn as_animation_parameter_builders_animation_spec_builder(
  self,
) {
  self
}

///|
pub extend AnimationParameterBuilders_AnimationSpec_Builder with IsAnimationParameterBuilders_AnimationSpec_Builder::{
  as_animation_parameter_builders_animation_spec_builder,
}

///|
pub impl @JavaLang.IsObject for AnimationParameterBuilders_AnimationSpec_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationParameterBuilders_AnimationSpec_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_animation_parameter_builders_animation_spec_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec$Builder",
  b"build", b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec.Builder#build()>
pub fn AnimationParameterBuilders_AnimationSpec_Builder::build(
  self : AnimationParameterBuilders_AnimationSpec_Builder,
) -> AnimationParameterBuilders_AnimationSpec {
  let value = m_animation_parameter_builders_animation_spec_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_AnimationSpec::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AnimationParameterBuilders_AnimationSpec::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_animation_spec_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec.Builder#Builder()>
pub fn AnimationParameterBuilders_AnimationSpec_Builder::new() -> AnimationParameterBuilders_AnimationSpec_Builder {
  let made = m_animation_parameter_builders_animation_spec_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      AnimationParameterBuilders_AnimationSpec_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_AnimationSpec_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_animation_parameter_builders_animation_spec_builder__set_animation_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec$Builder",
  b"setAnimationParameters", b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters;)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec$Builder;",
  false,
)

///|
/// Sets animation parameters including duration, easing and repeat delay.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec.Builder#setAnimationParameters(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationParameters)>
pub fn[T : IsAnimationParameterBuilders_AnimationParameters] AnimationParameterBuilders_AnimationSpec_Builder::set_animation_parameters(
  self : AnimationParameterBuilders_AnimationSpec_Builder,
  animation_parameters : T,
) -> AnimationParameterBuilders_AnimationSpec_Builder {
  let value = m_animation_parameter_builders_animation_spec_builder__set_animation_parameters.invoke_obj_obj(
    self.0,
    animation_parameters
    .as_animation_parameter_builders_animation_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_AnimationSpec_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AnimationParameterBuilders_AnimationSpec_Builder::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_animation_spec_builder__set_repeatable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec$Builder",
  b"setRepeatable", b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable;)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec$Builder;",
  false,
)

///|
/// Sets the repeatable mode to be used for specifying repetition parameters for the animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec.Builder#setRepeatable(androidx.wear.protolayout.expression.AnimationParameterBuilders.Repeatable)>
pub fn[T : IsAnimationParameterBuilders_Repeatable] AnimationParameterBuilders_AnimationSpec_Builder::set_repeatable(
  self : AnimationParameterBuilders_AnimationSpec_Builder,
  repeatable : T,
) -> AnimationParameterBuilders_AnimationSpec_Builder {
  let value = m_animation_parameter_builders_animation_spec_builder__set_repeatable.invoke_obj_obj(
    self.0,
    repeatable.as_animation_parameter_builders_repeatable().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_AnimationSpec_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AnimationParameterBuilders_AnimationSpec_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimationParameterBuilders_AnimationSpec_Builder::cast(
  obj : T,
) -> AnimationParameterBuilders_AnimationSpec_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
