///|
/// Builder to create `Easing` objects.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Easing.Builder>
/// java: androidx.wear.protolayout.expression.AnimationParameterBuilders$Easing$Builder
pub struct AnimationParameterBuilders_Easing_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_Easing_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_Easing_Builder with fn from_jobject(
  obj,
) {
  AnimationParameterBuilders_Easing_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_Easing_Builder with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing$Builder",
  )
}

///|
pub impl Eq for AnimationParameterBuilders_Easing_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterBuilders_Easing_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterBuilders_Easing_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterBuilders_Easing_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterBuilders_Easing_Builder with Eq::{equal, not_equal}

///|
pub extend AnimationParameterBuilders_Easing_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationParameterBuilders_Easing_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationParameterBuilders_Easing_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterBuilders_Easing_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterBuilders_Easing_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAnimationParameterBuilders_Easing_Builder {
  fn as_animation_parameter_builders_easing_builder(Self) -> AnimationParameterBuilders_Easing_Builder
}

///|
pub impl IsAnimationParameterBuilders_Easing_Builder for AnimationParameterBuilders_Easing_Builder with fn as_animation_parameter_builders_easing_builder(
  self,
) {
  self
}

///|
pub extend AnimationParameterBuilders_Easing_Builder with IsAnimationParameterBuilders_Easing_Builder::{
  as_animation_parameter_builders_easing_builder,
}

///|
pub impl @JavaLang.IsObject for AnimationParameterBuilders_Easing_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationParameterBuilders_Easing_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_animation_parameter_builders_easing_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing$Builder",
  b"build", b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Easing;",
  false,
)

///|
/// Builds an instance with values accumulated in this Builder.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.Easing.Builder#build()>
pub fn AnimationParameterBuilders_Easing_Builder::build(
  self : AnimationParameterBuilders_Easing_Builder,
) -> AnimationParameterBuilders_Easing {
  let value = m_animation_parameter_builders_easing_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Easing::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AnimationParameterBuilders_Easing::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimationParameterBuilders_Easing_Builder::cast(
  obj : T,
) -> AnimationParameterBuilders_Easing_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.AnimationParameterBuilders$Easing$Builder.build`.
pub fn AnimationParameterBuilders_Easing_Builder::implement(
  build : () -> AnimationParameterBuilders_Easing raise?,
) -> AnimationParameterBuilders_Easing_Builder raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/protolayout/expression/AnimationParameterBuilders$Easing$Builder",
    ],
    (__sig, _args) => {
      if __sig ==
        "build()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Easing;" {
        Some(build().as_jobject())
      } else {
        None
      }
    },
  )
  AnimationParameterBuilders_Easing_Builder::from_jobject(__proxy)
}
