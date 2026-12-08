///|
/// The sliding out animation for content transition of an element and its children.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideOutTransition>
/// java: androidx.wear.protolayout.ModifiersBuilders$SlideOutTransition
pub struct ModifiersBuilders_SlideOutTransition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideOutTransition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideOutTransition with fn from_jobject(
  obj,
) {
  ModifiersBuilders_SlideOutTransition(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideOutTransition with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$SlideOutTransition")
}

///|
pub impl Eq for ModifiersBuilders_SlideOutTransition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_SlideOutTransition with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_SlideOutTransition with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_SlideOutTransition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_SlideOutTransition with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_SlideOutTransition with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_SlideOutTransition with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_SlideOutTransition with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_SlideOutTransition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_SlideOutTransition with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_SlideOutTransition {
  fn as_modifiers_builders_slide_out_transition(Self) -> ModifiersBuilders_SlideOutTransition
}

///|
pub impl IsModifiersBuilders_SlideOutTransition for ModifiersBuilders_SlideOutTransition with fn as_modifiers_builders_slide_out_transition(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_SlideOutTransition with IsModifiersBuilders_SlideOutTransition::{
  as_modifiers_builders_slide_out_transition,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_SlideOutTransition with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SlideOutTransition with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_slide_out_transition__animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideOutTransition", b"getAnimationSpec",
  b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;",
  false,
)

///|
/// Gets the animation parameters for duration, delay, etc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideOutTransition#getAnimationSpec()>
pub fn ModifiersBuilders_SlideOutTransition::animation_spec(
  self : ModifiersBuilders_SlideOutTransition,
) -> @AndroidxWearProtolayoutExpression.AnimationParameterBuilders_AnimationSpec? {
  let value = m_modifiers_builders_slide_out_transition__animation_spec.invoke_obj_0(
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
let m_modifiers_builders_slide_out_transition__direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideOutTransition", b"getDirection",
  b"()I", false,
)

///|
/// Gets the slide direction used for slide animations on any element, from its destination in the layout to the specified point.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideOutTransition#getDirection()>
pub fn ModifiersBuilders_SlideOutTransition::direction(
  self : ModifiersBuilders_SlideOutTransition,
) -> Int32 {
  let value = m_modifiers_builders_slide_out_transition__direction.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_modifiers_builders_slide_out_transition__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideOutTransition", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideOutTransition#getFingerprint()>
pub fn ModifiersBuilders_SlideOutTransition::fingerprint(
  self : ModifiersBuilders_SlideOutTransition,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_slide_out_transition__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_slide_out_transition__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideOutTransition", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/ModifiersProto$SlideOutTransition;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$SlideOutTransition;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideOutTransition#fromProto(androidx.wear.protolayout.proto.ModifiersProto.SlideOutTransition,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_SlideOutTransition,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_SlideOutTransition::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_SlideOutTransition {
  let args = m_modifiers_builders_slide_out_transition__from_proto.borrow_args(
    2,
  )
  let held0 = proto.as_modifiers_proto_slide_out_transition().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_slide_out_transition__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_slide_out_transition__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SlideOutTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_SlideOutTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_slide_out_transition__target_slide_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideOutTransition", b"getTargetSlideBound",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$SlideBound;", false,
)

///|
/// Gets the target offset for animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideOutTransition#getTargetSlideBound()>
pub fn ModifiersBuilders_SlideOutTransition::target_slide_bound(
  self : ModifiersBuilders_SlideOutTransition,
) -> ModifiersBuilders_SlideBound? {
  let value = m_modifiers_builders_slide_out_transition__target_slide_bound.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_SlideBound::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_slide_out_transition__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideOutTransition", b"toProto",
  b"()Landroidx/wear/protolayout/proto/ModifiersProto$SlideOutTransition;", false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideOutTransition#toProto()>
pub fn ModifiersBuilders_SlideOutTransition::to_proto(
  self : ModifiersBuilders_SlideOutTransition,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_SlideOutTransition {
  let value = m_modifiers_builders_slide_out_transition__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_SlideOutTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_SlideOutTransition::from_jobject(
        obj,
      )
  }
}

///|
let m_modifiers_builders_slide_out_transition__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideOutTransition", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideOutTransition#toString()>
pub fn ModifiersBuilders_SlideOutTransition::to_string_(
  self : ModifiersBuilders_SlideOutTransition,
) -> String {
  let value = m_modifiers_builders_slide_out_transition__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_SlideOutTransition::cast(
  obj : T,
) -> ModifiersBuilders_SlideOutTransition? {
  @JniRuntime.cast(obj.as_jobject())
}
