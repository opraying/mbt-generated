///|
/// The content transition that is triggered when element enters the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.EnterTransition>
/// java: androidx.wear.protolayout.ModifiersBuilders$EnterTransition
pub struct ModifiersBuilders_EnterTransition(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_EnterTransition with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_EnterTransition with fn from_jobject(
  obj,
) {
  ModifiersBuilders_EnterTransition(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_EnterTransition with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$EnterTransition")
}

///|
pub impl Eq for ModifiersBuilders_EnterTransition with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_EnterTransition with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_EnterTransition with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_EnterTransition with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_EnterTransition with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_EnterTransition with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_EnterTransition with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_EnterTransition with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_EnterTransition",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_EnterTransition with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_EnterTransition {
  fn as_modifiers_builders_enter_transition(Self) -> ModifiersBuilders_EnterTransition
}

///|
pub impl IsModifiersBuilders_EnterTransition for ModifiersBuilders_EnterTransition with fn as_modifiers_builders_enter_transition(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_EnterTransition with IsModifiersBuilders_EnterTransition::{
  as_modifiers_builders_enter_transition,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_EnterTransition with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_EnterTransition with @JavaLang.IsObject::{
  as_object,
}

///|
let m_modifiers_builders_enter_transition__fade_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$EnterTransition", b"getFadeIn", b"()Landroidx/wear/protolayout/ModifiersBuilders$FadeInTransition;",
  false,
)

///|
/// Gets the fading in animation for content transition of an element and its children happening when entering the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.EnterTransition#getFadeIn()>
pub fn ModifiersBuilders_EnterTransition::fade_in(
  self : ModifiersBuilders_EnterTransition,
) -> ModifiersBuilders_FadeInTransition? {
  let value = m_modifiers_builders_enter_transition__fade_in.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_FadeInTransition::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_enter_transition__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$EnterTransition", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.EnterTransition#getFingerprint()>
pub fn ModifiersBuilders_EnterTransition::fingerprint(
  self : ModifiersBuilders_EnterTransition,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_enter_transition__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_enter_transition__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$EnterTransition", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$EnterTransition;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$EnterTransition;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.EnterTransition#fromProto(androidx.wear.protolayout.proto.ModifiersProto.EnterTransition,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_EnterTransition,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_EnterTransition::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_EnterTransition {
  let args = m_modifiers_builders_enter_transition__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_enter_transition().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_enter_transition__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_enter_transition__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_EnterTransition::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_EnterTransition::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_enter_transition__slide_in : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$EnterTransition", b"getSlideIn",
  b"()Landroidx/wear/protolayout/ModifiersBuilders$SlideInTransition;", false,
)

///|
/// Gets the sliding in animation for content transition of an element and its children happening when entering the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.EnterTransition#getSlideIn()>
pub fn ModifiersBuilders_EnterTransition::slide_in(
  self : ModifiersBuilders_EnterTransition,
) -> ModifiersBuilders_SlideInTransition? {
  let value = m_modifiers_builders_enter_transition__slide_in.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_SlideInTransition::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_enter_transition__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$EnterTransition", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$EnterTransition;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.EnterTransition#toProto()>
pub fn ModifiersBuilders_EnterTransition::to_proto(
  self : ModifiersBuilders_EnterTransition,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_EnterTransition {
  let value = m_modifiers_builders_enter_transition__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_EnterTransition::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_EnterTransition::from_jobject(
        obj,
      )
  }
}

///|
let m_modifiers_builders_enter_transition__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$EnterTransition", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.EnterTransition#toString()>
pub fn ModifiersBuilders_EnterTransition::to_string_(
  self : ModifiersBuilders_EnterTransition,
) -> String {
  let value = m_modifiers_builders_enter_transition__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_EnterTransition::cast(
  obj : T,
) -> ModifiersBuilders_EnterTransition? {
  @JniRuntime.cast(obj.as_jobject())
}
