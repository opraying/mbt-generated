///|
/// Builder for `FadeInTransition`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeInTransition.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$FadeInTransition$Builder
pub struct ModifiersBuilders_FadeInTransition_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_FadeInTransition_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_FadeInTransition_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_FadeInTransition_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_FadeInTransition_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$FadeInTransition$Builder")
}

///|
pub impl Eq for ModifiersBuilders_FadeInTransition_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_FadeInTransition_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_FadeInTransition_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_FadeInTransition_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_FadeInTransition_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ModifiersBuilders_FadeInTransition_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_FadeInTransition_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersBuilders_FadeInTransition_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_FadeInTransition_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_FadeInTransition_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsModifiersBuilders_FadeInTransition_Builder {
  fn as_modifiers_builders_fade_in_transition_builder(Self) -> ModifiersBuilders_FadeInTransition_Builder
}

///|
pub impl IsModifiersBuilders_FadeInTransition_Builder for ModifiersBuilders_FadeInTransition_Builder with fn as_modifiers_builders_fade_in_transition_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_FadeInTransition_Builder with IsModifiersBuilders_FadeInTransition_Builder::{
  as_modifiers_builders_fade_in_transition_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_FadeInTransition_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_FadeInTransition_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_fade_in_transition_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeInTransition$Builder", b"build",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$FadeInTransition;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeInTransition.Builder#build()>
pub fn ModifiersBuilders_FadeInTransition_Builder::build(
  self : ModifiersBuilders_FadeInTransition_Builder,
) -> ModifiersBuilders_FadeInTransition {
  let value = m_modifiers_builders_fade_in_transition_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_FadeInTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_FadeInTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_fade_in_transition_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeInTransition$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeInTransition.Builder#Builder()>
pub fn ModifiersBuilders_FadeInTransition_Builder::new() -> ModifiersBuilders_FadeInTransition_Builder {
  let made = m_modifiers_builders_fade_in_transition_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_FadeInTransition_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_FadeInTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_fade_in_transition_builder__set_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeInTransition$Builder", b"setAnimationSpec",
  b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/ModifiersBuilders$FadeInTransition$Builder;",
  false,
)

///|
/// Sets the animation parameters for duration, delay, etc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeInTransition.Builder#setAnimationSpec(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[
  T : @AndroidxWearProtolayoutExpression.IsAnimationParameterBuilders_AnimationSpec,
] ModifiersBuilders_FadeInTransition_Builder::set_animation_spec(
  self : ModifiersBuilders_FadeInTransition_Builder,
  animation_spec : T,
) -> ModifiersBuilders_FadeInTransition_Builder {
  let value = m_modifiers_builders_fade_in_transition_builder__set_animation_spec.invoke_obj_obj(
    self.0,
    animation_spec.as_animation_parameter_builders_animation_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_FadeInTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_FadeInTransition_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_fade_in_transition_builder__set_initial_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeInTransition$Builder", b"setInitialAlpha",
  b"(F)Landroidx/wear/protolayout/ModifiersBuilders$FadeInTransition$Builder;", false,
)

///|
/// Sets the starting alpha of the fade in transition.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeInTransition.Builder#setInitialAlpha(float)>
pub fn ModifiersBuilders_FadeInTransition_Builder::set_initial_alpha(
  self : ModifiersBuilders_FadeInTransition_Builder,
  initial_alpha : Float,
) -> ModifiersBuilders_FadeInTransition_Builder {
  let args = m_modifiers_builders_fade_in_transition_builder__set_initial_alpha.borrow_args(
    1,
  )
  args.set_f32(0, initial_alpha)
  let value = m_modifiers_builders_fade_in_transition_builder__set_initial_alpha.invoke_obj(
    self.0,
    args,
  )
  m_modifiers_builders_fade_in_transition_builder__set_initial_alpha.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_FadeInTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_FadeInTransition_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_FadeInTransition_Builder::cast(
  obj : T,
) -> ModifiersBuilders_FadeInTransition_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
