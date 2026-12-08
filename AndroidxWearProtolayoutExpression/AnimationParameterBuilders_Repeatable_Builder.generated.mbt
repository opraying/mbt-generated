///|
/// Builder for `Repeatable`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable.Builder>
/// java: androidx.wear.protolayout.expression.AnimationParameterBuilders$Repeatable$Builder
pub struct AnimationParameterBuilders_Repeatable_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_Repeatable_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_Repeatable_Builder with fn from_jobject(
  obj,
) {
  AnimationParameterBuilders_Repeatable_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_Repeatable_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable$Builder",
  )
}

///|
pub impl Eq for AnimationParameterBuilders_Repeatable_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterBuilders_Repeatable_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterBuilders_Repeatable_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterBuilders_Repeatable_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterBuilders_Repeatable_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AnimationParameterBuilders_Repeatable_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationParameterBuilders_Repeatable_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationParameterBuilders_Repeatable_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterBuilders_Repeatable_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterBuilders_Repeatable_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAnimationParameterBuilders_Repeatable_Builder {
  fn as_animation_parameter_builders_repeatable_builder(Self) -> AnimationParameterBuilders_Repeatable_Builder
}

///|
pub impl IsAnimationParameterBuilders_Repeatable_Builder for AnimationParameterBuilders_Repeatable_Builder with fn as_animation_parameter_builders_repeatable_builder(
  self,
) {
  self
}

///|
pub extend AnimationParameterBuilders_Repeatable_Builder with IsAnimationParameterBuilders_Repeatable_Builder::{
  as_animation_parameter_builders_repeatable_builder,
}

///|
pub impl @JavaLang.IsObject for AnimationParameterBuilders_Repeatable_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationParameterBuilders_Repeatable_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_animation_parameter_builders_repeatable_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable$Builder",
  b"build", b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable.Builder#build()>
pub fn AnimationParameterBuilders_Repeatable_Builder::build(
  self : AnimationParameterBuilders_Repeatable_Builder,
) -> AnimationParameterBuilders_Repeatable {
  let value = m_animation_parameter_builders_repeatable_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Repeatable::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AnimationParameterBuilders_Repeatable::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_repeatable_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable.Builder#Builder()>
pub fn AnimationParameterBuilders_Repeatable_Builder::new() -> AnimationParameterBuilders_Repeatable_Builder {
  let made = m_animation_parameter_builders_repeatable_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      AnimationParameterBuilders_Repeatable_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Repeatable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_animation_parameter_builders_repeatable_builder__set_forward_repeat_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable$Builder",
  b"setForwardRepeatOverride", b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters;)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable$Builder;",
  false,
)

///|
/// Sets optional custom parameters for the forward passes of animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable.Builder#setForwardRepeatOverride(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationParameters)>
pub fn[T : IsAnimationParameterBuilders_AnimationParameters] AnimationParameterBuilders_Repeatable_Builder::set_forward_repeat_override(
  self : AnimationParameterBuilders_Repeatable_Builder,
  forward_repeat_override : T,
) -> AnimationParameterBuilders_Repeatable_Builder {
  let value = m_animation_parameter_builders_repeatable_builder__set_forward_repeat_override.invoke_obj_obj(
    self.0,
    forward_repeat_override
    .as_animation_parameter_builders_animation_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Repeatable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AnimationParameterBuilders_Repeatable_Builder::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_repeatable_builder__set_iterations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable$Builder",
  b"setIterations", b"(I)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable$Builder;",
  false,
)

///|
/// Sets the number specifying how many times animation will be repeated.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable.Builder#setIterations(int)>
pub fn AnimationParameterBuilders_Repeatable_Builder::set_iterations(
  self : AnimationParameterBuilders_Repeatable_Builder,
  iterations : Int32,
) -> AnimationParameterBuilders_Repeatable_Builder {
  let value = m_animation_parameter_builders_repeatable_builder__set_iterations.invoke_obj_i32(
    self.0,
    iterations,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Repeatable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AnimationParameterBuilders_Repeatable_Builder::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_repeatable_builder__set_repeat_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable$Builder",
  b"setRepeatMode", b"(I)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable$Builder;",
  false,
)

///|
/// Sets the repeat mode to specify how animation will behave when repeated.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable.Builder#setRepeatMode(int)>
pub fn AnimationParameterBuilders_Repeatable_Builder::set_repeat_mode(
  self : AnimationParameterBuilders_Repeatable_Builder,
  repeat_mode : Int32,
) -> AnimationParameterBuilders_Repeatable_Builder {
  let value = m_animation_parameter_builders_repeatable_builder__set_repeat_mode.invoke_obj_i32(
    self.0,
    repeat_mode,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Repeatable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AnimationParameterBuilders_Repeatable_Builder::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_repeatable_builder__set_reverse_repeat_override : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable$Builder",
  b"setReverseRepeatOverride", b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters;)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable$Builder;",
  false,
)

///|
/// Sets optional custom parameters for the reverse passes of animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Repeatable.Builder#setReverseRepeatOverride(androidx.wear.protolayout.expression.AnimationParameterBuilders.AnimationParameters)>
pub fn[T : IsAnimationParameterBuilders_AnimationParameters] AnimationParameterBuilders_Repeatable_Builder::set_reverse_repeat_override(
  self : AnimationParameterBuilders_Repeatable_Builder,
  reverse_repeat_override : T,
) -> AnimationParameterBuilders_Repeatable_Builder {
  let value = m_animation_parameter_builders_repeatable_builder__set_reverse_repeat_override.invoke_obj_obj(
    self.0,
    reverse_repeat_override
    .as_animation_parameter_builders_animation_parameters()
    .as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Repeatable_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AnimationParameterBuilders_Repeatable_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimationParameterBuilders_Repeatable_Builder::cast(
  obj : T,
) -> AnimationParameterBuilders_Repeatable_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
