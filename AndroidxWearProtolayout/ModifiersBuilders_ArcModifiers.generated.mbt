///|
/// `Modifiers` that can be used with ArcLayoutElements.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers>
/// java: androidx.wear.protolayout.ModifiersBuilders$ArcModifiers
pub struct ModifiersBuilders_ArcModifiers(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ArcModifiers with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ArcModifiers with fn from_jobject(
  obj,
) {
  ModifiersBuilders_ArcModifiers(obj)
}

///|
pub impl @JniRuntime.JavaObject for ModifiersBuilders_ArcModifiers with fn static_class_name() {
  Some(b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers")
}

///|
pub impl Eq for ModifiersBuilders_ArcModifiers with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ModifiersBuilders_ArcModifiers with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ModifiersBuilders_ArcModifiers with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ModifiersBuilders_ArcModifiers with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ModifiersBuilders_ArcModifiers with Eq::{equal, not_equal}

///|
pub extend ModifiersBuilders_ArcModifiers with Hash::{hash_combine, hash}

///|
pub extend ModifiersBuilders_ArcModifiers with Show::{output, to_string}

///|
pub impl @debug.Debug for ModifiersBuilders_ArcModifiers with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ModifiersBuilders_ArcModifiers",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ModifiersBuilders_ArcModifiers with @debug.Debug::{to_repr}

///|
pub(open) trait IsModifiersBuilders_ArcModifiers {
  fn as_modifiers_builders_arc_modifiers(Self) -> ModifiersBuilders_ArcModifiers
}

///|
pub impl IsModifiersBuilders_ArcModifiers for ModifiersBuilders_ArcModifiers with fn as_modifiers_builders_arc_modifiers(
  self,
) {
  self
}

///|
pub extend ModifiersBuilders_ArcModifiers with IsModifiersBuilders_ArcModifiers::{
  as_modifiers_builders_arc_modifiers,
}

///|
pub impl @JavaLang.IsObject for ModifiersBuilders_ArcModifiers with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ModifiersBuilders_ArcModifiers with @JavaLang.IsObject::{as_object}

///|
let m_modifiers_builders_arc_modifiers__clickable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers", b"getClickable", b"()Landroidx/wear/protolayout/ModifiersBuilders$Clickable;",
  false,
)

///|
/// Gets allows its wrapped element to have actions associated with it, which will be executed when the element is tapped.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers#getClickable()>
pub fn ModifiersBuilders_ArcModifiers::clickable(
  self : ModifiersBuilders_ArcModifiers,
) -> ModifiersBuilders_Clickable? {
  let value = m_modifiers_builders_arc_modifiers__clickable.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Clickable::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_arc_modifiers__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers#getFingerprint()>
pub fn ModifiersBuilders_ArcModifiers::fingerprint(
  self : ModifiersBuilders_ArcModifiers,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_modifiers_builders_arc_modifiers__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_arc_modifiers__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers", b"fromProto", b"(Landroidx/wear/protolayout/proto/ModifiersProto$ArcModifiers;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/ModifiersBuilders$ArcModifiers;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers#fromProto(androidx.wear.protolayout.proto.ModifiersProto.ArcModifiers,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsModifiersProto_ArcModifiers,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] ModifiersBuilders_ArcModifiers::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> ModifiersBuilders_ArcModifiers {
  let args = m_modifiers_builders_arc_modifiers__from_proto.borrow_args(2)
  let held0 = proto.as_modifiers_proto_arc_modifiers().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_modifiers_builders_arc_modifiers__from_proto.invoke_static_obj(
    args,
  )
  m_modifiers_builders_arc_modifiers__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      ModifiersBuilders_ArcModifiers::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ModifiersBuilders_ArcModifiers::from_jobject(obj)
  }
}

///|
let m_modifiers_builders_arc_modifiers__opacity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers", b"getOpacity", b"()Landroidx/wear/protolayout/TypeBuilders$FloatProp;",
  false,
)

///|
/// Gets the opacity of the element with a value from 0 to 1, where 0 means the element is completely transparent and 1 means the element is completely opaque.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers#getOpacity()>
pub fn ModifiersBuilders_ArcModifiers::opacity(
  self : ModifiersBuilders_ArcModifiers,
) -> TypeBuilders_FloatProp? {
  let value = m_modifiers_builders_arc_modifiers__opacity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TypeBuilders_FloatProp::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_arc_modifiers__semantics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers", b"getSemantics", b"()Landroidx/wear/protolayout/ModifiersBuilders$Semantics;",
  false,
)

///|
/// Gets adds metadata for the modified element, for example, screen reader content descriptions.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers#getSemantics()>
pub fn ModifiersBuilders_ArcModifiers::semantics(
  self : ModifiersBuilders_ArcModifiers,
) -> ModifiersBuilders_Semantics? {
  let value = m_modifiers_builders_arc_modifiers__semantics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ModifiersBuilders_Semantics::from_jobject(obj))
  }
}

///|
let m_modifiers_builders_arc_modifiers__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers", b"toProto", b"()Landroidx/wear/protolayout/proto/ModifiersProto$ArcModifiers;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers#toProto()>
pub fn ModifiersBuilders_ArcModifiers::to_proto(
  self : ModifiersBuilders_ArcModifiers,
) -> @AndroidxWearProtolayoutProto.ModifiersProto_ArcModifiers {
  let value = m_modifiers_builders_arc_modifiers__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.ModifiersProto_ArcModifiers::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.ModifiersProto_ArcModifiers::from_jobject(
        obj,
      )
  }
}

///|
let m_modifiers_builders_arc_modifiers__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/ModifiersBuilders$ArcModifiers", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/ModifiersBuilders.ArcModifiers#toString()>
pub fn ModifiersBuilders_ArcModifiers::to_string_(
  self : ModifiersBuilders_ArcModifiers,
) -> String {
  let value = m_modifiers_builders_arc_modifiers__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ModifiersBuilders_ArcModifiers::cast(
  obj : T,
) -> ModifiersBuilders_ArcModifiers? {
  @JniRuntime.cast(obj.as_jobject())
}
