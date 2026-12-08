///|
/// Builder for `EnterTransition`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.EnterTransition.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$EnterTransition$Builder
pub struct ModifiersBuilders_EnterTransition_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_EnterTransition_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_EnterTransition_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_EnterTransition_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_EnterTransition_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$EnterTransition$Builder")
}

///|
pub impl Eq for ModifiersBuilders_EnterTransition_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_EnterTransition_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_EnterTransition_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_EnterTransition_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_EnterTransition_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_EnterTransition_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_EnterTransition_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersBuilders_EnterTransition_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_EnterTransition_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_EnterTransition_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsModifiersBuilders_EnterTransition_Builder {
  fn as_modifiers_builders_enter_transition_builder(Self) -> ModifiersBuilders_EnterTransition_Builder
}

///|
pub impl IsModifiersBuilders_EnterTransition_Builder for ModifiersBuilders_EnterTransition_Builder with fn as_modifiers_builders_enter_transition_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_EnterTransition_Builder with IsModifiersBuilders_EnterTransition_Builder::{
  as_modifiers_builders_enter_transition_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_EnterTransition_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_EnterTransition_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_enter_transition_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$EnterTransition$Builder", b"build",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$EnterTransition;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.EnterTransition.Builder#build()>
pub fn ModifiersBuilders_EnterTransition_Builder::build(
  self : ModifiersBuilders_EnterTransition_Builder,
) -> ModifiersBuilders_EnterTransition {
  let value = m_modifiers_builders_enter_transition_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_EnterTransition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_EnterTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_enter_transition_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$EnterTransition$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.EnterTransition.Builder#Builder()>
pub fn ModifiersBuilders_EnterTransition_Builder::new() -> ModifiersBuilders_EnterTransition_Builder {
  let made = m_modifiers_builders_enter_transition_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_EnterTransition_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_EnterTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_enter_transition_builder__set_fade_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$EnterTransition$Builder", b"setFadeIn",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$FadeInTransition;)Landroidx/wear/protolayout/ModifiersBuilders$EnterTransition$Builder;",
  false,
)

///|
/// Sets the fading in animation for content transition of an element and its children happening when entering the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.EnterTransition.Builder#setFadeIn(androidx.wear.protolayout.ModifiersBuilders.FadeInTransition)>
pub fn[T : IsModifiersBuilders_FadeInTransition] ModifiersBuilders_EnterTransition_Builder::set_fade_in(
  self : ModifiersBuilders_EnterTransition_Builder,
  fade_in : T,
) -> ModifiersBuilders_EnterTransition_Builder {
  let value = m_modifiers_builders_enter_transition_builder__set_fade_in.invoke_obj_obj(
    self.0,
    fade_in.as_modifiers_builders_fade_in_transition().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_EnterTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_EnterTransition_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_enter_transition_builder__set_slide_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$EnterTransition$Builder", b"setSlideIn",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$SlideInTransition;)Landroidx/wear/protolayout/ModifiersBuilders$EnterTransition$Builder;",
  false,
)

///|
/// Sets the sliding in animation for content transition of an element and its children happening when entering the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.EnterTransition.Builder#setSlideIn(androidx.wear.protolayout.ModifiersBuilders.SlideInTransition)>
pub fn[T : IsModifiersBuilders_SlideInTransition] ModifiersBuilders_EnterTransition_Builder::set_slide_in(
  self : ModifiersBuilders_EnterTransition_Builder,
  slide_in : T,
) -> ModifiersBuilders_EnterTransition_Builder {
  let value = m_modifiers_builders_enter_transition_builder__set_slide_in.invoke_obj_obj(
    self.0,
    slide_in.as_modifiers_builders_slide_in_transition().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_EnterTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_EnterTransition_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_EnterTransition_Builder::cast(
  obj : T,
) -> ModifiersBuilders_EnterTransition_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
