///|
/// Animation parameters that can be added to any animatable node.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec>
/// java: androidx.wear.protolayout.expression.AnimationParameterBuilders$AnimationSpec
pub struct AnimationParameterBuilders_AnimationSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_AnimationSpec with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_AnimationSpec with fn from_jobject(
  obj,
) {
  AnimationParameterBuilders_AnimationSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for AnimationParameterBuilders_AnimationSpec with fn static_class_name() {
  Some(
    b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec",
  )
}

///|
pub impl Eq for AnimationParameterBuilders_AnimationSpec with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AnimationParameterBuilders_AnimationSpec with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AnimationParameterBuilders_AnimationSpec with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AnimationParameterBuilders_AnimationSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AnimationParameterBuilders_AnimationSpec with Eq::{equal, not_equal}

///|
pub extend AnimationParameterBuilders_AnimationSpec with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AnimationParameterBuilders_AnimationSpec with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AnimationParameterBuilders_AnimationSpec with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AnimationParameterBuilders_AnimationSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AnimationParameterBuilders_AnimationSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsAnimationParameterBuilders_AnimationSpec {
  fn as_animation_parameter_builders_animation_spec(Self) -> AnimationParameterBuilders_AnimationSpec
}

///|
pub impl IsAnimationParameterBuilders_AnimationSpec for AnimationParameterBuilders_AnimationSpec with fn as_animation_parameter_builders_animation_spec(
  self,
) {
  self
}

///|
pub extend AnimationParameterBuilders_AnimationSpec with IsAnimationParameterBuilders_AnimationSpec::{
  as_animation_parameter_builders_animation_spec,
}

///|
pub impl @JavaLang.IsObject for AnimationParameterBuilders_AnimationSpec with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AnimationParameterBuilders_AnimationSpec with @JavaLang.IsObject::{
  as_object,
}

///|
let m_animation_parameter_builders_animation_spec__animation_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec",
  b"getAnimationParameters", b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationParameters;",
  false,
)

///|
/// Gets animation parameters including duration, easing and repeat delay.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec#getAnimationParameters()>
pub fn AnimationParameterBuilders_AnimationSpec::animation_parameters(
  self : AnimationParameterBuilders_AnimationSpec,
) -> AnimationParameterBuilders_AnimationParameters? {
  let value = m_animation_parameter_builders_animation_spec__animation_parameters.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(AnimationParameterBuilders_AnimationParameters::from_jobject(obj))
  }
}

///|
let m_animation_parameter_builders_animation_spec__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec",
  b"getFingerprint", b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec#getFingerprint()>
pub fn AnimationParameterBuilders_AnimationSpec::fingerprint(
  self : AnimationParameterBuilders_AnimationSpec,
) -> Fingerprint? {
  let value = m_animation_parameter_builders_animation_spec__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_animation_parameter_builders_animation_spec__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec",
  b"fromProto", b"(Landroidx/wear/protolayout/expression/proto/AnimationParameterProto$AnimationSpec;)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec#fromProto(androidx.wear.protolayout.expression.proto.AnimationParameterProto.AnimationSpec)>
pub fn[
  T : @AndroidxWearProtolayoutExpressionProto.IsAnimationParameterProto_AnimationSpec,
] AnimationParameterBuilders_AnimationSpec::from_proto(
  proto : T,
) -> AnimationParameterBuilders_AnimationSpec {
  let value = m_animation_parameter_builders_animation_spec__from_proto.invoke_static_obj_obj(
    proto.as_animation_parameter_proto_animation_spec().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_AnimationSpec::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AnimationParameterBuilders_AnimationSpec::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_animation_spec__from_proto_fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec",
  b"fromProto", b"(Landroidx/wear/protolayout/expression/proto/AnimationParameterProto$AnimationSpec;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec#fromProto(androidx.wear.protolayout.expression.proto.AnimationParameterProto.AnimationSpec,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutExpressionProto.IsAnimationParameterProto_AnimationSpec,
  T1 : IsFingerprint,
] AnimationParameterBuilders_AnimationSpec::from_proto_fingerprint(
  proto : T0,
  fingerprint : T1?,
) -> AnimationParameterBuilders_AnimationSpec {
  let args = m_animation_parameter_builders_animation_spec__from_proto_fingerprint.borrow_args(
    2,
  )
  let held0 = proto.as_animation_parameter_proto_animation_spec().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_animation_parameter_builders_animation_spec__from_proto_fingerprint.invoke_static_obj(
    args,
  )
  m_animation_parameter_builders_animation_spec__from_proto_fingerprint.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      AnimationParameterBuilders_AnimationSpec::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => AnimationParameterBuilders_AnimationSpec::from_jobject(obj)
  }
}

///|
let m_animation_parameter_builders_animation_spec__repeatable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec",
  b"getRepeatable", b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$Repeatable;",
  false,
)

///|
/// Gets the repeatable mode to be used for specifying repetition parameters for the animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec#getRepeatable()>
pub fn AnimationParameterBuilders_AnimationSpec::repeatable(
  self : AnimationParameterBuilders_AnimationSpec,
) -> AnimationParameterBuilders_Repeatable? {
  let value = m_animation_parameter_builders_animation_spec__repeatable.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AnimationParameterBuilders_Repeatable::from_jobject(obj))
  }
}

///|
let m_animation_parameter_builders_animation_spec__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec",
  b"toProto", b"()Landroidx/wear/protolayout/expression/proto/AnimationParameterProto$AnimationSpec;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec#toProto()>
pub fn AnimationParameterBuilders_AnimationSpec::to_proto(
  self : AnimationParameterBuilders_AnimationSpec,
) -> @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_AnimationSpec {
  let value = m_animation_parameter_builders_animation_spec__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_AnimationSpec::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.AnimationParameterProto_AnimationSpec::from_jobject(
        obj,
      )
  }
}

///|
let m_animation_parameter_builders_animation_spec__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec",
  b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/AnimationParameterBuilders.AnimationSpec#toString()>
pub fn AnimationParameterBuilders_AnimationSpec::to_string_(
  self : AnimationParameterBuilders_AnimationSpec,
) -> String {
  let value = m_animation_parameter_builders_animation_spec__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] AnimationParameterBuilders_AnimationSpec::cast(
  obj : T,
) -> AnimationParameterBuilders_AnimationSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
