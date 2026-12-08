///|
/// Builder for `AnimatedVisibility`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.AnimatedVisibility.Builder>
/// java: androidx.wear.protolayout.ModifiersBuilders$AnimatedVisibility$Builder
pub struct ModifiersBuilders_AnimatedVisibility_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_AnimatedVisibility_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_AnimatedVisibility_Builder with fn from_jobject(
  obj,
) {
  ModifiersBuilders_AnimatedVisibility_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_AnimatedVisibility_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility$Builder",
  )
}

///|
pub impl Eq for ModifiersBuilders_AnimatedVisibility_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_AnimatedVisibility_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_AnimatedVisibility_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_AnimatedVisibility_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_AnimatedVisibility_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend ModifiersBuilders_AnimatedVisibility_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_AnimatedVisibility_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersBuilders_AnimatedVisibility_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_AnimatedVisibility_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_AnimatedVisibility_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsModifiersBuilders_AnimatedVisibility_Builder {
  fn as_modifiers_builders_animated_visibility_builder(Self) -> ModifiersBuilders_AnimatedVisibility_Builder
}

///|
pub impl IsModifiersBuilders_AnimatedVisibility_Builder for ModifiersBuilders_AnimatedVisibility_Builder with fn as_modifiers_builders_animated_visibility_builder(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_AnimatedVisibility_Builder with IsModifiersBuilders_AnimatedVisibility_Builder::{
  as_modifiers_builders_animated_visibility_builder,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_AnimatedVisibility_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_AnimatedVisibility_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_animated_visibility_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility$Builder", b"build",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility;", false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.AnimatedVisibility.Builder#build()>
pub fn ModifiersBuilders_AnimatedVisibility_Builder::build(
  self : ModifiersBuilders_AnimatedVisibility_Builder,
) -> ModifiersBuilders_AnimatedVisibility {
  let value = m_modifiers_builders_animated_visibility_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_AnimatedVisibility::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_AnimatedVisibility::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_animated_visibility_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility$Builder", b"<init>",
  b"()V", false,
)

///|
/// Creates an instance of `Builder`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.AnimatedVisibility.Builder#Builder()>
pub fn ModifiersBuilders_AnimatedVisibility_Builder::new() -> ModifiersBuilders_AnimatedVisibility_Builder {
  let made = m_modifiers_builders_animated_visibility_builder__new.invoke_new_0()
  match made {
    Some(obj) => ModifiersBuilders_AnimatedVisibility_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_AnimatedVisibility_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_modifiers_builders_animated_visibility_builder__set_enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility$Builder", b"setEnterTransition",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$EnterTransition;)Landroidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility$Builder;",
  false,
)

///|
/// Sets the content transition that is triggered when element enters the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.AnimatedVisibility.Builder#setEnterTransition(androidx.wear.protolayout.ModifiersBuilders.EnterTransition)>
pub fn[T : IsModifiersBuilders_EnterTransition] ModifiersBuilders_AnimatedVisibility_Builder::set_enter_transition(
  self : ModifiersBuilders_AnimatedVisibility_Builder,
  enter_transition : T,
) -> ModifiersBuilders_AnimatedVisibility_Builder {
  let value = m_modifiers_builders_animated_visibility_builder__set_enter_transition.invoke_obj_obj(
    self.0,
    enter_transition.as_modifiers_builders_enter_transition().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_AnimatedVisibility_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_AnimatedVisibility_Builder::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_animated_visibility_builder__set_exit_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility$Builder", b"setExitTransition",
  b"(Landroidx/wear/protolayout/ModifiersBuilders$ExitTransition;)Landroidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility$Builder;",
  false,
)

///|
/// Sets the content transition that is triggered when element exits the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.AnimatedVisibility.Builder#setExitTransition(androidx.wear.protolayout.ModifiersBuilders.ExitTransition)>
pub fn[T : IsModifiersBuilders_ExitTransition] ModifiersBuilders_AnimatedVisibility_Builder::set_exit_transition(
  self : ModifiersBuilders_AnimatedVisibility_Builder,
  exit_transition : T,
) -> ModifiersBuilders_AnimatedVisibility_Builder {
  let value = m_modifiers_builders_animated_visibility_builder__set_exit_transition.invoke_obj_obj(
    self.0,
    exit_transition.as_modifiers_builders_exit_transition().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_AnimatedVisibility_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_AnimatedVisibility_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_AnimatedVisibility_Builder::cast(
  obj : T,
) -> ModifiersBuilders_AnimatedVisibility_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
