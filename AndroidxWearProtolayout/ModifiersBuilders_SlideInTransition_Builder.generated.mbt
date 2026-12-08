///|
/// Builder for `SlideInTransition`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$SlideInTransition$Builder
pub struct ModifiersBuilders_SlideInTransition_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideInTransition_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideInTransition_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_SlideInTransition_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideInTransition_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition$Builder")
}

///|
pub impl Eq for ModifiersBuilders_SlideInTransition_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_SlideInTransition_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_SlideInTransition_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_SlideInTransition_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_SlideInTransition_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ModifiersBuilders_SlideInTransition_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_SlideInTransition_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersBuilders_SlideInTransition_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_SlideInTransition_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_SlideInTransition_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsModifiersBuilders_SlideInTransition_Builder {
  fn as_modifiers_builders_slide_in_transition_builder(Self) -> ModifiersBuilders_SlideInTransition_Builder
}

///|
pub impl IsModifiersBuilders_SlideInTransition_Builder for ModifiersBuilders_SlideInTransition_Builder with fn as_modifiers_builders_slide_in_transition_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_SlideInTransition_Builder with IsModifiersBuilders_SlideInTransition_Builder::{
  as_modifiers_builders_slide_in_transition_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_SlideInTransition_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SlideInTransition_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_slide_in_transition_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition$Builder", b"build",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$SlideInTransition;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition.Builder#build()>
pub fn ModifiersBuilders_SlideInTransition_Builder::build(
  self : ModifiersBuilders_SlideInTransition_Builder,
) -> ModifiersBuilders_SlideInTransition {
  let value = m_modifiers_builders_slide_in_transition_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SlideInTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_SlideInTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_slide_in_transition_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition.Builder#Builder()>
pub fn ModifiersBuilders_SlideInTransition_Builder::new() -> ModifiersBuilders_SlideInTransition_Builder {
  let made = m_modifiers_builders_slide_in_transition_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_SlideInTransition_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SlideInTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_slide_in_transition_builder__set_animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition$Builder", b"setAnimationSpec",
  b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;)Landroidx/wear/protolayout/ModifiersBuilders$SlideInTransition$Builder;",
  false,
)

///|
/// Sets the animation parameters for duration, delay, etc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition.Builder#setAnimationSpec(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationSpec)>
pub fn[
  T : @AndroidxWearProtolayoutExpression.IsAnimationParameterBuilders_AnimationSpec,
] ModifiersBuilders_SlideInTransition_Builder::set_animation_spec(
  self : ModifiersBuilders_SlideInTransition_Builder,
  animation_spec : T,
) -> ModifiersBuilders_SlideInTransition_Builder {
  let value = m_modifiers_builders_slide_in_transition_builder__set_animation_spec.invoke_obj_obj(
    self.0,
    animation_spec.as_animation_parameter_builders_animation_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SlideInTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_SlideInTransition_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_slide_in_transition_builder__set_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition$Builder", b"setDirection",
  b"(I)Landroidx/wear/protolayout/ModifiersBuilders$SlideInTransition$Builder;",
  false,
)

///|
/// Sets the slide direction used for slide animations on any element, from the specified point to its destination in the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition.Builder#setDirection(int)>
pub fn ModifiersBuilders_SlideInTransition_Builder::set_direction(
  self : ModifiersBuilders_SlideInTransition_Builder,
  direction : Int32,
) -> ModifiersBuilders_SlideInTransition_Builder {
  let value = m_modifiers_builders_slide_in_transition_builder__set_direction.invoke_obj_i32(
    self.0,
    direction,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SlideInTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_SlideInTransition_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_slide_in_transition_builder__set_initial_slide_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition$Builder", b"setInitialSlideBound",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$SlideBound;)Landroidx/wear/protolayout/ModifiersBuilders$SlideInTransition$Builder;",
  false,
)

///|
/// Sets the initial offset for animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition.Builder#setInitialSlideBound(androidx.wear.protolayout.ModifiersBuilders.SlideBound)>
pub fn[T : IsModifiersBuilders_SlideBound] ModifiersBuilders_SlideInTransition_Builder::set_initial_slide_bound(
  self : ModifiersBuilders_SlideInTransition_Builder,
  initial_slide_bound : T,
) -> ModifiersBuilders_SlideInTransition_Builder {
  let value = m_modifiers_builders_slide_in_transition_builder__set_initial_slide_bound.invoke_obj_obj(
    self.0,
    initial_slide_bound.as_modifiers_builders_slide_bound().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SlideInTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_SlideInTransition_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_SlideInTransition_Builder::cast(
  obj : T,
) -> ModifiersBuilders_SlideInTransition_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
