///|
/// Prebuilt default objects for animated visibility transition animations.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.DefaultContentTransitions>
/// java: androidx.wear.protolayout.ModifiersBuilders$DefaultContentTransitions
pub struct ModifiersBuilders_DefaultContentTransitions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_DefaultContentTransitions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_DefaultContentTransitions with fn from_jobject(
  obj,
) {
  ModifiersBuilders_DefaultContentTransitions(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_DefaultContentTransitions with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$DefaultContentTransitions")
}

///|
pub impl Eq for ModifiersBuilders_DefaultContentTransitions with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_DefaultContentTransitions with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_DefaultContentTransitions with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_DefaultContentTransitions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_DefaultContentTransitions with Eq::{
  equal,
  not_equal,
}

///|
pub extend ModifiersBuilders_DefaultContentTransitions with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ModifiersBuilders_DefaultContentTransitions with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ModifiersBuilders_DefaultContentTransitions with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_DefaultContentTransitions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_DefaultContentTransitions with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsModifiersBuilders_DefaultContentTransitions {
  fn as_modifiers_builders_default_content_transitions(Self) -> ModifiersBuilders_DefaultContentTransitions
}

///|
pub impl IsModifiersBuilders_DefaultContentTransitions for ModifiersBuilders_DefaultContentTransitions with fn as_modifiers_builders_default_content_transitions(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_DefaultContentTransitions with IsModifiersBuilders_DefaultContentTransitions::{
  as_modifiers_builders_default_content_transitions,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_DefaultContentTransitions with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_DefaultContentTransitions with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_default_content_transitions__fade_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$DefaultContentTransitions", b"fadeIn",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$EnterTransition;", true,
)

///|
/// Enter content transition animation that fades in element when entering the layout, from fully invisible to fully visible.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.DefaultContentTransitions#fadeIn()>
pub fn ModifiersBuilders_DefaultContentTransitions::fade_in() -> ModifiersBuilders_EnterTransition {
  let value = m_modifiers_builders_default_content_transitions__fade_in.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_EnterTransition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_EnterTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_default_content_transitions__fade_in_slide_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$DefaultContentTransitions", b"fadeInSlideIn",
  b"(I)Landroidx/wear/protolayout/ModifiersBuilders$EnterTransition;", true,
)

///|
/// Enter content transition animation that fades in element when entering the layout, from fully invisible to fully visible and slides it in into its position from the parent edge in the
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.DefaultContentTransitions#fadeInSlideIn(int)>
pub fn ModifiersBuilders_DefaultContentTransitions::fade_in_slide_in(
  slide_direction : Int32,
) -> ModifiersBuilders_EnterTransition {
  let value = m_modifiers_builders_default_content_transitions__fade_in_slide_in.invoke_static_obj_i32(
    slide_direction,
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
let m_modifiers_builders_default_content_transitions__fade_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$DefaultContentTransitions", b"fadeOut",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$ExitTransition;", true,
)

///|
/// Exit content transition animation that fades out element when exiting the layout, from fully visible to fully invisible.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.DefaultContentTransitions#fadeOut()>
pub fn ModifiersBuilders_DefaultContentTransitions::fade_out() -> ModifiersBuilders_ExitTransition {
  let value = m_modifiers_builders_default_content_transitions__fade_out.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ExitTransition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_ExitTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_default_content_transitions__fade_out_slide_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$DefaultContentTransitions", b"fadeOutSlideOut",
  b"(I)Landroidx/wear/protolayout/ModifiersBuilders$ExitTransition;", true,
)

///|
/// Exit content transition animation that fades out element when exiting the layout, from fully visible to fully invisible and slides it out from its position to the parent edge in the
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.DefaultContentTransitions#fadeOutSlideOut(int)>
pub fn ModifiersBuilders_DefaultContentTransitions::fade_out_slide_out(
  slide_direction : Int32,
) -> ModifiersBuilders_ExitTransition {
  let value = m_modifiers_builders_default_content_transitions__fade_out_slide_out.invoke_static_obj_i32(
    slide_direction,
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
let m_modifiers_builders_default_content_transitions__slide_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$DefaultContentTransitions", b"slideIn",
  b"(I)Landroidx/wear/protolayout/ModifiersBuilders$EnterTransition;", true,
)

///|
/// Enter content transition animation that slides in element when entering the layout into its position from the parent edge in the given direction.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.DefaultContentTransitions#slideIn(int)>
pub fn ModifiersBuilders_DefaultContentTransitions::slide_in(
  slide_direction : Int32,
) -> ModifiersBuilders_EnterTransition {
  let value = m_modifiers_builders_default_content_transitions__slide_in.invoke_static_obj_i32(
    slide_direction,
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
let m_modifiers_builders_default_content_transitions__slide_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$DefaultContentTransitions", b"slideOut",
  b"(I)Landroidx/wear/protolayout/ModifiersBuilders$ExitTransition;", true,
)

///|
/// Exit content transition animation that slides out element when exiting the layout from its position to the parent edge in the given direction.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.DefaultContentTransitions#slideOut(int)>
pub fn ModifiersBuilders_DefaultContentTransitions::slide_out(
  slide_direction : Int32,
) -> ModifiersBuilders_ExitTransition {
  let value = m_modifiers_builders_default_content_transitions__slide_out.invoke_static_obj_i32(
    slide_direction,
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_DefaultContentTransitions::cast(
  obj : T,
) -> ModifiersBuilders_DefaultContentTransitions? {
  @JniRuntime.cast(obj.as_jobject())
}
