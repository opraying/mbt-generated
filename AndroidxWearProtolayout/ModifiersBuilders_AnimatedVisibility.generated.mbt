///|
/// The content transition of an element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.AnimatedVisibility>
/// java: androidx.wear.protolayout.ModifiersBuilders$AnimatedVisibility
pub struct ModifiersBuilders_AnimatedVisibility(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_AnimatedVisibility with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_AnimatedVisibility with fn from_jobject(
  obj,
) {
  ModifiersBuilders_AnimatedVisibility(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_AnimatedVisibility with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility")
}

///|
pub impl Eq for ModifiersBuilders_AnimatedVisibility with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_AnimatedVisibility with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_AnimatedVisibility with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_AnimatedVisibility with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_AnimatedVisibility with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_AnimatedVisibility with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_AnimatedVisibility with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_AnimatedVisibility with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_AnimatedVisibility",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_AnimatedVisibility with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_AnimatedVisibility {
  fn as_modifiers_builders_animated_visibility(Self) -> ModifiersBuilders_AnimatedVisibility
}

///|
pub impl IsModifiersBuilders_AnimatedVisibility for ModifiersBuilders_AnimatedVisibility with fn as_modifiers_builders_animated_visibility(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_AnimatedVisibility with IsModifiersBuilders_AnimatedVisibility::{
  as_modifiers_builders_animated_visibility,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_AnimatedVisibility with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_AnimatedVisibility with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_animated_visibility__enter_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility", b"getEnterTransition",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$EnterTransition;", false,
)

///|
/// Gets the content transition that is triggered when element enters the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.AnimatedVisibility#getEnterTransition()>
pub fn ModifiersBuilders_AnimatedVisibility::enter_transition(
  self : ModifiersBuilders_AnimatedVisibility,
) -> ModifiersBuilders_EnterTransition? {
  let value = m_modifiers_builders_animated_visibility__enter_transition.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_EnterTransition::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_animated_visibility__exit_transition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility", b"getExitTransition",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$ExitTransition;", false,
)

///|
/// Gets the content transition that is triggered when element exits the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.AnimatedVisibility#getExitTransition()>
pub fn ModifiersBuilders_AnimatedVisibility::exit_transition(
  self : ModifiersBuilders_AnimatedVisibility,
) -> ModifiersBuilders_ExitTransition? {
  let value = m_modifiers_builders_animated_visibility__exit_transition.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_ExitTransition::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_animated_visibility__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.AnimatedVisibility#getFingerprint()>
pub fn ModifiersBuilders_AnimatedVisibility::fingerprint(
  self : ModifiersBuilders_AnimatedVisibility,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_animated_visibility__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_animated_visibility__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility", b"fromProto",
  b"(Landroidx/wear/protolayout/proto/ModifiersProto$AnimatedVisibility;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.AnimatedVisibility#fromProto(androidx.wear.protolayout.proto.ModifiersProto.AnimatedVisibility,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_AnimatedVisibility,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_AnimatedVisibility::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_AnimatedVisibility {
  let args = m_modifiers_builders_animated_visibility__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_animated_visibility().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_animated_visibility__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_animated_visibility__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_AnimatedVisibility::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => ModifiersBuilders_AnimatedVisibility::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_animated_visibility__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility", b"toProto",
  b"()Landroidx/wear/protolayout/proto/ModifiersProto$AnimatedVisibility;", false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.AnimatedVisibility#toProto()>
pub fn ModifiersBuilders_AnimatedVisibility::to_proto(
  self : ModifiersBuilders_AnimatedVisibility,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_AnimatedVisibility {
  let value = m_modifiers_builders_animated_visibility__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_AnimatedVisibility::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_AnimatedVisibility::from_jobject(
        obj,
      )
  }
}

///|
let m_modifiers_builders_animated_visibility__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$AnimatedVisibility", b"toString",
  b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.AnimatedVisibility#toString()>
pub fn ModifiersBuilders_AnimatedVisibility::to_string_(
  self : ModifiersBuilders_AnimatedVisibility,
) -> String {
  let value = m_modifiers_builders_animated_visibility__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_AnimatedVisibility::cast(
  obj : T,
) -> ModifiersBuilders_AnimatedVisibility? {
  @JniRuntime.cast(obj.as_jobject())
}
