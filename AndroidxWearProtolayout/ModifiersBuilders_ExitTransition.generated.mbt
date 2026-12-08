///|
/// The content transition that is triggered when element exits the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ExitTransition>
/// java: androidx.wear.protolayout.ModifiersBuilders$ExitTransition
pub struct ModifiersBuilders_ExitTransition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ExitTransition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ExitTransition with fn from_jobject(
  obj,
) {
  ModifiersBuilders_ExitTransition(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ExitTransition with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$ExitTransition")
}

///|
pub impl Eq for ModifiersBuilders_ExitTransition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_ExitTransition with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_ExitTransition with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_ExitTransition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_ExitTransition with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_ExitTransition with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_ExitTransition with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_ExitTransition with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_ExitTransition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_ExitTransition with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_ExitTransition {
  fn as_modifiers_builders_exit_transition(Self) -> ModifiersBuilders_ExitTransition
}

///|
pub impl IsModifiersBuilders_ExitTransition for ModifiersBuilders_ExitTransition with fn as_modifiers_builders_exit_transition(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_ExitTransition with IsModifiersBuilders_ExitTransition::{
  as_modifiers_builders_exit_transition,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_ExitTransition with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_ExitTransition with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_exit_transition__fade_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ExitTransition", b"getFadeOut", b"()Landroidx/wear/protolayout/ModifiersBuilders$FadeOutTransition;",
  false,
)

///|
/// Gets the fading out animation for content transition of an element and its children happening when exiting the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ExitTransition#getFadeOut()>
pub fn ModifiersBuilders_ExitTransition::fade_out(
  self : ModifiersBuilders_ExitTransition,
) -> ModifiersBuilders_FadeOutTransition? {
  let value = m_modifiers_builders_exit_transition__fade_out.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_FadeOutTransition::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_exit_transition__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ExitTransition", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ExitTransition#getFingerprint()>
pub fn ModifiersBuilders_ExitTransition::fingerprint(
  self : ModifiersBuilders_ExitTransition,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_exit_transition__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_exit_transition__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ExitTransition", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$ExitTransition;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$ExitTransition;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ExitTransition#fromProto(androidx.wear.protolayout.proto.ModifiersProto.ExitTransition,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_ExitTransition,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_ExitTransition::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_ExitTransition {
  let args = m_modifiers_builders_exit_transition__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_exit_transition().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_exit_transition__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_exit_transition__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ExitTransition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_ExitTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_exit_transition__slide_out : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ExitTransition", b"getSlideOut",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$SlideOutTransition;", false,
)

///|
/// Gets the sliding out animation for content transition of an element and its children happening when exiting the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ExitTransition#getSlideOut()>
pub fn ModifiersBuilders_ExitTransition::slide_out(
  self : ModifiersBuilders_ExitTransition,
) -> ModifiersBuilders_SlideOutTransition? {
  let value = m_modifiers_builders_exit_transition__slide_out.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_SlideOutTransition::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_exit_transition__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ExitTransition", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$ExitTransition;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ExitTransition#toProto()>
pub fn ModifiersBuilders_ExitTransition::to_proto(
  self : ModifiersBuilders_ExitTransition,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_ExitTransition {
  let value = m_modifiers_builders_exit_transition__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_ExitTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_ExitTransition::from_jobject(
        obj,
      )
  }
}

///|
let m_modifiers_builders_exit_transition__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ExitTransition", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ExitTransition#toString()>
pub fn ModifiersBuilders_ExitTransition::to_string_(
  self : ModifiersBuilders_ExitTransition,
) -> String {
  let value = m_modifiers_builders_exit_transition__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_ExitTransition::cast(
  obj : T,
) -> ModifiersBuilders_ExitTransition? {
  @JniRuntime.cast(obj.as_jobject())
}
