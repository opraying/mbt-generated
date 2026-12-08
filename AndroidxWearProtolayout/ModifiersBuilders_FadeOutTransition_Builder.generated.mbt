///|
/// Builder for `FadeOutTransition`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeOutTransition.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$FadeOutTransition$Builder
pub struct ModifiersBuilders_FadeOutTransition_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_FadeOutTransition_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_FadeOutTransition_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_FadeOutTransition_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_FadeOutTransition_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$FadeOutTransition$Builder")
}

///|
pub impl Eq for ModifiersBuilders_FadeOutTransition_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_FadeOutTransition_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_FadeOutTransition_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_FadeOutTransition_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_FadeOutTransition_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ModifiersBuilders_FadeOutTransition_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_FadeOutTransition_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersBuilders_FadeOutTransition_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_FadeOutTransition_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_FadeOutTransition_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsModifiersBuilders_FadeOutTransition_Builder {
  fn as_modifiers_builders_fade_out_transition_builder(Self) -> ModifiersBuilders_FadeOutTransition_Builder
}

///|
pub impl IsModifiersBuilders_FadeOutTransition_Builder for ModifiersBuilders_FadeOutTransition_Builder with fn as_modifiers_builders_fade_out_transition_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_FadeOutTransition_Builder with IsModifiersBuilders_FadeOutTransition_Builder::{
  as_modifiers_builders_fade_out_transition_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_FadeOutTransition_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_FadeOutTransition_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_fade_out_transition_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeOutTransition$Builder", b"build",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$FadeOutTransition;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeOutTransition.Builder#build()>
pub fn ModifiersBuilders_FadeOutTransition_Builder::build(
  self : ModifiersBuilders_FadeOutTransition_Builder,
) -> ModifiersBuilders_FadeOutTransition {
  let value = m_modifiers_builders_fade_out_transition_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_FadeOutTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_FadeOutTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_fade_out_transition_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeOutTransition$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeOutTransition.Builder#Builder()>
pub fn ModifiersBuilders_FadeOutTransition_Builder::new() -> ModifiersBuilders_FadeOutTransition_Builder {
  let made = m_modifiers_builders_fade_out_transition_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_FadeOutTransition_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_FadeOutTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_fade_out_transition_builder__set_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeOutTransition$Builder", b"setAnimationSpec",
  b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/ModifiersBuilders$FadeOutTransition$Builder;",
  false,
)

///|
/// Sets the animation parameters for duration, delay, etc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeOutTransition.Builder#setAnimationSpec(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[
  T : @AndroidxWearProtolayoutExpression.IsAnimationParameterBuilders_AnimationSpec,
] ModifiersBuilders_FadeOutTransition_Builder::set_animation_spec(
  self : ModifiersBuilders_FadeOutTransition_Builder,
  animation_spec : T,
) -> ModifiersBuilders_FadeOutTransition_Builder {
  let value = m_modifiers_builders_fade_out_transition_builder__set_animation_spec.invoke_obj_obj(
    self.0,
    animation_spec.as_animation_parameter_builders_animation_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_FadeOutTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_FadeOutTransition_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_fade_out_transition_builder__set_target_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeOutTransition$Builder", b"setTargetAlpha",
  b"(F)Landroidx/wear/protolayout/ModifiersBuilders$FadeOutTransition$Builder;",
  false,
)

///|
/// Sets the target alpha of the fade out transition.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeOutTransition.Builder#setTargetAlpha(float)>
pub fn ModifiersBuilders_FadeOutTransition_Builder::set_target_alpha(
  self : ModifiersBuilders_FadeOutTransition_Builder,
  target_alpha : Float,
) -> ModifiersBuilders_FadeOutTransition_Builder {
  let args = m_modifiers_builders_fade_out_transition_builder__set_target_alpha.borrow_args(
    1,
  )
  args.set_f32(0, target_alpha)
  let value = m_modifiers_builders_fade_out_transition_builder__set_target_alpha.invoke_obj(
    self.0,
    args,
  )
  m_modifiers_builders_fade_out_transition_builder__set_target_alpha.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_FadeOutTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_FadeOutTransition_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_FadeOutTransition_Builder::cast(
  obj : T,
) -> ModifiersBuilders_FadeOutTransition_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
