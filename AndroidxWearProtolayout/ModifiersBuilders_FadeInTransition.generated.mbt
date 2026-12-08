///|
/// The fading animation for content transition of an element and its children, from the specified starting alpha to fully visible.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeInTransition>
/// java: androidx.wear.protolayout.ModifiersBuilders$FadeInTransition
pub struct ModifiersBuilders_FadeInTransition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_FadeInTransition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_FadeInTransition with fn from_jobject(
  obj,
) {
  ModifiersBuilders_FadeInTransition(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_FadeInTransition with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$FadeInTransition")
}

///|
pub impl Eq for ModifiersBuilders_FadeInTransition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_FadeInTransition with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_FadeInTransition with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_FadeInTransition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_FadeInTransition with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_FadeInTransition with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_FadeInTransition with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_FadeInTransition with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_FadeInTransition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_FadeInTransition with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_FadeInTransition {
  fn as_modifiers_builders_fade_in_transition(Self) -> ModifiersBuilders_FadeInTransition
}

///|
pub impl IsModifiersBuilders_FadeInTransition for ModifiersBuilders_FadeInTransition with fn as_modifiers_builders_fade_in_transition(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_FadeInTransition with IsModifiersBuilders_FadeInTransition::{
  as_modifiers_builders_fade_in_transition,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_FadeInTransition with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_FadeInTransition with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_fade_in_transition__animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeInTransition", b"getAnimationSpec",
  b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;",
  false,
)

///|
/// Gets the animation parameters for duration, delay, etc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeInTransition#getAnimationSpec()>
pub fn ModifiersBuilders_FadeInTransition::animation_spec(
  self : ModifiersBuilders_FadeInTransition,
) -> @AndroidxWearProtolayoutExpression.AnimationParameterBuilders_AnimationSpec? {
  let value = m_modifiers_builders_fade_in_transition__animation_spec.invoke_obj_0(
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
let m_modifiers_builders_fade_in_transition__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeInTransition", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeInTransition#getFingerprint()>
pub fn ModifiersBuilders_FadeInTransition::fingerprint(
  self : ModifiersBuilders_FadeInTransition,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_fade_in_transition__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_fade_in_transition__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeInTransition", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/ModifiersProto$FadeInTransition;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$FadeInTransition;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeInTransition#fromProto(androidx.wear.protolayout.proto.ModifiersProto.FadeInTransition,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_FadeInTransition,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_FadeInTransition::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_FadeInTransition {
  let args = m_modifiers_builders_fade_in_transition__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_fade_in_transition().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_fade_in_transition__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_fade_in_transition__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_FadeInTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_FadeInTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_fade_in_transition__initial_alpha : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeInTransition", b"getInitialAlpha",
  b"()F", false,
)

///|
/// Gets the starting alpha of the fade in transition.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeInTransition#getInitialAlpha()>
pub fn ModifiersBuilders_FadeInTransition::initial_alpha(
  self : ModifiersBuilders_FadeInTransition,
) -> Float {
  let value = m_modifiers_builders_fade_in_transition__initial_alpha.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_modifiers_builders_fade_in_transition__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeInTransition", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$FadeInTransition;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeInTransition#toProto()>
pub fn ModifiersBuilders_FadeInTransition::to_proto(
  self : ModifiersBuilders_FadeInTransition,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_FadeInTransition {
  let value = m_modifiers_builders_fade_in_transition__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_FadeInTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_FadeInTransition::from_jobject(
        obj,
      )
  }
}

///|
let m_modifiers_builders_fade_in_transition__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$FadeInTransition", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.FadeInTransition#toString()>
pub fn ModifiersBuilders_FadeInTransition::to_string_(
  self : ModifiersBuilders_FadeInTransition,
) -> String {
  let value = m_modifiers_builders_fade_in_transition__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_FadeInTransition::cast(
  obj : T,
) -> ModifiersBuilders_FadeInTransition? {
  @JniRuntime.cast(obj.as_jobject())
}
