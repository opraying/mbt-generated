///|
/// The fading animation for content transition of an element and its children, from fully visible to the specified target alpha.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeOutTransition>
/// java: androidx.wear.protolayout.ModifiersBuilders$FadeOutTransition
pub struct ModifiersBuilders_FadeOutTransition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_FadeOutTransition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_FadeOutTransition with fn from_jobject(
  obj,
) {
  ModifiersBuilders_FadeOutTransition(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_FadeOutTransition with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$FadeOutTransition")
}

///|
pub impl Eq for ModifiersBuilders_FadeOutTransition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_FadeOutTransition with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_FadeOutTransition with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_FadeOutTransition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_FadeOutTransition with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_FadeOutTransition with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_FadeOutTransition with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_FadeOutTransition with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_FadeOutTransition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_FadeOutTransition with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_FadeOutTransition {
  fn as_modifiers_builders_fade_out_transition(Self) -> ModifiersBuilders_FadeOutTransition
}

///|
pub impl IsModifiersBuilders_FadeOutTransition for ModifiersBuilders_FadeOutTransition with fn as_modifiers_builders_fade_out_transition(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_FadeOutTransition with IsModifiersBuilders_FadeOutTransition::{
  as_modifiers_builders_fade_out_transition,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_FadeOutTransition with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_FadeOutTransition with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_fade_out_transition__animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeOutTransition", b"getAnimationSpec",
  b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;",
  false,
)

///|
/// Gets the animation parameters for duration, delay, etc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeOutTransition#getAnimationSpec()>
pub fn ModifiersBuilders_FadeOutTransition::animation_spec(
  self : ModifiersBuilders_FadeOutTransition,
) -> @AndroidxWearProtolayoutExpression.AnimationParameterBuilders_AnimationSpec? {
  let value = m_modifiers_builders_fade_out_transition__animation_spec.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxWearProtolayoutExpression.AnimationParameterBuilders_AnimationSpec::from_jobject(
          obj,
        ),
      )
  }
}

///|
let m_modifiers_builders_fade_out_transition__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeOutTransition", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeOutTransition#getFingerprint()>
pub fn ModifiersBuilders_FadeOutTransition::fingerprint(
  self : ModifiersBuilders_FadeOutTransition,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_fade_out_transition__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_fade_out_transition__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeOutTransition", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/ModifiersProto$FadeOutTransition;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$FadeOutTransition;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeOutTransition#fromProto(androidx.wear.protolayout.proto.ModifiersProto.FadeOutTransition,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_FadeOutTransition,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_FadeOutTransition::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_FadeOutTransition {
  let args = m_modifiers_builders_fade_out_transition__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_fade_out_transition().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_fade_out_transition__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_fade_out_transition__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_FadeOutTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_FadeOutTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_fade_out_transition__target_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeOutTransition", b"getTargetAlpha",
  b"()F", false,
)

///|
/// Gets the target alpha of the fade out transition.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeOutTransition#getTargetAlpha()>
pub fn ModifiersBuilders_FadeOutTransition::target_alpha(
  self : ModifiersBuilders_FadeOutTransition,
) -> Float {
  let value = m_modifiers_builders_fade_out_transition__target_alpha.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_modifiers_builders_fade_out_transition__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeOutTransition", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$FadeOutTransition;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeOutTransition#toProto()>
pub fn ModifiersBuilders_FadeOutTransition::to_proto(
  self : ModifiersBuilders_FadeOutTransition,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_FadeOutTransition {
  let value = m_modifiers_builders_fade_out_transition__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_FadeOutTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_FadeOutTransition::from_jobject(
        obj,
      )
  }
}

///|
let m_modifiers_builders_fade_out_transition__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeOutTransition", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeOutTransition#toString()>
pub fn ModifiersBuilders_FadeOutTransition::to_string_(
  self : ModifiersBuilders_FadeOutTransition,
) -> String {
  let value = m_modifiers_builders_fade_out_transition__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_FadeOutTransition::cast(
  obj : T,
) -> ModifiersBuilders_FadeOutTransition? {
  @JniRuntime.cast(obj.as_jobject())
}
