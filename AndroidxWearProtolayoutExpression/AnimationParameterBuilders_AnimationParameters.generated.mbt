///|
/// Animation specs of duration, easing and repeat delay.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters>
/// java: androidx.wear.protolayout.expression.AnimationParameterBuilders$AnimationParameters
pub struct AnimationParameterBuilders_AnimationParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_AnimationParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_AnimationParameters with fn from_jobject(
  obj,
) {
  AnimationParameterBuilders_AnimationParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_AnimationParameters with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters",
  )
}

///|
pub impl Eq for AnimationParameterBuilders_AnimationParameters with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterBuilders_AnimationParameters with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterBuilders_AnimationParameters with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterBuilders_AnimationParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterBuilders_AnimationParameters with Eq::{
  equal,
  not_equal,
}

///|
pub extend AnimationParameterBuilders_AnimationParameters with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationParameterBuilders_AnimationParameters with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationParameterBuilders_AnimationParameters with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterBuilders_AnimationParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterBuilders_AnimationParameters with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAnimationParameterBuilders_AnimationParameters {
  fn as_animation_parameter_builders_animation_parameters(Self) -> AnimationParameterBuilders_AnimationParameters
}

///|
pub impl IsAnimationParameterBuilders_AnimationParameters for AnimationParameterBuilders_AnimationParameters with fn as_animation_parameter_builders_animation_parameters(
  self,
) {
  self
}

///|
pub extend AnimationParameterBuilders_AnimationParameters with IsAnimationParameterBuilders_AnimationParameters::{
  as_animation_parameter_builders_animation_parameters,
}

///|
pub impl @JavaLang.IsObject for AnimationParameterBuilders_AnimationParameters with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationParameterBuilders_AnimationParameters with @JavaLang.IsObject::{
  as_object,
}

///|
let m_animation_parameter_builders_animation_parameters__delay_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters",
  b"getDelayMillis", b"()J", false,
)

///|
/// Gets animation delay in millis.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters#getDelayMillis()>
pub fn AnimationParameterBuilders_AnimationParameters::delay_millis(
  self : AnimationParameterBuilders_AnimationParameters,
) -> Int64 {
  let value = m_animation_parameter_builders_animation_parameters__delay_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_animation_parameter_builders_animation_parameters__duration_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters",
  b"getDurationMillis", b"()J", false,
)

///|
/// Gets the duration of the animation in milliseconds.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters#getDurationMillis()>
pub fn AnimationParameterBuilders_AnimationParameters::duration_millis(
  self : AnimationParameterBuilders_AnimationParameters,
) -> Int64 {
  let value = m_animation_parameter_builders_animation_parameters__duration_millis.invoke_i64_0(
    self.0,
  )
  value
}

///|
let m_animation_parameter_builders_animation_parameters__easing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters",
  b"getEasing", b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Easing;",
  false,
)

///|
/// Gets the easing to be used for adjusting an animation's fraction.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters#getEasing()>
pub fn AnimationParameterBuilders_AnimationParameters::easing(
  self : AnimationParameterBuilders_AnimationParameters,
) -> AnimationParameterBuilders_Easing? {
  let value = m_animation_parameter_builders_animation_parameters__easing.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AnimationParameterBuilders_Easing::from_jobject(obj))
  }
}

///|
let m_animation_parameter_builders_animation_parameters__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters",
  b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters#getFingerprint()>
pub fn AnimationParameterBuilders_AnimationParameters::fingerprint(
  self : AnimationParameterBuilders_AnimationParameters,
) -> Fingerprint? {
  let value = m_animation_parameter_builders_animation_parameters__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_animation_parameter_builders_animation_parameters__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters",
  b"fromProto", b"(Landroidx/wear/protolayout/expression/proto/AnimationParameterProto$AnimationParameters;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters#fromProto(androidx.wear.protolayout.expression.proto.AnimationParameterProto.AnimationParameters,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsAnimationParameterProto_AnimationParameters,
  T1 : IsFingerprint,
] AnimationParameterBuilders_AnimationParameters::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> AnimationParameterBuilders_AnimationParameters {
  let args = m_animation_parameter_builders_animation_parameters__from_proto.borrow_args(
    2,
  )
  let held0 = proto
    .as_animation_parameter_proto_animation_parameters()
    .as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_animation_parameter_builders_animation_parameters__from_proto.invoke_static_obj(
    args,
  )
  m_animation_parameter_builders_animation_parameters__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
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
let m_animation_parameter_builders_animation_parameters__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters",
  b"toProto", b"()Landroidx/wear/protolayout/expression/proto/AnimationParameterProto$AnimationParameters;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters#toProto()>
pub fn AnimationParameterBuilders_AnimationParameters::to_proto(
  self : AnimationParameterBuilders_AnimationParameters,
) -> @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_AnimationParameters {
  let value = m_animation_parameter_builders_animation_parameters__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_AnimationParameters::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_AnimationParameters::from_jobject(
        obj,
      )
  }
}

///|
let m_animation_parameter_builders_animation_parameters__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters",
  b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationParameters#toString()>
pub fn AnimationParameterBuilders_AnimationParameters::to_string_(
  self : AnimationParameterBuilders_AnimationParameters,
) -> String {
  let value = m_animation_parameter_builders_animation_parameters__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AnimationParameterBuilders_AnimationParameters::cast(
  obj : T,
) -> AnimationParameterBuilders_AnimationParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
