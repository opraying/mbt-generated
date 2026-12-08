///|
/// Builder for `AnimationParameters`
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters.Builder>
/// java: androidx.wear.protolayout.expression.AnimationParameterBuilders$AnimationParameters$Builder
pub struct AnimationParameterBuilders_AnimationParameters_Builder(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_AnimationParameters_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_AnimationParameters_Builder with fn from_jobject(
  obj,
) {
  AnimationParameterBuilders_AnimationParameters_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_AnimationParameters_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters$Builder",
  )
}

///|
pub impl Eq for AnimationParameterBuilders_AnimationParameters_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterBuilders_AnimationParameters_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterBuilders_AnimationParameters_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterBuilders_AnimationParameters_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterBuilders_AnimationParameters_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend AnimationParameterBuilders_AnimationParameters_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationParameterBuilders_AnimationParameters_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationParameterBuilders_AnimationParameters_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterBuilders_AnimationParameters_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterBuilders_AnimationParameters_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAnimationParameterBuilders_AnimationParameters_Builder {
  fn as_animation_parameter_builders_animation_parameters_builder(Self) -> AnimationParameterBuilders_AnimationParameters_Builder
}

///|
pub impl IsAnimationParameterBuilders_AnimationParameters_Builder for AnimationParameterBuilders_AnimationParameters_Builder with fn as_animation_parameter_builders_animation_parameters_builder(
  self,
) {
  self
}

///|
pub extend AnimationParameterBuilders_AnimationParameters_Builder with IsAnimationParameterBuilders_AnimationParameters_Builder::{
  as_animation_parameter_builders_animation_parameters_builder,
}

///|
pub impl @JavaLang.IsObject for AnimationParameterBuilders_AnimationParameters_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationParameterBuilders_AnimationParameters_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_animation_parameter_builders_animation_parameters_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters$Builder",
  b"build", b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters;",
  false,
)

///|
/// Builds an instance from accumulated values.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters.Builder#build()>
pub fn AnimationParameterBuilders_AnimationParameters_Builder::build(
  self : AnimationParameterBuilders_AnimationParameters_Builder,
) -> AnimationParameterBuilders_AnimationParameters {
  let value = m_animation_parameter_builders_animation_parameters_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_AnimationParameters::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AnimationParameterBuilders_AnimationParameters::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_animation_parameters_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters$Builder",
  b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters.Builder#Builder()>
pub fn AnimationParameterBuilders_AnimationParameters_Builder::new() -> AnimationParameterBuilders_AnimationParameters_Builder {
  let made = m_animation_parameter_builders_animation_parameters_builder__new.invoke_new_0()
  match made {
    Some(obj) =>
      AnimationParameterBuilders_AnimationParameters_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_AnimationParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_animation_parameter_builders_animation_parameters_builder__set_delay_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters$Builder",
  b"setDelayMillis", b"(J)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters$Builder;",
  false,
)

///|
/// Sets animation delay in millis.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters.Builder#setDelayMillis(long)>
pub fn AnimationParameterBuilders_AnimationParameters_Builder::set_delay_millis(
  self : AnimationParameterBuilders_AnimationParameters_Builder,
  delay_millis : Int64,
) -> AnimationParameterBuilders_AnimationParameters_Builder {
  let value = m_animation_parameter_builders_animation_parameters_builder__set_delay_millis.invoke_obj_i64(
    self.0,
    delay_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_AnimationParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AnimationParameterBuilders_AnimationParameters_Builder::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_animation_parameters_builder__set_duration_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters$Builder",
  b"setDurationMillis", b"(J)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters$Builder;",
  false,
)

///|
/// Sets the duration of the animation in milliseconds.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters.Builder#setDurationMillis(long)>
pub fn AnimationParameterBuilders_AnimationParameters_Builder::set_duration_millis(
  self : AnimationParameterBuilders_AnimationParameters_Builder,
  duration_millis : Int64,
) -> AnimationParameterBuilders_AnimationParameters_Builder {
  let value = m_animation_parameter_builders_animation_parameters_builder__set_duration_millis.invoke_obj_i64(
    self.0,
    duration_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_AnimationParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AnimationParameterBuilders_AnimationParameters_Builder::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_animation_parameters_builder__set_easing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters$Builder",
  b"setEasing", b"(Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Easing;)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters$Builder;",
  false,
)

///|
/// Sets the easing to be used for adjusting an animation's fraction.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters.Builder#setEasing(androidx.wear.protolayout.expression.AnimationParameterBuilders.Easing)>
pub fn[T : IsAnimationParameterBuilders_Easing] AnimationParameterBuilders_AnimationParameters_Builder::set_easing(
  self : AnimationParameterBuilders_AnimationParameters_Builder,
  easing : T,
) -> AnimationParameterBuilders_AnimationParameters_Builder {
  let value = m_animation_parameter_builders_animation_parameters_builder__set_easing.invoke_obj_obj(
    self.0,
    easing.as_animation_parameter_builders_easing().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_AnimationParameters_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      AnimationParameterBuilders_AnimationParameters_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimationParameterBuilders_AnimationParameters_Builder::cast(
  obj : T,
) -> AnimationParameterBuilders_AnimationParameters_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
