///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.RepeatMode>
/// java: androidx.wear.protolayout.expression.AnimationParameterBuilders$RepeatMode
pub struct AnimationParameterBuilders_RepeatMode(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_RepeatMode with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_RepeatMode with fn from_jobject(
  obj,
) {
  AnimationParameterBuilders_RepeatMode(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_RepeatMode with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/AnimationParameterBuilders$RepeatMode",
  )
}

///|
pub impl Eq for AnimationParameterBuilders_RepeatMode with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterBuilders_RepeatMode with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterBuilders_RepeatMode with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterBuilders_RepeatMode with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterBuilders_RepeatMode with Eq::{equal, not_equal}

///|
pub extend AnimationParameterBuilders_RepeatMode with Hash::{hash_combine, hash}

///|
pub extend AnimationParameterBuilders_RepeatMode with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimationParameterBuilders_RepeatMode with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterBuilders_RepeatMode",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterBuilders_RepeatMode with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimationParameterBuilders_RepeatMode {
  fn as_animation_parameter_builders_repeat_mode(Self) -> AnimationParameterBuilders_RepeatMode
}

///|
pub impl IsAnimationParameterBuilders_RepeatMode for AnimationParameterBuilders_RepeatMode with fn as_animation_parameter_builders_repeat_mode(
  self,
) {
  self
}

///|
pub extend AnimationParameterBuilders_RepeatMode with IsAnimationParameterBuilders_RepeatMode::{
  as_animation_parameter_builders_repeat_mode,
}

///|
pub impl @JavaLang.IsObject for AnimationParameterBuilders_RepeatMode with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationParameterBuilders_RepeatMode with @JavaLang.IsObject::{
  as_object,
}

///|
pub impl @JavaLangAnnotation.IsAnnotation for AnimationParameterBuilders_RepeatMode with fn as_annotation(
  self,
) {
  @JavaLangAnnotation.Annotation::from_jobject(self.0)
}

///|
pub extend AnimationParameterBuilders_RepeatMode with @JavaLangAnnotation.IsAnnotation::{
  as_annotation,
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimationParameterBuilders_RepeatMode::cast(
  obj : T,
) -> AnimationParameterBuilders_RepeatMode? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.AnimationParameterBuilders$RepeatMode.annotationType`.
pub fn AnimationParameterBuilders_RepeatMode::implement(
  annotation_type : () -> @JavaLang.Class[@JniRuntime.JObject]? raise?,
) -> AnimationParameterBuilders_RepeatMode raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [
      b"androidx/wear/protolayout/expression/AnimationParameterBuilders$RepeatMode",
    ],
    (__sig, _args) => {
      if __sig == "annotationType()Ljava/lang/Class;" {
        match annotation_type() {
          None => None
          Some(__v) => Some(__v.as_jobject())
        }
      } else {
        None
      }
    },
  )
  AnimationParameterBuilders_RepeatMode::from_jobject(__proxy)
}
