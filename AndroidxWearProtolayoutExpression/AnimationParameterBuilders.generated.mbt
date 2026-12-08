///|
/// Builders for parameters that can be used to customize an animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders>
/// java: androidx.wear.protolayout.expression.AnimationParameterBuilders
pub struct AnimationParameterBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders with fn from_jobject(
  obj,
) {
  AnimationParameterBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/AnimationParameterBuilders")
}

///|
pub impl Eq for AnimationParameterBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterBuilders with Eq::{equal, not_equal}

///|
pub extend AnimationParameterBuilders with Hash::{hash_combine, hash}

///|
pub extend AnimationParameterBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for AnimationParameterBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AnimationParameterBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimationParameterBuilders {
  fn as_animation_parameter_builders(Self) -> AnimationParameterBuilders
}

///|
pub impl IsAnimationParameterBuilders for AnimationParameterBuilders with fn as_animation_parameter_builders(
  self,
) {
  self
}

///|
pub extend AnimationParameterBuilders with IsAnimationParameterBuilders::{
  as_animation_parameter_builders,
}

///|
pub impl @JavaLang.IsObject for AnimationParameterBuilders with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationParameterBuilders with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders#REPEAT_MODE_RESTART>
pub const AnimationParameterBuilders_REPEAT_MODE_RESTART : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders#REPEAT_MODE_REVERSE>
pub const AnimationParameterBuilders_REPEAT_MODE_REVERSE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders#REPEAT_MODE_UNKNOWN>
pub const AnimationParameterBuilders_REPEAT_MODE_UNKNOWN : Int32 = 0

///|
let m_animation_parameter_builders__easing_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders", b"easingFromProto",
  b"(Landroidx/wear/protolayout/expression/proto/AnimationParameterProto$Easing;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Easing;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders#easingFromProto(androidx.wear.protolayout.expression.proto.AnimationParameterProto.Easing,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsAnimationParameterProto_Easing,
  T1 : IsFingerprint,
] AnimationParameterBuilders::easing_from_proto(
  proto : T0,
  fingerprint : T1?,
) -> AnimationParameterBuilders_Easing {
  let args = m_animation_parameter_builders__easing_from_proto.borrow_args(2)
  let held0 = proto.as_animation_parameter_proto_easing().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_animation_parameter_builders__easing_from_proto.invoke_static_obj(
    args,
  )
  m_animation_parameter_builders__easing_from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_Easing::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => AnimationParameterBuilders_Easing::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimationParameterBuilders::cast(
  obj : T,
) -> AnimationParameterBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
