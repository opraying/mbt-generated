///|
/// Builder for `ExitTransition`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ExitTransition.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$ExitTransition$Builder
pub struct ModifiersBuilders_ExitTransition_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ExitTransition_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ExitTransition_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_ExitTransition_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ExitTransition_Builder with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$ExitTransition$Builder")
}

///|
pub impl Eq for ModifiersBuilders_ExitTransition_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_ExitTransition_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_ExitTransition_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_ExitTransition_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_ExitTransition_Builder with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_ExitTransition_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_ExitTransition_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersBuilders_ExitTransition_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_ExitTransition_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_ExitTransition_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_ExitTransition_Builder {
  fn as_modifiers_builders_exit_transition_builder(Self) -> ModifiersBuilders_ExitTransition_Builder
}

///|
pub impl IsModifiersBuilders_ExitTransition_Builder for ModifiersBuilders_ExitTransition_Builder with fn as_modifiers_builders_exit_transition_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_ExitTransition_Builder with IsModifiersBuilders_ExitTransition_Builder::{
  as_modifiers_builders_exit_transition_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_ExitTransition_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_ExitTransition_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_exit_transition_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ExitTransition$Builder", b"build",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$ExitTransition;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ExitTransition.Builder#build()>
pub fn ModifiersBuilders_ExitTransition_Builder::build(
  self : ModifiersBuilders_ExitTransition_Builder,
) -> ModifiersBuilders_ExitTransition {
  let value = m_modifiers_builders_exit_transition_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ExitTransition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_ExitTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_exit_transition_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ExitTransition$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ExitTransition.Builder#Builder()>
pub fn ModifiersBuilders_ExitTransition_Builder::new() -> ModifiersBuilders_ExitTransition_Builder {
  let made = m_modifiers_builders_exit_transition_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_ExitTransition_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ExitTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_exit_transition_builder__set_fade_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ExitTransition$Builder", b"setFadeOut",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$FadeOutTransition;)Landroidx/wear/protolayout/ModifiersBuilders$ExitTransition$Builder;",
  false,
)

///|
/// Sets the fading out animation for content transition of an element and its children happening when exiting the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ExitTransition.Builder#setFadeOut(androidx.wear.protolayout.ModifiersBuilders.FadeOutTransition)>
pub fn[T : IsModifiersBuilders_FadeOutTransition] ModifiersBuilders_ExitTransition_Builder::set_fade_out(
  self : ModifiersBuilders_ExitTransition_Builder,
  fade_out : T,
) -> ModifiersBuilders_ExitTransition_Builder {
  let value = m_modifiers_builders_exit_transition_builder__set_fade_out.invoke_obj_obj(
    self.0,
    fade_out.as_modifiers_builders_fade_out_transition().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ExitTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_ExitTransition_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_exit_transition_builder__set_slide_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ExitTransition$Builder", b"setSlideOut",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$SlideOutTransition;)Landroidx/wear/protolayout/ModifiersBuilders$ExitTransition$Builder;",
  false,
)

///|
/// Sets the sliding out animation for content transition of an element and its children happening when exiting the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ExitTransition.Builder#setSlideOut(androidx.wear.protolayout.ModifiersBuilders.SlideOutTransition)>
pub fn[T : IsModifiersBuilders_SlideOutTransition] ModifiersBuilders_ExitTransition_Builder::set_slide_out(
  self : ModifiersBuilders_ExitTransition_Builder,
  slide_out : T,
) -> ModifiersBuilders_ExitTransition_Builder {
  let value = m_modifiers_builders_exit_transition_builder__set_slide_out.invoke_obj_obj(
    self.0,
    slide_out.as_modifiers_builders_slide_out_transition().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ExitTransition_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_ExitTransition_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_ExitTransition_Builder::cast(
  obj : T,
) -> ModifiersBuilders_ExitTransition_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
