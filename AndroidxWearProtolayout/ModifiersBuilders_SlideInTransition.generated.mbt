///|
/// The sliding in animation for content transition of an element and its children.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition>
/// java: androidx.wear.protolayout.ModifiersBuilders$SlideInTransition
pub struct ModifiersBuilders_SlideInTransition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideInTransition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideInTransition with fn from_jobject(
  obj,
) {
  ModifiersBuilders_SlideInTransition(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_SlideInTransition with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition")
}

///|
pub impl Eq for ModifiersBuilders_SlideInTransition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_SlideInTransition with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_SlideInTransition with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_SlideInTransition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_SlideInTransition with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_SlideInTransition with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_SlideInTransition with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_SlideInTransition with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_SlideInTransition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_SlideInTransition with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_SlideInTransition {
  fn as_modifiers_builders_slide_in_transition(Self) -> ModifiersBuilders_SlideInTransition
}

///|
pub impl IsModifiersBuilders_SlideInTransition for ModifiersBuilders_SlideInTransition with fn as_modifiers_builders_slide_in_transition(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_SlideInTransition with IsModifiersBuilders_SlideInTransition::{
  as_modifiers_builders_slide_in_transition,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_SlideInTransition with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_SlideInTransition with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_slide_in_transition__animation_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition", b"getAnimationSpec",
  b"()Landroidx/wear/protolayout/expression/AnimationParameterBuilders$AnimationSpec;",
  false,
)

///|
/// Gets the animation parameters for duration, delay, etc.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition#getAnimationSpec()>
pub fn ModifiersBuilders_SlideInTransition::animation_spec(
  self : ModifiersBuilders_SlideInTransition,
) -> @AndroidxWearProtolayoutExpression.AnimationParameterBuilders_AnimationSpec? {
  let value = m_modifiers_builders_slide_in_transition__animation_spec.invoke_obj_0(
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
let m_modifiers_builders_slide_in_transition__direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition", b"getDirection",
  b"()I", false,
)

///|
/// Gets the slide direction used for slide animations on any element, from the specified point to its destination in the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition#getDirection()>
pub fn ModifiersBuilders_SlideInTransition::direction(
  self : ModifiersBuilders_SlideInTransition,
) -> Int32 {
  let value = m_modifiers_builders_slide_in_transition__direction.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_modifiers_builders_slide_in_transition__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition#getFingerprint()>
pub fn ModifiersBuilders_SlideInTransition::fingerprint(
  self : ModifiersBuilders_SlideInTransition,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_slide_in_transition__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_slide_in_transition__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/ModifiersProto$SlideInTransition;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$SlideInTransition;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition#fromProto(androidx.wear.protolayout.proto.ModifiersProto.SlideInTransition,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_SlideInTransition,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_SlideInTransition::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_SlideInTransition {
  let args = m_modifiers_builders_slide_in_transition__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_slide_in_transition().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_slide_in_transition__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_slide_in_transition__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_SlideInTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_SlideInTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_slide_in_transition__initial_slide_bound : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition", b"getInitialSlideBound",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$SlideBound;", false,
)

///|
/// Gets the initial offset for animation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition#getInitialSlideBound()>
pub fn ModifiersBuilders_SlideInTransition::initial_slide_bound(
  self : ModifiersBuilders_SlideInTransition,
) -> ModifiersBuilders_SlideBound? {
  let value = m_modifiers_builders_slide_in_transition__initial_slide_bound.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_SlideBound::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_slide_in_transition__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$SlideInTransition;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition#toProto()>
pub fn ModifiersBuilders_SlideInTransition::to_proto(
  self : ModifiersBuilders_SlideInTransition,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_SlideInTransition {
  let value = m_modifiers_builders_slide_in_transition__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_SlideInTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_SlideInTransition::from_jobject(
        obj,
      )
  }
}

///|
let m_modifiers_builders_slide_in_transition__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$SlideInTransition", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.SlideInTransition#toString()>
pub fn ModifiersBuilders_SlideInTransition::to_string_(
  self : ModifiersBuilders_SlideInTransition,
) -> String {
  let value = m_modifiers_builders_slide_in_transition__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_SlideInTransition::cast(
  obj : T,
) -> ModifiersBuilders_SlideInTransition? {
  @JniRuntime.cast(obj.as_jobject())
}
